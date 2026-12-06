"""Only unique disposable databases inside the existing local Docker DB container."""
import argparse, pathlib, re, subprocess, sys, time, uuid
sys.dont_write_bytecode = True
from important_dates_local import SUPPORT
ROOT=pathlib.Path(__file__).resolve().parents[2]
CMD=['docker','--context','desktop-linux','exec','-i','supabase_db_cross-platform-shared-calendar']
PSQL=CMD+['psql','-U','postgres','-X','-q','-t','-A','-v','ON_ERROR_STOP=1']
PATCH=ROOT/'supabase/patches/2026-12-06-biweekly-all-day-reschedule.sql'
def sql(db,source):
    assert db=='postgres' or re.fullmatch(r'biweekly_(?:fresh|upgrade|browser)_[a-f0-9]{12}',db)
    r=subprocess.run(PSQL+['-d',db],input=source,text=True,capture_output=True,timeout=120)
    assert r.returncode==0,r.stderr+r.stdout[-5000:]
    return r.stdout

def init(db,mode='fresh',patched=True):
    endpoint=subprocess.check_output(['docker','--context','desktop-linux','context','inspect','--format','{{.Endpoints.docker.Host}}'],text=True).strip()
    assert endpoint.startswith('unix://')
    sql('postgres',f'create database "{db}" template template0;')
    storage=subprocess.check_output(CMD+['pg_dump','-U','postgres','-d','postgres','--schema-only','--schema=storage','--no-owner','--no-comments'],text=True)
    assert 'CREATE POLICY' not in storage
    sql(db,SUPPORT);sql(db,storage)
    schema=(ROOT/'supabase/schema.sql').read_text() if mode=='fresh' else subprocess.check_output(['git','show','HEAD:supabase/schema.sql'],cwd=ROOT,text=True)
    sql(db,schema)
    if mode=='upgrade' and patched:sql(db,PATCH.read_text())

def concurrent_split(db):
    """Hold session A's successful split open until B is demonstrably blocked."""
    actor='a0000000-0000-4000-8000-000000000001'
    space='a0000000-0000-4000-8000-000000000011'
    event='a0000000-0000-4000-8000-000000000021'
    sql(db,f"""insert into auth.users(id,email) values('{actor}','race@example.invalid');
    insert into public.spaces(id,name,kind,invite_code,created_by) values('{space}','Race','personal','RACE','{actor}');
    insert into public.space_members(space_id,user_id,role) values('{space}','{actor}','owner');
    insert into public.events(id,space_id,created_by,scope,owner_user_id,title,starts_at,ends_at,all_day,recurrence_rule,time_zone)
    values('{event}','{space}','{actor}','personal','{actor}','race','2026-11-09 00:00+08',null,true,
    '{{"version":1,"frequency":"weekly","interval":2,"days_of_week":[1],"time_zone":"Asia/Shanghai"}}','Asia/Shanghai');""")
    revision=sql(db,f"select updated_at from public.events where id='{event}';").strip()
    save=f"select (public.save_event_edit('{event}','{revision}','personal','{actor}','{{\"title\":\"race moved\",\"starts_at\":\"2026-11-30T00:00:00+08:00\",\"ends_at\":null}}','this-and-future','2026-11-23')).id;"
    begin=f"begin;set local role authenticated;select set_config('request.jwt.claim.sub','{actor}',true);"
    first=subprocess.Popen(PSQL+['-d',db],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    second=None
    try:
        first.stdin.write(begin+save+"select 'LOCKED';\n");first.stdin.flush()
        while first.stdout.readline().strip()!='LOCKED':
            assert first.poll() is None,'first session exited before acquiring locks'
        second=subprocess.Popen(PSQL+['-d',db],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
        second.stdin.write("set application_name='biweekly_second';\\set VERBOSITY verbose\n"+begin+save+"commit;\n")
        second.stdin.close()
        blocked=False
        for _ in range(100):
            blocked=sql(db,"select exists(select 1 from pg_stat_activity where datname=current_database() and application_name='biweekly_second' and cardinality(pg_blocking_pids(pid))>0);").strip()=='t'
            if blocked:break
            assert second.poll() is None,'second session exited without blocking'
            time.sleep(.05)
        assert blocked,'second save did not contend on transaction lock'
        first.stdin.write('commit;\n');first.stdin.close();first.wait(timeout=20)
        assert first.returncode==0,first.stderr.read()
        second.wait(timeout=20);err=second.stderr.read()
        assert second.returncode!=0 and '40001' in err and 'Event was modified concurrently' in err,err
        assert sql(db,f"select count(*) from public.events where parent_event_id='{event}';").strip()=='1'
        assert sql(db,f"select recurrence_until='2026-11-23 00:00+08'::timestamptz from public.events where id='{event}';").strip()=='t'
        print('PASS two-session stale split blocks, rejects 40001, leaves exactly one child and correct history',flush=True)
    finally:
        for process in (first,second):
            if process and process.poll() is None:process.terminate();process.wait(timeout=10)

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--red',action='store_true');parser.add_argument('--keep',action='store_true');args=parser.parse_args()
    definitions=[]
    for mode in ['upgrade'] if args.red else ['upgrade','fresh']:
        db=f'biweekly_{mode}_{uuid.uuid4().hex[:12]}'
        try:
            init(db,mode,not args.red)
            out=sql(db,(ROOT/'supabase/tests/2026-12-06-biweekly-all-day-reschedule.test.sql').read_text())
            print(out,flush=True)
            assert not re.search(r'^not ok|^# Looks like',out,re.M),'pgTAP failure'
            definitions.append(sql(db,"select pg_get_functiondef('public.split_recurring_event(uuid,date,text,text,timestamptz,timestamptz,boolean,jsonb,timestamptz)'::regprocedure);"))
            if not args.red:
                for file in ['2026-07-18-v0.1.7.3-series-editing.test.sql','2026-10-15-event-collaboration.test.sql']:
                    regression=sql(db,(ROOT/'supabase/tests'/file).read_text());assert not re.search(r'^not ok|^# Looks like',regression,re.M),regression
                    print(mode, file, re.findall(r'^1\.\.\d+',regression,re.M), 'PASS',flush=True)
                concurrent_split(db)
        finally:
            if args.keep:print('KEPT_DB='+db,flush=True)
            else:sql('postgres',f'drop database if exists "{db}";')
    if not args.red:assert definitions[0]==definitions[1];print('canonical / forward patch parity PASS')
if __name__=='__main__':main()
