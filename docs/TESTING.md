# Testing

## 2026-12-07 — 重复事件编辑静态说明框移除（前端发布授权）

- 用户已在iPhone实际页面确认双周全天改期能够修改并保存，记录 USER_REPORTED_IPHONE_RESCHEDULE_SAVE=PASS；不扩大为其他设备、Realtime或所有边界验收通过。
- 本次仅删除App.tsx内以“修改或删除时”及“双周全天日程”开头的整块浅绿色静态说明（6行）。上方归属提示、编辑范围选择、真实报错、保存／改期规则及数据库源码不改。
- 用户后续选择“测试通过后就上线”，明确授权仅此UI改动的Commit／Push／既有Git→Vercel前端发布，替代最初本地限制。远端／正式公开构建基线463088c一致，旧源码生产配置复刻主包逐字节一致；Node26/26、离线Chrome／WebKit30/30、TypeScript／生产Build／精确diff检查通过。首次WebKit沙箱启动失败，使用现有浏览器正常权限重跑通过；无新增依赖，不重跑数据库或无关全量。
- 修改文件仅App.tsx、DEVLOG／TESTING／PROJECT_STATE。生产实际提交／部署／正式40资源SHA256／说明移除和归属保留证据见 `/private/tmp/calendar-event-help-release/RELEASE_RECEIPT.md`。新UI视觉仍待用户刷新查看，不操作真实会话或数据库；沿用既有构建提示及225项无关遗留。

## 2026-12-06 — 双周全天改期 Production环境对齐与发布

用户本轮明确授权精确函数补丁、Commit／Push及Production前端，替代此前“不部署”；直接发布、自动核验后再由用户正式PWA验收的次序来自此次明确指令。未操作真实登录态或执行Production测试数据写入。

- **目标／基线PASS**：远端main／本地main／Production部署Source均1fcdfab；既有Vercel Production Git集成成功记录7818552504、部署7A8t2c15n7pwsPywE5oNQki7Y7dE。正式域名public bundle、CLI linked ref、项目元数据均指向ximazjhxvmktpcdbypka（cross-platform-shared-calendar／ACTIVE_HEALTHY）。
- **数据库PASS（实际执行并独立回读）**：原patchSHA256 `5a82f8d09cbbebb8ef5e7667740d4804c0a5d77decf64f28bde0617f71a7f0dc`，仅替换既有split函数。旧正文5cda7e42d3ae26362e6d46a52b884c9f与HEAD只差精确行换行，四关联函数正文逐字一致。事务内前／后guard及事务后独立catalog readback确认新正文MD5 `7ea96ba7c6e6bbe036d8fb23209152c3`；102个public函数owner／签名／ACL／config及其他body不变，public结构／RLS／策略／索引指纹保持。不执行业务RPC探针，不查业务行。
- **前端兼容／构建PASS**：旧源码＋已公开Production配置复刻主包与正式版逐字一致；envFile:false，同配置新源码TypeScript／Build通过。仅保留已公开Supabase／VAPID／账号注销模式配置，不读私密凭据。官方npm生产audit0（原镜像audit404后仅命令行选择官方registry，不改配置／依赖）。新前端仍调用同save_event_edit签名；旧前端可读新段／映射例外，原同日分支保持。
- **发布实绩**：Git Source、Vercel Production成功／正式别名及不可变资源核验结果见 `/private/tmp/calendar-biweekly-release/RELEASE_RECEIPT.md` 与同目录JSON证据。发布计划只通过既有Git集成，不新增Vercel项目／环境／Edge或调度。Production实际验收不预写PASS。
- **回退边界**：旧前端不可变部署为https://cross-platform-shared-calendar-5fyzd2txf-ping178.vercel.app／Source1fcdfab；前端故障可回旧前端并保留兼容DB。不恢复旧事件内容或删除新段；如DB需纠正，另行审核精确前向补丁并保留实际ACL。
- **用户下一步（正式前端核验成功后）**：iPhone已登录PWA先保存草稿，关闭旧页面／从后台退出PWA再打开并刷新；打开符合条件的单星期几双周全天事件，保留全天，将11/23改为11/30（或相同向后7日场景），选择“修改当前及未来事件”。确认后续每14日、新日期之前历史不变；退出重进／刷新核对。若原有未来取消或单次内容，再核对仍跟随对应实例。无需清站点数据或重新订阅通知。真实账号、双人Realtime及设备操作均由用户执行，Codex仅匿名静态smoke。

下方LOCAL／NOT DEPLOYED为此前检查点，按本节及实际回执区分已应用部分；≥13日保守拒绝及225项已知React替身遗留保持。

## 2026-12-06 — 双周全天跨日改期本地验证

用户确认只改日期、保持全天，并授权本地最小实施。以下新结果取代下方调查阶段的待决定状态；下方原始调查记录不删除。基线main `1fcdfab11e1ddee339b5f2509e8e56f469d6a74d`，保留调查时已有三份治理文档改动；不连接Production、读取真实数据或登录会话；未主动打开或输出环境文件／凭据。新夹具和构建均envFile:false；既有全量测试部分Vite实例保留默认环境加载，不能将其记为全流程绝不读取.env，未查看或输出变量值。

| 验证 | 结果／证据 |
| --- | --- |
| Node相关 | 81/81：`node --test tests/event-edit-ui.test.ts tests/event-edit-draft.test.ts tests/event-edit-mutation.test.ts tests/event-edit-target.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/reminder-ledger.test.ts tests/supabase-schema-recurrence.test.ts tests/supabase-schema-reminder.test.ts`；`/private/tmp/biweekly-final-focused.log` |
| 真实隔离PostgreSQL | `python3 -B supabase/tests/biweekly_reschedule_local.py`：HEAD canonical＋前向patch升级／修改后canonical新建，各46项新断言＋系列30＋协作62，276/276。另各一路真实双会话共2/2，首保存事务持锁、确认第二会话阻塞，再提交；第二会话40001拒绝、唯一新段及历史边界正确。fresh／patch函数定义完全一致。`/private/tmp/biweekly-final-db.log` |
| 既有提醒SQL | 升级隔离库运行 `2026-09-22-v0.1.8-slice3-recurrence-reminders.test.sql`，32/32，含停用订阅、成员退出、时效及去重；`/private/tmp/biweekly-reminder-db.log`。未调用外部推送服务 |
| 浏览器真实写边界 | `node /private/tmp/calendar-fortnight-browser/run.mjs`，WebKit／Chrome各3共6/6；真实CurrentSpaceApp→EventCard→EventSheet→保存范围→隔离库save_event_edit，以模拟authenticated身份验证整周／换星期改期、仅本次回归、前端2天长度跟随、历史不变、取消映射、单次内容／偏移保留。`/private/tmp/calendar-fortnight-browser/final-run.log`、results.json |
| 原编辑回归 | 前端源码未再变化，沿用本轮修复后的普通全天／定时、重复同日编辑、两scope及校验30/30合成浏览器结果，`/private/tmp/calendar-fortnight-regression-browser.log`；该边界是模型，不冒称数据库验证 |
| 构建／检查 | `npm run build -- --config /private/tmp/calendar-fortnight-vite.config.mjs`（继承项目config，envFile:false）、`git diff --check`通过；`/private/tmp/calendar-fortnight-build.log`。既有大包／Browserslist提示不扩修 |

**全量Node**：`node --test tests/*.test.ts` 最终1108项，883通过、225失败（`/private/tmp/biweekly-final-node-verified.log`）；225项失败均为既有React替身 `TypeError: __vite_ssr_import_1__.lazy is not a function`，不在本轮修复。首轮还暴露一项本次造成的过时schema静态断言（原断言要求直接复制source规则；现使用仅更新星期的新rule）；已同步断言并由真实SQL验证时区／提醒继承，最终没有额外失败。未跳过或停用测试。

覆盖用户例子11/23→11/30、12/7→12/14、12/21→12/28；保留全天、双周和历史；源时区纽约跨DST例外当地时刻／内容保持，会话时区特意设Pacific/Auckland；DST历史25小时持续导致覆盖次日的反例已RED→GREEN。测试还覆盖未来取消／override／选中override吸收、缺失及null end、换星期、向前安全间隙、历史实际显示碰撞、例外互撞、长跨度、截止／后续分段／其他重复规则／定时／取消目标／非候选key拒绝、陈旧版本与无权访问；拒绝后child／cutoff／原例外均回滚。

**范围与限制**：只扩展单星期几、每两周、全天、无截止且无后续独立分段。仅新跨日分支保守拒绝基线绝对时长或当地日期跨度≥13天、例外当地日期跨度≥13天；不改变原同日／仅本次／普通编辑规则。结束日期按源时区日历天数联动，空值不填造。提醒类型／时区继承，新段schedule marker更新，原claim与完整唯一键（含due_at、subscription_id）去重保持。无表／RLS／ACL变更。

**未验收／正式启用**：真实账号、双人Realtime、iPhone／Android／安装PWA及Production均未验证，线上未改。当前不得让用户把新本地前端连Production验收：需另行授权发布，先核验目标后端能力与兼容性，审核并部署前向SQL／postflight，再按项目gate安排新前端真实用户验收与后续Git／Vercel发布。本轮无Commit／Push／Deploy。隔离测试只用Docker unix socket及唯一biweekly_*数据库，结束即drop，未修改本机既有业务库；最终无biweekly_*隔离数据库残留、无5175监听，本任务启动的本地DB容器已停止（不删容器／卷）；Docker Desktop保留。临时夹具在/private/tmp，无新增依赖。

## 2026-12-06 — 重复事件时间编辑：本地调查证据

基线1fcdfab、工作区初始干净。调查不改业务代码／数据结构／权限／重复规则；未访问真实登录态或Production。以下是合成运行结果与仓库合同，不将模型RPC响应记作真实数据库PASS。

| 操作 | 实际前端／合成结果与合同 |
| --- | --- |
| 普通事件（全天／定时）改日期或切换全天 | 控件启用；模拟save_event_edit(event)保存成功 |
| 重复事件（全天／定时）打开编辑 | 日期时间输入启用；全天开关禁用；仅有“仅修改当前事件”“修改当前及未来事件”两个范围，没有全系列编辑入口 |
| 指定时间重复事件在原日期改时刻 | 两范围均成功；仅本次不改其他实例，当前及未来不改之前日期（真实投影＋合成写模型） |
| 全天重复事件只改时刻 | 两范围均保持all_day=true，卡片仍显示“全天”；不是全天转定时 |
| 重复事件改日期 | 仅本次可形成跨日override；当前及未来受SQL同日锚点限制，模型拒绝并保留草稿／原数据 |
| 开始改到已有结束之后 | 编辑态不自动移动结束，模型校验拒绝；不是输入控件禁用 |

- **Node54/54 PASS**：`node --test tests/event-edit-ui.test.ts tests/event-edit-draft.test.ts tests/event-edit-mutation.test.ts tests/event-edit-target.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts`。
- **WebKit／Chrome30/30 PASS（各15）**：`node /private/tmp/calendar-recurring-time-investigation/run.mjs`。真实CurrentSpaceApp／EventCard／EventSheet／范围选择与真实recurrence投影，canonical读取hook及RPC为合成边界。RPC严格选择当前事件ID／scheduled key，检查only-this其他日期不变和this-and-future之前日期不变。包含四种类型控件、改时刻／日期、普通全天转换、结束校验。所有请求拦截到127.0.0.1:5175，不发真实API。结果results.json、browser.log，脚本／夹具／截图同目录。未增加仓库测试或依赖。
- **静态合同证据**：`src/lib/event-edit-ui.ts`禁用实例all_day；`src/lib/event-edit-mutation.ts`不发all_day；`supabase/patches/2026-10-15-event-collaboration.sql`限制两范围内容字段；`supabase/schema.sql` split校验all_day继承及同日开始。规格RECURRENCE_SERIES_EDITING_DESIGN §A／§C注明该限制；§B“全系列段”是设计说明，不是当前卡片已提供入口。未执行SQL集成测试或查询线上catalog。
- 本轮仅治理编辑，`git diff --check` PASS；未修改业务，不运行npm run build或无关全量（225项既有React替身失败保持）。不宣称已完全复现用户原始操作，不把浏览器模拟当真机PASS。需要重新定义规则才能开放全天重复事件转定时，等待用户决定；不请求真实账号／手机PWA验收，不Commit／Push／Deploy。

## 2026-11-16 — PWA Branding Update 手机PWA验收 CLOSED / PASS

- **用户实际验收PASS**：用户明确报告“已完成手机PWA人工验收，确认保留v3作为最终图标，验收结果PASS”。记录 `USER_REPORTED_MOBILE_PWA_ACCEPTANCE=PASS`，据此关闭本次图标优化。未细分报告的iOS／Android、设备或具体场景不单独补记PASS；此结论不替代其他模块的验收。
- **已验收发布基线**：业务Source `947c0a974bff3cfe8b3718446c41d70156b803b0`，Vercel Production `6J9if5hr8XXmkNdw3ebAuET6S1ik` / GitHub部署7818047239成功。发布阶段正式40文件HTTP200且SHA-256匹配、v3引用／Manifest no-cache／安装身份核验通过；回执见 `/private/tmp/calendar-pwa-branding-v3-release/RELEASE_RECEIPT.md`。下方“待手机验收”为当时的历史状态。
- **本轮docs-only验证**：只检查Git状态、文档diff及 `git diff --check`，确认业务／资源树未改；v1／v2／v3原图与历史图标保留。不重复Node、浏览器或构建，不修改测试证据、不修复225项既有遗留失败、不新增版本任务。正式版本仍为v0.1.21。

## 2026-11-16 — PWA 品牌图标 v3 发布前验证

- 原图SHA-256 `8ad82e7caa3b4f99b17a380468af051796acf84ed62571c5a9279af0a1063dab` 生成前后不变；保持用户已确认的1254×1254原设计。新5张PNG尺寸16／32／180／192／512、sRGB／RGB、不透明，文件名指纹匹配SHA-256；Pillow独立重开6个输出，ICO16／32帧与PNG解码像素一致，PNG无EXIF或XMP。
- 512输出主体最远中心半径37.96% < 40%安全半径；圆形、圆角和安全圆预览未裁掉房屋、勾及叶片，无额外主体缩放。v3及全部历史原图、派生资源均保留。
- **PASS** `node --test tests/service-worker.test.ts tests/push-notifications.test.ts tests/web-push.test.ts` 15/15；Production配置 `npm run build`（含TypeScript，既有大包提示）和 `git diff --check`。应用主包与发布前正式资源逐字节相同，未读秘密文件或输出公开客户端key。225项既有React替身失败不在本轮范围，未重跑无关全量。
- **PASS** Chrome／WebKit各2轮构建静态HTML head／Manifest引用、PNG／ICO解码尺寸、刷新及无pageerror检查，脚本及结果见 `/private/tmp/calendar-pwa-branding-v3-release/`。请求全部拦截在127.0.0.1:5175，应用JS置空；不是手机安装、真实账号或通知验收。
- **PASS** Manifest除两项icon src外不变，index除4项图标href外不变；Vercel配置、Manifest no-cache、Cron、应用／数据库／权限／Service Worker和通知代码不变。用户已授权Git→Production，实际Source／静态资源哈希／缓存响应头证据见 `/private/tmp/calendar-pwa-branding-v3-release/RELEASE_RECEIPT.md`，不预写成功。完成后由用户做手机PWA人工验收，系统可能延迟更新已安装图标；不清站点数据或重置通知订阅，不提前PASS。

## 2026-11-16 — PWA 品牌图标 v2 发布前验证

- 原图SHA-256 `4a8677a3e566a3f3e75d7b87d094af07c56bdc722086d742488a5bf738276598` 生成前后不变；保持用户已确认的1254×1254原设计。新5张PNG尺寸16／32／180／192／512、sRGB／RGB、不透明，文件名指纹匹配SHA-256；Pillow独立重开6个输出，ICO16／32帧与PNG解码像素一致，PNG无EXIF或XMP。
- 512输出主体最远中心半径37.96% < 40%安全半径；圆形、圆角和安全圆预览未裁掉房屋、勾及叶片，无额外主体缩放。原图和上一版资源均保留。
- **PASS** `node --test tests/service-worker.test.ts tests/push-notifications.test.ts tests/web-push.test.ts` 15/15；Production配置 `npm run build`（含TypeScript，既有大包提示）和 `git diff --check`。应用主包与发布前正式资源逐字节相同，未读秘密文件或输出公开客户端key。225项既有React替身失败不在本轮范围，未重跑无关全量。
- **PASS** Chrome／WebKit各2轮构建静态HTML head／Manifest引用、PNG／ICO解码尺寸、刷新及无pageerror检查，脚本及结果见 `/private/tmp/calendar-pwa-branding-v2-release/`。请求全部拦截在127.0.0.1:5175，应用JS置空；不是手机安装、真实账号或通知验收。
- **PASS** Manifest除两项icon src外不变，index除4项图标href外不变；Vercel配置、Manifest no-cache、Cron、应用／数据库／权限／Service Worker和通知代码不变。用户已授权Git→Production，实际Source／静态资源哈希／缓存响应头证据见 `/private/tmp/calendar-pwa-branding-v2-release/RELEASE_RECEIPT.md`，不预写成功。完成后由用户做手机PWA人工验收，系统可能延迟更新已安装图标；不清站点数据或重置通知订阅，不提前PASS。

## 2026-11-16 — PWA 品牌图标本地验证

- 输入原图：1254×1254不透明sRGB PNG，SHA-256 `500532bc53a703a84d120901772b3009712b4f95a88570d767cdd065b7bda7cd`，生成前后相同。5张PNG为16／32／180／192／512正方形，仅用已有Sharp 0.35.5 Lanczos3等比缩小；ICO包含16／32帧。输出哈希匹配文件名，PNG无EXIF／XMP。已有宿主Pillow独立重新打开全部6文件并验证尺寸、ICO帧及帧像素一致性。
- 原图绿色主体包围盒约为(298,350)～(956,904)，512输出的主体最远中心距离为边长32.93%，小于maskable 40%安全半径。圆形／圆角／安全圆预览均未裁切房屋、勾或叶片。所有素材保持原图背景、配色、比例与留白，没有为小图标另行放大主体。
- **PASS** `node --test tests/service-worker.test.ts tests/push-notifications.test.ts tests/web-push.test.ts`：15/15。`npm run build`（含TypeScript）及 `git diff --check` PASS，保留既有大包提示。无需安装依赖；未运行与图标无关的全量测试，225项已知React替身失败仍列遗留。
- **PASS** Chrome／WebKit各2轮构建产物检查：原HTML head／Manifest引用、全部PNG及ICO浏览器解码尺寸、刷新后引用一致、名称及start_url不变、无pageerror。离线请求全部限定127.0.0.1:5175；应用JS置空以隔离业务／后端，未进行安装、真实账号、PWA通知或设备验收。脚本及结果见 `/private/tmp/calendar-pwa-branding/browser-check.mjs` 和 `browser-results.json`。
- **PASS** 当前Manifest除icons外与HEAD逐字段相同：URL仍为 `/manifest.webmanifest`，start_url仍为 `/`，不新增id或scope。SW逐字节相同、Cron配置相同；Vercel响应头仅针对Manifest设no-cache。图标采用新内容指纹URL，旧SVG未删；本轮用户已单独授权发布，实际线上响应头及资源证据见 `/private/tmp/calendar-pwa-branding-release/RELEASE_RECEIPT.md`，不以本地配置代替上线核验。
- 后续发布后由用户验证iOS Apple Touch和Android普通／maskable安装效果；系统可延迟更新已有主屏幕图标，不以刷新页面保证立即替换，也不要求清站点数据或重新申请通知权限。实现阶段无Commit／Push／部署；最终diff审查后用户已授权原图一并版本管理及正常Git→Vercel发布。完成后停在手机PWA人工验收；原回顾功能人工验收状态保持，不因图标验证关闭。

## 2026-11-15 — 回顾上一份计划持续显示：本地回归

- **TDD**：在 `justCreated: false` 的真实详情组件中新增 4 项 WebKit／Chrome 测试；修复前均在等待参考区内容时失败，移除查询与渲染的新建限定后通过。
- **Node 76/76 PASS**：`node --test tests/review*.test.ts tests/supabase-schema-review-date.test.ts tests/navigation-persistence.test.ts`。包含历史回顾／日期锚点、RPC 精确当前 ID、空态不回退合同、草稿保存、填写状态／版本冲突、导航恢复和空间权限边界；SQL 合同在本轮仅静态检查，未运行数据库集成测试。
- **WebKit／Chrome 45/45 PASS**：`node --test tests/review-ux.browser.mjs tests/review-conflict.browser.mjs`，使用已有 Playwright runtime（通过 `PLAYWRIGHT_MODULE_PATH` 指定），未安装依赖。全部网络限定并拦截于 `http://127.0.0.1:5175` 的离线合成夹具。覆盖退出重进、刷新、独立浏览器上下文读取相同已保存草稿、本人身份隔离、首次／空计划、参考读取失败重试不覆盖未保存四字段、对方只读，以及原编辑／标记／冲突／返回交互。
- **构建／静态 PASS**：`npm run build`（含 TypeScript；保留既有大包提示）、`node --check tests/review-ux.browser.mjs`、`git diff --check`。
- **全量基线对照**：`node --test tests/*.test.ts tests/*.test.js` 为 1125 项，900 PASS、225 FAIL。将未修改 HEAD 通过 `git archive HEAD` 解出到临时目录并复用既有 node_modules 后运行相同全量测试，结果及 225 个失败名称完全一致，无新增失败。既有失败涉及 7 个测试文件中的 React 替身缺少 `lazy`，报错位置为 `AccountManagementPage.tsx`；本次未修改这些文件。不宣称全量通过。
- **限制**：浏览器 RPC 为合成响应，历史定位与权限依赖既有未修改 RPC 合同；不把模拟测试当作真实 Supabase／双账号／跨设备／PWA 验收。刷新夹具以 sessionStorage 模拟服务器已保存草稿，跨上下文显式提供同一服务器行；业务未增加存储或未保存输入恢复能力。实现阶段未进行真实登录／后端／Production 操作；最终 diff 审查 PASS，用户已授权正常 Git→Vercel 发布。发布前公开资源目标为既有 Supabase，原只读 previous-plan RPC 匿名探测为401／42501（函数存在、匿名不可调用），未读写业务数据；Production 配置 TypeScript／Build通过。正式 Source／状态／资源证据见 `/private/tmp/calendar-review-plan-release/RELEASE_RECEIPT.md`。用户已接受225项为遗留问题；发布核验后停在真实 App 人工验收，不把静态核验记作功能PASS。

## 2026-11-09 — 账号注销正式开放本地回归

- 隔离 PostgreSQL 通过 15 项原试点断言及升级、新建各 8 项 GA pgTAP 断言。验证旧版拒绝 NULL 名单、新版关闭时拒绝、打开时允许两个合法会话独立准备、重复请求复用验证、错误会话拒绝、空名单拒绝和显式名单限制。验证补丁拒绝在门禁开启时应用、可重复应用、其他函数及准备 RPC ACL 不变。
- 隔离 Auth／PostgREST／Storage／Edge 和真实本地 Cron／pg_net／Vault 通过 28 项断言。覆盖个人账号和共享成员清理、Owner 转让前阻断及转让后并发确认、共享逐行保留、原 Review 参与者可读及新成员不可读、邮箱验证码、最终确认、失败恢复与关闭后的回执。Production 模式的 HTTPS URL 仅在隔离测试产物内映射到本地容器。
- 浏览器 Chrome／WebKit 模拟网络 32/32、Node 17/17、Deno 类型检查和 TypeScript／Vite 构建通过。真实 Production 邮件投递和真实共享数据注销仍未验证。

## 2026-11-09 — v0.1.21 账号注销与邮件模板验收范围

| 范围 | 结果与证据 |
|---|---|
| 真实 Production 账号 A 注销 | PASS。前端、回执、Worker、Auth 和相关私人数据清理通过。试点后 DB／Edge 双受理关闭，A-only 名单保留，唯一任务为 `completed`。 |
| 共享数据 | 隔离测试已有共享记录逐行保留、成员权限及历史 Review 验证。真实 Production 注销后的共享空间、共同内容和历史回顾保留尚未验收。 |
| 真实 Production 邮件 | 模板发布及独立只读回查 PASS，正文与批准模板逐字节一致，英文主题与精确 Redirect URL 已核验。真实 Production 注销邮件发送未验证。 |
| 部署后后台 | `account-deletion` v6 ACTIVE、JWT OFF，五个部署文件匹配。Cron 1/2、Vault 和私有唤醒函数符合基线，Worker 自然调度 `71574` 返回 HTTP 200 / idle。发布脚本的合并断言曾报错，缺少当时的逐项快照，具体差异无法追溯。独立只读验收通过。 |

本地以 `python3 -B supabase/tests/account_deletion_trusted_local.py --email-template` 验证隔离 Auth／Mailpit 收信。普通登录分支保留原 Production 正文，只有精确注销 Redirect URL 进入注销分支，两种验证码均通过验证，并检查错误码、注册和恢复邮件。相关 Node 回归覆盖受理、客户端、执行和运行门禁。

收口重跑结果为隔离 Auth／Mailpit 17/17、Node 17/17、Deno 类型检查、`npm run build`（含 TypeScript）及 `git diff --check` 全部通过。构建保留既有 Vite 大包提示。

## 2026-11-08 — 账号注销单账号试点／仅本地

- `python3 -B supabase/tests/account_deletion_pilot_local.py`：缓存镜像、无网络、无持久卷的 PostgreSQL 17.6；旧 RPC 在关闭状态仍可准备的 RED 已复现。升级/全新各 15 项通过，包括关闭、NULL、空名单、A/B 直调、错会话、匿名、普通账号状态和 Worker ACL。补丁重复应用、未知函数体拒绝、现有 ACL 与其余函数不变。A 的准备记录仅为事务内 fixture，全部回滚，无已受理任务或 Worker 调用。
- 本地 Chrome/WebKit 请求全拦截，50 项通过，验证 A/B 入口、直接路由和前端调用、全局开关、状态/回执和最终确认文案。Node 相关注销、空间、回顾、通知及提醒回归 118 项通过，TypeScript 和 Production 模式构建通过。模拟测试不接触真实账号、OTP 或 Production。
- 既有真实本地完整删除脚本已同步明确名单的 fixture，未重跑实际 Worker/删除链路。真实 Production 单账号 E2E 待独立授权。

## 2026-11-06 — Production模式/受理开关／仅本地

python3 -B supabase/tests/account_deletion_production_local.py：17真实本地Auth/SMTP/PostgREST/Storage/Edge/Cron/Net/Vault断言PASS，含默认关闭、有效OTP许可直调RPC与名单拒绝、关闭后Storage/Auth失败恢复、后台独立completed/receipt及Shared保留。HTTPS固定项目仅测试临时产物映射到internal HTTP；不访问Production，不冒充托管gateway/TLS。python3 -B supabase/tests/account_deletion_local.py --trusted：828 SQL、28并发、2隔离/fresh ACL一致；Auth/Storage为SQL fixture。Node相关31/31、PLAYWRIGHT_MODULE_PATH=<existing cache>/playwright/index.mjs node --test tests/account-deletion.browser.mjs tests/login-email.browser.mjs tests/data-export.browser.mjs：44/44；deno check --cached-only supabase/functions/account-deletion/index.ts、npm run build、diff通过。真实测试仅新合成账号；未重复全部后端故障套件。细分范围/测试夹具修正见readiness最新节，Production配置/用户设备仍NOT VERIFIED。


## 2026-11-06 — P2历史/canonical隔离升级兼容

旧patch下python3 -B supabase/tests/account_deletion_local.py --historical-baseline实际报Account barrier RPC baseline drift，RED确认（Docker权限错误不算）。修复后同命令PASS；python3 -B supabase/tests/account_deletion_local.py --barrier PASS。每路794 pgTAP断言、28观察并发、2非READ-COMMITTED拒绝、两函数逐个未知注释版本拒绝并验证schema/ACL与15表数据指纹未变；真实历史函数定义升级提交、fresh parity/重复拒绝通过。两容器均缓存/无网络/tmpfs，仅合成数据、Auth stub/Storage policy fixture，不记Auth/Storage/Production E2E。Python语法、git diff --check通过。React/Edge runtime未变，不重复Build/Node或真实删除测试。E4仅静态检查，待用户结果，rls_auto_enable未记PASS。


## 2026-11-06 — Catalog Evidence Review／静态来源与补充查询

本地提取历史、canonical前缀与barrier两函数体，MD5共6个版本对照通过；历史与canonical diff仅空行/换行，barrier相对canonical只增加assert_active_account语句。P2 preflight对当前用户报告baseline仍必拒绝，未修改SQL/测试使其通过。新增E1–E3只SELECT catalog元数据，未在Production执行验证；文本风险标记/直接view依赖不等于完整调用图。git diff --check通过。仅文档/只读补充，无业务修改，不重跑Node/Build。完整Q4默认ACL、Data API及执行角色证据待反馈，不记PASS。


## 2026-11-06 — Catalog手动获取／仅静态检查

拆分SQL仅系统catalog与内置只读函数，不查询配置/业务表行；静态检查语句边界、FROM来源、16摘要及缺失对象NULL分支，git diff --check通过。未在Production执行、未取得用户Dashboard输出，语法/权限/耗时与五patch实际差异NOT VERIFIED。无业务修改，不重跑Node/Build；操作与停止条件见ACCOUNT_DELETION_CATALOG_MANUAL_GUIDE.md。


## 2026-11-06 — Local Frontend Checkpoint / Production Readiness只读检查

本轮在原已接受且未变的前端阶段仅复核必要检查：沿用下节完整命令的相关Node **42/42 PASS**；`npm run build`（tsc/Vite）**PASS**，既有chunk提示保持；`git diff --check` **PASS**。原44浏览器与真实合成本地Auth/SMTP/Storage/Edge/Cron证据核对一致，**本轮未重跑**，未执行任何真实或合成账号删除。授权本地前端Commit f259f0d已完成，无Push/Deploy。

GitHub远端main/最新成功Production记录、公开别名HTML/JS/CSS/SW只读核验有结果；不能当Vercel当前active Source或设置证明。Supabase CLI各元数据调用25秒、functions重试22秒、Management只读catalog28秒均超时；数据库/Edge/Cron/Vault/Storage实际权限与配置为**NOT VERIFIED**。未读用户行、Auth记录、对象文件或Secret值；不执行Production测试数据或迁移。

新增ACCOUNT_DELETION_PRODUCTION_CATALOG_READONLY.sql仅手工元数据补充，不是迁移；首块BEGIN READ ONLY、statement_timeout、catalog SELECT、ROLLBACK，可选块须先确认关系/权限。已做静态语句范围与16个阶段摘要对照检查，**未在Production执行验证**，不记SQL/平台PASS。正式上线顺序、pre/postflight、停止/恢复条件见ACCOUNT_DELETION_PRODUCTION_READINESS.md。当前PRODUCTION_READINESS_REVIEW/HOLD，真实设备与Production门禁仍待授权。

## 2026-11-06 — Account Deletion Frontend／仅本地待审查

后端阶段获用户/ChatGPT接受，经39文件范围、证据与密钥/临时产物核对后创建授权本地Commit `7bc144f feat: implement account deletion backend locally`。无Push/Deploy；前端和本轮窄合同未提交。当前FRONTEND_READY_FOR_REVIEW，版本仍v0.1.21，不记Production PASS/CLOSED。

- `python3 -B supabase/tests/account_deletion_frontend_local.py`：**真实合成前端闭环PASS**，含10项显式API权限/后置断言及浏览器步骤断言。真实本地Auth/SMTP/REST/Storage/Edge/Cron：账户→导出/跳过→全部Owner阻塞→原空间管理真实转让→错误OTP/真实自然过期/重发新邮件/重放拒绝→独立勾选确认；服务端受理后关页，真实Cron继续完成；重开在Auth已删除时查回执、清本机状态并返回登录。原参与者实际页面显示“已注销用户”和双方保留正文；Shared整行JSON保持，无关账号及新Owner标记RPC403；另一个普通退群参与者Profile确实不可见但标记为空。frontend canonical/upgrade schema+ACL独立fresh一致。原session撤销未受理许可后迟到confirm409，已受理取消返回false。本地Edge预检实际204/正确Origin。
- 真浏览器使用固定虚拟页面127.0.0.1:5175和临时loopback测试桥，真实请求在自有内部Docker栈执行，不以SQL身份stub替代。测试桥修正过count响应头、Auth SDK预检头与虚拟页跨端口传输，最终同源测试代理真实转发；未改系统安全设置。SMTP重发用邮件游标等待新邮件，过期等待真实30秒以上，不改Auth时间或弱化验证。
- `PLAYWRIGHT_MODULE_PATH=<existing cache>/playwright/index.mjs node --test tests/account-deletion.browser.mjs tests/login-email.browser.mjs tests/data-export.browser.mjs`：**44/44 PASS**，其中注销26项、原邮箱4项、原导出14项。明确模拟API：默认关闭；unknown/needs_attention/accepted不报成功；接受后无取消；未受理原子核实；主动最终同意/提前返回；存储阻止写入则不提交；Auth变动丢弃许可；跨账号旧回执不退出新账号；completed清理；实际App Root对已受理/无回执停用身份均不ensure Personal。320/390/430无横溢出。合成JWT结构修正后两引擎通过，不能将模拟记录冒称真实Auth。
- `python3 -B supabase/tests/account_deletion_frontend_local.py --contracts-only`：最终固定session取消Edge真实Auth/REST专项7项PASS，拒绝任意UUID参数、跨账号不影响原许可、迟到确认409、接受后cancelled=false。只测试窄合同，不调用Auth删除或启动Cron。
- `node --test tests/account-deletion-client.test.ts tests/account-deletion-acceptance.test.ts tests/account-deletion-execution.test.ts tests/account-access.test.ts tests/review-detail-data.test.ts tests/review-entry-data.test.ts tests/data-export-save.test.ts tests/data-export-presentation.test.ts tests/space-management.test.ts tests/space-lifecycle-ui.test.ts`：**42/42 PASS**。包含DEV/loopback/显式开关、只读回执摘要绑定、TTL与匹配账号偏好清理、未知状态不成功及既有服务端/Review/导出/空间规则。
- `npm run build`（含tsc）、专用Edge `deno check --cached-only --no-lock --config supabase/functions/account-deletion/deno.json supabase/functions/account-deletion/index.ts`、Python AST/Node语法/git diff --check/新文件空白与canonical追加块核对PASS。原大chunk提示保留。截图 `/tmp/calendar-deletion-confirm.png`、`/tmp/calendar-deletion-processing.png` 已实际查看，沿用UI v2、中文、独立确认及处理状态清晰。

配置：DEV启动时显式VITE_ACCOUNT_DELETION_ENABLED=true并指向隔离loopback后端才显示；生产Build关闭，即使误入口服务端仍默认拒绝。普通DataExport/SpaceManagement页面仅有可选返回标签，默认行为/布局保持；没有新框架、业务状态库、Production资源或新生产依赖。OTP/许可只内存，本功能不额外持久化JWT；既有SDK登录保存机制不改。

未验：真实iPhone/Android standalone、真实用户OTP/Push/设备退出、Production catalog/配置/部署、浏览器清除/丢失回执后跨设备找回（不新增找回接口）。Storage平台边界沿用已接受合同，不承诺隐藏字节立刻物理清零。仅本轮隔离新建合成账号hard delete；无真实账号/两个闲置账号、Production或Git发布操作。旧后端53真实服务/822 SQL/28并发是原阶段证据，本轮不重跑全项目稳定性，不混计。

## 2026-11-06 — Final Execution & Offline Recovery／仅本地 READY FOR REVIEW

状态FINAL_EXECUTION_READY_FOR_REVIEW；不是Production PASS或功能CLOSED。用户已接受前阶段，本轮使用33文件未提交基线、保留原审计/barrier/trusted patch；原清理算法未改。当前执行合同及权限边界见[覆盖报告§9](./ACCOUNT_DELETION_BARRIER_COVERAGE.md#9-final-execution--offline-recovery--2026-11-06)。

### Real services and native offline recovery

`python3 -B supabase/tests/account_deletion_execution_local.py`最终**升级50＋fresh3＝53项真实服务断言PASS**；两个路径都在真实schema运行新增execution catalog/ACL SQL检查。沿用缓存PG17.6/Auth2.193.0/PostgREST14.5/Storage1.65.1/Edge1.74.1及原SMTP Mailpit。Auth账号仅本轮新建合成身份，受理经过真实邮件OTP，不用SQL伪造可信许可；只对这些账号真实Auth Admin hard delete（false）并查Auth API/DB确认不存在，未删真实/Production账号。

| 范围 | 实测证据与边界 |
|---|---|
| 正常闭环与共享 | 有完整Personal与两个Shared成员关系，另有独立fresh空Personal。日程系列/例外、Tasks/Lists/Section/Item/Date/Review/账本按既有算法；保留记录整行JSON、历史UUID、关联和他人共享账本一致。原参与者可读双方Review，新Owner旧轮无权限 |
| 分页与底层观察 | 真实API上传101个目标头像及另一用户头像，第一页100删除后剩1，再清完；目标metadata/源对象读取/本地文件均核对，另一用户字节不变。元数据以外未知平台内部字节不承诺立即物理消失 |
| Storage失败/确认丢失 | 自有HTTP网关分别在真实DELETE前返回503、或等真实DELETE提交后丢弃响应返回503。job保持storage、Auth仍在、有持久退避；后续独立wake重枚举/幂等完成。先经合法Personal子操作删除Profile也能按UUID定位文件。此轮确认丢失发生在网关边界，不冒称模拟了全部网络故障 |
| 业务失败 | 事务末尾额外测试trigger抛57014取消，15表指纹全部回滚、阶段不前推；移除故障trigger后重试成功。没有关闭既有RLS/trigger/FK |
| Auth失败/丢确认 | 网关在DELETE前503，Auth保留；真实hard delete已提交但网关丢响应，Auth不存在而job仍auth；后续get确认及DB postflight前进，不把HTTP状态当完成 |
| 崩溃与独立恢复 | 真实Auth删除后、响应前暂停网关并SIGKILL Edge，租约和auth阶段保留；重启后不缩短/回填租约时间。等待真实90秒到期，两个真实每秒pg_cron→pg_net调度竞争唤醒并接续至completed；有cron成功运行与net HTTP200记录，无PWA/用户JWT参与 |
| 租约/权限 | 两个并发claim只有一份有效租约；释放后的旧token/generation拒绝。普通用户、匿名、service JWT不能作为work凭据，内部唤醒不能执行用户动作/指定UUID；client不能claim/advance/发completed；service不能绕租约调用原清理函数 |
| 异常停止 | 额外未知bucket的目标owner对象触发needs_attention，未扩删、Auth保留、普通wake idle；owner用Storage API修复后调用未暴露的private resume，同job从Storage重新核验并完成 |
| 完成与回执 | 有租约也不能跨阶段直接完成；Auth/Storage/业务postflight全部后才completed。回执在最终接受前交付，hard delete后匿名请求仅得status，随机猜测/过期404；不返回UUID/邮箱/空间/原因。回执过期用DB时间fixture，不是等待7天 |
| 正常用户 | 其他账号头像字节、Shared正文/Review权限完整，之后仍可正常写Task；提醒相关Node回归通过，不冒称本轮重跑真实通知供应商 |

真实本地调度配置：`supabase/tests/account_deletion_local_cron.sql`无凭据值/线上URL，测试通过stdin把随机合成能力写入native Vault；cron.command只有固定函数调用。以隔离平台owner收紧net.http_request_queue对PUBLIC/anon/authenticated的SELECT后才创建secret，并核对Vault/队列不可读。调度完成后取消并销毁全部自有容器/网络/tmpfs，既有业务库未启动/写入。schema/forward patch不自动安装Cron；无正式Edge/Cron部署。

TDD `--red`在旧trusted基线实际返回claim RPC404；开始一次错误覆盖preload造成Auth不可用已撤回，仅读/用缓存原配置，不以环境错误当RED。验证发现普通postgres对受限函数owner及pg_net平台表的REVOKE只发警告而不生效；测试拒绝，分别以实际函数owner/隔离平台表owner安装，最终有效ACL断言通过。一次自动审批因用量限制未完成，命令未执行；用户要求继续后走正常审批重跑通过，未绕过安全检查。

### Targeted regression, not SQL Auth E2E

- `python3 -B supabase/tests/account_deletion_local.py --trusted`：**822 SQL、28双会话、2非READ-COMMITTED检查PASS**。harness截取execution块之前的trusted检查点，原业务/Owner/Review/审计保护回归；Auth/Storage是SQL fixture，不能计为真实Auth/Cron。本轮执行patch本身由上面的真实catalog/fresh-upgrade验证。
- `node --test tests/account-deletion-execution.test.ts tests/account-deletion-acceptance.test.ts tests/account-access.test.ts tests/send-reminders-entrypoint.test.ts tests/send-reminders.test.ts tests/send-test-push.test.ts tests/send-test-push-source.test.ts tests/task-reminder-delivery.test.ts tests/important-date-claim.test.ts tests/recurring-reminders.test.ts tests/supabase-schema-tasks.test.ts tests/review-entry-data.test.ts tests/review-detail-data.test.ts tests/space-management.test.ts tests/space-lifecycle-ui.test.ts`：**121/121 PASS**，其中新增2项为Node唤醒能力/阻止异常Auth调用的模拟单元，不混计53项真实服务。
- `deno check --cached-only --no-lock --config supabase/functions/account-deletion/deno.json supabase/functions/account-deletion/index.ts`、`npm run build`含tsc PASS；既有chunk提示保留。Python AST、Node语法、patch/canonical exact块、基线指纹、git diff --check/新文件空白检查PASS。

上一节trusted真实HTTP命令对应前阶段的未部署检查点（其service直调清理合同已被本轮租约包装替代）；当前全服务入口使用execution_local.py，不把旧命令结果当最新执行验收。原Storage故障29项/其他跨服务112项不重复跑，证据保持其原版本范围。7天回执自然到期、生产SMTP/PWA、托管Storage所有路由/内部orphan恢复、Production队列/角色/网关/调度故障运维和容量仍NOT VERIFIED；保持独立Production门禁。

无新依赖安装、项目.env/真实secret读取或输出，无UI/Production/真实账号数据变更、Commit/Push/Deploy。Markdown作者归属Ping Weng，未创建含第三方/工具错误作者的二进制交付文件。

## 2026-11-06 — Trusted Acceptance & Personal Cleanup／LOCAL READY FOR REVIEW

范围仅用户授权的隔离本地受理与数据库业务清理，状态TRUSTED_ACCEPTANCE_AND_PERSONAL_CLEANUP_READY_FOR_REVIEW；不是完整注销或Production许可。实施/权限/锁说明集中在[覆盖报告§8](./ACCOUNT_DELETION_BARRIER_COVERAGE.md#8-trusted-acceptance--personal-cleanup--2026-11-06)。原25个未提交路径先做SHA256清单；审计/barrier补丁及专项SQL保持，不重复实现四FK迁移。

### Real Auth / SMTP / PostgREST / Edge

`python3 -B supabase/tests/account_deletion_trusted_local.py`：升级54项＋独立fresh 7项＝**61项真实HTTP及数据库后置断言PASS**。复用缓存PG/Auth/PostgREST/Storage/Edge，增加既有缓存Mailpit v1.22.3，在自有内部网络接收真实Auth发出的8位Email OTP。初始合成账号由真实Auth Admin create确认/密码Session；注销重验完整经过Auth→SMTP邮件→verifyOtp，没有SQL模拟OTP或Auth成功。实际OTP过期按隔离Auth配置30秒等待，不回填Auth时间；仓库/Production登录配置和模板不改。

覆盖：正确/错误/过期/成功重放OTP、不同调用者UUID、原会话绑定、临时OTP Session local登出不影响原Session、双设备意图冲突/许可拒绝、同会话同时确认与双账号并发、全部Shared Owner未处理拒绝/处理后可接受、直接RPC不能发许可/清理、service直接Personal DELETE拒绝、旧JWT bootstrap屏障原子生效。服务端OTP返回不同UUID的异常仅Node模拟验证，真实Auth不能合理制造该错配，不冒充Auth E2E；许可五分钟过期用DB时钟fixture单独验证，不是实际等待五分钟。

业务夹具覆盖空Personal和含日程/重复根/拆分/例外、Tasks、Lists/Section/Item、Important Dates、Review双方、Push与账本的Personal。共享记录逐行JSON比较ID/正文/创建者/participant/关键关联；只允许既有生命周期的邀请码、本人Task指派及对应更新时间/提醒marker变化。本人接收账本、被删personal事件/逻辑根和私人Task/Date来源账本清除，即使接收者是另一人；另一人的保留Shared账本完整。

在Profile删除（事务末尾）注入额外测试trigger错误，**15表指纹及generation全回滚**；移除该故障trigger后重试成功，未禁用任何既有保护。丢响应/旧generation重放无额外删除。已退出的历史创建者Profile删除不影响Shared Task/Review整行；剩余原参与者可读双方正文，新Owner无旧轮权限。清理等Space锁时确认重放返回/新指派被拒，无死锁。fresh/upgrade真实public/private schema+ACL一致，authenticator不能SET清理角色。清理后Auth保留、status=processing/phase=storage、business_cleaned_at非空、completed_at为空。

TDD先执行`python3 -B supabase/tests/account_deletion_trusted_local.py --red`：真实SMTP OTP同UUID成功，但旧基线缺少prepare RPC（404）明确RED；不是环境故障。之后`--smoke`真实受理+空Personal清理PASS，最终以上完整命令PASS。初次SQL权限/保护回归失败用于收窄角色/helper身份和延迟trigger上下文，修正后全套通过，未关闭保护。

### SQL, Node and build

- `python3 -B supabase/tests/account_deletion_local.py --trusted`：fresh/upgrade各59屏障＋14新增权限＋44审计＋58生命周期＋135Lists＋62Event collaboration＋39Review conflict，共**822 SQL断言PASS**；原28个双会话顺序场景及2个非READ-COMMITTED失败关闭检查PASS。canonical/patch exact块、public/private/Storage SQL夹具schema+ACL一致，新patch重放/基线漂移失败关闭。**此套Auth/Storage为SQL stub，不计真实SMTP/API证据**。
- `node --test tests/account-deletion-acceptance.test.ts tests/account-access.test.ts tests/send-reminders-entrypoint.test.ts tests/send-reminders.test.ts tests/send-test-push.test.ts tests/send-test-push-source.test.ts tests/task-reminder-delivery.test.ts tests/important-date-claim.test.ts tests/recurring-reminders.test.ts tests/supabase-schema-tasks.test.ts tests/review-entry-data.test.ts tests/review-detail-data.test.ts tests/space-management.test.ts tests/space-lifecycle-ui.test.ts`：**119/119 PASS**，其中6项新增输入/session/随机许可/异常同UUID/临时会话与local-only guard断言为Node单元/拦截请求验证。
- `deno check --cached-only --no-lock --config supabase/functions/account-deletion/deno.json supabase/functions/account-deletion/index.ts` PASS；`npm run build`（含tsc）PASS，原大chunk提示保留。Python AST、MJS/Node语法、git diff --check及新增文件空白检查PASS。未重跑全项目稳定性/既有Storage故障专项，旧结论按原范围沿用。

所有容器pull=never、自有内部网络/tmpfs，无host端口/既有业务挂载；Mailpit/Edge/DB资源finally清理。没有安装依赖、读取项目.env/真实凭据或打印OTP/JWT/邮件/许可，合成key不输出。无Auth删除、真实数据/Production/Git操作。未启动正式UI或用户浏览器会话。

尚未验证/实施：Production catalog/角色安装/默认ACL/SMTP与AuthSession配置、真实设备/PWA、完整Storage/Auth执行与离线恢复/回执/最终postflight；后续独立授权。不得以数据库清理成功标completed或部署真实受理入口。

## 2026-11-06 — Storage Drain & Recovery Gate／LOCAL DESIGN PASS，待审查

`python3 -B supabase/tests/account_deletion_storage_recovery.py`：29项专项断言PASS，复用真实缓存PG/Auth/REST/Storage，不运行旧全套。标准及signed上传全部字节落盘后受理/拒绝metadata、DELETE超时重试、删除请求中SIGKILL/卷持久化后重试、API成功但执行端丢确认后幂等重试，均查真实文件及metadata；另一个用户文件字节不变。执行端确认丢失在测试client边界注入，不修改Storage核心。

硬上传崩溃后真实无metadata blob重启仍在、API list为空且DELETE无法发现；旧JWT不能访问/重新发布，现有job记录needs_attention且拒绝completed。**此项PASS是安全异常结果，不是自动恢复成功**；残留只在测试卷销毁时清掉。精确物理unlink后/DB commit前崩溃、托管S3/队列/运维修复、TUS/S3 HTTP及通用硬时限NOT VERIFIED；不改核心来制造微窗口。

`node --test tests/avatar.test.ts tests/avatar-ui.test.ts`17/17 PASS；Python AST、git diff --check及新文件空白检查PASS。首次重启探针遇短暂ECONNREFUSED后修正探针重试，未改业务保护。旧112跨服务/794 SQL等未重跑，证据不混计；业务/前端未改，不重复Build。

隔离：全部pull=never、自有内部网络、无host端口或既有业务挂载；Storage使用匿名自有卷保持跨SIGKILL数据，最终核验自有容器/网络/卷清理。合成真实Auth Session，未删Auth用户，无Production/秘密读取打印/依赖安装或Git发布。原24路径实施文件保持。

建议CROSS_SERVICE_GATE_PASS_FOR_LOCAL_DESIGN，仅应用对象清理+迟到发布屏障+已知异常不完成+平台内部生命周期边界；官方来源与最小恢复合同见[覆盖报告§7](./ACCOUNT_DELETION_BARRIER_COVERAGE.md#7-storage-drain--recovery-gate--2026-11-06)。不是完整注销实现或Production许可；等待用户与ChatGPT审查。

## 2026-11-06 — Account Deletion Cross-Service Integration Gate／PARTIAL

新增可复现隔离真实服务harness及两个小型测试辅助；原21个未提交路径在文档增补前21/21 SHA256不变，业务SQL/Edge未改。完整证据、镜像/缓存SDK版本、权限审查、Storage反例与候选排空合同见[覆盖报告§6](./ACCOUNT_DELETION_BARRIER_COVERAGE.md#6-cross-service-integration-gate--2026-11-06)。正式v0.1.21不变；无Slice 3、Personal清理/Auth删除、Production或Commit/Push/Deploy。

- `python3 -B supabase/tests/account_deletion_cross_service.py`最终112项真实HTTP/后置条件PASS：真实Auth Session/JWT及refresh、PostgREST CRUD/RPC/RLS、Shared/Review保留、目标指派/转让、两个真实Edge入口和Storage字节/签名/在途；PostgREST与接受双向等待实测无死锁。外部Push provider是唯一通知替身；Auth合成邮箱自动确认，不是OTP/真机验收。所有账号均由本轮真实本地Auth新建，未调用任何Auth删除。
- 旧下载URL受理后仍可读；未过期上传签名不带用户JWT也被namespace guard拒绝。实际在途blob可在API list为空时存在，DELETE成功也未排空；迟到metadata被拒绝且本地平台正常失败清理移除了文件。崩溃/cleanup失败恢复、硬超时/排空上界NOT VERIFIED，不能据空列表或一次正常清理标completed，因此整体PARTIAL。
- 两个Edge用缓存Runtime1.74.1与缓存SDK2.57.0运行，真实Auth/REST、合成provider；正常通知成功，accepted测试发送401/no-dispatch，service prefilter和pre-send复核有效。未部署、未测试真实FCM/APNs。
- 相关Node113/113、`npm run build`（含tsc）PASS；原chunk提示保留。Python AST/MJS语法/diff PASS。旧794 SQL/28双会话仅沿用历史SQL模拟证据，本轮未重跑，不混计真实API。
- 初次CLI启动误触发不同版本镜像下载，发现后中断；未启动该临时项目数据库，新增缓存保留，无全局清理/安全设置修改。最终测试仅启动前缓存镜像、强制pull=never、自有内部网络/无端口/tmpfs，finally清理自有资源，现有业务容器未启动/改写。未读取项目.env/真实凭据，测试密钥不输出。

生产catalog/Auth依赖/实际Storage后端与超时/签名配置、部署入口和真实OTP/PWA仍未核验；当前private受理不向应用角色开放。等待用户与ChatGPT审查，不进入Slice 3。

## 2026-11-05 — Account Deletion Slice 2：SQL LOCAL PASS／跨服务PARTIAL

覆盖清单与未封闭路径见[ACCOUNT_DELETION_BARRIER_COVERAGE](./ACCOUNT_DELETION_BARRIER_COVERAGE.md)。不记SLICE_2_READY_FOR_REVIEW，不改变历史真实多账号/PWA验收的NOT VERIFIED。

- TDD：`python3 -B supabase/tests/account_deletion_local.py --barrier --red`在旧基线明确4项缺失状态/屏障合同RED；第二增量实测仅加RLS时ensure/Shared创建/Review上一份计划/业务definer仍可运行，再补实际入口。未以环境错误冒称RED，未禁RLS/触发器/FK。
- 最终`python3 -B supabase/tests/account_deletion_local.py --barrier`：fresh/upgrade各59项状态/权限/Storage SQL夹具断言，另各44审计+58生命周期+135Lists+62Event collaboration+39Review conflict，共794 SQL断言PASS。保持Shared内容/历史UUID、原参与者权限及普通Personal保护；伪造created_by/修改历史UUID、新权限指向accepted账号拒绝。
- 每路径14个真实PostgreSQL双会话场景，共28个：新建/ensure、加入/退出/移除、转让、指派、创建新Owner、同request两个接受者与竞争request。需要等待时确认pg_blocking_pids及advisory wait，移除场景确认受理不等Space锁；无deadlock，核对Shared Task/Event ID和正文。另2个非READ COMMITTED读/写失败关闭检查PASS。不模拟锁成功，也不把这些当真实两个设备OTP测试。
- 安装状态/屏障前后15张业务表测试行指纹不变；public/private/Storage夹具schema+ACL fresh/upgrade一致；九函数旧source指纹/15表RLS门禁，private命名空间/Storage策略漂移与重放失败关闭。本轮原Slice 1审计patch/SQL/Tasks测试指纹保持，canonical旧前缀保持。
- `node --test tests/account-access.test.ts tests/send-reminders-entrypoint.test.ts tests/send-reminders.test.ts tests/send-test-push.test.ts tests/send-test-push-source.test.ts tests/task-reminder-delivery.test.ts tests/important-date-claim.test.ts tests/recurring-reminders.test.ts tests/supabase-schema-tasks.test.ts tests/review-entry-data.test.ts tests/review-detail-data.test.ts tests/space-management.test.ts tests/space-lifecycle-ui.test.ts`：113/113 PASS。包含失败关闭/二次复核/service批量响应验证，拦截HTTP入口确认accepted候选不claim/不发送，不触达供应商。
- `deno check --cached-only --no-lock --config supabase/functions/send-test-push/deno.json supabase/functions/send-test-push/index.ts`及send-reminders对应config/index均PASS，无网络安装；`npm run build`含tsc PASS，原chunk warning保持；Python AST/Node语法、git diff --check、新文件空白/链接核对PASS。Build后只改SQL测试/门禁及文档，不重复无关前端全量检查。

身份分层：Auth仅SQL stub，request.jwt.claim.sub/SET ROLE为合成模拟，private受理由测试库owner调用；不是邮箱重验/JWT验签或客户可用授权。Storage为明确的最小SQL表夹具，不是真storage-api；尚需真实Auth/PostgREST/Storage角色、默认隔离、签名/签名上传、在途blob/对象锁集成验证。旧头像signed URL不会因状态即时失效。没有提供应用角色prepare/accept/advance入口，completed转入被拒绝，未实现Personal删除/完成器/恢复worker/UI；无Production、真实账号、正式Edge/Cron或Git发布操作。隔离容器无网络/端口/bind mount、仅缓存镜像，finally清理；现有业务库未启动或写入。

## 2026-11-05 — Account Deletion Slice 1审计子集／LOCAL PASS，完整Slice PARTIAL

本轮实现仅审计快照合同，不是完整注销流程。TDD：先在固定4b1032e baseline运行`python3 -B supabase/tests/account_deletion_local.py --red`，明确两项语义失败（creator FK、Profile级联误删Shared Task），再修改canonical/单份forward patch。首次测试环境SQL_ASCII无法加载既有Unicode SQL，改为UTF-8；迁移对比排除pg_dump自身对象标题/随机nonce，未禁用RLS/触发器/FK保护。没有把环境错误当语义RED。

- 最终`python3 -B supabase/tests/account_deletion_local.py`：fresh/upgrade各44项专项、58项v0.1.13、135项Lists、62项Event collaboration、39项Review conflict，共676 SQL断言全部PASS。原始4FK补丁未知额外依赖/重放拒绝；15张业务表升级前后测试行指纹不变；DDL归一化比对仅四个审计FK被移除，全部函数/触发器/RLS/ACL与其余约束不变；fresh/upgrade public schema+ACL一致。普通权限用authenticated/anon/service_role，管理员仅合成fixture布置、检查及SQL层外键删除验证，不是可调用注销路径。
- Shared保留验证比较完整JSON行（ID/正文/时间/创建者/关联/revision/sort），而非只比数量：退群B创建、A仍使用的Task，历史Space/日程（含B创建但归A的personal事件）、Review双方、Lists/Sections/Items与Important Dates均正确；本人被指派Task仅解除指派，原Owner日程系列/拆分/例外按leave规则删除。合成已退群B的Auth SQL stub可删；A可继续编辑Task/本人Review并派生旧创建者系列；新成员/新Owner不能读写未参与旧轮。live Event owner FK仍阻止错误Auth删除并回滚成员级联。
- 空/非空Personal的普通DELETE、普通空间RPC、service_role及原始Auth/Profile级联删除仍被拒绝；非空个人Event/Task/Review保留，内部helper客户端执行被拒绝。**Personal专用删除未实现/正向NOT VERIFIED**，不能把拒绝测试当成功删除验收。
- Node命令：`node --test tests/supabase-schema-tasks.test.ts tests/space-lifecycle-ui.test.ts tests/space-management.test.ts tests/review-detail-data.test.ts tests/review-history-data.test.ts tests/review-entry-data.test.ts tests/space-export.test.ts tests/review-export.test.ts`，48/48 PASS。旧Tasks历史patch测试保持原约束，新canonical测试核对快照并保留归属/指派/权限规则。
- `npm run build`（含tsc -b）PASS，既有大chunk提示保持；Python AST与`node --check tests/supabase-schema-tasks.test.ts`通过，git diff --check及新增文件空白检查通过。不跑重复全项目稳定性审查/真实账号浏览器验收。

隔离边界：缓存PostgreSQL17.6.1.127，随机自有容器、network none、无host端口/bind mount、tmpfs库；不读取/写入现有本地业务库，每次finally只清理本次自有容器。Auth为SQL stub，无Storage schema（canonical按既有约定跳过头像桶配置）；因此真实Auth Admin、Session/JWT、Storage/签名URL、自动恢复、并发屏障及Production catalog安全均NOT VERIFIED。原历史Review真实多账号反向验收也仍NOT VERIFIED，本次SQL RLS不能替代真实设备/认证验收。六份既有文档保留并增补，未Commit/Push/Deploy。

## 2026-11-05 — Account Deletion设计冻结／验证尚未实施

设计状态DESIGN_READY_FOR_REVIEW，产品规则已冻结，技术方案待评审/验证；不存在注销功能测试PASS或Production安全PASS。完整专项矩阵、Slice验收和独立Production门禁见[ACCOUNT_DELETION_SPEC §§8–9](./ACCOUNT_DELETION_SPEC.md#8-implementation-slices)。

未来仅用隔离本地库及合成账号验证：fresh/upgrade parity、Personal保护与专用清理、共享Tasks/Review/历史UUID保留、普通成员与各类Owner、多空间与重复链、ledger清理/去重、同UUID OTP、旧JWT和全写入口、双会话锁、Storage真实API在途/失败、Auth失败/丢响应、租约重领及客户端离线后Cron自动完成。简化Auth表SQL测试不能替代完整本地Auth/Storage/Session集成；不能禁RLS/Trigger或拿两个闲置及其他现有真实账号试删。

本轮仅docs的git diff --check、相对文件链接和变更范围静态核对；不跑Build/业务测试/数据库harness，不新增测试账号/数据/部署资源。真实catalog/Auth/Storage/调度凭据仍NOT VERIFIED；实际OTP、登录态和iPhone/Android/PWA验收由用户在受支持的隔离/合成环境完成。既有历史Review真实多账号反向验证NOT VERIFIED不因设计文件而变PASS；数据导出CLOSED / ACCEPTED保持。无Commit/Push/Deploy。

## 2026-11-05 — 数据导出最终真实验收（用户报告）

2026-11-05 — 用户确认Production Source `feb729c8608b30f6d714e8a7d037fed39ff83a16`的真实iPhone standalone PWA验收：个人Space与共享Space均成功生成ZIP、保存至文件App并解压，均有12类CSV；中文文件名/表头已检查，电脑Numbers阅读正常；最终短说明、布局与交互获认可。按这些已验收范围记录 **CLOSED / ACCEPTED**，不是所有安全边界已验证。

明确保留NOT VERIFIED：历史回顾原参与者RLS的真实多账号反向验证（新成员/新Owner不能读未参加旧轮、离开失权/重加仅恢复原范围等）未执行，不记PASS；不从共享ZIP成功推断该反向权限通过。超限/极端容量、同数量并发变化、真实撤权通知等未明确执行的边界继续保留原自动化/未验证分层，不扩大用户验收。8MiB CSV/16MiB组装、非事务快照、不支持直接导入恢复的合同不变。
下一优先项：用户自主注销账号的设计与安全调查，尚未开始；本轮不实施、不删除账号或记录。正式v0.1.21及format_version=2不变，下方旧等待验收/发布记录为历史。


## 2026-11-04 — 中文导出UX发布授权

用户授权当前17文件限定Review、Commit/正常Push与现有Vercel自动Production，未授权后端/真实数据操作。Fetch确认40e57c5无分叉，17/17前轮指纹一致；中文12CSV/102字段及manifest格式2完整，保存/取消/技术失败/按需备用和更新重读逻辑无阻塞。必要Node15/15、Chrome/WebKit14/14、独立ZIP回读、TypeScript/Build/语法/diff复验通过，既有大chunk提示保持。版本v0.1.21不变，无依赖/读取器/Schema变更。

实际Push/部署Source/公开21资源、未登录页面及Post-Push Freshness见/private/tmp/calendar-export-ux-release/RELEASE_RECEIPT.md，不预写成功。新UX/中文ZIP/Numbers或Excel由用户正式iPhone验收，不记CLOSED/ACCEPTED。旧个人格式1真机成功仅保持原范围，不启动账号注销。下方本地未授权记录为历史。


## 2026-11-04 — 数据导出最后两项操作调整／LOCAL VERIFIED

延续40e57c5上的16 modified＋1 untracked，17/17前轮指纹匹配；本轮仅修改DataExportPage和personal-export浏览器测试及必要治理。CSV格式2的12文件/102字段、序列化/保存工具、读取器/Schema/依赖全部与前轮指纹一致，无覆盖中文化成果。

“重新生成”改为“更新导出文件”，仍清除旧结果并重新读取最新授权业务记录。去掉常驻折叠菜单；主操作统一“保存或分享文件”，仅检测不支持/必要条件不足或系统分享技术失败时显示“直接下载 ZIP”。主动取消不新增失败标记，失败保留File，成功分享清除失败标记，失效清理同步清除。无分享能力时主操作/备用操作均可下载；保存前仍复核权限，不重读业务表。

- Node仅格式/映射/归档/保存四文件：15/15 PASS，包含独立Python26文件12类CSV/102列原值回读及安全编码。没有重复全项目测试。
- Chrome/WebKit定向14/14 PASS，模式`fallback appears|saving reuses|personal default|share cancellation|query failure/cancel|back/navigation|save recheck`。新DOM测试先红后绿；正常无备用/无summary、取消不显示、技术失败出现/主重试、成功后隐藏、不支持时备用及主操作都能下载。使用同一个File多次分享，业务表调用次数不变（允许成员/Space授权复核）；修改Mock日程后点击更新，业务读取次数增加、旧URL释放，下载ZIP独立Python验证最新多行危险文本标题、中文文件/表头和26文件行数。原选择/账号/退出/导航/右滑/失效继续通过。
- 375/390px正常及技术失败实际截图已查看：/private/tmp/calendar-export-ux-finish/browser/{WebKit,Chrome}-ready-{375,390}.png、*-technical-failure-390.png，无横向溢出，沿用既有页面视觉。系统分享只模拟API结果，Blob下载实际发生；不是iPhone Production PASS。
- TypeScript（tsc -b由Build执行）、Build、Node语法及diff-check PASS。既有大chunk提示保留，未增加依赖或发布。证据/private/tmp/calendar-export-ux-finish/{red,green,node,browser,build}.log；仅合成数据，本地5175/同源Blob，未读取真实用户数据、秘密或修改Production。

本轮未Commit/Push/Deploy，正式v0.1.21及format_version=2不变；前轮完整格式/读取器等证据保持，当前只收口已获认可UI的两项交互。


## 2026-11-04 — 数据导出中文格式／保存易用性 LOCAL VERIFIED

基线main/HEAD/origin/main为40e57c5d68335ac70d0e36dab66b6ff76b80b04d，起始clean；既有Production部署Source一致，详细回执见/private/tmp/calendar-export-release/。用户本轮报告真实iPhone standalone PWA个人Space导出、保存文件App及解压README/manifest/Space目录/12类CSV成功。该证据只覆盖已发布格式1的个人链路与文件存在，不补造真实字段/共享RLS/容量等全面验收。格式2与新UI仅本地，未Commit/Push/Deploy。

- 格式2：12个中文文件名、102列name↔label完整一一映射，无重列；业务字段优先，原始白名单/类型/可空性/值不变。manifest.fields按实际CSV顺序含name/label/type/nullable，file_names含全部类别对应文件名，files含table/path/rows；不多生成重复CSV。完整映射见DATA_EXPORT_FORMAT当前节。
- Node：`node --test tests/data-export-format.test.ts tests/data-export-presentation.test.ts tests/data-export-archive.test.ts tests/data-export-save.test.ts tests/personal-export.test.ts tests/space-export.test.ts tests/review-export.test.ts tests/aggregate-calendar.test.ts tests/profile-card-ui.test.ts tests/me-spaces-ui-v2.test.ts tests/navigation-persistence.test.ts`，68/68 PASS。映射测试先红再绿。独立Python zipfile/csv回读26文件，逐格按原字段/类型对应源值，CRC/BOM/CRLF/中文/Emoji/引号换行/危险公式/NULL与空串/原始JSON/精确int64/关系及容量边界仍通过。旧部分profile也跟随格式2，但保持not_included的诚实范围。
- 浏览器完整相关套件（personal-export/data-export/login-email）41/41 PASS；新增保存入口2项先红再绿，终稿直接personal-export23/23，README终稿格式/归档8/8，原账户8/8及最终布局2/2复验PASS。WebKit/Chrome真实DOM与Blob下载、独立Python回读；系统分享仅Mock API，不作为原生系统面板/真机证据。默认个人、多选/全选/零选、权限/账号/导航/旧文件失效、容量超限整体失败、无分享支持直下、折叠备用路径、取消/失败/重试、邮箱/退出/返回/右滑覆盖。
- 375/390/1024px截图真实CSS无溢出：/private/tmp/calendar-export-ux/browser/{WebKit,Chrome}-ready-{375,390,1024}.png。已查看WebKit390、Chrome375及1024，显示准备好/数量/大小和单一主保存按钮；重新生成为次级，其他方式折叠，不显示长技术文件名或无法确认的保存状态。确认权限后保留第二次主动点击及10秒证书有效期，维持iOS用户手势。
- TypeScript（tsc -b）、Build、Node语法、diff-check PASS。无新增依赖；fflate仍惰性11.06kB/gzip5.49，导出叶页27.14kB/gzip12.21，main855.40kB/gzip250.00，原大chunk提示保持。读取器、Supabase配置、Schema/RLS/Auth/Edge/Cron、全站样式及相邻页面源码未改。

证据：/private/tmp/calendar-export-ux/{format-red,format-green,ui-red,ui-green,node,browser,browser-final,account-browser,layout-final,build-final}.log；合成ZIP/截图/browser，未入仓库。Vite测试envFile=false/write=false，HTTP仅本地5175和同源Blob；无真实业务数据、Token/邮箱或密钥读取/输出。

兼容性：文件协议1→2是有意变化，英文文件/表头/旧列顺序的外部解析器需检查format_version并按manifest适配；已下载旧ZIP不改，未提供导入或迁移。安全编码边界与8MiB CSV/16MiB组装限制保持，中文版表头按实际UTF-8字节计费；不改变枚举、bool或关联ID。新UI/格式2仍待后续授权发布后真实iPhone与Excel/Numbers验收，不将本轮Mock/桌面记为Production PASS。


## 2026-11-04 — 数据导出正式发布前验证与授权

应用源码5a46412234df34c01a69ac68e9067c25e07bc5a5及21份构建资源指纹固定；四Slices32路径范围检查通过。重新运行原Node命令66/66，完整三文件浏览器39/39，TypeScript/Build/Node语法/diff通过；官方registry生产依赖audit0，未安装/更新依赖，原大chunk提示保持。所有导出与保存测试仍是隔离合成Mock，没有真实业务数据。

用户已授权正常Push/现有Vercel Production，实际Source SHA/URL/资源和未登录验证见/private/tmp/calendar-export-release/RELEASE_RECEIPT.md，不以授权写成部署或人工PASS。发布后仅公开HTML/JS/CSS/manifest/SW/按需导出资源、全新无Session浏览器登录页/基础入口可自动验证；不调用OTP/真实用户会话/业务读取或写入。真实iPhone保存、文件App落盘解压、CSV实值/关联/参与者RLS、取消重试/失效及容量由用户验收；前轮Production匿名合同不是认证通过。首版非事务/8MiB读取/16MiB组装/不能导入恢复等边界不变。


## 2026-11-04 — 数据导出 Slice 4收口／发布前最小检查

SLICE4_REVIEW=PASS；RELEASE_READINESS=READY_FOR_RELEASE_AUTHORIZATION，仅表示可申请后续Push/Deploy授权，不是Production CLOSED/PASS。复核17/17前轮指纹及实际diff；回顾仅可见父集合、12表覆盖、完整分页/失败关闭、账号/选择/权限失效、保存前重验及格式无新增阻塞。收口补充：UI失败提示明确8MiB/16MiB数字预算，ZIP README明确8MiB累计CSV/16MiB最终组装保护、超限不生成部分文件、分Space建议与单Space过大不支持；先红再绿验证。没有新依赖、Schema/RLS/RPC/Auth/Edge/Cron变更或真实数据接触。

本轮复验：Node66/66（包含Python独立26文件/12类CSV逐格回读）；定向Chrome/WebKit8/8（回顾失败/撤权、全部空间、容量失败分Space、保存取消/失败重试）。原Browser39/39＋原账户8/8及375/390/1024渲染证据沿用，相关UI/原账户文件指纹未改。TypeScript（tsc -b）、Build、Node语法、diff-check通过；新导出叶页23.00kB/gzip10.71kB，fflate仍按需11.06kB/gzip5.49kB，主包大小不变，原大chunk提示保留。

Production只读合同（实际HTTP，不是Mock）：从正式公开HTML/JS在内存提取公开anon配置，与当前本地Build目标URL/公开键逐项相等；不读取.env、私密凭据、登录用户Session或业务内容。28次REST探针全部为GET/HEAD，叠加NOT NULL主键/FK is.null和limit=0、Range0–499、Prefer count=exact；不会请求真实记录或其总数，不调用特权RPC/service_role。业务行读取0、写入0。

- spaces / space_members / events / event_occurrence_exceptions / tasks：真实字段白名单GET及第一字段HEAD共10次HTTP200，GET严格为空数组，精确Content-Range=*/0。events.recurrence_rule::text及例外override_data::text在真实API零行查询被接受，仅证明表达式/字段可执行，不证明非空/NULL值返回类型。
- 例外event_id=in.()：HTTP200、空数组及*/0，空父集合语法可用。
- space_modules / lists / list_sections / list_items / important_dates / review_rounds / review_entries：7个GET＋7个HEAD匿名401，GET代码42501（权限拒绝）；分组/条目/回顾条目的空父in另3次同样被拒。与仓库authenticated-only ACL相符；不能据此称Schema缺失、正常登录导出故障或认证API/RLS已PASS。受限表完整字段cast/返回值执行仍须真实登录态核验。
- 仅静态：仓库Schema/ACL/RLS、12类字段/nullability、can_read_review_round当前成员＋本人entry条件、复合PK、bigint/JSON显式::text与稳定order、SDK empty in生成及分页算法。没有在线数据库catalog查询或SQL验证。
- 仍待真实登录态：7张受限表SELECT/HEAD/空父集合，bigint超安全整数及NULL、JSON文本/NULL实际响应，非空精确数量/多页与服务端cap、参与者历史RLS（含Owner、离开/重加）、成员撤销/Realtime。零行探针不证明非空权限、类型、数量或分页。

公开页/探针使用现有网络代理成功，最初直连失败及公开键识别未匹配后修正只影响临时探针，没有改变应用/后台。日志和脱敏结果：/private/tmp/calendar-export-slice4-closeout/{production-probe.log,production-contract.json,node.log,browser.log,build.log}，合成ZIP/截图在其browser/；临时脚本不进仓库，公开客户端键未输出或写入回执。

正式发布后用户最小iPhone standalone PWA验收（本轮不执行、不请求Token）：正常登录先个人默认选择，生成→主动保存→“文件”中确认落盘/解压/12类CSV；再选共享/全选确认范围及既有历史参与权限；取消分享后重试、下载后备路径；改选/离开/退出后旧保存入口消失，重新进入能生成。已有较大Space可观察成功/明确容量失败，无部分ZIP、无页面崩溃；不为验收新增或删除真实数据。先复核目标与前后端兼容Gate，遇受限表/类型错误停止验收并报告，不放宽RLS。真实设备内存与文件落盘均保持NOT VERIFIED。


## 2026-11-04 — 用户导出 Slice 4／LOCAL VERIFIED／READY FOR REVIEW

Slice 3限定review无阻塞，15/15指纹匹配、核心24/24复验，无真实数据/凭据/临时ZIP入库；独立本地Commit `6f458ec208fe7ea3fd8559169cd37881c199ca77`。Slice 4未提交/Push/Deploy；正式v0.1.21与既有关闭结论保持。

- Node：在Slice 3的57项命令上加入`tests/review-export.test.ts`及压缩取消回归，66/66 PASS。新增参与者权限模型、0/500/501/1000/1001轮次与低7条cap、复合身份/父集合、revision/查询/后期撤权失败、隐藏历史合法为空、长正文容量和精确8MiB边界。读取器测试先红再绿，压缩Abort先红再绿。原个人日程等回归通过。
- 权限证据分层：只读核对schema.sql的can_read_review_round、两表SELECT策略及v0.1.14 SQL测试源；未运行SQL或改后端。内存Mock按当前成员＋本人原entry模拟RLS：A可读离开B条目，C加入/Owner不获旧轮，B离开失权/重加只恢复本人参与轮，关闭模块历史可读。Mock仅验证读取器查询范围与失败行为，不是Production RLS PASS。禁止全Space entries统计、上一份计划派生RPC、service_role或越权补读。
- ZIP：独立Python zipfile/csv核对双Space26文件、CRC、BOM/CRLF、12类所有行/列与读取器Mock逐格一致（含长中文/Emoji/引号/换行、NULL/空串、int64 revision、JSON/时区/父子关系）。授权为空保留表头；全12类exported，无阶段性not_included或隐藏轮次元数据。README格式作者Ping Weng，业务原作者ID保留，ZIP无注释/机器路径/临时标识。
- 浏览器：同既有`personal-export.browser.mjs data-export.browser.mjs login-email.browser.mjs`命令，39/39 PASS；原账户/通知定向8/8 PASS。独立布局复验2/2；取消保护终稿Node6/6及回顾WebKit/Chrome2/2复验通过（复用既有aborted属性）。WebKit/Chrome真实DOM，375/390/1024px截图/无横向溢出，375 Chrome及390 WebKit截图已查看（桌面也查看）。默认个人、多选/全选/零选、旧结果失效、回顾读取失败/在途撤权、长数据超限后分Space成功、取消/失败/保存重试、账号/退出/导航/右滑和URL释放覆盖。分享API仅Mock，真实Blob下载已独立解压；无真实认证会话。
- TypeScript（tsc -b由build执行）、Build、`node --check tests/personal-export.browser.mjs`及diff-check PASS。无新增依赖；fflate0.8.3仍按需11.06kB（gzip5.49），导出惰性叶页22.87kB（gzip10.58），main855.39kB（gzip249.99），原大chunk提示保持。没有全项目重审/无关重构。

容量专项：详细对象/计费与多年失败边界见DATA_EXPORT_FORMAT Slice 4，维持8MiB读取/16MiB组装，不声称手机容量已满足。3650条日程4,778,228 B＋520次双人回顾4,621,231 B合选超限，分Space均成功；每字段1000字单Space超限。多样中文600字×4字段×1040条目（难压缩样本）CSV7,755,359 B，ZIP约3.15 MB；终稿定向复验Chrome生成约307ms、主线程堆before27,804,309/after61,835,386/采样峰61,827,650 B，38采样点。WebKit约312ms、无JS堆计数器，绝不补造数据。桌面Mock耗时无网络等待，不代表线上性能或设备RAM。

独立Node难压缩样本elapsed约299ms、ZIP3,151,284 B，heap before24,977,520/afterRead30,249,792/afterZIP41,563,592 B、peakRSS184,160 KiB（含运行时/夹具，不含随后重复格式回读）。压缩后小文件不代表小内存；取消通过AbortSignal终止fflate worker，不返回迟到ZIP。计费边界测试证明恰好8MiB可读，多1字节整体失败，无截断/部分成功。超过限额的单Space暂不支持，属于必须明确review的产品边界，不据桌面数据提高限额或新增后台系统。

日志：/private/tmp/calendar-export-slice4-{reader-red,reader-green,abort-red,abort-green,node-final,browser-final,account-browser,layout,build-final}.log；证据目录/private/tmp/calendar-export-slice4/（合成ZIP/截图/容量JSON/临时脚本）。仓库不存临时导出或真实数据。Vite测试envFile=false/write=false，仅127.0.0.1:5175和同源Blob；生产业务代码未引入测试入口。

待核验：Production成员/参与者RLS与撤权通知、PostgREST bigint/JSON ::text的NULL/大数、空父ID in与精确count、真实iPhone standalone PWA内存/保存分享取消/文件落盘解压。正式发布后的真机验收由用户完成，先过环境兼容Gate，本轮不操纵或反复登录真实账号，不标记Production CLOSED/PASS。


## 2026-11-04 — 用户导出 Slice 3／LOCAL VERIFIED／READY FOR REVIEW

Slice 2经限定review及16/16核心复验后独立本地Commit `ee15fec017d1d561f86f77e29f489acd7437006f`，仅清理测试源末尾空行；未Push/Deploy。Slice 3未提交，无新正式版本；无真实业务数据/凭据/临时导出纳入仓库。

文件：修改DataExportPage、data-export-archive、personal-export共3份源文件，新增space-export读取器；原personal-export浏览器/客户端夹具与浏览器测试扩展，新space-export-client夹具和space-export.test.ts；另更新本合同及5份治理。包依赖/数据库/全站筛选组件未改。

- Node：`node --test tests/data-export-format.test.ts tests/data-export-archive.test.ts tests/data-export-save.test.ts tests/personal-export.test.ts tests/space-export.test.ts tests/aggregate-calendar.test.ts tests/profile-card-ui.test.ts tests/me-spaces-ui-v2.test.ts tests/navigation-persistence.test.ts`，57/57 PASS。一个/多个/全部Space、无/重复/越权ID、关闭模块历史、空表、NULL指派/未分组、精确int64、各来源与子表501/1001及37条cap、类型/父子/查询异常、提前容量失败、跨Space后期数量变化均覆盖。补充late count回归先失败再通过，不把同数量变化当已解决。
- 浏览器：`PLAYWRIGHT_MODULE_PATH=<既有缓存> node --test --test-concurrency=1 --test-timeout=30000 tests/personal-export.browser.mjs tests/data-export.browser.mjs tests/login-email.browser.mjs`，37/37 PASS（19个人/多空间/容量＋14保存＋4邮箱）；原`ui-consistency.browser.mjs`仅account/notification相关8/8 PASS。envFile=false，新空白浏览器，真实组件/读取器/ZIP，Supabase边界为内存Mock；仅127.0.0.1:5175和同源Blob，不接触真实登录或Production。
- 多选测试：默认个人/共享未选、全选/取消全选/零选禁生成，改选废弃旧ZIP，只选共享与多选，两Space同名目录不冲突；成员移除刷新名单并废弃在途结果；账号/退出/导航、保存复核、下载失败与重试保持。超限显示减少所选Space，改为较少选择可成功；320/375/390无横向溢出，两引擎390截图已查看。
- ZIP：Python zipfile/csv独立回读双Space22文件和各样例，CRC、每表行数/列、关系ID、NULL/类型前缀、排序字段/大整数保留；10类exported且确实空保留表头，Review两类not_included不生成文件。当前测试来源全是合成Mock，读取器synthetic=false只代表协议分支，不证明线上来源。
- `npm run build`含TypeScript、`node --check tests/personal-export.browser.mjs`、`git diff --check` PASS。无新增依赖；导出页/读取器/组装在惰性叶页块，fflate仍单独按需加载，原大chunk提示保留。未重新运行无关全量套件。

容量实测：`browser/capacity.json`为10000条合成清单，未压缩7312066B，Chrome ZIP128904B，生成约213ms（Mock无网络延迟）；主线程JS堆before3236567B/采样峰值53312775B/after16198274B，27个采样点。这个非标准桌面计数可能漏掉worker等内存，不能用作完整页面/真机容量保证，见[MDN限制](https://developer.mozilla.org/en-US/docs/Web/API/Performance/memory)。无生产内存监控代码。

独立Node基准`node-capacity.json`：ZIP约128905B，elapsed约222ms，heap before8379552B/afterRead30971416B/afterZIP51741152B、peakRSS197040KiB；RSS包括Node/夹具，采集窗口截止ZIP生成，不包含随后额外格式回读。首次stdin模块模式与worker不兼容，改为普通临时.mjs进程完成；不据此修改浏览器生产worker。原文约7MiB却有明显内存放大，因此读取期采用8MiB CSV字节预算（包含页累计和超长原文预检查），最终组装16MiB保护；超限失败不截断，提示分Space，单Space仍超限本阶段不能导出。真实iPhone容量仍未测。

证据：/private/tmp/calendar-export-slice3-{reader-red,node,browser,account-browser,build,postflight-red}.log；/private/tmp/calendar-export-slice3/browser/保存ZIP、截图、capacity.json，另有node-capacity.json。所有临时脚本/数据均在/tmp，不入库。

未验证：Production bigint/JSON ::text、空父集合in过滤、真实RLS/成员撤销/Realtime投递、真实iPhone standalone PWA/原生分享落盘及容量。正式验收前先环境对齐；本轮不要求用户登录验收，不Push/Deploy。Slice 4仅保留回顾历史/参与者权限导出待办，未实施；注销/导入恢复/后台服务均未启动。

## 2026-11-04 — 用户导出 Slice 2／LOCAL VERIFIED／READY FOR REVIEW

Slice 1针对性review：18份指纹匹配、12/12核心复验，无新增阻塞；按授权独立本地Commit `9c3c237d96ad10e1e23d02bff0c3d0b5e7468816`。其下历史“未Commit”保留为当时事实。Slice 2仅工作区，未Commit/Push/Deploy，无新版本。

范围：账户管理→导出数据→唯一成员资格personal Space→events/例外完整读取→阶段ZIP→主动保存。读取器不接受任意Space ID，无created_by归属推断，无写入/RPC/service_role；其他模块不查询、不实现。阶段包6文件，未接入表not_included且不生成CSV；这不是完整备份。

- Node命令：`node --test tests/data-export-format.test.ts tests/data-export-archive.test.ts tests/data-export-save.test.ts tests/personal-export.test.ts tests/aggregate-calendar.test.ts tests/profile-card-ui.test.ts tests/me-spaces-ui-v2.test.ts tests/navigation-persistence.test.ts`，49/49 PASS。0/500/501/1000/1001和37条server cap；100事件一批且子表501条分页；重复/缺页/计数漂移/NULL响应/错误、无或多个personal空间、账号变化/登出/取消、精确字段JSON文本请求等覆盖。
- Python标准库zipfile/csv独立回读真实读取器＋内存Mock产生的ZIP，核对CRC、6文件、阶段coverage、501条例外、长中文Emoji多行引号、NULL与JSON超安全整数文本。测试ZIP的synthetic=false用于覆盖读取器真实输出协议，输入全部为合成Mock，不是线上来源证明。
- `PLAYWRIGHT_MODULE_PATH=<既有缓存playwright> node --test --test-concurrency=1 --test-timeout=30000 tests/personal-export.browser.mjs tests/data-export.browser.mjs tests/login-email.browser.mjs`：30/30 PASS（12新链路＋14保存＋4邮箱）。Mock只替换Supabase边界，真实组件/读取器/ZIP/Blob下载；envFile=false，HTTP只限127.0.0.1:5175，允许同源Blob worker。覆盖空/501数据、独立下载解压、取消分享/失败/下载抛错再重试、查询失败/取消、生成中登出/导航、账号替换、权限通知与保存复核失败清除、右滑、320/375/390渲染。pageerror为空，不操纵真实账号。
- `node --test --test-timeout=30000 --test-name-pattern='account management keeps|account visual parity|notification visual tokens' tests/ui-consistency.browser.mjs`：原账户8/8 PASS，头部/系统/右滑返回、资料保持、原邮箱/退出行为及375/390视觉规范保持。手写Node React替身仅补齐API与profile effect位置，未放宽原业务断言。
- `npm run build`含`tsc -b`、`node --check tests/personal-export.browser.mjs`、`git diff --check` PASS。无新增依赖；DataExportPage和archive按需块、fflate仍按需加载，既有大chunk提示保留。两引擎390截图已实际查看，无横向溢出。

权限保护：每页前后核验用户、末尾重验成员和count、压缩后/保存准备重验；账号/成员通知立即中止或废弃内存结果，focus恢复重查；卸载释放Object URL。重新核验后再点击确认保存，确认有效10秒；分享返回只表示系统接收请求，不记落盘成功。已有合法读出/保存文件不能撤回，Realtime延迟及非事务同数量变化仍是明确边界。

证据路径：/private/tmp/calendar-export-slice2-{reader-red,invalidation-red,node,browser,account-browser,build}.log；/private/tmp/calendar-export-slice2/browser/内两引擎ZIP与390截图。复现并修正过权限失效后的旧成功提示残留；WebKit初始大文件失败是测试路由阻断Blob worker，定位后修正夹具，不作为Production故障。

未验证：当前本地前端实际目标与Production JSON ::text兼容性、真实登录RLS/权限撤销/Realtime投递、真实iPhone standalone PWA HTTPS/原生分享与“存储到文件”/后台恢复。无Production操作，本轮不要求真实用户验收；后续先做环境对齐门禁。实际JSON cast不兼容或返回对象时必须失败，不降级、不输出空ZIP。不开始多Space/其他模块/回顾/注销。

## 2026-11-04 — 用户数据导出 Slice 1／仅本地 READY FOR REVIEW

范围：真实Schema字段合同、合成ZIP与独立DEV保存验证；当前主应用没有正式导出入口，无业务数据查询/Production/Auth/RLS/Schema/Edge/Cron变更。正式版本仍v0.1.21；旧稳定性Slice 1暂缓和既有关闭结论不变。

本轮文件清单（18个）：新增src/lib/data-export-format.ts、data-export-archive.ts、data-export-save.ts；tests/data-export-format.test.ts、data-export-archive.test.ts、data-export-save.test.ts、data-export.browser.mjs；tests/fixtures/data-export-synthetic.ts、data-export-browser.tsx、data-export.html；docs/DATA_EXPORT_FORMAT.md。修改package.json/package-lock.json及docs/PROJECT_STATE.md、DECISIONS.md、BACKLOG.md、DEVLOG.md、TESTING.md。没有修改既有App/账户/SQL/配置文件。

验证结果：

- `node --test tests/data-export-format.test.ts tests/data-export-archive.test.ts tests/data-export-save.test.ts tests/aggregate-calendar.test.ts tests/recurrence.test.ts tests/review-detail.test.ts tests/lists-detail.test.ts`：54/54 PASS（新增12，相关既有42）。覆盖类型前缀逆向核对、NULL/空串、危险公式/中文/Emoji/多行引号、SQL字段/空表、路径安全、int64/JSON数字无损、缺表/计数/身份/关联/权限输入失败、16MiB边界、保存结果与重试。没有运行不相关全量套件。
- ZIP独立验证：Node生成，Python标准库zipfile.testzip/csv回读两个同名Space的26个文件（24CSV＋README＋manifest），逐单元格、表头、行列数和关系ID核对；不用同一ZIP库自证。大整数9007199254740993、9223372036854775807以及JSON大数字原文保留。
- `PLAYWRIGHT_MODULE_PATH=/Users/wp/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs node --test tests/data-export.browser.mjs`：WebKit/Chrome14/14 PASS。envFile=false，所有HTTP请求限127.0.0.1:5175；新建空白浏览器，无真实账号。生成不自动下载，真实Blob下载回读、ZIP不支持/检测抛错fallback、模拟share成功/取消/失败/重试、失败生成清除旧文件、URL释放、重复操作/迟到结果、键盘激活与320/375/390宽度通过，pageerror为空。
- 实际桌面两引擎navigator.share/canShare存在，合成ZIP canShare=true；只检测能力，未打开系统面板。分享相关分支的自动化是API模拟，不能声明真实系统“存储到文件”通过。WebKit默认Tab受macOS Full Keyboard Access设置影响，测试显式聚焦原生button后Enter，不声称已验收全部系统Tab偏好。
- 另以envFile=false实际启动127.0.0.1:5175 Vite DEV，两个全新浏览器访问真实`/tests/fixtures/data-export.html`并下载ZIP成功，无外部/业务请求或pageerror，随后关闭服务。回执/private/tmp/calendar-export-slice1/dev-route.json，下载文件为browser/*-dev-route.zip；不只是构建后路由拦截夹具。
- `node_modules/.bin/tsc -b`（由Build再次覆盖）、独立夹具 `tsc --noEmit --jsx react-jsx --target ES2020 --module ESNext --moduleResolution Bundler --allowImportingTsExtensions --skipLibCheck --types vite/client tests/fixtures/data-export-browser.tsx`、`npm run build`、`git diff --check` PASS。既有大chunk警告保持；主应用19份产物与任务前哈希完全相同。夹具中的fflate异步块11062B/gzip5486B，不进入主应用首屏。`npm audit --omit=dev` 0漏洞。

本地复验：`npm run dev`，打开 `http://127.0.0.1:5175/tests/fixtures/data-export.html`，生成后再主动保存。该HTML不在Vite正式入口/Production产物中，DEV=false会拒绝；不注册SW，不用真实邮箱/Token或业务数据。格式见DATA_EXPORT_FORMAT。

证据：/private/tmp/calendar-export-slice1-{format-red,archive-red,save-red,review-red,node,browser,build}.log；/private/tmp/calendar-export-slice1/browser/含下载ZIP、两引擎390截图、实际能力JSON及夹具Bundle表；两份截图已实际查看。已重新打开所有保存样例检查CRC、26文件、ZIP注释为空、安全路径、synthetic标记和README格式说明作者归属，无工具作者或机器路径混入导出。Review发现普通日程被错误标为系列根的输入遗漏，先补测试失败再修正，最终相关集合通过。初次浏览器夹具启动与WebKit键盘偏好问题的修正见DEVLOG，不把夹具错误算作业务缺陷或真机结果。

**未验证／后续门禁：**实际目标PostgREST bigint/JSON ::text响应、真实RLS/全量分页读取器、正式账户UI、多Space选择、实际容量、iPhone standalone PWA HTTPS/ZIP MIME/系统分享/存储到文件/取消重试/后台恢复。现阶段没有部署授权，不发布验证页；用户后续在真实设备人工验收，Codex不操纵登录态。不将LOCAL VERIFIED写成Production或iPhone PASS。

## 2026-11-03 — 账户管理最终视觉验收收口

2026-11-03 — **账户管理UI Follow-up CLOSED / ACCEPTED（视觉范围），USER_REPORTED_IPHONE_PWA_VISUAL_ACCEPTANCE=PASS**。用户在正式iPhone PWA查看最新Production后明确确认“我认为可以通过了”。已验收业务Commit为65c08749911ada567ca762c4a534a1e8188ff52e，Production部署7517726063成功、Source匹配及七项资源核验记录保留。v0.1.21已接受范围CLOSED / PASS、Slice 1 DEFERRED及注销独立待办保持。

最终设计：账户管理与空间管理标题统一（20px/600/28px）；登录邮箱和退出登录名称统一（16px/600/24px，同字体栈和颜色）；卡片基础样式统一、普通邮箱等高70px，长邮箱完整换行按需增高；复制与退出图标均20px，同色且右侧对齐，两个名称左侧无额外图标。我的资料区与账户/空间/通知入口顺序保持，原复制/退出/返回机制不变。

保留Node49/49、WebKit/Chrome14/14、TypeScript/Build/语法/diff、375/390实际computed与截图验证证据。本次用户明确确认的是正式iPhone PWA最终视觉；邮箱复制内容、账号切换、退出登录、Android系统返回、失败恢复及长邮箱等未单独明确执行的场景不标人工PASS，继续标为自动化覆盖/人工未单独报告。Production首次注册OTP用户PASS属于此前独立证据，不扩大本次验收。

本轮仅治理文档收口，不改业务/UI/配置，不重跑无关测试；下方Awaiting/本地状态保留为历史。

## 2026-11-03 — 账户视觉一致性正式发布授权 / AWAITING USER ACCEPTANCE

用户授权仅本次8文件正常Commit/Push与Git/Vercel Production。简短diff审查确认两份组件/账户专用CSS、直接测试夹具及三份治理记录符合已验收本地范围，无业务/导航/邮箱复制/退出handler/Supabase变更。与`/private/tmp/calendar-account-parity-validated-fingerprints.json`已验证5份源码/测试和19项Build哈希匹配，沿用Node49/49、WebKit/Chrome14/14及375/390实际computed/截图证据，不重复大规模审计；本轮语法/diff及TypeScript/Build复核，实绩记`/private/tmp/calendar-account-parity-release/RELEASE_RECEIPT.md`。既有chunk提示保留。

标题20px/600/28px、名称16px/600/24px同色字体、普通卡片70px/padding12px16px/圆角16px、右图标20px同色/位置的本地测量不是用户真机PASS；正式iPhone PWA视觉仍AWAITING USER ACCEPTANCE。本次不执行Supabase管理或用户操作、不实施注销，不新增UI或改导航。既有版本关闭结论保持；下方本地未授权为历史。


## 2026-11-03 — 账户页面实际视觉一致性 / LOCAL VERIFIED

用户不接受已发布dacc0e4账户UI，本轮按确定设计仅本地修正：LoginEmail与AccountManagementPage复用ui-space-entry基础和新增ui-account-label/ui-account-card/ui-account-icon-slot，名称同字号/字重/行高/字体/颜色，两个右图标同20px/颜色/44px槽位。账户标题复用空间管理h1的text-ui-section及布局类，SpaceManagementPage自身未改。普通邮箱同行，只有长邮箱完整换行可增高，复制提示在卡片外不改变卡片几何。无左侧图标、无新箭头/删除入口；我的入口顺序、ProfileCard、邮箱来源/复制处理、退出handler、手势/History、Auth/后台不变。

真实离线渲染核验（WebKit/Chrome各375/390）：空间与账户标题均20px/600/28px，同x约78/y24；空间主要卡片标题与账户两个名称均16px/600/24px、rgb(40,52,47)、同system-ui字体栈。两账户卡片普通邮箱均高70px、padding12px 16px、圆角16px、边框1px solid rgb(221,220,213)、白底rgb(255,255,255)、flex/align-items:center。两个SVG均20×20px、rgb(99,111,103)，x在375为310、390为325，右边距均45px；普通邮箱无换行，长邮箱完整保留点号，卡片375增至106px、390增至86px，无横向溢出。

截图与computed JSON位于/private/tmp/calendar-account-parity-screens/：已实际打开检查WebKit375空间/账户、Chrome390空间/账户及长邮箱，自动化比较所有四个引擎×宽度组合，不以测试通过替代截图核对；仍不代表真实设备人工验收PASS。测试修复前4项视觉比较因14px≠16px失败；修复后相关Node49/49、双浏览器账户/标题/卡片/图标实测及原Auth通知10/10、邮箱复制切换4/4 PASS。TypeScript/Build、语法/diff-check PASS，原chunk提示保留。日志/private/tmp/calendar-account-parity-{red,node,browser,email,build}.log。现有测试只调整已变更的标记结构定位，未放宽原操作断言。

未Commit/Push/Deploy，未操作真实登录态/Production、未改Supabase/数据库或其他业务页面，无新增依赖/密钥读取输出，其他项目未改，外部仅临时验证文件。版本与既有关闭结论保持，账户UI人工验收仍待用户；完成后等待发布授权。


## 2026-11-03 — 两处账户布局正式发布授权 / AWAITING USER ACCEPTANCE

用户授权本次仅6文件正常Commit/Push与Git/Vercel Production。短diff review确认两份组件只调整入口顺序和退出行图文/间距，测试仅补顺序与图标几何断言；原handler、LoginEmail、资料编辑、History/手势、Auth/后台及账号不改。沿用同版本有效Node49/49、WebKit/Chrome6+4=10/10、375/390截图及TypeScript/Build证据，本轮只复核语法/diff、源码指纹与重新Build产物，不重复大范围测试。上一轮未单独保存历史源码指纹，本轮锁定3份当前源码/测试指纹，不虚构旧哈希证据。实际Source/资源、远端与门禁结果记`/private/tmp/calendar-account-layout-release/RELEASE_RECEIPT.md`。

本次无Supabase管理或真实登录/业务数据操作，不实施注销；手机/PWA最终UI验收仍AWAITING USER ACCEPTANCE，不提前PASS。v0.1.21关闭及Slice 1暂缓保持；下方本地未授权记录为历史。


## 2026-11-03 — 我的入口顺序与退出图标对齐 / LOCAL VERIFIED

根据用户正式iPhone PWA反馈，仅两处本地UI调整：MyPage将账户管理移动到空间管理之前，顺序为资料卡→账户管理→空间管理→此设备通知设置，原类名/尺寸/间距/handler不变；AccountManagementPage退出行改为文字在左、原20px LogOut在右，以mx-ui-3设计间距形成44px图标占位，与上方复制图标中心对齐，无新增箭头，保留原颜色/垂直居中/整行点击及onSignOut。LoginEmail源文件、复制功能/排版、ProfileCard、返回手势/History、Auth/OTP/数据库/账号均未修改。

验证：新增浏览器顺序断言修复前双引擎失败，修复后Node49/49、WebKit/Chrome账户/原Auth通知6/6、邮箱复制切换4/4 PASS，TypeScript/Build、脚本语法/diff-check PASS。375/390几何断言验证左右位置、图标水平中心偏差<1px、20px原尺寸及垂直居中；实际WebKit375/Chrome390截图已检查。首次使用定位容器后简化为等效原SVG外间距，最终复验通过。既有chunk警告保留。日志/private/tmp/calendar-account-layout-{red,node,browser,email,build}.log，截图/private/tmp/calendar-account-layout-screens/；全部离线，不操作真实登录态或Production。

仅本地修改，未Commit/Push/Deploy。当前线上基线ff4eda2a89ebab538d617a911f1c2e1d2896863a，账户管理手机验收尚未最终PASS，本修正待发布授权，不重开已关闭版本/Slices，不实施后续注销。未读/输出密钥、未改其他项目，外部仅临时验证文件。


## 2026-11-03 — 账户管理正式发布授权 / AWAITING USER ACCEPTANCE

用户授权本次已审查10文件正常Commit/Push及Git/Vercel Production。简短diff review未发现额外业务修改；ProfileCard源文件/编辑逻辑、原MyPage signOut处理、App/Auth/OTP配置/后台均保持。仅账户页与局部返回hook、邮箱左右布局、直接测试/夹具及治理。上一轮未单独保存源码哈希清单，本轮锁定6份源码/测试指纹并复跑Node49、离线双浏览器10、TypeScript/Build/语法/diff；实际结果与构建复现/Source/七项资源/目标核验记`/private/tmp/calendar-account-release/RELEASE_RECEIPT.md`，不冒称历史独立指纹证据。既有chunk警告保留。

本次仅Git/Vercel，不执行Supabase Auth/数据库/模板/权限或账号操作，不实施注销。真实手机UI与Android返回=AWAITING USER ACCEPTANCE，不把浏览器History测试冒称真机PASS。发布完成后停止于用户验收，v0.1.21关闭、Slice 1暂缓和注销待办保持；下方未发布为历史。


## 2026-11-03 — 账户管理二级页 / LOCAL VERIFIED / READY FOR REVIEW

用户查看已发布登录邮箱UI后提出新布局，旧邮箱UI未最终人工验收，不记PASS。本轮仅本地最小布局：我的保留原ProfileCard头像/昵称/铅笔及编辑行为，添加账户管理入口；原邮箱与退出入口移入子页，仅显示左右排登录邮箱（右侧完整原字符、Copy SVG，长邮箱在右栏换行）与退出登录。复用原session.user.email与复制隔离逻辑、原cleanupPushAndSignOut处理函数，不改Auth/OTP/推送业务。进入子页时资料卡保持挂载但隐藏，往返不清掉编辑状态。无注销入口、无邮箱修改或合并。

返回：复用useMobileSwipe右滑识别与点击抑制、pan-y滚动/交互目标排除；AccountManagementPage仅本页绑定。现有项目未发现统一popstate处理，因此增加局部useAccountNavigation，以本MyPage实例标记pushState/popstate支持Back/Forward，顶部/手势共用history.back，防连点重复后退。卸载移除监听并清理当前本实例标记，不在history写邮箱，不改其他模块导航或增加路由框架。账号鉴权仍由现有App会话负责。Android系统返回使用相同History机制，自动化只验证浏览器Back，真实Android/PWA仍待用户，不冒称真机PASS。

验证：相关Node49/49（配置/资料/手势/推送退出）、WebKit/Chrome账户导航及既有Auth/通知6/6、邮箱复制/切换4/4 PASS；TypeScript/Build、脚本语法/diff-check PASS，既有chunk警告保留。覆盖375/390左右对齐、长邮箱/原字符/复制失败、顶部双击返回/系统Back-Forward/右滑返回、不误退出、垂直/左滑/复制按钮手势不返回、资料DOM往返保持、退出失败提示。首次浏览器因顶部“我的”与主导航同名严格定位失败，限定header后通过，无权限断言放宽。截图/private/tmp/calendar-account-screens/已检查375/390，日志/private/tmp/calendar-account-{node,browser,email-browser,build}.log。浏览器全离线，未操作真实登录或Production。

本轮未Commit/Push/Deploy。业务改动仅MyPage、LoginEmail、新账户页与局部导航hook；App/Auth调用、OTP配置、数据库/Space/日历/任务/回顾及原资料编辑代码未改。无新依赖、账号删除或密钥读取输出，外部仅临时日志截图；已关闭版本/切片结论保持。等待用户本地验收和另行发布授权。


## 2026-11-03 — Email OTP仓库同步/登录邮箱正式发布授权

用户明确授权本次13文件正常Commit/Push与Git/Vercel前端Release。短diff review确认仅已测试源码/直接测试、仓库Auth配置及模板、必要治理；未扩展邮箱修改/合并/注销。当前7份源码/测试/配置先锁定指纹并复跑Node8项、双浏览器8项、TypeScript/Build、语法/TOML/diff，历史未另存独立源码指纹不冒称已有；实绩见`/private/tmp/calendar-login-email-release/RELEASE_RECEIPT.md`。原有chunk警告非阻塞。

严禁Supabase db push/config push/Auth覆盖；本次仅Git/Vercel不执行任何Supabase管理命令，不修改Production邮件模板、用户/空间或后台。仓库未新增自动后端部署路径。保留用户已完成的Production首次注册一次OTP确认登录PASS；新增登录邮箱UI=AWAITING USER ACCEPTANCE。账号注销与两个待确认闲置账号仍仅BACKLOG，v0.1.21关闭和Slice 1暂缓保持；下方未授权为历史。发布后只让用户核对邮箱完整显示、复制、账号切换/退出及窄屏，不操作其登录态。


## 2026-11-03 — Email OTP配置收尾与登录邮箱 / LOCAL VERIFIED

用户已在Production手动保持Confirm email开启、将Confirm signup改为Token验证码，Magic Link模板不变；新邮箱真实验收PASS：输入邮箱→收到8位码→一次输入完成邮箱确认与登录并进入主页。USER_REPORTED_PRODUCTION_NEW_USER_EMAIL_OTP=PASS，不重复发信或注册。此证据仅属于用户已修改的Production认证配置，不代表本轮邮箱展示UI人工验收。

本地同步auth.email.enable_confirmations=true、保留otp_length=8，新增confirmation.html及confirmation模板绑定；Magic Link模板/统一signInWithOtp和verifyOtp(type=email)未改。仅修改本地配置，不推送Dashboard。保留原3600秒有效期，不宣称已核对Production所有其他Auth设置。

“我的”资料卡下、空间管理上方增加登录邮箱/复制，值直接来自App现有认证session.user.email，保持字符原样，不折叠Gmail点号、不合并用户；长邮箱换行可选中，Clipboard失败提示长按复制。账号或邮箱变化时重建复制反馈，卸载后忽略迟到回调；退出由现有Auth会话更新卸载页面，不保存邮箱副本。无新增依赖，不实现邮箱修改、合并或注销。

配置与资料相关Node8/8、新邮箱组件WebKit/Chrome4/4 PASS（点号原样复制、长邮箱320/375/390无横向溢出、复制失败、账号/邮箱切换、迟到回调及退出）；TypeScript/Build、TOML解析/模板路径、语法/diff通过，既有chunk警告保留。初次新夹具CSS路径错误已更正后通过，不放宽断言。既有Auth/通知操作针对性WebKit/Chrome4/4 PASS（原OTP输入/错误/冷却及通知/退出操作）。均全离线，不操作真实用户/生产数据或密钥，外部仅临时测试日志。

仅本地实施，未Commit/Push/Deploy。v0.1.21及已关闭Slice结论不变，邮箱UI待用户验收/发布授权；自主注销独立待办见BACKLOG，本轮不删除两个待确认闲置账号。


## 2026-11-03 — Review编辑入口视觉验收收口

2026-11-03 — **Review编辑入口UI Follow-up CLOSED / ACCEPTED（视觉范围）**。用户在正式iPhone PWA确认最终同行透明铅笔编辑入口布局及视觉满意，USER_REPORTED_PRODUCTION_PWA_VISUAL_ACCEPTANCE=PASS。未明确执行的本人编辑/对方权限等检查不记人工PASS，继续保留自动化证据。Node53/53、WebKit/Chrome41/41、TypeScript/Build/语法/diff通过；已发布c9efd3248f34bc41310cff845369a49cccd4f7ea，Vercel7491150031成功且Source匹配、七项资源一致，Supabase目标不变。仅本次视觉范围收口，不重开Slices；v0.1.21已接受范围CLOSED / PASS、Slice 1 DEFERRED保持。

后续仅首次登录Email OTP只读调查，不修改认证/模板/配置，不操作真实登录或请求验证码；下方Pending为历史。

## Review最终同行透明入口发布授权 / USER ACCEPTANCE PENDING

用户明确授权仅本次7文件Commit、正常Push及Vercel Production。组件与测试范围不变，保持“我”左侧与透明Pencil SVG＋编辑右侧同行居中、墨绿色、44px点击高度及8px状态行间距，禁止恢复旧独立行背景按钮；不改权限、保存RPC、状态、冲突或其他业务。上一轮未单独保存源码哈希清单，本轮锁定4份组件/测试指纹并复跑直接Node、双浏览器及Build，比较旧/新本地产物；实际结果、Source/七项资源/目标见`/private/tmp/calendar-review-pencil-release/RELEASE_RECEIPT.md`，不虚构历史指纹证据或人工PASS。真实iPhone验收由用户执行，停止于USER ACCEPTANCE CHECKPOINT。v0.1.21关闭、Slice 1暂缓保持；下方未授权为历史，不再作为本轮限制。


## Review标题同行与透明铅笔入口 / LOCAL VERIFIED / READY FOR REVIEW

用户确认最终样式，本轮只做本地修正，授权不包含Commit/Push/Deploy。将“我”标题从ReviewDetailPage移入ReviewEntryEditor：阅读态flex同行垂直居中，右侧唯一入口为既有Lucide Pencil 16px SVG+中文“编辑”，继承text-ui-accent墨绿色，gap-ui-1；bg-transparent、无边框阴影，44px点击高度及轻量水平padding。填写状态行紧接标题行、间距8px。读取中/错误/编辑态仍保留“我”标题；其他卡片、导航/日期/参与者切换未变。权限/忙态/原编辑处理、保存RPC、版本冲突及填写状态逻辑完全未改，无新依赖。

测试：双浏览器新增断言修复前因标题未同行失败；修复后相关Review Node53/53、WebKit/Chrome离线UI与冲突41/41 PASS，覆盖320/375/390窄屏空/非空、唯一入口/单一SVG、同排居中、透明无边框阴影、图文同色、44px点击高度和8px状态行间距，并保留对方只读/权限变化/忙态/保存/冲突/手势回归。TypeScript/Build、浏览器语法、diff-check PASS；既有大chunk提示保留。新增间距断言改为测量整行容器，避免把44px行内文字居中偏移当成行间距。

截图已检查WebKit375px和Chrome390px：标题操作同行，无可见背景，无重叠或横向溢出，原按钮独立行空白消除。其余宽度有自动化几何断言。日志/private/tmp/calendar-review-pencil-{red,node,browser,build}.log，截图/private/tmp/calendar-review-pencil-screens/。真实iPhone/PWA验收由用户完成，不操作登录态。未改数据库、Edge、认证、提醒或其他项目，不读取/输出密钥；外部仅临时日志截图。等待用户验收及单独发布授权，版本收口与Slice 1 DEFERRED保持。下方旧授权仅属已发布d894e152，不延伸本修正。


## 独立Review编辑入口UI正式发布授权 / USER ACCEPTANCE PENDING

用户明确授权本次已审查6文件Commit、正常Push及Vercel Production。业务仅ReviewEntryEditor.tsx按钮位置/强调样式/中文文案；两份直接测试与三份治理记录，无扩改。因上一轮没有独立源码指纹清单，本轮保存源码/测试及既有Build指纹并复跑直接Node、双浏览器与Build；实际结果和发布Source/七项资源、目标核验见`/private/tmp/calendar-review-edit-release/RELEASE_RECEIPT.md`，不把历史测试记录冒充独立哈希证据。发布后由用户在正式iPhone PWA确认顶部入口、窄屏和本人编辑权限，不提前人工PASS。v0.1.21收口及Slice 1 DEFERRED保持，不改数据库/Edge/Auth/提醒，不操作真实登录态。下方本地未授权为历史。


## 2026-11-02 — 独立Review编辑入口UI / LOCAL VERIFIED / READY FOR REVIEW

仅ReviewEntryEditor.tsx把原唯一编辑按钮从正文后移至“我”区域顶部、正文前，统一中文“编辑”，使用既有bg-ui-accent-soft/text-ui-accent及44px触控高度。未新增重复入口、不改变本人数据加载/权限/忙态禁用、startEditing、焦点恢复、保存RPC、版本冲突或填写状态；对方只读不增加按钮。日期/轮次与其他操作保持，未重开Slices 2–5，Slice 1仍DEFERRED。

验证：相关Review Node53/53、WebKit/Chrome离线UI/冲突41/41 PASS，覆盖320/375/390/430/1024px、空/非空、唯一顶部强调入口、本人编辑/对方只读、busy、错误/冲突及原手势保护；TypeScript/Build、浏览器脚本语法、diff-check PASS。旧断言要求底部按钮及旧文案，已按确认需求更新，权限/标记/冲突断言保留。首次沙箱浏览器未启动，不作为有效RED；未声称完整TDD红绿证据。WebKit375px截图人工检查无重叠，其他设备真实PWA验收仍由用户完成。既有大chunk提示保留，无新依赖。日志/截图位于/private/tmp/calendar-review-edit-*.log及/private/tmp/calendar-review-edit-screens/。

仅本地未暂存，不Commit/Push/Deploy。Phase A最终治理aff0fdd8ecb7eb07cec83414fb38e6588b42bf71已Push并确认当阶段CLEAN、POST_PUSH_STATE_CURRENT；后续UI改动独立等待用户验收和发布授权。未读取或输出密钥，不改数据库/Edge配置或其他项目；外部仅临时验证文件。


## 2026-11-02 — Slice 5最终验收证据及边界

2026-11-02 — **Slice 5 Reminder Capacity CLOSED / PASS；v0.1.21 CLOSED / PASS（已接受范围）**。用户明确接受Production观察并授权收口。Slices 2–5 CLOSED / PASS；Slice 1仍DEFERRED，未实施、未完成，风险POTENTIAL/数据库实测NOT VERIFIED保留。仓库BACKLOG允许NO ACTION / DEFERRED、不强制全部修复，据此关闭已接受版本范围，不抹去暂缓项。Notification Cleanup用户确认不需要，不是未解决缺陷。后续回顾编辑入口为独立本地UI follow-up，不重新打开已关闭Slice。下方Pending/HOLD均为历史。

业务发布48b032907929576bbb34a465b087f2d2afb463e0；send-reminders ACTIVE v6、verify_jwt=false，三份改动源码独立回读一致；用户REST Gate 2 PASS（非空仅2条），全量Node1066/1066、针对85/85、类型/Build/语法/diff通过，Vercel Source匹配。用户提供Dashboard截图并确认可接受：部署约12分钟，新版以来11次调用无报告错误；最近一小时57次调用、4xx/5xx均0%，页面平均1554ms/最大8998ms。小时汇总跨越旧/新版本，不全部归属v6；无Production高负载或重复发送E2E实测。部署后唯一Cron复核曾超时，发布前确认唯一active每分钟任务，本次未修改调度。上述观察与边界不阻碍用户已接受范围收口；不补造人工故障/负载PASS。

## 2026-11-02 — Slice 5 Production Gate 2 PASS / 发布授权

证据来源：用户本人在Production Dashboard执行只读SQL并确认配置，及本人执行`/private/tmp/calendar-slice5-rest-gate.py`后回传脱敏摘要（status=PASS、read_only=true）。不重新执行已通过检查，不把旧版运行健康当新版验收。下方REST HOLD/CLI超时为历史。

- SQL/catalog：字段、claimed/sent/failed约束、NULLS NOT DISTINCT身份唯一索引valid/ready符合实现；service_role SELECT/BYPASSRLS及四个原子claim RPC合同正确；限量SQL读2条无异常身份/状态，20个虚构精确身份EXPLAIN通过，小表Seq Scan可接受。
- 既有部署：目标ximazjhxvmktpcdbypka；send-reminders ACTIVE v5、verify_jwt=false；service_role adminClient、persistSession=false、autoRefreshToken=false正确；唯一active每分钟Cron，旧版观察窗口无HTTP 4xx/5xx。Codex本轮复用既有登录，CLI独立读取同样确认ACTIVE v5/verify_jwt=false；不重登或改钥匙串。
- REST使用实际ledgerFilter/七字段、Prefer: count=exact、主查询limit=21。用户证据如下（不记录真实身份或密钥）：

|只读检查|HTTP / SDK|count|rows|Content-Range|结果|
|---|---|---|---|---|---|
|无匹配精确身份|200 / 200|0|0|*/0|完整空读|
|真实非空样本|200 / 200|2|2|0-1/2|完整非空读|
|20个精确身份OR|200 / 200|2|2|0-1/2|exact_identity_match=true|
|只读分页探针|206 / 206|2|1|0-0/2|rejected_by_production_guard=true|

Gate 2 = PASS，原REST HOLD解除；实际非空只有2条，不是20条真实负载或长期Production性能验证。没有写表、执行claim、发送通知或更改权限/配置。

Gate 1：10份业务/测试与`prefilter-fingerprints.json`逐文件SHA256匹配；沿用相同版本全量Node1066/1066、相关85/85、cached-only Edge类型、TypeScript/Build、语法通过证据；不重复全量测试或RCA。当前diff-check及发布范围/安全复核另行执行，三业务文件无新修改。50预算、5并发、95秒截止、权限/订阅/宽限、原子claim语义不变。

用户明确授权本次Commit/正常Push及send-reminders Production部署。实际Commit/Edge新版本、源码回读、单一调度、自然运行和Vercel Source记录于`/private/tmp/calendar-slice5-release-20261102/RELEASE_RECEIPT.md`；不以Push或Vercel替代Edge成功，不预写Production验收。观察不足保留边界，Slice 5/整体不提前CLOSED。Notification Cleanup用户确认不需要，本版本不实施，不作为收口阻塞。

## 2026-11-02 — CLI恢复通过 / Production REST门禁仍INCOMPLETE

2026-11-02 — **CLI RECOVERED / REST INCOMPLETE / RELEASE HOLD**。按用户本轮明确授权，仅执行一次Homebrew受控reinstall：Supabase 2.107.0→2.120.0（当前公式无依赖）。启用NO_AUTO_UPDATE/NO_INSTALL_CLEANUP/NO_INSTALLED_DEPENDENTS_CHECK，未upgrade/cleanup其他软件。新路径/opt/homebrew/bin/supabase指向Cellar/supabase/2.120.0/bin/supabase；arm64，codesign --verify --strict报告valid on disk并满足Designated Requirement，--version正常。Cellar快照仅supabase版本变化，重装前后全部15份既有未提交文件哈希一致。用户已确认的Production Ledger SQL/权限/唯一索引/EXPLAIN/单一每分钟调度和旧Edge运行证据予以保留，不重测、不当作新版验收。剩余：恢复CLI后的Production函数列表读取挂起；沿用现有本机代理的一次30秒有界读取、关闭agent交互的一次20秒读取均未取得响应，无服务端认证错误可据以判定失效。CLI可执行性已修复，不将网络/授权访问等待混同签名问题。无凭据连通性只返回401，不能作为service_role REST证据。未登录、未提取或输出Token/Service Role Key，REST真实非空读取/count/range仍INCOMPLETE。用户仅授权恢复和只读检查，本轮不Commit/Push/Deploy，不更改Production；Notification Cleanup DEFERRED，Slices 2–4保持关闭。

PASS：既有安装/公式/架构核对；一次brew reinstall --formula supabase成功；2.120.0签名有效、--version正常；Cellar仅supabase变化；工作区15文件恢复前后逐文件SHA256一致，业务/测试既有指纹匹配、diff-check通过。无新业务变化，不重复全量测试。原Node1066/1066、相关85/85与Edge TypeScript/Build证据沿用。

INCOMPLETE：functions list指定目标项目普通读取挂起，系统已有回环代理仅对子进程设置（不更改系统代理），30秒和非交互20秒调用均无元数据；没有返回“需登录”证据，不擅自登录或断言授权失效。当前Edge旧版正常/verify_jwt OFF等由用户Dashboard确认，实际版本号未从CLI独立读取。真实service_role REST HTTP/count/Content-Range/nonempty rows未得到，不冒称PASS；无凭据401只说明网络端点可达。若现有管理读取恢复，后续使用现有可信服务端凭据在内存中验证，不回传key/真实身份/数据行；最少回传状态、count、Content-Range、行数、精确匹配及截断拒绝布尔值。SQL已通过项不重跑。

## 2026-11-01 — CLI只读诊断 / MANUAL GATE 2 CHECKPOINT

2026-11-01 — **Slice 5 MANUAL GATE 2 CHECKPOINT / RELEASE HOLD**。有限只读诊断确认PATH仅一套Homebrew Supabase CLI 2.107.0，darwin-arm64与macOS arm64匹配；codesign --verify --strict和spctl --assess均明确报告invalid signature (code or signature have been modified)，二进制为adhoc/linker签名。无效签名与SIGKILL相符，但未判定损坏/修改来源，不等于数据库不兼容。未重签名、重装、移除xattr或更改系统安全设置。工具无Supabase/SQL连接；已检查浏览器入口，未建立受控Dashboard SQL会话，不提取登录态。已准备[手动只读门禁](./SLICE5_MANUAL_GATE2.md)两组可复制SQL和预期结果：catalog/grant/claim线索/唯一调度，既有service_role限量汇总读取与20个虚构身份EXPLAIN（无ANALYZE）。SQL尚未执行；不能预写PASS，且SQL不替代PostgREST count/limit响应及已部署Edge身份/version/config的实际证据。业务/测试10份指纹保持；无Commit/Push/Deploy。首次注册8位OTP统一已独立登记BACKLOG待核查/待实施，不改Auth、认证代码或模板。Notification Cleanup仍DEFERRED，Slices 2–4保持关闭，Slice 5/整体未关闭。

诊断并非自动审批拒绝：原生二进制签名校验实际失败，架构匹配、PATH没有第二个有效版本；只观察不修复系统安装。手动SQL文档中两个代码块静态确认BEGIN READ ONLY与ROLLBACK、无EXPLAIN ANALYZE/业务写入/claim调用。未连接PostgreSQL，未执行SQL或确认实际EXPLAIN；必须由用户回传结果，未知/错误/超时均HOLD，不据缺证断言不兼容。SQL不能证明REST Content-Range、网关URL限制或Edge实际service-role来源，因此这些仍单独列为待核验，不降级原门禁。

新用户首次确认邮件链接/错误只属用户反馈，不作为本Slice认证根因；BACKLOG仅记录后续Confirm signup模板、认证调用及Redirect核查。未修改supabase/templates/magic_link.html、Auth配置或认证源码。

## 2026-11-01 — Production发布门禁 HOLD

2026-11-01 — **Slice 5 Capacity RELEASE HOLD（Gate 2 Production只读核验未通过）**。用户仅授权所有门禁通过后Commit/Push/Edge部署。当前14文件范围符合预期，10份业务/测试指纹与已测试版本一致；沿用Node1066/1066、相关85/85、Build/TypeScript证据，本轮cached-only --no-lock Edge类型、语法及diff复核PASS。关键Production门禁未获证据：已安装Supabase CLI连--version也SIGKILL，functions list --project-ref ximazjhxvmktpcdbypka同样失败；无可用Supabase/SQL连接工具，也未发现已配置PGSERVICE/PGHOST/PGDATABASE/SUPABASE_DB_URL或.pg_service.conf/.pgpass。psql程序可运行，但这不建立受控Production连接。未读取凭据值、未绕过登录或修复全局CLI。尚未直接确认真实表/状态/唯一键、service-role权限、新批量读取/count截断/查询计划、已部署Edge版本/verify_jwt及单一调度合同，不以仓库schema或离线测试替代。遵照用户硬门禁HOLD，不Commit/Push/Deploy。代码仍LOCAL VERIFIED，待受控只读能力恢复后继续Gate 2；Notification Cleanup DEFERRED，Slices 2–4保持关闭、Slice 1暂缓，Slice 5/整体未关闭。下方READY FOR RELEASE仅表示本地验证，不代表Production门禁通过。

Gate 1：prefilter-fingerprints.json对应10份业务/测试全部匹配；cached-only/no-lock Deno类型检查、node --check ledger.ts/logic.ts与git diff --check PASS；不重复全量Node或架构RCA。原全量1066/1066、相关85/85及Build/TS为相同源码证据。Gate 2：supabase --version/functions list进程返回signal SIGKILL、status null，无真实服务端返回；不能据此认定认证失败、schema不兼容或服务异常。仅确认psql 18.4可启动，未配置生产连接；无可用SQL/MCP工具。未读取.env或数据库密码/管理token，不请求不受控连接。

所有Production核验和部署后正常调度观察均NOT VERIFIED / NOT RUN，而非PASS：未能确认实际唯一键/状态/grants/service identity、真实GET过滤/count/limit、查询计划/负载、Edge ACTIVE/version/verify_jwt及Cron恰好一项。未部署，没有本轮新函数版本或部署后窗口可观察；没有证据可声称无新增错误/重复投递。等待访问能力恢复，不通过业务写入、真实通知或配置调整补证。

## 2026-10-30 — Capacity ledger prefilter LOCAL VERIFIED

2026-10-30 — **Slice 5 Capacity LOCAL VERIFIED / READY FOR RELEASE（未发布、未收口）**。采用20身份一批的精确ledger预过滤，按原排序收集最多50个未处理候选，再执行原子claim/权限/发送；不使用逐claim补位。55条三轮发送/claim均[50,5,0]、ledger查询[3,3,3]；100条均[50,50,0]、查询[3,5,5]，无重复。1000已处理身份为50次只读查询、0 claim。现有claimed/sent/failed均因唯一键+DO NOTHING不可重新claim，按此合同过滤，不把failed/claimed冒称送达；未知/畸形状态失败关闭。源分页/排序/50预算/5并发/95秒claim截止/宽限/权限保持。全量Node1066/1066、相关85/85、Deno Edge类型检查、Build含TypeScript、语法/diff PASS。仅本地，未Commit/Push/Deploy或改数据库配置；Notification Cleanup DEFERRED，Slice 1 DEFERRED、Slices 2–4 CLOSED / PASS，v0.1.21仍IN PROGRESS。下方HOLD为上一轮逐claim原型的历史结论。

测试命令：
- `node --test tests/send-reminders.test.ts tests/mixed-source-reminders.test.ts tests/reminder-ledger.test.ts tests/send-reminders-entrypoint.test.ts tests/task-reminder-delivery.test.ts tests/recurring-reminders.test.ts tests/important-date-claim.test.ts`：85/85 PASS。
- `node --test tests/*.test.ts tests/*.test.js`：1066/1066 PASS，无fail/skip。保持Slices 2–4全部既有Node回归。
- `deno check --cached-only --no-lock --config supabase/functions/send-reminders/deno.json supabase/functions/send-reminders/index.ts` PASS（包括新适配器和Supabase客户端类型）。`npm run build`含前端TypeScript PASS；node --check新增/修改TS及git diff --check PASS；既有chunk提示保留。无浏览器UI改变，不重跑无关浏览器套件。

原5条回归测试保留，先执行带lookup替身但旧业务控制流的RED，仍3 PASS/2 FAIL（55/100）；新方案GREEN。新增精确身份/3状态、未知/不完整/重复/异身份拒绝、logical series root映射、20条过滤器长度和注入拒绝；实际Edge入口用离线fetch验证GET精确过滤/count/limit、计数不全和畸形行在claim前失败。还有混合四来源100身份[50,50,0]、并发两轮即使lookup stale仍靠原子claim不重复、claim前传输失败下轮可再试、failed/claimed身份不擅自恢复、95秒前/异步tag后截止、慢lookup跨截止停止、查询抛错无claim、49新+1000旧保持53批而非逐条探测。所有I/O内存/拦截，无真实推送或数据库。

负载表（每项为三轮；总数为单页/单Space/订阅批场景的实际fake边界调用计数，包含4次候选读取+成员+订阅=6次共同读取、lookup、claim、pre-send check、finalize；真实多页和订阅分批需另加共同成本，故不是Production实测）：

|身份数|发送|claim|ledger查询|ledger返回行|本方案总DB请求|原版总DB请求|旧逐claim原型总DB请求|
|---|---|---|---|---|---|---|---|
|1|1,0,0|1,0,0|1,1,1|0,1,1|10,7,7|9,7,7|9,7,7|
|50|50,0,0|50,0,0|3,3,3|0,50,50|159,9,9|156,56,56|156,56,56|
|55|50,5,0|50,5,0|3,3,3|0,50,55|159,24,9|156,56,56（仅发送50）|156,71,61|
|100|50,50,0|50,50,0|3,5,5|0,50,100|159,161,11|156,56,56（仅发送50）|156,206,106|

1000全部已处理：50次ledger查询/1000返回行/0 claim，总DB边界56；原版56（其中50个无效claim）、旧原型1006（1000个无效claim）。新鲜首轮增加3次有界只读请求，完成后55/100空转分别9/11总请求，较两种旧方案明显减少。lookup上限由有限已生成候选数组及20批次决定（最坏ceil(N/20)），每批时间前后守95秒，无持久游标/重试循环/新扫描；不能承诺任意规模都在宽限期内送达，50吞吐预算不提高。

已核对仓库schema：唯一键(event_id,important_date_id,task_id,occurrence_date,subscription_id,due_at)，Recurring存logical root；recipient不在唯一键内，不额外加入。三状态都受该唯一键阻挡，现有claim没有恢复/重置/租约分支，文档原本即无retry。预过滤只识别这些不可重新claim的身份，未知/畸形结果拒绝；缺失继续原子claim。数据库漂移（如新增可重试状态/租约）必须发布前重审，不可沿用此判断。

注意这仅证明请求/行数及有界性，不是实际数据库CPU/锁耗时/EXPLAIN或Production验收。20精确身份OR预期使用既有唯一索引；发布前核对实际schema/grant及查询兼容，未对Production执行读写或压力测试。日志/private/tmp/calendar-capacity-local/prefilter-*.log；本地已通过，等待正式发布授权。

## 2026-10-29 — Slice 5 Capacity HOLD：失败回归与负载证据

2026-10-29 — **Slice 5 Reminder Capacity：HOLD / NOT IMPLEMENTED**。用户授权仅本地容量修复，Notification Cleanup明确DEFERRED。新增5项跨轮回归，55/100身份在当前代码下失败（只发送前50）。逐claim补位试验可分别达到[50,5,0]/[50,50,0]且不重复，但100身份全部已处理后每轮仍100次claim，较现状50次翻倍；已触发用户“明显增加数据库负载时停止”约束，停止扩大，撤回本轮试验性业务改动，logic.ts与HEAD一致。仅保留失败回归/治理及临时试验证据。当前相关38项：36 PASS、2预期缺陷FAIL；原有33项全通过，不声称修复完成。需评估既有ledger精确身份批量过滤后再原子claim的低负载方案；尚未实施或证明必须改数据库。Slices 2–4保持CLOSED / PASS、Slice 1 DEFERRED，整体v0.1.21 IN PROGRESS；无Commit/Push/Deploy或Production操作。下方只读/尚未启动为历史。

命令`node --test tests/send-reminders.test.ts tests/service-worker.test.ts tests/push-notifications.test.ts`：38项中36 PASS、2 FAIL；55与100跨轮用例各仅送达50，保留红色断言不跳过。单独5新增用例RED为3 PASS/2 FAIL；临时逐claim原型5/5通过后恢复原业务源码，当前不是GREEN。

原型计数：0身份发送[0,0,0]/claim[0,0,0]；7身份发送[7,0,0]/claim[7,7,7]；50身份发送[50,0,0]/claim[50,50,50]；55身份发送[50,5,0]/claim[50,55,55]；100身份发送[50,50,0]/claim[50,100,100]。无重复投递，单轮获claim不超过50且每个身份单轮最多尝试一次；不过第三轮无新工作仍双倍查询，故不接受为最终方案。更大集合会继续放大，未尝试在Production测量或制造负载。

原有33项覆盖候选分页/超限拒绝、排序、去重、5并发、95秒前不再claim/已获claim完成、宽限窗口和退出/通知基础行为，均通过；由于提前HOLD，没有继续实现混合来源补位/并发新算法或宣称完整验收。`node --check tests/send-reminders.test.ts`与diff-check通过；`npm run build`（含TypeScript）PASS，既有chunk提示非阻塞。无新增依赖；原prototype仅本地内存fake，不连接数据库或真实推送服务。

2026-10-29 — **v0.1.21 Slice 4 CLOSED / PASS**。用户明确报告最终正式iPhone PWA人工验收通过：普通日程创建/刷新/编辑、重复日程创建PASS，未观察到重复；最新等待提示修复后保存正常、显示保存中，未报告提前出现重试按钮。交付同一表单意图稳定UUID/原始提交、权限下异常或冲突读回核对、提交锁/迟到响应保护及等待UI修正。已验收业务Source e5a3cf152cb68cf822c34c090bc831906f339f53，Production部署7407802024 success且Source匹配，七项资源与已测试Build一致，目标ximazjhxvmktpcdbypka。相关Node151/151、Browser62/62、TypeScript/Build/语法/diff/生产audit通过；历史全量1048属于核心修复阶段，不冒称本次Follow-up后全量重跑。跨刷新/关闭重开不恢复意图；Production故障注入MANUAL NOT RUN、由自动化覆盖；保存耗时未定量测量也未优化。这些边界不阻碍已验收范围收口。整体v0.1.21仍IN PROGRESS，Slice 1 DEFERRED、Slices 2–3 CLOSED / PASS、回顾Follow-up CLOSED / ACCEPTED保持；Slice 5仅只读调查授权，未实施。下方Pending/未发布为历史。

2026-10-29 — **Slice 4 Follow-up RELEASE AUTHORIZED / FINAL ACCEPTANCE PENDING**。用户明确授权本次7文件Commit、正常Push origin/main及既有Vercel Production；只发布App.tsx等待状态文案与重试按钮渲染条件，三份测试/夹具和三份治理。源码/测试指纹保持，沿用Node151/151、WebKit/Chrome62/62及14项先失败后通过证据，不重复全量。UUID/原始内容绑定、权限复核、提交锁、迟到响应及普通/重复保存规则不变；不声称改善保存耗时。发布Source、七项资源、Supabase目标和Git结果由`/private/tmp/calendar-create-wait-release/RELEASE_RECEIPT.md`记录，不预写成功。用户此前核心功能PWA验收PASS，本提示补丁仍待最终人工确认；Slice 4不提前关闭，Slice 2/3保持CLOSED / PASS，Slice 1暂缓、Slice 5未启动。下方未授权/本地未发布为历史。

## 2026-10-29 — Slice 4 保存等待提示回归（LOCAL VERIFIED / 未发布）

用户报告Production 2f3cffb正式iPhone PWA普通创建/刷新/编辑、重复创建PASS，未观察到重复；UX补丁不代表最终收口。新UI只区分busy和已结束的不确定结果，不更改请求或安全保护。

- RED：既有离线EventSheet/StrictMode夹具新增14项，`node --test --test-name-pattern='waits without|uncertain retry hides' tests/event-create.browser.mjs`修改前14/14失败（处理中按钮仍存在）。
- GREEN：既有PLAYWRIGHT_MODULE_PATH，`node --test --test-concurrency=1 tests/event-create.browser.mjs tests/calendar-realtime.browser.mjs tests/calendar-snapshot.browser.mjs` **62/62 PASS**。覆盖慢前置/insert/后置（普通和系列）、晚到成功只写一次且无异常读回、响应丢失后原UUID重试、重试在途隐藏操作及既有冲突/权限/账号/Space/卸载/关闭安全。旧忙态断言从disabled按钮改为不渲染，Node同tick/并发锁断言保留。所有页面I/O合成、envFile=false、127.0.0.1:5175隔离，不使用真实账号/Production数据，不延长3秒超时。
- `node --test tests/event-create-intent.test.ts tests/calendar-create.test.ts tests/shared-form-ui-v2.test.ts tests/calendar-important-dates.test.ts tests/aggregate-calendar.test.ts tests/calendar-refresh.test.ts` **151/151 PASS**；保留UUID/payload、冲突匹配、双提交/旧响应与Slice 3回归。未全量重跑Node，历史1048证据不归属本补丁。
- `npm run build`（含TypeScript）、`node --check tests/event-create.browser.mjs`、`git diff --check` PASS，既有chunk提示保留。

正常在途按钮在修复前为disabled，未离线复现实际可点击的正常路径；只证明提前展示会误导。成功路径保留新增后置权限复核及前后额外getUser，有串行耗时但没有Production计时，未声称本补丁使保存变快。未知状态仅在请求异常/复核失败且未确认结果后开放原始重试，不按等待时长猜测超时。未发布/未提交，诊断/private/tmp/calendar-create-wait-followup。

2026-10-29 — **Slice 4 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权本次13文件Commit、正常Push origin/main及既有Vercel Production。七份业务/测试指纹匹配，沿用全量Node1048/1048、相关46/46、WebKit/Chrome20+52项通过证据；业务无扩改。Production catalog未直接核验：无可用SQL连接工具，已安装Supabase CLI调用被系统SIGKILL，未读取数据库凭据或绕过登录。仓库UUID/schema/RLS/grant合同支持本实现；线上真实创建行为仍由用户验收，不宣称Production写入已验证。发布Source/资源/目标/Git结果见`/private/tmp/calendar-slice4-release/RELEASE_RECEIPT.md`，不预写部署成功。刷新/关闭重开不恢复意图，跨意图重复风险保留。Slice 4不提前关闭；Slices 2–3/Follow-up保持关闭、Slice 1暂缓、Slice 5未启动。下方LOCAL/未授权为历史。

## 2026-10-29 — v0.1.21 Slice 4 mounted-form Create Idempotency（LOCAL VERIFIED / READY FOR RELEASE）

- 全量 `node --test tests/*.test.ts tests/*.test.js`：**1048/1048 PASS**，无fail/skip。含新增26个create-intent用例，以及既有创建、编辑/删除、recurrence、Calendar REST/Realtime和Important Dates Snapshot回归。针对意图/真实EventSheet hook harness/共享表单 `node --test tests/event-create-intent.test.ts tests/calendar-create.test.ts tests/shared-form-ui-v2.test.ts`：46/46 PASS。
- WebKit/Chrome：**72/72 PASS（分轮）**。`tests/event-create.browser.mjs`最终20/20；相同业务源码下既有`calendar-realtime.browser.mjs`20/20、`calendar-snapshot.browser.mjs`8/8、`space-targets.browser.mjs`24/24。命令使用既有`PLAYWRIGHT_MODULE_PATH`及`node --test --test-concurrency=1`。新夹具是真实EventSheet/React StrictMode，只有Supabase I/O内存替身；envFile=false、所有网络拦截至127.0.0.1:5175，未使用真实登录或数据。
- 创建专项覆盖：普通/重复系列根正常创建、提交前明确拒绝、发送抛错/超时、服务端写入但响应丢失、同UUID原内容重试、同tick/并发、当前RLS可读且匹配/不可读/缺失/所有字段不匹配、原始归属核验、深拷贝recurrence、快速账号/Space往返及卸载后旧响应、权限变化、关闭警告取消保留/确认离开。精确读取限定Space+ID；不把23505直接当成功。
- 初轮浏览器发现WebKit取消原生关闭确认后焦点丢失，已修正为恢复表单标题焦点；真实DOM回归验证取消后Escape仍能再次警告。另一轮账号往返/卸载夹具未等React提交便释放响应，修正为等待实际DOM状态，未延长3秒超时或放宽断言。共享表单与旧创建测试更新为未知结果冻结并通过原始重试入口恢复，增加稳定UUID/完整payload等值断言。
- `npx tsc -b`、`npm run build`、新增Node/browser语法及`git diff --check` PASS；保留原有大chunk非阻塞提示。诊断日志位于`/private/tmp/calendar-slice4-local/`，非持久业务数据。未新增依赖、未改数据库/RLS/RPC/Realtime配置或其他项目。
- 兼容性仅核对仓库`supabase/schema.sql` events UUID默认、events INSERT/SELECT RLS、owner trigger和authenticated表级grant；没有Production catalog实测或真实RLS/网络故障验收。发布前执行环境对齐门禁，真实账号/iPhone PWA验收由用户完成。刷新、关闭重开持久恢复明确排除：确认关闭不能撤销可能已成功的写入，独立意图仍可能重复；不宣称彻底杜绝重复。

Slice 4未发布/未关闭；Slices 2–3 CLOSED / PASS、Follow-up CLOSED / ACCEPTED保持，Slice 1 DEFERRED、Slice 5 NOT STARTED。本轮禁止Commit/Push/Deploy。

2026-10-29 — **v0.1.21 Slice 3 CLOSED / PASS**。USER_REPORTED_PRODUCTION_PWA_ACCEPTANCE = PASS：用户在正式iPhone PWA确认日/周/月切换、范围未完整误报修复、完整快照后台更新提示修复及日历基本使用正常。交付含REST/Realtime解耦、Important Dates Snapshot范围包含/覆盖保留、完整快照静默刷新。最终业务发布b90b81b6eac5dcee85e084e3e123b41260bc97f7，Production7403767389 success、Source匹配、七项资源与Build逐字节一致，Supabase ximazjhxvmktpcdbypka。最终相关Node130/130、Browser28/28、TypeScript/Build/语法/diff PASS；历史全量1020/1020属于范围修复阶段，不是静默提示修改后全量重跑。用户无实际日程，真实非空日历MANUAL E2E NOT RUN；Realtime故障以自动化覆盖。v0.1.21整体IN PROGRESS，Slice 1 DEFERRED、Slice 2/Follow-up保持关闭；Slice 4仅获只读调查授权，Slices 4–5未实施。下方旧Pending为历史。

2026-10-29 — **静默刷新补丁 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权本次9文件Commit、正常Push origin/main及既有Vercel Production。业务仅CalendarImportantDates.tsx一行提示条件，源码/测试/已测试Build指纹匹配；沿用Node130/130、Browser28/28及TDD6项失败→通过证据。实际部署Source/状态、资源和Git结果由`/private/tmp/calendar-quiet-release-20261029/RELEASE_RECEIPT.md`记录，不预写成功。发布后用户在正式iPhone PWA复验已覆盖范围切换/返回静默、新范围仍提示未完成、基本刷新正常；真实非空数据未人工验收。Slice 3不提前关闭，Slice 2/Follow-up保持关闭，Slice 1暂缓，Slices 4–5未启动；下方旧本地未授权为历史。

## Calendar完整快照静默刷新 — LOCAL VERIFIED（2026-10-29）

用户确认已发布范围完整性修复有效；本补丁只在CalendarImportantDateStatus的“重要日更新中”条件加!calendarComplete。没有改请求、snapshot包含/替换/失效、编辑权限、Home或其他模块。已覆盖范围后台刷新静默，未覆盖范围和真实错误/重试继续明确显示。

TDD：四个空/非空往返用例及两个新增同范围focus刷新用例，修改前6/6失败；修改后相关Node130/130 PASS，命令为node --test tests/calendar-important-dates.test.ts tests/important-date-projection-flow.test.ts tests/important-date-projection-data.test.ts tests/calendar-refresh.test.ts tests/aggregate-calendar.test.ts。断言同范围focus恰有一次新读取、非空显示保留、失败提示与重试仍可见。原cold/失效、权限/成员/Space/filter/user/timezone、迟到响应/卸载、范围包含及REST/Realtime回归保持。

浏览器最终WebKit/Chrome28/28 PASS：PLAYWRIGHT_MODULE_PATH=<既有playwright缓存> node --test --test-concurrency=1 tests/calendar-snapshot.browser.mjs tests/calendar-realtime.browser.mjs。真实Calendar/React StrictMode与内存I/O，envFile=false/127.0.0.1:5175路由隔离；空/非空往返和重新挂载在pending时无更新提示，但未覆盖新范围仍显示更新及不完整提示；数据更新/删除与旧请求隔离、REST/Realtime继续通过。无fail/skip，不放宽3秒timeout。

node_modules/.bin/tsc -b、npm run build、两个修改测试文件的node --check、git diff --check PASS，仅既有bundle提示。未运行无必要的全量/发布操作。请求Hook/数据层与HEAD逐字节不变，正常revalidation没有被取消，不存在本轮新引入的请求调度。日志和指纹/private/tmp/calendar-quiet-refresh-20261029/。本补丁未部署，不声称Production或真实非空日历人工PASS。

2026-10-29 — **Snapshot范围补丁 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权已审核10文件Commit、正常Push origin/main及既有Vercel Production；四项源码/测试指纹保持，沿用Node128/128、全量1020/1020、Browser28/28证据。实际部署Source/状态及资源比对记`/private/tmp/calendar-snapshot-release-20261029/RELEASE_RECEIPT.md`，不预写部署成功。发布后仅用户在iPhone PWA确认日→周→日、月→周→月、已覆盖范围不误报未完整确认、新范围正常读取及刷新；允许正常后台更新提示，真实非空数据未人工验收。Slice 3不提前关闭，其他Slice状态保持；下方未授权/未发布为历史。

## Calendar Important Dates 范围补充修复 — LOCAL VERIFIED / READY FOR RELEASE（2026-10-29）

本地补丁尚未发布，Production仍为已知a9fd99ae / Slice 3 FINAL ACCEPTANCE PENDING。原REST/Realtime发布授权不适用于本补丁；没有真实账号/PWA/Production人工PASS声明。上轮只读RCA确认snapshot存在、空结果可保留，根因是view/边界全相等及子范围成功替换单槽，属于既有缺陷。

- RED：`node --test --test-name-pattern='Calendar covered round trip|Calendar contained success|Calendar covered failed|Calendar covered snapshot' tests/calendar-important-dates.test.ts`，新增7项中6项失败、Event/卸载保护1项通过；命中周/月包含和成功后覆盖收缩问题。
- GREEN相关：`node --test tests/calendar-important-dates.test.ts tests/important-date-projection-flow.test.ts tests/important-date-projection-data.test.ts tests/calendar-refresh.test.ts tests/aggregate-calendar.test.ts`，128/128 PASS；全量`node --test tests/*.test.ts tests/*.test.js`，1020/1020 PASS，无fail/skip。
- 覆盖：空/非空周→日→周、月→周→日→周→月（逐步真实成功与pending状态、恢复App-owned快照）；更新/删除为空替换当前区间、外侧展示及原覆盖保持；日→周/周→月/部分重叠/不相交仍未确认；失败与retry、A→B迟到读、membership/role/module/user/Space/filter/timezone/logout失效、卸载及Event不重复触发重要日读取。保留既有完整分页、候选条件、请求竞态及Slice 3解耦回归。
- Browser：`PLAYWRIGHT_MODULE_PATH=/Users/wp/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs node --test --test-concurrency=1 tests/calendar-snapshot.browser.mjs tests/calendar-realtime.browser.mjs`，最终WebKit/Chrome28/28 PASS（快照新增8+既有REST/Realtime20），无fail/skip；3秒timeout不变。新夹具使用真实React StrictMode、CurrentSpaceApp/投影/提示组件，仅canonical I/O内存替换；envFile=false、所有网络拦截到127.0.0.1:5175，无真实账号或Production请求。
- 首次Browser组合已有20项通过，新增夹具缺配置导出而未进入断言；补齐后新8/8及最终组合28/28 PASS，未降低断言。`node_modules/.bin/tsc -b`、`npm run build`、`node --check tests/calendar-snapshot.browser.mjs`、`node --check tests/calendar-important-dates.test.ts`、diff-check PASS；JSX由Vite编译/浏览器实际执行。仅既有大chunk提示。
- 源码/测试/Build指纹与日志存于/private/tmp/calendar-snapshot-fix-20261029/，发布前可比对。Build公开Supabase目标仍为已知Production主项目ximazjhxvmktpcdbypka；reader、权限/分页、App、Event hook、编辑适配器/服务端契约均未变，无新schema/RPC/Edge能力需求，不重复连接Production做数据库探针。

保留的行为：已覆盖范围可继续显示并在后台更新；范围外是最后已验证展示，不冒称本次子读取已刷新外部数据。未覆盖范围不能报0或假设完整，较大/不相交范围成功后仅记录实际读取范围；快照不授予编辑权。后续单独授权发布后，再由用户在PWA轻量复验日/周/月往返；本轮到此停止，不操作登录态或提前收口Slice 3。

## Slice 3 发布与最终验收边界（2026-10-28）

用户报告本地日历基本操作正常，并明确授权发布已测试10文件范围；下方“本地人工尚未执行/未授权发布”为历史检查点。四项源码/测试指纹在本轮锁定并复核，重新`npm run build`与已测试Build逐字节一致，TypeScript、语法、diff-check及官方生产依赖audit0通过；沿用全量Node1013/1013、WebKit/Chrome96/96及修复前13项失败/修复后通过证据，不改代码或放宽测试。

发布结果由`/private/tmp/calendar-v0121-slice3-release-20261028/RELEASE_RECEIPT.md`记录：必须Vercel Production Source精确匹配本次Commit且success，正式HTML/JS/CSS/manifest/SW/两个图标与本地Build逐字节比对，公开Supabase目标仍为ximazjhxvmktpcdbypka。API/成员/分页/保存适配器与已验收基线保持，无新增后台能力要求；不查询Production业务数据，不重跑数据库探针。

Production用户最终验收PENDING：仅正常打开日历、日期/月切换、刷新无异常。用户无实际日程，真实非空数据MANUAL NOT RUN；Realtime断线/超时/重连及多数据分页继续AUTOMATED PASS，不要求线上故障注入。部署成功不等于Slice 3 CLOSED / PASS。

## v0.1.21 Slice 3 — LOCAL VERIFIED / READY FOR USER ACCEPTANCE（2026-10-28）

仅前端日历读取控制流修复，未Commit/Push/Deploy；不把以下离线自动化记为真实账号、Production或真机PASS。Slice 2及Follow-up关闭结论保持。

- RED：`node --test --test-name-pattern='Calendar (REST starts|CHANNEL_ERROR during|TIMED_OUT during|CLOSED during|disconnected|each recovered|offline pending|Event disconnect keeps)' tests/calendar-important-dates.test.ts`，12新增+1修改用例在修复前13/13失败，均命中读取/资格控制流缺陷。
- GREEN：`node --test tests/calendar-refresh.test.ts tests/aggregate-calendar.test.ts tests/calendar-important-dates.test.ts`，96/96 PASS。保留既有完整分页、跨Space、recurrence及A1→B→A2/迟到读/成员失效保护，新增未订阅/部分订阅、三种错误、读取途中断线仍采用有效结果、断线保存刷新/重试、REST真失败、逐频道补偿/重复通知去重、离线权限/账号/Space/logout/unmount边界。旧reconnect用例仅按新目标允许断线前已核实的canonical继续确认；仍明确断言补偿读取未完成时不能使用旧快照打开编辑器。
- 全量：`node --test tests/*.test.ts tests/*.test.js`，1013/1013 PASS，无fail/skip。
- 浏览器：`PLAYWRIGHT_MODULE_PATH=/Users/wp/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs node --test --test-concurrency=1 tests/calendar-realtime.browser.mjs tests/space-filters.browser.mjs tests/space-targets.browser.mjs tests/ui-consistency.browser.mjs`，WebKit/Chrome共96/96 PASS（新增20+既有76），无fail/skip；保留3秒交互超时。新fixture为真实React StrictMode、useCalendarEvents、readAggregateCalendar与readSpaceMembers，只有Supabase边界为内存数据，envFile=false，所有请求拦截到127.0.0.1:5175。验证第二页来源、canonical重复例外、无连接/断线/重连/正常实时变更及权限边界，pageerror为空；不验证真实RLS或服务端消息投递。
- `node_modules/.bin/tsc -b`、`npm run build`、`node --check tests/calendar-realtime.browser.mjs`、`node --check tests/calendar-important-dates.test.ts`、`git diff --check` PASS。仅既有大chunk提示。新JSX夹具由Vite编译及两引擎实际执行验证。
- 初次浏览器运行先因沙箱启动受限，再因新增fixture过早读取window.calendarFixture导致启动超时；修复fixture模块初始化次序后冷启动2/2及完整96/96 PASS，未改产品来迎合夹具或降低断言。日志在/private/tmp/calendar-v0121-slice3-local-20261028/。

环境对齐：新Build公开Supabase目标为既有Production主项目ximazjhxvmktpcdbypka；supabase配置、aggregate reader、space-members、App保存/调用、公共读取循环和request guard均与已验收66d024d6业务树逐字节一致，无新表/RPC/Edge能力需求。本轮复用既有Production基线能力与验收证据，不执行live数据库探针、不更改后端；本地5175监听进程来自当前仓库。

用户本地验收（尚未执行，Codex不驱动登录态）：
1. 自行在本地5175登录，查看日/周/月、Space筛选、普通/重复日程及原有编辑流程。
2. 如能安全模拟“仅WebSocket不可用、REST仍可用”，确认仍能加载/重试/保存后刷新，单独显示同步异常；全网断线不能作为REST可用的对照。
3. 恢复实时连接，确认补偿读取及另一会话的后续变更正常；真实无权/退出/Space切换不得显示或授权旧数据。难以人工安全模拟的故障边界保留上述自动化证据，不强行操作Production配置。

本地人工通过后再决定单独授权Git/Production发布；目前不关闭Slice 3，不启动其他Slice。

2026-10-28 — **独立 Review UI/UX Follow-up = CLOSED / ACCEPTED（按实际验收范围收口）**。用户确认最终 Production 视觉满意并明确结束本轮，不再追加人工验收。阅读页右滑返回由用户真机验证 PASS；最终“标记已填写”的位置、字号、布局获视觉确认，阅读页与编辑页两个入口保留。编辑态右滑、dirty 取消四字段保留/确认离开、阅读态标记/已完成去重及旧 revision 拒绝等未逐项真机检查，记录为 AUTOMATED PASS / MANUAL NOT RUN，不冒称人工 PASS，且不再作为本轮待验收阻塞。

已发布业务基线 `412ad4f8c5ac3ce13df7d46f6a9d8f2d2890269b`；Vercel Production `7379031279` success、Source 匹配，HTML/JS/CSS/manifest/SW/两个图标 7/7 与最终 Build 逐字节一致。既有 Node1000/1000、WebKit/Chrome46/46及最终布局针对性 Node31/31、WebKit/Chrome39/39、TypeScript/Build PASS 证据沿用，本次仅治理，不重跑业务或数据库。

v0.1.21 整体 IN PROGRESS；Slice 2 CLOSED / PASS、Slice 1 DEFERRED 保持。Slice 3 仅获只读调查授权，尚未实施；Slices 4–5 NOT STARTED。不新建版本条目。下方 Follow-up 的 LOCAL/PENDING/未发布及人工验收清单均为历史检查点，由本次范围收口接续。

2026-10-28 — 用户确认最终视觉满意并明确授权正常Commit/Push origin/main及Vercel Production：阅读页“标记已填写”在填写状态右侧，无边框/色块、至少44px触摸高；卡片下独立编辑入口保留，两项字号字重一致且低于区域标题，编辑页保留原入口。只发布最终布局，旧实心/描边方案已否决。视觉确认不等于正式PWA功能验收；Follow-up保持PWA ACCEPTANCE PENDING，Slice 2 CLOSED / PASS、Slice 1 DEFERRED、Slices 3–5未开始。无数据库/权限/Realtime/手势或保存逻辑变更。实际部署Source/状态/资源结果由/private/tmp/calendar-review-final-release-20261028/RELEASE_RECEIPT.md确认，不预写成功。

下方LOCAL/未授权/视觉PENDING为历史检查点，由本轮视觉确认及发布授权接续；未扩写功能人工验收PASS。

2026-10-28 — 回顾阅读页最终操作布局仅本地：用户否决实心/描边方案，现“标记已填写”为本人填写状态右侧轻量文字操作（无边框/色块，至少44px触摸高），编辑入口独立保留卡片下方；两项沿用text-ui-meta/font-ui-semibold，小于区域标题。编辑页入口及所有保存、revision、权限、右滑逻辑保持。上一轮文案与相关测试保留，不Commit/Push/Deploy；Slice 2仍CLOSED / PASS，独立Follow-up视觉及完整PWA人工验收PENDING。 针对性Node31/31、WebKit/Chrome39/39、TypeScript/Build、语法/diff-check PASS（无fail/skip）；窄屏320/375/390/430及桌面1024验证状态行坐标无重叠、字体字重一致、透明背景/0描边与触摸高，保留旧revision/四字段冲突回归。已查看WebKit390截图；375/390/430两引擎实际组件合成数据截图及日志在/private/tmp/calendar-review-status-action-20261028/，不冒称真实账号或iPhone设备截图。旧描边方案为已否决历史，既有bundle警告保留。

2026-10-28 — 回顾按钮微调仅本地：阅读页完成操作改现有灰绿色轻量描边，与编辑入口同字体/触摸高度/对齐；阅读与编辑均显示“标记已填写”，保留两处入口及原已填写隐藏规则。无业务、右滑、SQL/RPC/权限变更，不Commit/Push/Deploy。Follow-up仍待用户验收，Slice 2 CLOSED / PASS保持。 针对性Node26/26、WebKit/Chrome35/35、TypeScript/Build、语法/diff-check PASS；新增描边/字号/高度token断言，沿用原冲突/草稿用例，仅同步按钮定位文案。实际查看WebKit430截图；iPhone/PWA本次视觉人工验收PENDING。日志在/private/tmp/calendar-review-button-20261028/；既有bundle提示保留，未运行无关全量测试。

2026-10-28 — 独立Review UI/UX Follow-up正式发布获授权；本地iPhone Safari仅阅读态左缘右滑由用户确认PASS。编辑态、dirty取消四字段保留/确认离开、阅读态标记/已完成去重及旧revision拒绝均待正式PWA人工验收。Node1000/1000、WebKit/Chrome46/46证据及代码指纹保持，不以自动化代替真机。仅原两项前端，正常Commit/Push和既有Vercel Production；部署Source/状态/七项资源结果见/private/tmp/calendar-review-ux-release-20261028/RELEASE_RECEIPT.md，不预写部署成功。无数据库操作；Slice 2 CLOSED / PASS、Slice 1 DEFERRED、Slices 3–5未开始保持。

下方本地未授权/未部署为历史检查点，由本轮授权接续；Follow-up不提前CLOSED。

## 独立Review UI/UX follow-up — LOCAL VERIFIED / USER ACCEPTANCE PENDING（2026-10-28）

本次仅详情右滑返回与阅读态本人完成入口；已关闭的v0.1.21 Slice 2和v0.1.20结论保持，不包含其他Slice、默认Space或Realtime调整。

- `node --test tests/*.test.ts tests/*.test.js`：1000/1000 PASS，无fail/skip；新增4项编辑器行为测试。TDD原3项阅读态失败→通过，另1项同步忙态通知先红后绿。直接Entry/数据/交互集25/25通过；最终全量包含同一组测试。
- `PLAYWRIGHT_MODULE_PATH=<existing cached playwright> REVIEW_UX_ARTIFACTS=/private/tmp/calendar-review-ux-20261028/browser REVIEW_CONFLICT_ARTIFACTS=/private/tmp/calendar-review-ux-20261028/conflict SPACES_SWIPE_ARTIFACTS=/private/tmp/calendar-review-ux-20261028/spaces node --test --test-concurrency=1 tests/review-ux.browser.mjs tests/review-conflict.browser.mjs tests/spaces-swipe.browser.mjs`：46/46 PASS，无fail/skip（新21 + 原冲突14 + 原Space手势11）。envFile=false、真实组件/Hook和内存I/O边界，全部请求拦截为127.0.0.1:5175夹具，无真实账号/Production调用。
- 新用例：阅读与未改编辑右滑返回；有修改时取消保留四字段/确认离开/顶部返回同规则；垂直/反向/短距/鼠标/取消/textarea排除，日期/删除模态阻止父级手势；请求忙时阻止返回/编辑；320/430/1024无横溢、44px按钮及键盘触发；本人阅读直接标记、空白/已完成无重复按钮、Personal可用、对方只读；旧revision失败、不接受新稿、不自动重试，确认载入后使用新revision。
- Chrome增加原生CDP左边缘触摸返回检查；WebKit使用真实DOM合成PointerEvent，不替代iPhone原生边缘/系统手势、软键盘或PWA验收。新旧组件pageerror均为空。已查看WebKit/Chrome 430px阅读截图，沿用既有视觉样式。
- 测试过程保留：新用例修复前8/8选中浏览器检查失败；首轮19/21两处同名阅读区定位歧义，仅精确限定原稿区域；联合45/46发现父页effect忙态延迟，修为事件内同步通知，补红灯测试后最终46/46通过。未放宽断言、3秒timeout或删除失败用例。
- `npm run build`含TypeScript/Vite PASS，既有chunk>500KB提示保留；`node --check tests/review-ux.browser.mjs`、`git diff --check` PASS。SQL、数据请求模块和shared gesture核心与已验收版本相同，无新依赖/后端操作。

环境Gate：Build公开目标仅ximazjhxvmktpcdbypka.supabase.co；继续使用已完成Production验收的mark_my_review_filled(uuid,bigint)及保存签名，expected revision仍必填。依据既有Patch/Postflight/缓存和用户验收证据，不冒称本轮重新查询生产。预览固定5175，本轮未部署；正式installed PWA仍是旧UI。

用户最小人工验收（Codex不操作登录会话）：
1. 同Wi-Fi iPhone Safari打开本地5175并自行登录，阅读态与未改编辑态从左边缘右滑返回历史；垂直滚动/textarea输入不误返回。
2. 四字段作未保存修改，右滑取消后完整保留，再明确确认离开；顶部返回继续同规则。
3. 本人已保存草稿在阅读态直接“我已填写”，重入状态正确；空白/已填写无重复完成动作，对方无可写入口。
4. 同账号两个会话同一回顾：A编辑保存新版本，B旧阅读页直接标记必须冲突且不把A新内容标完成；查看最新只读、取消载入保留、确认载入后可标当前版本。抽查原编辑保存/四字段冲突保留。
5. 已安装Production PWA的新手势/按钮在另行授权发布后验证；本轮本地自动化不声明真机/PWA通过，不要求当前Production PWA已显示未发布改动。

## v0.1.21 Slice 2 — CLOSED / PASS（2026-10-28，用户Production真实验收）

用户明确确认以下全部PASS；由用户在真实Production执行并报告，Codex未驱动登录、OTP或真实账号会话，不扩写为其他未执行场景通过：

- PWA正常登录、打开回顾；四项草稿保存成功，重新进入完整保留。
- 共享空间双方“我已填写”状态正确，双方各自填写、状态独立。
- 同账号两个会话编辑同一回顾，先保存后的旧稿请求正确被拒绝，不能覆盖新内容；冲突四字段完整保留。
- 查看服务器最新内容不覆盖当前草稿；取消重新载入保持草稿；只有用户明确确认后才替换为服务器最新内容。
- 日历、任务、清单、重要日及空间管理抽查正常。

已验收功能发布Commit `069f6fe5e22356991ee4eda2d409f6a100886ff8`。Vercel官方集成Production7374948037 success、Source一致；正式HTML/JS/CSS/manifest/SW/两个图标7/7与Build逐字节一致，Supabase公开目标ximazjhxvmktpcdbypka。Production唯一Patch、03 Postflight、04 Negative Probes 4/4、真实匿名PostgREST Schema Cache 4/4均已由用户确认PASS。最后代码Node996/996、离线WebKit/Chrome14/14、TypeScript/Build/diff-check PASS，既有bundle提示非阻塞。

判定：**Slice 2 CLOSED / PASS，解除本次Review写入维护，恢复正常使用。** v0.1.21整体未完成，Slice 1 DEFERRED，Slices 3–5 NOT STARTED；v0.1.20 CLOSED / PASS保持。BACKLOG中的回顾边缘返回/完成入口为独立UI/UX待办；默认空间待产品讨论、状态短延迟接受并观察，不算并发保护失败。

本次仅docs收口：检查文档差异、`git diff --check`、非治理文件指纹和既有Push Gate，不重跑Node/浏览器/Build或数据库。治理Push若触发自动部署，仅核对成功/Source及已验收资源保持，不因治理SHA变化要求重复整轮真机验收；结果存仓库外closeout-20261028回执。下方USER ACCEPTANCE PENDING/维护等均为历史检查点，由本节最终验收接续。

## v0.1.21 Slice2 — Authorized Production Frontend Release（2026-10-28）

用户确认：Production主项目ximazjhxvmktpcdbypka，唯一前向Patch/03 Postflight/04负向探针4/4及真实匿名PostgREST新签名识别4/4均PASS。上述Production操作与结果由用户提供，Codex不重跑数据库或HTTP探针、不继承真实登录态。用户已保留草稿并暂停Review编辑，已明确授权本轮Commit/正常Push origin/main/既有Vercel Production及验证。

本轮重新核验main/HEAD/远端main=608fcd1，原17 modified+5 untracked；按先前记录的原始SHA，16个业务代码/SQL/测试字节全部一致。旧临时READINESS_REPORT不存在，改用保留治理记录及对话中的原始指纹并重跑必要验证，不把缺失的旧报告当作本轮证据。

- `node --test tests/*.test.ts tests/*.test.js`：996/996 PASS，无fail/skip。
- WebKit/Chrome既有review-conflict.browser.mjs：14/14 PASS，六视口及冲突四字段保留、只读最新、取消/接受确认、旧标记及读取失败恢复；envFile=false、全部请求由离线夹具拦截，无真实账号/Production数据调用。
- `npm run build`含TypeScript/Vite PASS；原chunk>500KB提示保留。源码/SQL/测试未改、无新依赖，不重复数据库测试或Patch。
- 发布前检查包含准确22文件范围、显式暂存、秘密格式扫描（仅报告结果不打印值）、原始指纹及canonical/Patch对齐，正常Project State Push Gate；提交带唯一Project-State-Review: updated。不得跳hook/force。

发布验证必须有Git实际回执、Vercel Production成功与Source SHA、正式域名HTML/hashed JS/CSS/manifest/SW及后端一致性证据；不能单凭Push或HTTP200宣布上线。执行结果存`/private/tmp/calendar-v0121-slice2-release-20261028/RELEASE_RECEIPT.md`及同目录JSON/日志，失败明确HOLD，不用未发生的结果修改历史。

验证通过后停USER ACCEPTANCE CHECKPOINT：用户关闭旧标签及PWA运行时、联网重开；iPhone Safari/installed PWA登录与正常访问；正常保存后重新进入正确、标记与状态正常；同账号两个会话同一entry同一基线，A先保存后B保存冲突且不能覆盖A；B四字段保留，查看最新只读、取消载入不清稿、明确确认才替换；双方独立填写互不覆盖，并抽查其他主要模块。Codex不驱动这些登录会话。真实验收PENDING前仍保持维护，不通知其他成员恢复写入、不标Slice2 CLOSED/PASS，不启动其他Slice。以下旧阶段为历史。

## v0.1.21 Slice 2 — Schema Cache / Frontend Release Readiness（2026-10-19）

**FRONTEND PREPARATION READY / WRITE ACCEPTANCE HOLD**。用户报告Production主项目`ximazjhxvmktpcdbypka`：01 Precheck两次PASS、02唯一Patch SQL Editor成功、03函数/ACL/结构/非正文元数据指纹PASS、04负向探针4/4预期P0001。Codex未重新执行或独立读取这些Production SQL结果；PostgREST缓存尚未独立核实，兼容前端未部署。下节2026-10-17为历史本地实施证据。

本轮必要验证：
- 开工HEAD608fcd1、17 modified+5 untracked，22文件与实施证据逐一一致。重新运行`node --test tests/*.test.ts tests/*.test.js`：996/996 PASS；`npm run build`含TypeScript：PASS，原chunk>500KB提示保留。
- 既有`tests/review-conflict.browser.mjs`：WebKit/Chrome14/14 PASS，网络全部拦截为离线夹具，envFile=false，不登录、不连接Production；覆盖六宽度、冲突四字段保留、只读查看、确认取消/接受、重载后新baseline保存、过期标记及读取失败保留。初次sandbox WebKit启动abort导致before hook失败，正常进程权限下完整重跑通过；未改应用/测试、断言或超时。
- 匿名新签名探针只取Build中的公开publishable配置，不读.env或真实Session，不索取/输出key。目标host严格匹配确认项目，两个新签名均仅NULL Review ID；负对照添加不认识参数。预期负对照PGRST202，正确参数42501且为具体函数EXECUTE拒绝，才证明新具名签名经PostgREST识别。不会用任意401/403、SQL catalog或仅NOTIFY当缓存证据。
- 实际一次传输尝试在DNS阶段ENOTFOUND，HTTP响应0；状态NOT VERIFIED，没有更换通道/重复SQL或制造业务行。工具最初只识别legacy anon格式，在任何网络请求前发现实际是publishable，按官方apikey用法兼容后才进行这次传输。无需用户提供密钥；可在正常网络使用外部脚本再核实。
- 复审范围仍为Slice2三个前端文件、canonical/唯一前向Patch及直接测试；锁/参与者权限、本人entry版本独立、旧接口拒绝、草稿保留/确认机制不变。无业务代码/SQL/测试/依赖变更；本轮仅必要治理状态刷新。无需重跑数据库Patch或无关全量浏览器测试。

最短后续顺序：
1. 在可用网络执行仓库外匿名路由探针，取得两个新签名识别+anon拒绝与各自负对照；若无法取得，缓存维持NOT VERIFIED，真实写入验收HOLD；按用户明确允许的后续发布验收安排，可以先申请并发布兼容构建，但必须在任何真实保存前取得签名识别证据。原SQL负向探针不能替代HTTP结果。
2. 优先在发布前完成缓存核验和只读登录预检；若缓存核验留到后续授权的发布验收，则先在兼容Production构建匿名核验通过，再登录。目标/接口能力对齐后，用户自行在`http://127.0.0.1:5175`真实浏览器登录，进行读取/本人编辑入口/权限的最小预检，不保存或标记；遵守用户“暂停Review写入直到兼容前端发布”的最新指示。Codex不继承登录态。必要时后续授权验收可由用户用现有登录客户端、NULL Review ID负向请求确认两新签名，成功应P0001/Actor and review are required；PGRST202/203、网络或认证错误均不能PASS，不能先进行真实保存。
3. 用户另行授权Commit/正常Push和既有Vercel发布；先Project State gate及单一review trailer，再核对Production Source SHA、HTML/hashed JS/CSS/manifest/SW与该Build、后台目标和新参数一致。执行只读Post-Push freshness review；不得跳hook/force/顺带执行数据库操作。
4. 用户保留旧输入，关闭所有旧标签及installed PWA运行时，联网重开；不默认清站点数据/卸载，Push通知focus旧窗口不等于更新。之后由用户进行正常保存/标记、同账号两设备同基线先保存成功后保存冲突、四字段保留、查看只读/取消/确认载入、双方独立填写及Personal/历史日期状态抽查。不得把本地离线自动测试当真机验收。
5. 用户确认后才解除维护并决定Slice2收口；失败继续保留输入/服务端数据，修复兼容前端或另审前向纠正，不恢复旧无条件RPC、不重跑Patch。当前无Commit/Push/Deploy授权、不关闭Slice2、不进入Slice3。

外部证据：`/private/tmp/calendar-v0121-slice2-frontend-ready/`（node.log、build.log、browser-confirmed.log、cache-result.json、cache-probe.mjs、cache-probe-browser.js及READINESS_REPORT.md）。PostgREST错误判定依据[官方错误文档](https://docs.postgrest.org/en/stable/references/errors.html)，publishable无登录对应anon且只使用apikey头，见[Supabase官方说明](https://supabase.com/docs/guides/getting-started/api-keys)。

## v0.1.21 Slice 2 — LOCAL VERIFIED / REVIEW PENDING（2026-10-17）

本轮仅本地代码/前向Patch/隔离测试；Production及真实账号未操作，v0.1.20 CLOSED / PASS保持，Slice1 DEFERRED/POTENTIAL/NOT VERIFIED。

- Node：直接21/21（数据参数、错误分类、真实组件handlers/effects）；最终全量 `node --test tests/*.test.ts tests/*.test.js` **996/996 PASS**，无失败/skip。先RED验证缺expected/冲突提示/恢复能力，再GREEN；保留旧测试业务断言。
- DB：`python3 -B supabase/tests/review_entry_conflict_local.py`，只创建本轮review_cas_upgrade/fresh随机临时库。HEAD旧schema→新Patch与canonical全新建库两路径，各39聚焦+117 foundation+41 chronology+19 delete =216项，共432项PASS；代表历史entry全行指纹不变、四签名函数及ACL一致、重复Patch拒绝。原三份pgTAP回归仅补当前本人expected参数，历史Patch未改。
- 双会话：两路径各6个实际观察到advisory wait及pg_blocking_pids的顺序，共12/12；同字段、不同字段（两设备同一基线分别改focus/progress）、过期相同payload及save后stale mark拒绝；双方各写自己的entry、mark后同内容版本save成功。完整提交顺序/最终字段/revision/filled记录在database.log。旧版--red仅证实checked接口不存在，不冒称旧版覆盖路径已双会话复现。
- 本地API：复用已缓存PostgREST v14.5镜像、仅回环监听及本轮临时库；只用生成的合成JWT/临时login角色，auth.uid测试支持兼容真实request.jwt.claims。8/8具名HTTP调用PASS：新保存/no-op/标记200，旧签名/过期/NULL400，含正确中文旧客户端提示。应用角色无额外表写权限；未读取容器环境/真实密钥。API容器、合成role、临时库均已清理。另复跑更新后的review_delete_local.py，双路径各177项与各3个delete/save、revoke/delete、delete/create串行顺序通过。脚本rpc-routing.py与日志在外部证据目录。
- 浏览器：`PLAYWRIGHT_MODULE_PATH=<既有缓存>/playwright/index.mjs REVIEW_CONFLICT_ARTIFACTS=/private/tmp/calendar-v0121-slice2-implementation/browser node --test tests/review-conflict.browser.mjs`，WebKit/Chrome共14/14 PASS。320/375/430/768/1024/1440无横向溢出；真实React编辑器+真实data adapter，只有Supabase边界使用合成服务端，全部网络拦截在127.0.0.1:5175夹具。冲突四字段保留、只读查看不改输入、保存/标记禁用、原生确认拒绝/接受、手动重新编辑后新基线提交、stale mark与读失败保留均覆盖。375px截图已查看。
- 原Review创建/日期/短Sheet/键盘回归：`node --test --test-name-pattern='Review' tests/ui-consistency.browser.mjs`，双引擎10/10 PASS。未声称重跑其他无关浏览器用例。
- 初次浏览器sandbox启动WebKit abort，按授权在本机正常进程权限下运行；首轮定位器同时命中只读div和textarea，修为role=textbox限定后14/14，不改应用断言/超时、不删除用例。
- `npm run build`含TypeScript与Vite PASS；原>500KB chunk提示保留。新browser mjs `node --check`、新/更新Python内存compile及diff-check PASS。Python编译产生的本轮pycache已移到外部证据目录，未删除用户文件。测试夹具补强时一次缩进错误在运行前被Python拒绝，未创建数据库；修正后重新跑最终完整DB路径，不将该次计为PASS。

发布门禁与人工验收（本轮不执行）：构建产物确认当前目标仍为远端Supabase，不能把现有5175当隔离后端；浏览器测试没有访问该目标。新Patch尚未部署，禁止用户此时用连接Production的本地前端试新RPC。先由用户与ChatGPT审核，再单独授权只读Production preflight及维护窗口/前向Patch；先保留旧标签未保存输入，后端postflight/新签名与实际目标对齐后，用户再用兼容本地前端做同账号两设备/双方独立填写/Personal/历史日期与四状态人工验收；通过后另行授权Git与前端发布，最后刷新旧标签/PWA并做正式验收。旧PWA在Patch后、兼容前端上线前不能保存/标记，必须事先说明这一写入中断。

回退：不恢复旧无条件写RPC，不回滚或编辑已应用的Production Patch，不删历史数据。若发布后有缺陷，先保持拒绝写入/只读、保留客户端输入，用审查过的前向修正；旧前端回滚不能恢复安全写入，只能临时只读。真实手机/电脑/PWA、真实A/B和Production结果均NOT RUN，本地自动测试不能替代。

## v0.1.20 最终验收 — 2026-10-16 CLOSED / PASS

用户明确确认以下两组检查均由本人在**已安装的正式 iPhone Production PWA**中完成并全部 PASS，不是 Codex 自动化或模拟验收：

1. 整轮 UI/UX 六项：首页三个板块标题；四模块标题/空状态/次级折叠入口；功能中心简洁化；回顾新建/修改日期贴底与关闭；空间管理/详情右滑；通知及登录视觉。
2. Space 补充六项：日历新建自定义菜单；任务新建自定义菜单；清单新建自定义菜单；重要日新建自定义菜单；首页快捷新建；菜单切换/选中回显/取消/关闭。

- Local automated tests = PASS；user local iPhone Safari acceptance = PASS；Production deployment/source/assets verification = PASS；user Production iPhone PWA acceptance = PASS。v0.1.20定义的全域UI/UX及Space补充范围完成，无阻塞验收项。
- 最终业务代码 `b021a41d4d02543e565a121ba6a8cdb17c988361`：Node990/990、WebKit/Chrome105/105、TypeScript/Production Build、脚本语法/diff-check PASS；Production Deployment7114613389 / Vercel jcaKrzrRQuptpwkHUGi2P8Udey2U success，Source匹配，HTML/JS/CSS/manifest/SW/图标7项与Build逐字节一致，无登录375/430 smoke PASS。此前e70c66f整轮六项PASS保留，完整发布证据 `/private/tmp/calendar-space-release/`。
- 本次docs-only不重跑Node/浏览器/Build、不新写代码测试；检查文档差异、状态一致性、diff-check及现有Project State Push Gate。治理Push若自动部署，仅核对治理Source/成功/应用树不变及静态资源一致，不将部署SHA变化当功能变化，不重复要求用户整轮PWA验收。核验记录 `/private/tmp/calendar-v020-closeout/`。
- 不扩写未执行的其他业务、安全、Push、Realtime、多账号或跨平台边界为PASS。旧日历来源“我的空间”文案、已有bundle提示非阻塞；独立工程稳定性审查尚未启动。下方Pending/Local Only为历史检查点，已由本节最终验收接续，不再作为当前待验收。

## 创建表单 Space 发布前最终集成 — 2026-10-16 LOCAL ALL PASS / PRODUCTION PWA PENDING

- 用户确认四模块新建及首页快捷新建五项本地iPhone Safari PASS，接续下方本补充旧Local Pending；此前六项正式PWA PASS保持，本次新增控件正式PWA仍PENDING。
- 最终源码 `node --test tests/*.test.ts tests/*.test.js` **990/990 PASS**；`PLAYWRIGHT_MODULE_PATH=... SPACE_TARGET_ARTIFACTS=... UI_CONSISTENCY_ARTIFACTS=... SPACE_FILTER_ARTIFACTS=... SPACES_SWIPE_ARTIFACTS=... node --test --test-concurrency=1 tests/*.browser.mjs` **105/105 PASS**（包括最后Chevron修正），无fail/skip。沿用原3秒交互timeout；本次完整运行无失败，无应用/测试实现修改。
- 范围包括四创建/提交ID/草稿/忙态/默认/资格/编辑只读、375/430长名/滚动/上下定位/短高、菜单Tab/Escape/IME/外点/恢复/清理、顶部筛选/创建默认、Review贴底、空间手势及原UI/登录通知/删除。首页真实HomePage12/12及并排截图与最终源码一致，复用此前证据，不冒称本轮重跑首页12项。
- `npm run build`含tsc/Production Build PASS；既有chunk>500KB提示非阻塞；所有browser mjs及现有hook语法、`git diff --check` PASS；`npm audit --omit=dev --registry=https://registry.npmjs.org --json`生产依赖漏洞0，不更改依赖。发布前正式7项资源和公开配置一致，能力契约未改。
- 发布及资产证据独立保存在 `/private/tmp/calendar-space-release/`：node.log/browser.log/build.log/audit.json/review.json、forms/ui/filters/spaces截图测量、pre/post静态核验。提交前Production release/PWA为PENDING；最终Source及HTTP/资产成功不代替正式登录验收。
- 最少正式验收：已安装iPhone PWA刷新/关闭重开，四模块各打开新建选择Space并检查回显/取消/关闭，抽查首页快捷及多Space菜单滚动。无需真实保存/删除，不重验此前六项；不驱动或继承用户登录态，不提前最终CLOSED/PASS。

## 表单 Space 选择器 — 2026-10-16 LOCAL ONLY / USER SAFARI PENDING

- 用户已确认 e70c66f 对应此前六项正式 iPhone PWA PASS；本补充不覆盖或撤销该事实。四类创建控件原 native select，编辑没有可迁移 Space picker，Review 没有表单 Space 控件。完整真实入口/源文件检查矩阵见 `/private/tmp/calendar-space-targets/REPORT.md`。
- `node --test tests/*.test.ts tests/*.test.js` 990/990 PASS，无删除业务用例/skip；旧原生 option 断言换实际 button/业务 options，组件 hooks 仅注入受测父级，菜单使用真实 React。此前992→990旧Calendar Sheet替换历史不变，本轮990保持。
- `PLAYWRIGHT_MODULE_PATH=... SPACE_TARGET_ARTIFACTS=/private/tmp/calendar-space-targets/verified UI_CONSISTENCY_ARTIFACTS=... SPACE_FILTER_ARTIFACTS=... SPACES_SWIPE_ARTIFACTS=... node --test --test-concurrency=1 tests/*.browser.mjs` 105/105 PASS，无失败/跳过（原81+表单24）。保留原三秒交互超时，不放宽或删除触摸断言。真实组件/WebKit+Chrome/375+430：四创建、编辑只读、单/多 Space、实际名称、disabled、异步资格失效、快速切换、真实保存 space_id/草稿/忙态、同项不重置受众/分配、内外点击、焦点/Tab/IME/Escape、取消重开、监听清理、长名、多选项滚动、低字段向上展开、短视口与父层滚动。已有顶部筛选26项、Review贴底、Space手势、Auth/通知/删除等全部原回归保持。
- 最终箭头修正增量：`node --test --test-concurrency=1 tests/space-targets.browser.mjs tests/space-filters.browser.mjs` 50/50 PASS（表单24+顶部26），含 computed background-image/16px尺寸/right16 实测。最终 `npm run build`（tsc+Vite）、两mjs语法、diff-check PASS；首页额外12场景及所有并排图已按最终CSS刷新。全量105为该单条CSS修正前有效集成证据，50为修正后直接回归，不声称重复跑两次全量。
- 原 HomePage 真实快捷入口另外 WebKit/Chrome×375/430×日程/任务/重要日12/12 PASS：个人默认→选择共享→取消；模块页创建覆盖在原 space-filters 浏览器测试内，检查页面 filter 未被表单 ownership 选择改动。清单无首页快捷创建，不虚构入口。临时 Home 检查脚本及结果 home-entry.mjs/home-entry/results.json。
- 截图实际查看创建375/430并排与长名/只读编辑等；trigger16px/400/24行高、44px高、padding0 48 0 12、border1/radius12，选项16px/选中600/灰绿反馈；375 menu343宽、430最大384，max320高，Sheet内portal不裁切/遮挡。长名菜单全文换行、trigger省略且无障碍名完整；native日期/时间不变。箭头截图缺口另以 WebKit RED 证实后仅改背景颜色写法，增量结果见下方追加记录。
- `npm run build`含TypeScript PASS，既有chunk>500KB非阻塞；两 .browser.mjs `node --check`、diff-check PASS。JSX由真实Vite fixture build及双引擎执行验证，Node --check不支持.jsx扩展，不作为JSX语法判据。
- Readiness：当前5175源码及LAN HTTP200；公开目标/publishable客户端/VAPID与已验收Production构建一致，src/lib/Supabase/依赖/配置及已验收App/Task/Home/Review/Space源码未改，既有schema/RPC/Edge契约无需新增。未调用真实账号或Production API，详情 readiness.json。
- 用户最小本地检查：同Wi-Fi iPhone Safari打开电脑LAN:5175，四模块各开新建选择另一Space/回显/取消；有长名称/多选项时内部滚动并点外部；抽查首页快捷新建及编辑归属只读。无需保存、删除数据或重做已PASS六项。软键盘/原生手指滚动/动态浏览器栏/设备safe area由真机确认，自动化不冒充真机PASS。未提交发布，等待本地验收。

## 全域UX最终发布前集成 — 2026-10-16 LOCAL ALL PASS / PRODUCTION PWA PENDING

- 用户已确认本轮全部本地iPhone Safari PASS，接续下方所有局部Local Pending；Production release提交前PENDING，正式installed PWA验收PENDING。发布后的Source/资源/真实状态以本次独立发布核验报告为准。
- `node --test tests/*.test.ts tests/*.test.js`最终990/990、无失败/跳过。首轮989/990唯一失败为sheet-date-layout正则假定ui-safe-bottom是class末尾；修正为class集合含ui-review-create-form/ui-review-sheet/ui-safe-bottom，滚动/日期/安全区原断言全部保留，无应用修改。定向5/5后完整重跑通过，不把首轮失败抹去。
- 原有`npm run test:browser`并行执行四个browser文件81/81、无失败/跳过（UI26+Space筛选26+删除/分组18+Space手势11）。PLAYWRIGHT_MODULE_PATH使用既有缓存；UI_CONSISTENCY_ARTIFACTS/SPACES_SWIPE_ARTIFACTS/SPACE_FILTER_ARTIFACTS仅指向仓库外临时目录。既有Chrome Calendar native tap旧超时本轮未复现，timeout仍3000，所有触摸/focus/blur/click顺序断言保留。
- `npm run build`含tsc、相关mjs/js `node --check`、git diff --check PASS；`npm audit --omit=dev --registry=https://registry.npmjs.org --json`为0漏洞，不改依赖/registry配置。Build原chunk提示保留。
- 本轮最终真实CSS/组件375/430：四主标题20px/600/中心偏差≤1px、filter y76、正常空文字60高、折叠14px500/44高/区块12px；Review新建与日期更正外部bottom gap0，焦点/Tab/Escape/忙态/日期与背景锁保持；Hub入口64px/无冗余副文案。查看最终header并排/空结果/Hub/Review截图，并复用源码/CSS一致的首页375/430/desktop10场景（16px600/24行高、卡片和正文坐标不变）。Synthetic fixture不含私人生产数据；WebKit触摸move仍属合成DOM序列，Chrome另有trusted CDP，不替代用户真机。
- 日历手势/筛选/时间、原删除保护、Space管理详情/脏态/输入/忙态、Auth/OTP/通知UI均有最终现有回归覆盖；登录态仍不由Codex继承。能力契约及公开配置与提交前Production一致；正式HTML/JS/CSS/manifest/SW/图标核验在发布报告补充，不把静态成功当PWA PASS。日志/测量/截图/范围与原文件指纹在 `/private/tmp/calendar-ux-production-release/`。
- Production最小人工：已安装iPhone PWA重开/刷新后查看首页三个标题、四模块顶部/空结果/折叠、功能中心、Review新建/日期更正贴底及取消、Space管理/详情右滑、通知面板打开关闭与必要登录视觉。无需保存/删除、开启Push或重跑完整业务E2E；用户确认前不最终CLOSED/PASS，不追加Governance Closeout Commit。

## 首页三板块标题 — 2026-10-16 LOCAL VERIFIED / FINAL USER LOCAL PENDING

- Before三个真实h2为20px/600/28px行高，After均16px/600/24px；仅两处首页class变更，不改全局样式。WebKit375/430、Chrome375/430/1280，各有内容/全空10场景实测通过；卡片/header/正文/主标题坐标尺寸和正文完全一致，无横向溢出。标题操作栏44px、到内容8px、板块间20px、手机文字x32，保留重要日标题原44px按钮热区。
- 原HomePage和HomeImportantDatesSection真实渲染、当前CSS及原hooks，复用原fixture合成数据/边界I/O；只在仓库外临时脚本接入首页，未新增仓库测试/依赖或UI替身。实际进入重要日原回调、三个新建入口资格及日程3/任务2条预览和空结果保持。脚本 `node /private/tmp/calendar-home-title-check/check.mjs before|after`，测量before/after/metrics.json、375/430前后并排、Chrome1280及日志见同目录；截图已查看。原生认证与用户真机视觉仍由用户最终确认。
- `node --test tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts`→115/115；`npm run build`含TypeScript、`node --check /private/tmp/calendar-home-title-check/check.mjs`、`git diff --check`PASS；既有大chunk提示不变。两首页文件除标题class外逐字节一致，其余原已修改前端/测试/CSS与开工快照完全一致，未重跑无关全域验证。
- 用户最新已确认此前六项本地iPhone Safari PASS，接续下方旧Pending。本轮仅需首页三个标题和间距最终查看，不要求重新验收已PASS功能或保存删除数据。实际5175标准HTML/新标题代码HTTP200、公开后台目标与Build一致，原能力契约不变；无环境文件/真实Session/生产数据操作。仅本地，不Commit/Push/部署/新版本或最终CLOSED/PASS。

## 次级折叠入口与四模块横向复核 — 2026-10-16 LOCAL VERIFIED / USER SAFARI PENDING

- 真实页面：TasksArea、ListsOverviewPage、ReviewHistoryPage、ImportantDatesPage及当前CSS/原hooks，仅内存化边界I/O、全网络拦截、合成数据，无真实Session/私人Production截图。WebKit375/430与Chrome375各4模块×有内容/正常空结果；三折叠页另含收起/展开/实际页底，Review验证没有新增折叠。完整长截图的fixed底栏可能停在首屏，另用真实viewport页底截图和内容底≤底栏顶断言验证可达性。
- Before RED3/3：清单白卡/16px600/文字内缩17、重要日白卡/14px400/内缩13、高46，任务透明14px500/44高/无内缩。清单实际高度44而非class标56。GREEN三页14px500/20行高、灰绿rgb(99,111,103)、44高、18pxChevron、无外框/背景/阴影、左右16页面边距；375宽343/430宽398。主区→入口及入口→展开正文均12px；正常空结果入口y253，空文字容器60px。四主标题20px600/y26/h28，筛选y76/h44，主分组14px500/y149。
- 回归包括实际tap、Enter展开/Space收起、焦点保留、原生details与aria-expanded状态、数量1/0及原业务名称、真实次级行操作仍在、正常空结果文案、展开前后入口几何不漂移、收起恢复文档高度、无横向溢出与展开内容页底不被导航遮挡。
- Node：`node --test tests/tasks-ui-v2.test.ts tests/lists-ui-v2.test.ts tests/lists-overview-ui.test.ts tests/important-dates-ui-v2.test.ts tests/important-dates-ui.test.ts tests/aggregate-tasks-ui.test.ts tests/review-history-ui.test.ts tests/current-modules-interaction.test.ts tests/important-dates.test.ts tests/lists.test.ts tests/aggregate-tasks.test.ts` →80/80。
- 浏览器：`PLAYWRIGHT_MODULE_PATH=... UI_CONSISTENCY_ARTIFACTS=/private/tmp/calendar-disclosure-review/final node --test --test-concurrency=1 tests/ui-consistency.browser.mjs tests/space-filters.browser.mjs tests/list-groups.browser.mjs` →70/70（UI26+筛选26+删除18），含原Review贴底/焦点/日期/忙态、登录通知及Space筛选业务回归。补强实际数量断言后，仅复跑`--test-name-pattern='complete four-module' tests/ui-consistency.browser.mjs` →3/3通过。未重跑无关全量；空间手势用户PASS且源码指纹未变，保留此前11/11证据，不冒充本轮重跑。
- `npm run build`含tsc、`node --check tests/ui-consistency.browser.mjs`、`git diff --check`通过；既有bundle>500KB提示保持。证据目录 `/private/tmp/calendar-disclosure-review/`：before27文件快照、before-render/final/cross-review.json、8张四模块并排、375/430入口前后、真实页底、node/browser/build日志及REPORT/index。截图和实际DOM对比均已查看，不以class相同作通过依据。
- 剩余可见差异留待决定：清单筛选16px600/另三页400，任务筛选浅边框/另三页深边框；任务行标题500/另三页600（来源辅助12/13px亦保留）。430回顾筛选398/另三页384为原冻结宽度。当前未见相同空结果/次级入口仍混用白卡或入口左右偏移，展开收起无漂移；保留不同内容结构/计数位置/历史操作的合理差异。
- 覆盖边界：本轮完整视觉矩阵是正常有内容及全空两类；Loading/Error基本语义有既有测试，但未逐一制作权限/无资格/仅次级有数据/历史分页/失败组合的完整截图，不声称全界面全状态已检。WebKit桌面引擎不替代iPhone原生手指、动态底栏或safe-area；回顾Sheet/空间手势/登录已获用户本地PASS，不反复要求重验。
- 本地验收：同Wi-Fi iPhone Safari打开电脑LAN的5175，任务/清单已完成和重要日历史各展开/收起，检查轻量入口、数量、空结果及滚动到底/操作可达；顺带横看四模块顶部和间距。无需新增/保存/删除。实际5175新样式、标准HTML、公开后台目标与Build及LAN200对齐，能力契约不变；不发送OTP或操作生产API。等待反馈，不Commit/Push/部署/新版本/最终CLOSED。

## 回顾两个底部Sheet悬空 — 2026-10-16 LOCAL VERIFIED / USER SAFARI PENDING

- 用户最新真实iPhone Safari：空间管理右滑、登录配色/标语PASS，代码冻结；回顾左右PASS、底部FAIL。仅两个Review Sheet修正，原焦点/日期/取消/提交保护保持。
- 标准模式RED：`PLAYWRIGHT_MODULE_PATH=... UI_CONSISTENCY_ARTIFACTS=/private/tmp/calendar-review-bottom/before-standards node --test --test-name-pattern='accepted bottom Sheet' tests/ui-consistency.browser.mjs` 4/4失败并记录完整链路。两引擎375/430：Overlay fixed/inset0、底812、margin0，祖先transform/filter/contain/backdrop无；外部py4=16px，新建/更正Sheet底796、可视视口底812、gap16。正常删除底812/gap0。没有Portal/containing block偏移。
- 旧fixture缺doctype导致BackCompat及form默认margin-bottom16，曾读出gap32；已仅给测试响应补与正式index.html相同doctype，CSS1Compat后gap16才是与实际页面同条件的基线。未修改正式HTML；旧32px历史数据不得冒充Production真实尺寸。本次几何记录附compatMode、全部祖先、Overlay坐标/padding/margin、Sheet坐标与visualViewport底边。
- GREEN：两引擎375/430新建top552/h260/bottom812、更正top564/h248/bottom812，视口底812，gap均0；删除top608/h204/bottom812/gap0。实际宽375/430、顶部24px圆角/底部0，正常padding20px且安全区在内部，自然高度不全屏。与原删除同条件截图 `comparison-375.png` / `comparison-430.png`（目录 `/private/tmp/calendar-review-bottom/`）已实际查看。
- 边界2/2：开前scroll70再打开；仅替换CSS env(bottom)为34px的算式模型确认内部padding34且gap0；height200短视口内部overflow auto/内容可滚动到取消，恢复812后date fill/focus/Tab、取消与原触发焦点恢复；Chrome原生wheel背景不滚动。桌面max448/居中保持。此模型不是iPhone notch、原生日期选择器或软键盘仿真，不能宣称真机最终PASS。
- 最终相关浏览器串行 `PLAYWRIGHT_MODULE_PATH=... UI_CONSISTENCY_ARTIFACTS=/private/tmp/calendar-review-bottom/final node --test --test-concurrency=1 tests/ui-consistency.browser.mjs tests/list-groups.browser.mjs`：41/41 PASS（UI23+原删除18），无失败/跳过。覆盖焦点进入、Tab/Shift+Tab、IME/Escape/取消/restore、Review忙态/失败恢复、四header/空结果/Hub/登录通知原回归、旧分组/删除完整保护；未重做已验收Space或筛选器。
- 相关Node `node --test tests/review-history-ui.test.ts tests/review-detail-ui.test.ts tests/current-modules-interaction.test.ts tests/review-ui-v2.test.ts`：35/35 PASS；`npm run build`含tsc、`node --check tests/ui-consistency.browser.mjs`、`git diff --check` PASS；旧bundle提示保持。App/SpaceManagementPage/手势已验收源码与开工指纹完全相同，Review render前业务相同；后端/依赖/配置无改动，无必要重跑无关全量。
- 证据：`before-standards/review-widths.json`、`final/review-widths.json`、`browser-final.log`、`node.log`、`build.log`、`incremental.diff`、`readiness.json`及截图。都是合成数据/真实组件+CSS/原hooks，仅边界I/O内存化，测试禁env、全网络拦截，无私人生产数据。实际5175提供标准HTML/新Review类，公开后台目标/客户端与Build一致，LAN HTTP200；能力契约未变、沿用此前Production对齐，不继承真实Session、不调用生产API/发送OTP。
- 最小人工只需：同Wi-Fi iPhone Safari本地5175，分别打开回顾新建和更正日期，在无键盘时看底边；滚动页面后重开，打开/关闭原生日期选择器或软键盘，再确认贴底、安全区和取消正常。不必保存、不重新验收已PASS的空间或登录。真机通过前不最终CLOSED/PASS，无Commit/Push/部署/新版本。

## 首轮本地iPhone反馈三项修正 — 2026-10-16 VERIFIED / USER RECHECK PENDING

- RED真实证据：回顾375/430的两个短弹窗x16/宽343或398，对比原删除x0/宽375或430；登录大色块为深accent，旧标语可见；RootApp从我的进入空间管理，在真实SpaceRow文字触摸序列后仍停留管理页（`/private/tmp/calendar-spaces-swipe-red.log`）。均先复现后局部修复。
- Node相关 `node --test tests/mobile-gesture*.test.ts tests/me-spaces-ui-v2.test.ts tests/space-ui.test.ts tests/space-management.test.ts tests/space-selection.test.ts tests/space-lifecycle-ui.test.ts tests/space-rename-ui.test.ts tests/review-history-ui.test.ts tests/review-detail-ui.test.ts tests/current-modules-interaction.test.ts tests/navigation*.test.ts`：123/123 PASS。包括日历日/周/月左右与按钮同周期、纵向/取消/多指、click guard、Space生命周期/改名及Review交互。此前990/990保留为上轮证据，不将其冒充最后源码全量重跑。
- 最终 `npm run test:browser`（PLAYWRIGHT_MODULE_PATH，UI_CONSISTENCY_ARTIFACTS，UI_FOLLOWUP_BEFORE，SPACES_SWIPE_ARTIFACTS）：76项首轮75通过，唯一Chrome Calendar原生tap在performing tap action时3秒超时；不改产品/超时，单独完整 `node --test tests/space-filters.browser.mjs` 复跑26/26 PASS。最终分组证据：既有删除18/18、UI21/21、Space11/11、筛选独立26/26；诚实记录首次运行失败，不写单次76/76。UI原17基础上新增4个双宽度/双引擎回顾比较，并增强原Auth用例；Space为11个新真实RootApp用例。日志 `/private/tmp/calendar-ux-followup/browser-final.log`、`filters-recheck.log`。
- 回顾375/430 WebKit/Chrome：新建及日期更正均x0、宽375/430、移动max512，对比删除水平一致；原桌面max448/居中保持。基于本轮开工源码的真实before记录，正常短内容新建y524/h256、日期更正y536/h244、bottom780，以及padding/圆角均未变；日期fill/取消/Escape/焦点/忙态/失败恢复通过。截图 `review-comparison-375.png`、`review-comparison-430.png`；原垂直位置仅保持，不声称两个短弹窗与删除在垂直上相同。
- Space测试渲染真实RootApp及原路由/组件/手势，只替换Supabase边界I/O，全部请求在5175拦截。WebKit用真实DOM冒泡的touch PointerEvent down/move/up/cancel序列（合成事件，不伪称原生手指）；Chrome另用CDP原生touchStart/Move/End，trusted触摸轨迹保存在 `spaces/Chrome-native-touch.json`。覆盖SpaceRow→我的、详情→管理→我的、顶部tap返回、左/竖/短/鼠标/取消不导航、创建/加入模态与dirty confirm接受/拒绝、输入排除、真实update pending/失败恢复及后续tap不误触。WebKit无原生touchMove协议，真机仍需用户复验。
- 登录Logo为现有Lucide SVG；实际与通知图标比较同accent-soft底(232,238,230)/accent字(67,101,82)，两阶段按钮一致、文字对比5.5257:1，旧标语无DOM，产品名保留；原OTP清洗/错误/冷却/改邮箱通过。Auth state/effects/handlers及Review render前逻辑与本轮开始快照字节相同。`login-comparison.png`及final-ui/metrics记录已实际查看。
- 最终 `npm run build` 含TypeScript、两个browser脚本 `node --check`、`git diff --check` PASS；旧chunk大小提示保持。后台/配置/依赖/shared swipe recognizer/SpaceFilterDropdown无改动。实际已运行5175 Vite确认是本项目、新手势已送出，公开后台目标/客户端与最终Build匹配；LAN HTTP200，沿用上轮Production公开配置对齐及未变后台能力契约。没有私密Session/OTP/生产数据操作或环境文件读取。
- 证据均在仓库外 `/private/tmp/calendar-ux-followup/`，含before25文件指纹、增量diff、最终DOM/截图/日志，无私人数据。最小人工：同Wi-Fi Safari打开电脑LAN的5175，仅复验回顾两个弹窗横向及日期取消、空间管理/详情右滑与顶部返回、登录浅色及无旧标语（私密页即可，无需退出原账号）。不要求真实删除、保存测试空间或开启Push；通过前不最终CLOSED/PASS，不提交发布。

## 全域UI/UX一致性修整 — 2026-10-16 LOCAL AUTOMATED PASS / USER LOCAL SAFARI PENDING

- 全量 `node --test tests/*.test.ts`：990/990 PASS；最后header/empty/modal相关增量40/40 PASS。数量与上一轮990一致，本轮没有删除业务测试；更早992→990的旧Calendar Sheet替换原因仍见下方历史记录。
- `PLAYWRIGHT_MODULE_PATH=/absolute/path/to/playwright/index.mjs UI_CONSISTENCY_ARTIFACTS=/private/tmp/calendar-ui-consistency npm run test:browser`：61/61 PASS，WebKit+Chrome。原44项删除/分组/筛选/创建默认/晚响应回归全部保留，新增17项真实DOM交互：四header几何/Sticky/按钮不重叠、正常空结果及历史重要日展开空结果、加载/错误区分、Hub空值/导航、三短弹窗Tab/Shift+Tab/IME/Escape/取消/恢复、Review忙态失败恢复、真实Auth表单OTP清洗/错误/冷却/改邮箱、通知tokens及logout装饰。
- `npm run build`（tsc -b + Vite）、`node --check tests/ui-consistency.browser.mjs`、`node --check tests/space-filters.browser.mjs`、`git diff --check` PASS。既有chunk>500kB提示非阻塞。筛选几何旧y预期已按本次四模块顶部冻结设计更新为76；Calendar原几何、触发宽高/字体、下拉菜单及业务检查保持。
- 375/430两个引擎四模块：标题20px/600、y26/h28、水平中心误差≤1px、标题底至筛选器22px；筛选器y76/h44、header133px，安全区由既有env增量。375正常空结果y181/h60、14px/400、透明、无图标/按钮且居中；功能入口64px。430保留旧触发宽度（Tasks/Lists/Important384、Review398）以保护已验收组件，不把宽度差异重新设计。完整375/430及1280桌面、合成数据充足/空/错误状态已渲染，无pageerror/横向溢出。
- 实际查看的证据：`/private/tmp/calendar-ui-consistency/index.html`、`headers-375.png`、`headers-430.png`、`empty-375.png`、`review-hub-before-after.png`、`login-notification.png`、`metrics.json`及双引擎focus轨迹。临时产物均在仓库外，非长期数据；失效后需重跑fixture，不以旧class证明视觉。
- Readiness：实际5175 Vite/Build与当前Production公开后台目标、publishable客户端key及VAPID公钥匹配，原schema/RPC/Edge契约未变、无新能力要求；5175 loopback/LAN HTTP200。未打开环境文件/继承Session/发送OTP/调用生产业务API。浏览器fixture禁用env并仅模拟I/O，不代替真机验收或真实Push验证。
- 最小人工：同一Wi-Fi的iPhone Safari访问电脑LAN地址`:5175`，电脑保持服务/网络可达、由用户自行登录。①四模块标题/筛选间距、上下滚动吸顶、正常空结果（已有状态即可，无需删真实内容）；②Hub简短空值/紧凑入口并逐项导航；③回顾新建及已有回顾日期更正打开/取消、日期键盘不溢出；我的→通知面板打开/关闭、退出登录无箭头，无需开启或发送通知；④抽查实际Space名称、筛选/新建默认保持并取消。需看登录/OTP视觉可另开Safari私密页，用户本人操作，不要求退出原账号。只有外接键盘可做Tab/Escape，自动结果不冒充真机手指滚动/软键盘/safe-area PASS。
- 本轮只停在本地用户验收；Production未发布、无新版本、未CLOSED/PASS。上一轮Space筛选器正式PWA主要交互正常但最终治理仍未收口。

## Space filter dropdowns — 2026-10-16 LOCAL AUTOMATED + USER LOCAL IPHONE SAFARI PASS / FINAL PRODUCTION PWA PENDING

- 用户已确认真实账号本地iPhone Safari功能与视觉验收PASS；本轮正式发布已授权，Production installed PWA最终验收仍Pending，不提前CLOSED/PASS。
- Node990/990 PASS，未跳过/失败；旧2个Calendar模态Sheet模拟DOM用例被新非模态下拉真实DOM覆盖替代，业务测试全部保留。原生select相关的旧UI结构断言已适配。
- `PLAYWRIGHT_MODULE_PATH=/absolute/path/to/playwright/index.mjs npm run test:browser`：44/44 PASS，WebKit26.5与Chrome；18项既有分组/删除保护 + 26项新增筛选。新fixture渲染CurrentSpaceApp、TasksArea、ListsOverviewPage、ReviewHistoryPage、ImportantDatesPage及真实hooks，只替换后端I/O。全部请求由5175测试路由拦截、env文件禁用；不读取用户登录态，不请求业务后台。
- 覆盖五模块打开/触摸选择/全部与实际Personal名称/关闭，回顾无全部；箭头/Home/End/Enter/Space与Tab退出、IME/Escape/外点；日历筛选后重挂载恢复焦点；多选项滚动后真实tap、空relatedTarget失焦插入不吞click；快速切换旧响应拒绝、失败重试、资格pending关闭；四类真实创建表单的全部→Personal/具体→该Space及原生保存到保持。
- 375px主基准/430px回归：从afd6e35真实渲染读取旧触发框x/y/width/height/font/weight，与新版本误差≤1px/字体相等；五模块菜单字体/行高/背景/圆角/内距/阴影一致，菜单宽min(384,viewport−32)，位于触发框下4px，最大320px高。实际elementFromPoint命中选项、不被sticky header覆盖；长名称、右边缘、短360px高和模拟安全区bounds通过。回顾标题14px/500/新间距、隐藏标签与可访问名称已检查。
- 浏览器pageerror为零。WebKit移动模拟不支持wheel协议输入，其滚动通过DOM滚动验证位置、边界与页面高度/scrollY不变，再原生触摸选项；Chrome有原生wheel验证。不能把上述证据当作真实iPhone手指滚动或实际notch/PWA验收。
- TypeScript（build中的tsc -b）、Vite Build、`node --check tests/space-filters.browser.mjs`、`git diff --check` PASS，既有>500kB bundle警告保留。实际查看375/430五模块并排截图及375回顾关闭态，位于本Chat space-filters/；源码/创建表单/后端未新增需求，无新依赖。
- 最终发布增量：实现未作新的实质修改，沿用上述全量及浏览器证据（筛选增强26/26、日历适配10/10后续增量PASS）；重新执行npm run build（含TypeScript）、新增browser文件Node语法和diff-check PASS。生产Source/正式资源核验的实际结果见本次独立发布报告。
- 最小Production人工：用户完全关闭并重开已安装正式iPhone PWA，确认取得新版；在五模块分别展开、选择Space，检查日历窄框宽菜单、实际Personal名称、回顾无可见“空间”标签且“历史回顾”标题合适；用手指滚动多选项、外点关闭，切换页面再返回检查原记忆和模块独立性。日历/任务/清单/重要日抽查全部/具体Space下打开新建表单默认Space并取消，无需实际保存。菜单过少时无需新建测试空间。用户本人登录操作；Readiness沿用未变化后台契约及已验收本地目标，Production公开配置/资源另行核对；不重复完整业务、双账号或删除验收。收到用户Production PASS后才最终收口。


## UI repair final Production iPhone PWA acceptance — CLOSED / PASS / 2026-10-15

用户确认正式Production iPhone PWA最终人工验收全部PASS：清单空/非空分组改名与删除、非空分组两种范围、统一的全宽贴底确认外壳、各模块删除确认文字层级及既有特殊安全确认。此前最小验收清单已由用户完成；本次无需重复人工验收。对应Production应用基线 `8d7fb252c60b75688d0a736be6f761c0506ff0b5`（GitHub deployment 7093050865 / Vercel `HSqce4foW3jffYGfjpmRi5rAdrKw` success）。全量Node992/992、WebKit/Chrome18/18、TypeScript、Build、Node语法、diff-check保持PASS。治理收口为docs-only，不重跑完整测试、不修改业务实现或后端。以下final-device-pending内容为历史检查点，由此记录 supersede。

## UI repair Production static postflight — 2026-10-15 PASS / FINAL DEVICE PENDING

First functional Source `b0487c106cc654dc72de5054191480376b9aacc8`; vercel[bot] GitHub Production 7092894811 / Vercel 2jNzviS264gyfMpKzzpNkXGVMHMy success, correct repository and exact SHA. Formal origin HTML/JS/CSS/manifest/SW verified; JS index-DYnsqgws.js and CSS index-CgQs3Nqx.css are byte-identical to the verified local Build. WebKit focus fix/shared content hierarchy/scope and warning strings present; public backend/client/VAPID configuration matches that Build. Fixed deployment URLs require Vercel login, so no protected resource claim or login/bypass is made. Fresh375px public login-page smoke: correct assets200, zero pageerrors/backend requests, no OTP sent or session inherited.

User local iPhone Safari all-five acceptance PASS remains; final Production installed-PWA acceptance is PENDING.992/992 + WebKit/Chrome18/18 + final TS/Build/Node syntax/diff-check remain valid for unchanged implementation. Source and artifact fingerprints checked, no redundant full/E2E run. The original configured npm mirror lacks audit; official registry production-only audit0, no dependency/config changes. No backend/Auth/data change.

This actual publication record is followed by its own authorized docs-only commit/deployment; final Source is independently checked in the release report. The functional SHA above is not a claim about permanent latest main. Push freshness after the functional push: POST_PUSH_STATE_CURRENT. Final PWA smoke remains the minimum described below; do not mark CLOSED before the user's result.

## UI repair release acceptance — 2026-10-15 USER IPHONE SAFARI PASS / FINAL PRODUCTION PWA PENDING

User explicitly accepts all five local iPhone Safari checks: empty/nonempty group rename/delete, both scopes, edge-to-edge bottom shells, List-based title/object/body/warning/buttons, and existing special safeguards. Previous UI-pending text below is historical. Production frontend Commit/Push/Vercel release is authorized; final installed-PWA acceptance remains user-owned and must not be marked CLOSED early.

Release review:20 scoped files, no new UI/code change; source/test evidence matches992/992 + WebKit/Chrome18/18. Fresh `npm run build` (tsc + Vite), `node --check tests/list-groups.browser.mjs`, `git diff --check` PASS. Build keeps index-DYnsqgws.js/index-CgQs3Nqx.css; previous chunk warning unchanged. Production dependency audit on official npm registry:0 vulnerabilities; configured mirror lacks audit, no configuration/dependency change. Exact source fingerprints preserved outside the repo for release comparison. Backend/schema/auth/data untouched.

After independent deployment Source/static-resource verification, minimum real Production PWA acceptance: fully close/reopen the official app; disposable empty/nonempty group rename/cancel/delete, both nonempty scopes; inspect/cancel one ordinary confirmation and inspect a scope/two-step confirmation; confirm typography, full-width bottom placement, taps/scroll/safe area. Do not delete a real Space or rerun Push solely for visuals. User final PASS is still required before closing this round.

## Delete confirmation content hierarchy — 2026-10-15 LOCAL PASS / USER VISUAL PENDING

User confirmed real iPhone Safari group rename/delete, full-width bottom shells, touch/buttons/scroll/safe area PASS before this round. That acceptance is retained; it is not an installed-PWA or new-content visual PASS. Current scope is the user's explicit request to use the existing whole-List confirmation as the sole internal visual reference. Approved outer geometry and existing uncommitted fixes remain; no Auth/backend/permission/deletion-policy work or release is authorized.

- Reference: left-aligned18px/700/28px title; object label with bold name, optional actual Space/context;14px/24px object and warning paragraphs;12px title→object and object→warning gaps;20px warning→actions gap; right-aligned cancel/danger pair with8px gap,44px minimum height,16px/600 button text,12px corners. Reference List copy and both steps remain. Ordinary confirmation actions read“取消 / 删除”; busy labels keep their state. Long content wraps naturally rather than forcing equal panel heights.
- Root cause: outer CSS had been consolidated but each component retained its own body template. Event/Task kept centered edit headers, disabled Save and form padding; group names were embedded in headings; Important Date prefixed“确认”; Review lacked an object label; Space prefixed“确认” and placed member identity after the warning. Different legacy button utilities also produced48px/stretch buttons,14/16px text,8/12px radii and different colors.
- Implementation sequence: preserve before375px screenshots → failing real-component content regression → shared `.ui-delete-*` title/target/warning/action/button hierarchy → change markup/copy only → actual side-by-side inspection and computed-geometry comparison → Node/TS/Build/scope review. One small CSS role set, no modal framework or per-module CSS overrides. Existing whole-List visual values are locked numerically as well as compared at runtime; not merely a class-name assertion.
- Real WebKit/Chrome18/18 browser tests PASS: previous16 touch/shell tests plus two content comparisons, each walking16 states (whole List first/final, empty/nonempty group, item, Review, Important Date both entry modes, Space first/final/remove/transfer/leave, Event/Task/recurring Event). Actual font family/size/weight/line-height/color, title coordinates, paragraph/action gaps, button height/padding/radius/colors/order and required copy are compared against the List reference at375px. First-step rendering/continuing emits zero writes. Special scope labels and warnings remain exact; both scopes and locks/cancel/retry still run through real DOM.
- The new test failed on the old group heading“删除分组：空分组”; before-rendered Event/Task also visibly retain edit headers. After: ordinary buttons use取消/删除; whole List/Space retain继续确认→永久删除; nonempty groups retain仅删除分组/删除分组及其中内容; recurring Event retains both exact scope labels; Review retains双方全部内容永久删除 and unsaved-content warning. Personal warning branch and all existing guards/handlers remain.
- Relevant Node136/136 and final full992/992 PASS; TypeScript, Build, `node --check tests/list-groups.browser.mjs`, `git diff --check` PASS. Existing bundle-size warning remains. No database/RLS/RPC/Edge/Cron/source-lib/public/lockfile change. Byte comparison against the pre-round snapshots confirms all mutation/permission/keyboard logic prefixes and accepted outer shell CSS unchanged.
- Actual WebKit screenshots: before15 full-page states; after16 content crops and ordinary/special/member side-by-side sheets, each column375px, unchanged font sizes and real text. Screenshot focus is blurred solely to compare equal unfocused states; production focus behavior and accessibility styling remain. Inspected title/object/warning/action spacing and normal versus multi-option/high-risk content, not just bounding boxes. Artifacts live in this Chat's `delete-content-before/` and `delete-content-after/`, not repository runtime data.
- Remaining boundary: user confirmation of this new internal visual design is pending. Scope-specific content/stacked actions intentionally differ; their hierarchy is shared. Non-delete dialogs (date correction, invite rotation, unsaved draft/recovery clearing) were not redesigned. Do not repeat the already-passed Safari outer-shell audit or introduce Auth/session changes. No Commit/Push/deployment.

Commands: `PLAYWRIGHT_MODULE_PATH=/absolute/path/to/playwright/index.mjs npm run test:browser`; `node --test tests/delete-confirmation*.test.ts tests/current-modules-interaction.test.ts tests/shared-form-ui-v2.test.ts tests/event-collaboration-ui.test.ts tests/lists-*.test.ts tests/space-lifecycle-ui.test.ts tests/important-dates-ui*.test.ts tests/review-detail-ui.test.ts`; `node --test tests/*.test.ts tests/*.test.js`; `node_modules/.bin/tsc -b`; `npm run build`; `node --check tests/list-groups.browser.mjs`; `git diff --check`.

The following are historical checkpoints; newer user Safari acceptance above supersedes their pending wording.

## List group WebKit touch repair / confirmation shells — 2026-10-15 LOCAL PASS / USER PENDING

- Approved scope/plan: restore actual empty/nonempty group rename/delete; preserve cancellation, retry, locks and both deletion scopes. Reuse React/TypeScript components, local state, existing mutation functions and CSS tokens; no backend/deletion-policy change, new project dependency, commit, push or deployment. Ordered slices: real-browser reproduction and regression → minimal menu fix → shared shell layout → verification/review/docs. User separately approved a WebKit runtime cache download.
- Root cause: baseline `5e17194` fails all four group actions under real WebKit touch at375/430. Opening focuses rename; tapping a button emits `mousedown` → `focusout(relatedTarget=null)`; the old blur handler unmounts the menu before click. Ordinary Chrome touch passes. The same faulty handler exists in `ea820fb` (UI v2), unchanged by `d514b71`; this is a pre-existing WebKit defect, not a newly introduced confirmation regression. A permanent real-DOM rename test failed before the fix. Known external focus destinations still close on blur; outside pointerdown and Escape remain operative.
- Prior coverage gap: source assertions and injected hook/element tests called `onRename`/`onDelete` directly, bypassing actual child mounting, native focus/touch ordering and hit testing. The new test uses real React, DnD, `useListDetail`, modal hooks and mutation functions; only backend reads/client are fake. Browser requests are fully intercepted at5175, env files disabled, no real login/network API.
- Verification: related Node126/126 and full Node992/992 PASS; external-runtime browser suite16/16 PASS in WebKit26.5 and Chrome. Empty/nonempty rename/save/cancel/failure/retry/duplicate guard; empty delete and both nonempty scopes/cancel/failure/retry/busy Escape; outside touch/keyboard navigation; item and whole-list cancel/confirmation and single write all pass. No native dialogs/pageerrors.
- Layout:15 real confirmation states per engine at375px (empty/full group, item, whole list, Review, Important Date both entry modes, Space delete/remove/transfer/leave, invite, Event/Task/recurring Event). All have flush left/right/bottom,512px max width,24px top/0px bottom corners and≥20px bottom padding, without horizontal overflow.430px touch smoke and1024px centered/short360px-height scrolling pass. WebKit375px screenshots were rendered and inspected; desktop emulation does not establish actual iPhone safe-area/keyboard/PWA behavior.
- Original differences: Event/Task/recurrence used mobile edge-to-edge hosts; standalone List/Review/Space confirmations had16px outer padding and full corners; Important Date entry modes differed. User approved the existing Sheet geometry as canonical. Desktop confirmations share32rem width/24px inset/full corners; normal Event/Task edit widths remain unchanged. Warning copy, scope choices, two-step protections and permission/RPC semantics remain. No unresolved visual choice.
- Readiness boundary: current5175 serves the new menu; browser-public target and built target/client config match the previously audited Production backend (values not printed; no env file opened). This patch needs no new backend capability and preserves prior API contracts. Anonymous column probes return401/42501 permission denied, and OPTIONS also returns200 for a deliberately missing function; neither is a fresh authenticated capability postflight. Prior audited backend/Production evidence is retained; complete the authenticated readiness gate through an authorized read-only channel before requesting real-account/device acceptance. No logged-in session, database/RLS/RPC/Edge/Cron/deployment/data mutation was driven.
- Minimum later user acceptance, after that gate: on disposable empty/nonempty groups, rename/cancel/save and delete/cancel, then both nonempty deletion scopes; check iPhone Safari/installed-PWA taps, keyboard and bottom safe area; cancel one item/whole-list confirmation and compare Event or Review shell. Failure/retry/duplicate submission is automated; no need to delete a real Space, rotate invitations or rerun Push just for appearance. Local shell feedback is pending; do not publish automatically.

Commands (Playwright package and Chrome provided by the environment, no new package dependency):

```sh
PLAYWRIGHT_MODULE_PATH=/absolute/path/to/playwright/index.mjs npm run test:browser
node --test tests/delete-confirmation*.test.ts tests/lists-*.test.ts tests/current-modules-interaction.test.ts tests/shared-form-ui-v2.test.ts tests/space-lifecycle-ui.test.ts tests/important-dates-ui-v2.test.ts tests/review-detail-ui.test.ts
node --test tests/*.test.ts tests/*.test.js
node_modules/.bin/tsc -b
npm run build
node --check tests/list-groups.browser.mjs
git diff --check
```

## Review + confirmation UI Production static acceptance — PASS / FINAL DEVICE PENDING

First functional Source d514b71d348d74dc12ebe46345b475c163d08b25, GitHub Production7089323536 / VercelBZbyFYcM8Erdbq19VmWA3NEFEruv success. Formal domain HTML/JS/CSS/manifest/sw200; JS index-0ga2zs_T.js and CSS index-DBzd7NWS.css byte-identical to final local Build. Review corrected-date/delete RPC/App dialog, List Item/recovered input dialog, invite dialog and both group scopes present; correct backend and original VAPID public key verified. Later authorized docs-only records have their own final Source.992/992 + TS/Build and user local acceptance retained; final Production iPhone PWA NOT RUN by Codex, pending user. No backend replay, authenticated session or Push E2E.


## Review final release gate — USER LOCAL PASS / FINAL PRODUCTION DEVICE PENDING

User confirms Review App confirmation/cancel/delete, List Item cancel/delete, empty group confirmation/delete, nonempty group both scopes, invite confirmation/cancel and Review date correction PASS. Backend Review RPC/Postflight and earlier Event/Push PASS retained. Reviewed19-file source is unchanged since final full992/992 and TypeScript/Build (source/test file timestamps and SHA manifest checked); diff-check/credential-literal scan PASS, no pointless full/E2E rerun. Exact new Vercel Source/static resources require separate verification; user iPhone PWA acceptance remains pending. No SQL/Edge/Cron/data operation in this release.


## Delete confirmation UI consistency — 2026-10-15 LOCAL PASS / USER PENDING

- New `tests/delete-confirmation-ui.test.ts` + `tests/delete-confirmation-flow.test.ts`12项：Review/Item/Invite打开或取消零写、两次确认一次请求、失败不退出且可重试；精确原RPC/锁保留，空分组不直接删，清除恢复输入不再原生确认。`tests/me-spaces-ui-v2.test.ts`原轮换case适配新确认步骤，保留成员可用/旧码失败保留/重复提交断言。相关24/24、最终全量992/992、`npm run build`(含tsc)、diff-check PASS；既有chunk警告。
- Isolated actual ReviewDetailPage/ListDetailPage/InvitePanel in Chrome, no real session or external API:375×812/430×812×6 dialogs (Review/Item/empty group/nonempty scope/recovered input/invite). Bounds/44px/pass; zero native dialogs or pageerrors. Review Escape/Tab/opener focus, cancel & one write & failure retry; item cancel retains draft; group cancel both scopes; recovered input cancel preserves and clear does not call backend; rotation cancel/no call, failure/retry and single submission verified. Screenshots in current Chat delete-confirm/; iPhone Safari/PWA NOT RUN.
- Manual minimum: local5175 use disposable Review/Item/empty group, check App confirmation, cancel preservation, confirm once and list refresh; nonempty group retains two scopes. Check rotation dialog/cancel; no need rotate a real invitation solely for aesthetics. Do not re-delete real Space or re-run backend/Push for UI testing. Recovery input clear can be accepted when naturally shown; no fabricated Production error data.
- Inventory: Event plain & Task inline App confirm; recurring Event scope Sheet; List whole and Space delete two steps; nonempty group scope dialog; Important Date App dialog; remove/leave/transfer App dialog. Review native->App; Item/empty group direct->App; recovered native->App; invite direct->App. Avatar replacement/default auto-cleanup retains accepted behavior pending separate product decision; disable push/sign out and draft-only clearing remain direct. Remaining6 native confirms are unsaved-draft navigation/cancel; zero alert calls.


## Review date correction / whole-round deletion — 2026-10-15 LOCAL PASS

- `node --test tests/*.test.ts tests/*.test.js`: 980/980 PASS；新date弹窗和delete receipt/auth/error回归曾在修复前失败，修复后通过。`npm run build`含tsc -b PASS（既有chunk警告）；`git diff --check` PASS。
- `python3 supabase/tests/review_delete_local.py`: 仅existing local Docker内临时库；upgrade305681e+增量与fresh canonical，各新增19项、既有Review117+chronology41项PASS，函数一致。各3项双事务delete/save、revoke/delete、delete/create顺序PASS。验证Shared对方删除、Personal隔离、非成员/离开/新非参与成员拒绝、module-off拒绝、双方entry级联、其他round与编号不改、动态上一计划引用、直接表DELETE禁用。
- 真实ReviewDetailPage/ReviewHistoryPage，375×812和430×812，原版/修复版相同内容；Chrome检查边界、左对齐、日期保存、新建回归及删除取消/成功/cache invalidation/重复防护/失败重试/权限拒绝/回执不符/Personal提示，零pageerror。截图在本Chat review-final-repair；无真实账号，网络连接禁用，API内存替代。Chrome原版未复现iPhone UA问题，无WebKit运行时；iPhone Safari/PWA日期控件、键盘/安全区仍待真机，不虚报。
- 当前Production新增delete_review_round已在用户单独授权后安装，精确函数/ACL/旧RPC/RLS及Review数据指纹只读Postflight PASS，未调用生产删除RPC。5175真实Vite目标与新代码对齐，可进入用户自行真实功能验收；本轮未重复980测试、未发布前端。只用可丢弃Review：取消保留；确认整次删除并刷新历史，另一账号确认双方内容消失；Personal其他账号不可读/删。其余业务/Push不重做。

## Event Collaboration + Review Production static acceptance — PASS / USER DEVICE PENDING

- First feature Production Source2c233e842733fe9c3a916fdbf672860fd26e023f, GitHub7087198195 / VercelAsgVoZ7BxNZaodeG3anCQ3XHu5En success; exact source/environment/project binding independently read from Vercel integration records.
- Formal domain HTML/JS/CSS/manifest/sw200. JS and CSS byte-identical to final local Build; Event collaboration/Review/create-target markers present, backend project correct, public VAPID key included and equal to current-server-verified original. Local env file is ignored. No real login or device testing by Codex.
- 978/978 + TypeScript/Build/diff-check PASS. User core A/B + real Push PASS retained; final new-frontend Safari/iPhone PWA checks pending. Later docs-only deployment has its own Source and does not retroactively change this feature-release receipt.

## Event Collaboration + Review release gate — USER A/B + PUSH PASS / FINAL PRODUCTION MOBILE PENDING

- User confirms ordinary cross-member edit/audience, recurring whole-series audience, Shared delete and Personal isolation PASS. Real delivery after A→B: B received, A did not. This supersedes earlier no-due/pending-Push checkpoints only for this tested scenario; other device/concurrency/Realtime/permission-revocation limits remain unclaimed.
- Review mobile form/date fix locally visually accepted. Final full Node978/978, TypeScript/Build and diff-check PASS; existing bundle warning retained. No backend redeployment, SQL/Cron/data write or Push E2E rerun. Reviewed local DB upgrade/fresh/concurrency evidence preserved.
- Current Production bundle contains the original public VAPID key and matches current server digest. Local .env.local is ignored; new remote Production build must independently contain that same key. No secret values exported or printed. Final Safari/iPhone PWA acceptance occurs after the exact new Vercel Source is verified.

## Event Collaboration Production backend — PASS / LIVE USER FLOWS NOT RUN / 2026-10-15

- User-applied exact SQL independently verified: eight function bodies identical, postflight booleans/ACL/RLS PASS; no patch replay. Both RPC paths in database OpenAPI, service_role negative check rejects nonexistent Event without writes. Read-only role denial is expected ACL behavior.
- One source upload yields ACTIVE v5 / verify_jwt=false; 13 downloaded runtime files byte-identical (14 uploaded including erased type-only src/types.ts), matching independent deployment metadata. Metadata ezbr SHA and exported ESZIP hash are separate representations; do not conflate them. Other Functions/config/Secrets untouched.
- Original Job1 restored through official alter_job; unchanged schedule and command MD5 cd0c5b049c9c1ca9f564c2b1895c00d1. Natural runs/HTTP33848,33849 at 14:35/14:36 Asia/Shanghai succeeded/200/completed; zero failed/finalize/unexpected errors, cutoff/truncation, queue/claimed residue. Business/subscription fingerprints and ledger unchanged. No candidate/claim/send: recipient changes and actual Push NOT RUN.
- Actual local5175 new Event source targets the verified Production backend. User A/B local acceptance is the next gate; frontend not committed/deployed, Review repair remains local, overall NOT CLOSED. Keep existing978/978/DB/TS/Build evidence; no full rerun for deployment/docs-only work. No authenticated session driven by Codex.

## Shared Space Event collaboration — LOCAL PASS / REMOTE NOT RUN / 2026-10-15

- 两个独立LOCAL临时数据库（baseline+正式patch / fresh canonical）各62新增pgTAP、314既有Event/Task/生命周期/普通与重复提醒断言PASS；各7观察到锁等待的双事务顺序PASS。新旧函数定义一致、升级synthetic Event指纹不变；文档pre/postflight本地通过。未连接Production或修改现有本地app库。
- 全量978/978、npx tsc -b、npm run build、Deno cached-only/no-lock check、git diff --check PASS；既有bundle warning非阻塞。覆盖A/B协作、Personal/非成员、creator/Space/lineage不可变、owner资格、CAS、整系列归属/拆分/例外、纯归属无新段、历史override字段保留、旧候选/ABA/claim去重/发送前拒绝；创建/Task/modal keyboard回归保持。部分旧fixture显式补成员或在INSERT定义关联，未删断言。
- 375/430真实EventSheet离线检查PASS：Shared他人归属可编辑，3按钮有效，无横溢，日期left，whole-series说明与既有scope/delete确认保留；纯归属模拟保存无content override。截图与JSON见DEVLOG。桌面内存fixture不能证明iPhone、真实Supabase/PostgREST、A/B Realtime或Push。
- 已验收回顾修复组件/CSS/test字节指纹3/3保留；该项原968/968证据保留。本轮不发布，Production仍2204b30；全量自动PASS不能替代新backend真实验收。
- 下一步按 [bounded rollout](./EVENT_COLLABORATION_ROLLOUT.md) 等用户审查与单独授权：SQL/Edge→目标/能力对齐→用户真实A/B本地→另行Git前端发布→用户Safari/PWA。未经对齐不要求真实账号登录。

## 回顾创建布局 — LOCAL PASS / USER & IPHONE ACCEPTANCE PENDING / 2026-10-15

- 用户报告Production2204b30四项iPhone PWA PASS：Event新建编辑尺寸，Event/Task日期及选择，Event滚动/键盘，创建Space切换/草稿/最终归属。该范围已确认；不扩展为独立Safari全部场景或新回顾修复已PASS。下方旧Pending/FAIL为历史检查点。
- 本轮回顾新增局部布局契约并把date接入既有WebKit规则：先Red后Green，针对39/39；full968/968、npx tsc -b、npm run build/diff-check PASS，既有chunk warning。无保存/查看/双方填写/历史/权限或Event转移逻辑变更。
- 隔离真实组件375/430各5表单无横溢/日期left；375×240原top=-32→16，max-height208/内容256内部滚动；375/430×320长空间名与按钮Tab可达；回顾取消、原生键盘改日期、模拟失败保留2026-10-16后重试同日期/Space并触发查看回调。CSP禁止外联，无Production写入；截图review-layout-fix/forms-{375,430}.jpg、before/after-review-{375,430}.png、short-before-after.png，JSON见DEVLOG。
- 待人工：本地视觉；另行授权发布后，iPhone Safari/安装PWA新建回顾日期左对齐/原生选择/无横向移动/内部滚动/取消/创建后查看，抽查Event/Task。桌面普通baseline未复现iOS内部值居中；短视口压力检查不等于真实键盘或safe-area，整体不提前CLOSED。
- Commands: `node --test tests/sheet-date-layout.test.ts tests/review-history-ui.test.ts tests/review-ui-v2.test.ts tests/review-history-data.test.ts tests/event-edit-mutation.test.ts tests/calendar-create.test.ts`; `node --test --test-reporter=tap tests/*.test.ts tests/*.test.js`; `npx tsc -b`; `npm run build`; `git diff --check`.


## iPhone PWA Sheet/date corrective work — MAC ACCEPTED / IPHONE ACCEPTANCE PENDING / 2026-10-15

- 本轮用户Mac本地视觉PASS并明确授权Git→Vercel发布；发布前重新执行全量967/967、npx tsc -b、npm run build/diff-check PASS。保持3项日期/布局与7项Event空间创建回归；没有TSX、筛选器、业务或后端改动。
- 发布后人工：自行刷新iPhone Safari、完全退出并重开安装PWA；四类新建/编辑表单日期左对齐、原生日期选择、无横向移动且纵向滚动可用，软键盘与安全区域正常；抽查Event Space切换保留草稿和最终归属。真实iPhone仍NOT RUN，未CLOSED；部署成功不替代用户验收。筛选器审计仅只读，A/B不在本次测试/发布范围。
- 用户明确Production验收FAIL：Event新建/编辑内容可上下左右移动，Event/Task日期居中。0fe85e8未变日期或Sheet样式；日期居中及固有宽度机制见DEVLOG官方WebKit源码，不无证据归因My标题CSS或缓存。
- 3项新增CSS/type契约Red→Green；相关10/10，full967/967、TypeScript、Build/diff-check PASS。Calendar创建7项及所有既有业务测试保留。只改src/styles.css，没有TSX/业务/后端变更。
- 375/430真实组件8场景：无横溢，输入及内部值left，Task原445/493px面板不变；375×480四场景max92dvh及纵向滚动保持；长内容panel坐标不变/window scroll0；原生Event picker能打开，Task清除正常，Calendar切换/最终Shared模拟保存一次且filter all保持。console error/warn为空；safe-area表达式、字号16/type/native选择器保留。
- 宽度压力模型另8场景PASS：施加380px最小宽度/content-box/center，旧body345/scroll430 vs修复body345/scroll345；这是声明的源码机制模型，不是iPhone模拟器或真实iOS复现。普通桌面修复前没有复现，截图不能伪称iPhone效果。
- 图片：Chat event-task-fix/before-及after-四种表单375/430.png；webkit-sizing-model-before/after-375.png。真实iPhone/PWA、键盘、系统日期picker、安全区域仍NOT RUN，用户复验通过前不CLOSED。后续发布需要另行授权。
- Commands: `node --test tests/sheet-date-layout.test.ts tests/calendar-create.test.ts`; `node --test tests/*.test.ts tests/*.test.js`; `npx tsc -b`; `npm run build`; `git diff --check`.

## 我的标题一致性 — LOCAL PASS / USER VISUAL ACCEPTED / 2026-10-15

- 首页/日历/My均复用text-ui-page-title：26px、34px行高、700字重、16px水平边距；My左对齐/44px标题行，原顶部safe-area与20px卡片间距保持。375px真实组件隔离截图my-title-375.png；无横向溢出，底部导航375×49、console error/warn为空。用户已确认标题视觉PASS，Production/PWA待验收。
- `node --test tests/me-spaces-ui-v2.test.ts tests/profile-card-ui.test.ts tests/calendar-create.test.ts` 25/25 PASS；`npm run build`含TypeScript及`git diff --check` PASS。标题修改阶段未重复全量；本轮统一发布前按用户要求重新运行全量964/964、TypeScript、Build/diff-check PASS。
- 用户确认日历创建真实账号功能PASS；该确认不替代未进行的Production发布/验收。未改Event业务逻辑，不操作真实登录态。

## Calendar final create flow — REAL-ACCOUNT FUNCTIONAL PASS / PRODUCTION PENDING / 2026-10-15

- 最终规则：日历右上角唯一44×44「+」直接打开既有完整EventSheet，不再有前置空间选择Sheet。全部空间默认当前用户Personal Space，具体筛选默认当前Space；两种模式均显示可交互的「保存到」选择控件，可改为其他合法Space。切换保留标题、日期时间、重复、提醒和描述，仅重置空间相关归属；保存使用最终选中的Space，保存前重验Auth/成员。无合法目标或读取失败禁用保存并提示/重试；取消保留日历日期、视图、筛选。已有Event编辑/转移、任务清单及后端不变。
- 新增7/7、全量964/964 PASS；`npx tsc -b`、`npm run build`、`git diff --check` PASS（既有chunk size警告）。包含全部/具体默认及可切换、单/多/空目标、完整草稿、最终归属、取消、晚响应、权限重验、同tick提交锁和失败重试。已有业务测试未删；上一版8项前置picker测试替换为7项最终行为测试。
- 375px真实组件离线浏览器验证两种可交互表单、草稿与重复设置保留、最终目标模拟保存一次、取消/单目标/无目标提示；无横向溢出或console error/warn。截图：本Chat calendar-create-final/{all-personal-375,switched-shared-375,specific-editable-375}.png。使用内存client与connect-src none，无真实账号或Production写入；真机键盘/PWA与真正保存由用户验收。
- Readiness Gate：真实Vite固定5175，Supabase及CLI linked project均ximazjhxvmktpcdbypka，Event/member契约limit0 HTTP200/零行。无新Schema/RPC/Edge要求，无backend修改。
- 人工：自行登录 http://127.0.0.1:5175/；全部空间+默认Personal，具体筛选+默认当前Space；两种表单均可换目标，标题/时间/重复/提醒/描述保留，确认保存后刷新检查最终归属；关闭表单保持日历日期/视图/筛选；断网失败保留草稿并允许重试。当前只有Personal时验证单目标；多Space分支待正常使用已有合法Space时验收，不为测试额外建Production Space。用户已确认本地功能/视觉并授权统一发布；正式浏览器/PWA需刷新或重启运行时后再验收两种默认目标/可切换、草稿/最终归属/取消与我的标题。Production/PWA人工PASS前不CLOSED，之后暂停常规开发、真实试用。

Commands: `node --test tests/calendar-create.test.ts`; `node --test tests/*.test.ts tests/*.test.js`; `npx tsc -b`; `npm run build`; `git diff --check`.

## Profile Card Compact + Avatar v1 — 2026-10-14

Status: CLOSED / PASS — user-confirmed Production manual acceptance. No new formal version.

Deployment-preparation review found a lost-metadata-response / late-commit cleanup race. A new regression failed before the fix; unconfirmed metadata writes now retain their new photo for the existing >24h unused-file recovery rather than immediately deleting it. Confirmed conflicts and successful old-photo cleanup are unchanged. Because transport code changed, related49/49 and full957/957 were rerun and passed; TypeScript/Build/diff-check PASS. Avatar assets/UI/SQL remain unchanged. The following956/48 and222 SQL figures are the original implementation evidence; SQL was not rerun for the frontend-only corrective change.

### User-reported real-account acceptance / release boundary — 2026-10-14

用户真实账号本地集成验收已通过：名称保存/取消；预设保存/刷新持久化；照片上传显示；同Space成员读取照片；切回预设后旧照片从Storage删除。12头像视觉已确认、猫F+02。用户随后明确确认Production新前端最终人工验收PASS，功能CLOSED / PASS。未完整覆盖的跨设备、照片替换/默认恢复、真实失败/断网重试、退出最后共同Space后新签拒绝、5分钟续期与iOS/Android/PWA仍待记录；自动测试不替代人工证据。数据整理独立延期、不阻塞本次发布。

### Real local frontend alignment — 2026-10-14

- Real Vite replaced the exact prior Python mock process on fixed5175; strictPort maintained. Served configuration/CLI link/recorded Production all match ximazjhxvmktpcdbypka. Root/Vite and new card/picker/member/helper/final-cat resources HTTP200; no mock.
- Public client limit=0 queries for Profile avatar columns and member Profile relationships HTTP200, zero rows; Storage status HTTP200, unauthenticated bucket list200/zero rows. No schema cache error. Nonexistent object signing400/NoSuchKey is reachability evidence only, not proof of real-file RLS. Authenticated APIs/cross-device/mobile/renewal remain user-run.
- Node direct outbound transport failed; system curl succeeded. Credentials were passed internally via stdin, not command arguments. An earlier Vite configuration JSON parse exception accidentally displayed the public publishable credential in tool output; acknowledged and parsing/error handling corrected. No service-role/auth-session credential used or printed. No .env edit or data mutation. Existing957/49/TypeScript/build evidence reused; docs-only alignment adds no business change.

### Automated and isolated evidence

- Node: full956/956; relevant Profile/Avatar/My/Space48/48. Coverage: default compact card, trim/blank/length/no-op, same-tick locks/IME/cancel/unmount/account mismatch, draft retry, photo/preset/default persistence, CAS conflict, ambiguous response safety, deferred/abandoned cleanup, strict paths/input caps, member object/array relationship metadata, preset/default rendering, signed URL 300s→240s renewal, focus/30s fallback retry and unmount cleanup.
- `npm run build` (includes `tsc -b`) PASS; existing >500kB chunk warning remains. `git diff --check` PASS. No dependency installation.
- `python3 supabase/tests/profile_avatar_local.py --red`: baseline missing avatar contract reproduced. Green harness: upgrade and fresh paths each27 Avatar +26 Space Rename +58 Lifecycle =222 SQL assertions PASS. It copies the real LOCAL Storage schema only into randomly named disposable DBs, uses authenticated/anon test roles and synthetic IDs, checks private bucket/MIME/1MiB cap, owner-only writes/deletion, active-file protection, current-member read, removed-member/outsider/anon rejection, exclusivity/preset/path constraints, immutable photos, public RLS unchanged, full public/Storage canonical+upgrade schema/ACL parity, patch replay/unknown-policy drift rejection. Generated DBs are removed in finally; the existing app DB is never modified.
- Browser on fixed127.0.0.1:5175: isolated real React components and compiled product CSS, fixture-only transport, envFile=false and CSP connect-src none. Five widths320/375/390/768/1024×normal/long/Sheet/members=20 layout cases PASS; 375×480 and320×480 short Sheet scroll PASS. Baseline card214px vs compact82px; long name86px. Avatar48×48/Pencil44×44, no overlap/overflow, all12 preset assets render. Browser name/preset/default/photo selection and 512×512 crop, bad-image failure/retry, focus restore/Tab trap/Escape PASS; console errors/warnings absent. Photos are generated test pixels, not user images. These fixtures prove frontend processing/transport behavior, not live Supabase upload service or cross-device persistence.
- Screenshots: `/private/tmp/profile-avatar-work/screenshots/profile-375.jpg`, `profile-edit-375.jpg`, `avatar-picker-375.jpg`, `presets-overview.jpg`, `long-375.jpg`, `members-375.jpg`, `photo-preview-375.jpg`, `photo-profile-375.jpg`. Complete12-preset overview is for human aesthetic review; automated geometry checks do not accept appearance.

Commands:

```sh
node --experimental-strip-types --test tests/avatar.test.ts tests/avatar-ui.test.ts tests/profile-card-ui.test.ts tests/me-spaces-ui-v2.test.ts tests/space-rename-ui.test.ts tests/space-management.test.ts tests/space-ui.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
python3 supabase/tests/profile_avatar_local.py --red
python3 supabase/tests/profile_avatar_local.py
git diff --check
```

### Backend rollout prerequisites — not authorized in this round

The new frontend requires the two Profile fields and private bucket/policies. The old served frontend remains compatible with these additive fields. No live backend capability or frontend-target gate has been claimed; do not ask for authenticated local/PWA acceptance before alignment. Existing deployments must use only the reviewed forward patch `supabase/patches/2026-10-14-profile-avatar.sql`, never the complete bootstrap schema. The patch is atomic and rejects replay, missing/self-RLS baseline drift, existing avatar bucket or unknown permissive Storage policies; inspect drift rather than editing/apparently rolling back an applied migration.

Under future explicit deployment authorization, first inspect the actual frontend target without exposing credentials and verify the intended backend. Read-only preflight should inspect Profile columns/self-update policy, Storage RLS and policies, and absence of an existing avatar bucket. After the reviewed backend patch, read-only postflight must verify:

```sql
select column_name from information_schema.columns
where table_schema='public' and table_name='profiles'
  and column_name in ('avatar_preset','avatar_path') order by column_name;
select conname,pg_get_constraintdef(oid) from pg_constraint
where conrelid='public.profiles'::regclass and conname like 'profiles_avatar_%';
select id,public,file_size_limit,allowed_mime_types
from storage.buckets where id='profile-avatars';
select policyname,roles,cmd,qual,with_check from pg_policies
where schemaname='storage' and tablename='objects' and policyname like 'avatars_%';
select relrowsecurity from pg_class where oid='storage.objects'::regclass;
```

Expected: two columns/three constraints; private bucket,1048576 bytes, image/jpeg only; SELECT/INSERT/DELETE scoped policies, no avatar UPDATE; Storage RLS=true; prior Profile/Space RLS and Lifecycle remain unchanged. A valid signed URL remains usable until its five-minute expiry even after membership revocation; new signing must be denied after revocation.

### Manual acceptance — pending

First review the isolated card/Sheet/12-preset overview, long names and edit interaction. Only after separately authorized backend rollout/postflight and frontend/backend gate: A uploads/replaces a real photo, B as current co-member sees it on entering the member list; another device/account session for A reads the same photo/preset/default; failure preserves retry and old metadata; leave/remove blocks new signing; outsider/anon cannot view; wait beyond five minutes and foreground the app to check renewal. Verify iOS/Android file selection, keyboard/IME/Safe Area and installed-PWA behavior on real devices. JPEG/PNG/WebP are supported; HEIC/GIF/SVG are intentionally unsupported. No Realtime avatar synchronization is promised; reopening/re-entering the page loads current Profile/member data.


## Space Rename — CLOSED / PASS / 2026-10-14

用户确认Production功能及最终UI验收PASS，功能提交633f9ac2及最终Pencil UI提交3512e1f保持历史事实。以下实现测试/补丁/发布前描述为当时检查点，不代表当前待验收。

- 新前端15项测试覆盖Shared当前Owner/Personal本人、成员拒绝、trim与80 Unicode边界、未修改零请求、仅name payload、登录身份变化、stale/canonical返回、失败草稿、同步重复提交、IME及卸载晚响应；相关Space suites66/66、完整TS+JS934/934、TypeScript/Build/diff-check PASS。Build保留既有大bundle警告。
- `python3 -B supabase/tests/space_rename_local.py`只使用desktop-linux Unix-socket Docker context中固定本机Supabase容器的随机独立DB。旧schema Red重现成员直接UPDATE可改名；upgrade与canonical各26项Rename+58项多空间+58项Lifecycle，共284项SQL assertions PASS。全public schema/ACL parity、历史名称不改写、migration drift/replay拒绝及4次真实观察到的Transfer/Rename锁等待PASS。直接authenticated表更新、Personal RLS、Transfer后的当前Owner而非created_by、非名称UPDATE/邀请码规则保持均已验证。临时DB已回收。
- 真React/内存客户端离线Chrome：四宽度320/375/768/1024 × 四种权限/长名状态16/16布局PASS，无横向溢出；required输入、初始/恢复焦点、保存中disabled、失败原名/草稿与成功canonical标题刷新PASS，无pageerror。没有真实用户登录或数据库请求。
- Production SQL Editor步骤依据用户报告：Space Rename补丁执行成功，Postflight显示`spaces_validate_identity / enabled=O / PATCH_APPLIED`。Codex本轮没有Production连接或独立Postflight查询；本机SQL/fixture不是Production验证。前端Push/部署及用户真实账号验收仍待完成。

## UI v2 + Calendar Visual Updates — PRODUCTION ACCEPTED / CLOSED / 2026-10-14

- 用户报告相关Production验收全部通过：UI v2已发布并验收；Calendar UI Patch三视图头部/周布局/日期对齐通过；Chevron Removal正式网站中日/周Event不再显示右侧箭头，整行点击正常。Calendar Patch Commit `391708f4efc2f6ae17f6f127b706f59f1a66c5e3`；Chevron Commit `ecbe03d768d327e99afa347eceea3007f2078844`，该补丁部署source HEAD为 `1fc7a3bdb6e9f9e253a2f5eedf5c7fd203c49cdc`。
- 对应最终本地自动验证证据：完整Node测试 **919/919 PASS**，响应式检查 **180/180 PASS**，`npm run build` **PASS**。既有bundle大小警告保持为非阻塞项；最终治理改动为docs-only，没有更改业务代码。
- 这些验收只覆盖本次UI改造及用户明确检查的生产页面与点击交互；不推断全部业务E2E、危险操作、Push或Realtime已覆盖。UI改造不需要新增Supabase migration。Deferred范围和既有风险保持原记录，正式应用版本仍v0.1.20。

## v0.1.20 Final Acceptance / Closeout — CLOSED / PASS / 2026-10-08

- **User-reported real iPhone installed-PWA manual acceptance: 13/13 PASS.** The user confirms Calendar Today/Week/Month swipes, all five module-list returns, natural content/card/date-cell starts, accidental-click protection, vertical scrolling, Sheet blocking, normal taps and navigation buttons passed. The 13-item count is the user's report; no unprovided per-item results are invented. Codex did not drive logged-in or device sessions.
- Multi-touch/cancellation and busy states were **not separately manually checked**. Do not label them manual PASS or FAIL. Retain existing automated coverage; the user reports no confirmed new defect or blocker. No all-browser, Android or additional gesture claim is implied.
- Prior final local verification remains **788/788 Node PASS**, new gesture tests **35/35 PASS**, TypeScript/build/diff-check PASS; focused READ-ONLY review PASS. This docs-only closeout reuses those results and does not rerun business tests/build. Existing >500 kB bundle warning and deferred scope remain unchanged.
- Authorized normal push published implementation `2534a4085b9a5d64c488aa2b8975fa1a817460dd`; independent `git ls-remote` confirmed exact remote main. GitHub Production deployment `6937002413` / Vercel `8djfXCjoR5pBhkPoAyZ6D4yphSDM` succeeded at `2026-10-08T13:35:45Z` for that exact SHA.
- Formal Production root/JS/CSS/manifest/SW returned HTTP 200. Default and no-cache query entry used `/assets/index-B5YtJCYx.js`, SHA-256 `8a95dce9d213406f4e1dddcf36cdae315a088a1ff0076f68554b565bb159b720`, containing new gesture markers; CSS matched local build. Bundle contained one Supabase target matching accepted Production (boolean-only check; no keys printed). Exact local/online JS byte equality was not established. Immutable deployment URL asset comparison **NOT VERIFIED** because no app script was returned; deployment-SHA and formal-domain checks support the published-frontend result.
- Backend/client/SQL/RPC/Edge/scheduler/config unchanged; no new backend capability requirement or fresh live backend postflight. This round records completed prior release evidence and the user's acceptance, without accessing Production. Local docs closeout only; no push/deploy and no premature remote-sync claim.

Following implementation notes and the original checklist are historical pre-release checkpoints, superseded by this closeout.

## v0.1.20 Mobile Gesture Navigation — LOCAL AUTOMATED PASS / 2026-10-08

- Baseline: main `dec562d`, clean working tree, v0.1.19 CLOSED / PASS. Frozen contract: [specification](./v0.1.20_MOBILE_GESTURE_NAVIGATION_SPEC.md). No backend/SQL/RPC/Edge/scheduler/dependency/config change or Production access.
- New gesture coverage **35/35 PASS**, included in full Node **788/788 PASS**, zero failures/cancellations/skips. Pure recognition tests cover Today/Week/Month direction and month/year boundaries, non-mutating dates, tap/mouse, vertical-first/max drift, multi-touch, cancel, disabled/scope invalidation, 60px/800ms recognition, horizontal-intent click suppression, old MouseEvent fallback and next-tap/keyboard behavior; input/dialog/disabled/drag exclusions and Portal/modal surface gating. Vite-injected real page/Hook handlers cover Calendar vs original buttons, Tasks/completed return callbacks and preserved filter/data, three other module-list Back buttons/create layers, Event/Important Date editors, selector/global modal/Portal blocks, six real display-card openers, date-cell tap and trailing click suppression. These are deterministic handler fixtures, not native iPhone pointer/scroll evidence.
- Initial relevant regression **167/167 PASS** (Calendar UI/Important Dates, navigation/persistence, Tasks P0b, Review/Lists overview, current-module interaction); final full suite includes the final expanded new coverage and all original **753** tests.
- `node_modules/.bin/tsc -b` PASS. `npm run build` PASS, 1717 modules; JS 768.28 kB / gzip 222.72 kB. Existing >500 kB chunk warning remains; no unrelated code splitting. `git diff --check` PASS. No authenticated browser/device acceptance performed by Codex.
- Read-only local alignment evidence: built public bundle has exactly one Supabase target, matching v0.1.19's recorded accepted Production project (boolean comparison only, no key/config output). Supabase/client/SQL/RPC/Edge/scheduler/dependency/Vite paths remain unchanged from accepted baseline; v0.1.20 introduces no backend capability or feature-version requirement. v0.1.19 user-confirmed CLOSED / PASS is retained evidence; no fresh live Production postflight or deployed-asset verification was performed. Do not start authenticated acceptance until the chosen environment's alignment gate is satisfied; installed Production PWA still runs the published prior frontend.

Commands executed:

```sh
node --experimental-strip-types --test tests/mobile-gesture*.test.ts
node --experimental-strip-types --test tests/mobile-gesture-ui.test.ts
node --experimental-strip-types --test tests/mobile-gesture.test.ts tests/aggregate-calendar-ui.test.ts tests/navigation.test.ts tests/navigation-persistence.test.ts tests/task-navigation-regression.test.ts tests/calendar-important-dates.test.ts tests/important-dates-flow.test.ts tests/tasks-p0b.test.ts tests/review-history-ui.test.ts tests/lists-overview-ui.test.ts tests/current-modules-interaction.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
node_modules/.bin/tsc -b
npm run build
git diff --check
```

### Original real iPhone installed-PWA checklist — historical

Prerequisite: new frontend available under separate explicit Git/publication authorization, actual assets/target/backend feature compatibility aligned. Close/refresh old tabs and restart PWA. This implementation turn neither releases nor asks the user to test the old published version. Local development remains fixed port 5175; desktop localhost is not an iPhone-installed-PWA test environment.

1. Today/Week/Month: swipe right to previous and left to next day/week/month; compare arrows, Today/current-period button and Space/view selectors. Check month-end clamping.
2. Start from date cells, Event/Important Date cards and ordinary content away from the screen edge. Swipe must not also select a cell/open a card; next normal tap must work.
3. Tasks → Hub; completed → Tasks; Review history/Lists overview → Hub; Important Dates → existing Back entry. Verify filters, folded content and warm return follow the same behavior as buttons.
4. Long vertical scroll and slight diagonal scroll must remain natural; short tap/cancel/multi-finger/pinch must not navigate. Repeat ordinary-position swipes to judge reliability rather than one successful try.
5. With Event/Task/Important Date editors, Calendar selectors, Review creation, List rename/delete and other confirmation layers open, no background date/page change. During save/delete/task completion, no background Back; preserve draft/confirmation and existing close controls.
6. Input/select/checkbox/completion/reopen/delete controls must retain normal actions and not start navigation. List-detail drag/auto-scroll remains as before; no detail swipe-back or Sheet-close gesture should appear. Bottom tabs and original Back buttons still work normally.

Historical instruction: record actual PASS/FAIL and missed recognitions/accidental clicks; automated fixtures alone do not prove native behavior. Current manual coverage and its limits are recorded in the final acceptance section above; original checklist items are not all automatically marked PASS.

## v0.1.19 Final Acceptance / Closeout — CLOSED / PASS / 2026-10-08

- **User-reported final Production / installed-PWA manual acceptance PASS**. The user explicitly confirms real Task Push succeeded on 2026-10-07 evening and accepts it as manual PASS. Local authenticated acceptance was already all PASS. Codex did not operate authenticated browser/PWA sessions; no separate device-by-device, recipient-by-recipient or notification display evidence is invented.
- Publication evidence from the authorized 2026-10-07 normal push: local HEAD/origin/main/live remote became `9f30f5e48eaa34282a5b2ca00d2c254f90711be2`, 0/0 and clean. GitHub records Production deployment `6903188334` / Vercel `4in5dLHFYnz4WJC2KbNQjuAEXgsg` success for that exact revision at 14:21:52 Asia/Shanghai. Production root/JS/CSS/manifest/SW HTTP 200, manifest standalone, correct Supabase target. Public JS hash differs from local build; normalized statement comparison localized differences to existing public Push configuration/enablement branches, while Task code structure matched. No private credential values were read/output.
- **Minimal independent READ-ONLY backend review**, 2026-10-08, project `ximazjhxvmktpcdbypka`, transaction_read_only=on. Window: 2026-10-07 18:00–24:00 Asia/Shanghai. Ledger: **1 Task / 3 subscriptions / 3 rows**, all **sent + delivered + provider 2xx**, failed=0, claimed=0; maximum claim delay from due_at **2.116901 seconds** (not device-visible latency). Total retained Task ledger is likewise 3 sent rows; duplicate groups for `(task_id, occurrence_date, subscription_id, due_at)` **0**, unique identity constraint validated. Multiple subscription rows are expected per-device fanout, not duplicates.
- Same-window Cron **360/360 succeeded**, failed/other=0. Unique active once-per-minute scheduler/target/command fingerprint unchanged; sender independently remains ACTIVE v4 / verify_jwt=false with unchanged bundle fingerprint. **Historical HTTP responses for that window are no longer retained (0 responses)**, so this review cannot independently reassert per-run HTTP 200/completed, provider dispatch count or exact browser-visible duplicates. Earlier rollout HTTP compatibility evidence below remains historical evidence; ledger provider success and user visible-Push PASS provide the current acceptance basis.
- Evidence query reads aggregates only: no title, task/member/user/subscription IDs, endpoint, credential or other personal content returned. No Production data creation, mutation, cleanup, manual sender invocation or deployment. No new module/concurrency/overflow scope.
- Final closeout verification is docs-only: `git diff --check`, scoped staged diff/business-tree preservation and actual Project State Push Gate against the verified origin/main; no new business behavior to retest. Previously passed Node753/full, Node143/focused, Deno54+48, SQL935+40-per-path and TypeScript/build remain applicable to unchanged implementation. Existing bundle/overflow/best-effort limitations stay recorded and non-blocking.
- v0.1.19 **CLOSED / PASS**. This round makes only a separate docs closeout commit and does not push. Final **REMOTE_SYNCED** requires subsequent explicit authorization and independent HEAD/origin/live-remote verification; it is not inferred from acceptance or the old synced implementation commit. Next-stage lessons-learned-first PWA evaluation and preserved Market Validation / Commercialization Study route are recorded in PROJECT_STATE/BACKLOG/DECISIONS.

## v0.1.19 backend rollout + local authenticated acceptance — pre-deploy checkpoint / 2026-10-07

Historical pre-deploy checkpoint, superseded by the final publication/acceptance record above; pending/NOT RUN statements below describe that checkpoint only.

- Production project `ximazjhxvmktpcdbypka`: exact `2026-10-05-v0.1.19-task-reminders.sql` applied once with its BEGIN/COMMIT; SHA-256 `84cf08fc5f6f85948dec108954296e3319f976c10c24092c9fe31c8e04ec944a`. Read-only postflight PASS: Task fields/constraints/trigger/marker, historical reminder/timezone null, ledger identities/indexes, service-only candidate/claim/check, private helpers, browser denial and Tasks module locking. Existing Event/Important Date RPC/ACL/history preserved. Old ACTIVE v3 natural Cron run 20077 succeeded / HTTP 200 / completed after SQL.
- Only send-reminders deployed to **ACTIVE v4** on 2026-10-06 00:07:25 Asia/Shanghai, with `verify_jwt=false`. Deployment `ximazjhxvmktpcdbypka_83f9152a-8bd7-47da-884d-968a5dd1347b_4`; bundle SHA-256 `5630c546285fc4345b02850ce8306f96cf47dff35cb687d799f6c0b324e7ccb2`. Uploaded source graph matched clean implementation commit `b53ad3cfbbc63a6d8409e1bcb0ec2cc2a40b311d`. Unique minute scheduler/target/config and secrets unchanged; no extra SQL, test business data or frontend deployment.
- Post-deploy natural runs **20082/20083/20084** (00:08/00:09/00:10 Asia/Shanghai): Cron succeeded, matching HTTP 200/completed, elapsed 281/130/357 ms, no timeout/transport/candidate-selection failure; failed/finalize_failures/unexpected_task_errors all 0. Runtime logs showed normal boots and no Error/Warning records. Task candidate count 0, scanned existing sources 6, due eligible/sent 0: **backend/scheduler compatibility PASS**, not real Task Push acceptance. Task RPC/legacy function ACL and historical ledger fingerprints unchanged; no observed Event/Important Date regression, no actual-delivery claim.
- Local pre-frontend gate: clean implementation HEAD/source, rebuilt frontend and actual served Vite client both target the same Production project; public client configuration available, 5175 strict-port HTTP 200, actual new TaskSheet served. No secret values inspected/output. TypeScript/build PASS before user login; Codex did not drive authenticated product sessions.
- **User-reported local authenticated pre-frontend acceptance all PASS**, received 2026-10-07: historical Task display/reminder off/no auto-fill; new no-due off/due defaults and three presets/canonical reopen; due change/removal, preset edit, complete/reopen; Personal/self, Shared/assignee and Shared/current-members copy; existing two-account Shared edits/assignment/Realtime/canonical reread; narrow-screen controls. This reports the user's local browser results; it does not establish Production installed-PWA or real Task Push delivery.
- Final pre-push recheck (docs-only changes): focused Node **143/143**, zero failures/cancellations/skips; TypeScript/Vite build PASS (1715 modules; existing bundle warning only); diff hygiene checked before docs commit. Full Node **753/753**, checked Deno **54/54** plus legacy runtime **48/48**, and SQL **935 assertions + 40 waits per fresh/upgrade path** remain valid because implementation/SQL/config/dependencies are unchanged. No need to recreate SQL databases or rerun the entire suite for governance updates.
- Remaining after separately authorized Git push/frontend publication: read-only deployed revision/assets/project-target/backend capability alignment; user refresh/restart installed PWA to receive new frontend; bounded Production Task controls/canonical persistence/recipient and relevant Shared regression; real scheduled Task Push on existing supported installations, correct recipient/device behavior and no duplicates, with natural Cron/ledger evidence. No final PASS or version CLOSED until that evidence exists. No new account, module-lifecycle/concurrency framework or unrelated UI audit is required by this checkpoint.

## v0.1.19 final local integration — READY_FOR_PRODUCTION_PATCH_REVIEW / 2026-10-05

Historical local implementation checkpoint, superseded by the rollout/acceptance record above. At this checkpoint all four approved tasks were implemented locally; Production and real-account/PWA acceptance were NOT RUN.

- New Task Node suites **21/21**, focused Task/aggregation/Home/P0b/reminder/claim/mixed-source regression **258/258**, full `node --test tests/*.test.ts tests/*.test.js` **753/753**, zero failures/cancellations/skips. Intercepted Edge entrypoint additionally covers Task source scan, exact raw-marker claim/check parameters, false/error pre-send failed finalization and incomplete Task scan abort without provider dispatch. Existing empty-Task fixtures explicitly supply the new required dependencies.
- `deno check --cached-only --no-lock --node-modules-dir=none --config supabase/functions/send-reminders/deno.json supabase/functions/send-reminders/index.ts` PASS for complete production graph. Checked `task-reminders`, `task-reminder-delivery`, `mixed-source-reminders`, `important-date-claim`, `important-date-reminders`, `important-date-candidates`, `time-zone` suites **54/54 PASS**. Existing `reminder-due`, `recurring-reminders`, `send-reminders` Deno runtime suites **48/48 PASS** with `--no-check --allow-read` and same cached config flags. No dependency installation/lockfile change. Timing-dependent mixed-worker test now has deterministic first-wave barrier; assertions unchanged.
- `npm run build` TypeScript/Vite PASS: 1715 modules, JS 764.20 kB / gzip 220.91 kB; existing >500 kB bundle warning only. `git diff --check` and Python AST syntax PASS.
- SQL fresh/upgrade verification below: **935 assertions + 40 actual lock waits per path**; actual RPC/scanner 1000/1001 + raw timestamp parity. Tests use existing Docker and guarded temporary DB names only; no Production/local-main DB connection or persistent project-data root.
- Injected actual TaskSheet handlers prove new-only 08:00 default, no-due off, historical-null due edits off, preset persistence, removal clearing, recipient copy, timezone failure before any write and canonical reread/close ordering. Exact unsigned Chrome CDP viewport 320/375px with actual SSR Sheet/final CSS: no horizontal overflow, controls in bounds, due/reminder heights 52/46px; 320px screenshot inspected. Real-device interaction/Push delivery is not established by static geometry.
- Final focused review: correctness, simplicity, architecture, security and bounded capacity PASS. Event/Important Date database function definitions and ACL preserved; shared due/timezone/Web Push/SW files unchanged. Existing 50-delivery overflow starvation is recorded, not corrected. Database pre-send qualification cannot atomically cover later provider dispatch/retract notifications; current pipeline semantics retained.

Historical next step (now completed above): separate Production patch/capability review and authorization. Exact SQL must precede new sender; missing Task candidate RPC aborts the whole run. Postflight/backend alignment must precede new authenticated frontend acceptance; local tests are not deployment or user Push PASS.

## v0.1.19 Task reminder persistence / backend — LOCAL PASS / 2026-10-05

- `python3 -u supabase/tests/task_reminder_local.py --red`: frozen `34e52df…` lacks Task reminder columns.
- `python3 -u supabase/tests/task_reminder_local.py`: PASS on guarded disposable local Docker DBs only; fresh canonical schema and baseline + exact forward patch have full public catalog/ACL parity. Historical Task fields/audit rows and legacy Event/Important Date/status-authority functions unchanged; reminders/timezones null; drift/replay rejected atomically.
- Each path: all 17 SQL files / **935 assertions** (54 new); **40 real observed waits**, including module/Space/source/ledger waits, complete/reopen, assignee round-trip, leave/remove FK set-null, due removal, subscription expiry/grace expiry and concurrent duplicate claim. Actual Task candidate RPC feeds existing scanner for **1000/1001** keyset boundaries and raw PG microseconds.
- Old Task exact-column assertion now includes only the three approved columns; existing Node ledger assertion includes task_id. No existing authorization or behavioral assertion removed.
- Cleanup drops only guarded disposable DBs; it does not delete Personal Spaces individually or touch local main/Production. Python AST syntax PASS. Production capability/rollout and real-device acceptance NOT RUN.

## 2026-10-05 — v0.1.18 final acceptance / closeout — CLOSED / PASS

User confirms **`FINAL_MANUAL_REGRESSION = PASS`** for the final implemented frontend. Slice 3 **T1/T2/T3/T4 CLOSED / PASS**; Slice 3 and v0.1.18 **CLOSED / PASS**. T4 Important Date functional manual + same-range retention UX PASS; P0a Calendar Event retention manual PASS; P0b automated PASS and normal filter/complete/reopen included in final manual regression; current-modules stage interaction cleanup PASS. Earlier manual-pending/UX-OPEN/NOT-STARTED statements below are dated historical checkpoints, superseded by this final record.

Final closeout rerun:

- Relevant focused suites **470/470 PASS**: Home Event/Task/Important Date, Calendar Event/Important Date retention, active exact target/editor, T1 date projection/query/flow, full Important Dates CRUD/Reminder, Tasks P0b and module snapshots, navigation/session restore, Event recurrence/Realtime and Reminder regressions.
- Full Node suite **732/732 PASS**, **0 failures / 0 cancelled / 0 skipped / 0 todo**; includes repository-local Project State Push Gate tests. The obsolete navigation suite is removed; active authority coverage remains.
- `npm run build` / TypeScript **PASS**: 1715 modules; JS **762.96 kB / gzip 220.60 kB**. Existing >500 kB warning remains, no code splitting.
- `git diff --check` **PASS**. Business/test files preserved byte-for-byte in this final review round; governance updated only. Actual commit-trailer/tree Push Gate and live remote verification belong to the authorized Git closeout and are reported after execution.

```sh
node --experimental-strip-types --test tests/home*.test.ts tests/calendar*.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/tasks-p0b.test.ts tests/module-reentry-ui.test.ts tests/navigation*.test.ts tests/recurrence.test.ts tests/reminder*.test.ts tests/task*.test.ts tests/aggregate-*.test.ts tests/event-edit*.test.ts tests/global-create*.test.ts tests/current-modules-interaction.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Previous unsigned React/375px/320px checks remain automated evidence; final manual PASS is the user's report. No extra Production/PWA-specific acceptance was performed or inferred from repository sync. Existing Slice 1/2 Production/Push acceptance remains as recorded. No backend/schema/RPC/Realtime/dependency contract changes require a new rollout in this closeout. Future major features can trigger another whole-product interaction audit; this closes the current implemented modules stage only.

## Historical automated checkpoint (superseded by final closeout above) — 2026-10-05 Current implemented modules stage interaction cleanup — LOCAL AUTOMATED PASS

- T4 Important Date functional manual + retention UX PASS and P0a Calendar Event user manual PASS are preserved. P0b remains local automated PASS; its normal behavior joins the final regression, without a separate manual failure-simulation blocker. Slice 3 remains IN PROGRESS; no new authenticated/Production/PWA PASS is claimed. This is stage cleanup for current implemented modules, not permanent product-wide audit completion; future major features may trigger another audit.
- Reference-first proof: old controller `.open` had no production caller; App only instantiated/reset/passed empty pending state. Delete `useImportantDateHandoff`, App navigation wiring, full Important Dates pending/returnTo/list-handoff branches and unused `startOfDay`. Preserve ordinary module/view-all/session restore, full-module snapshot/CRUD and list read/error/loss handling. Active IDs/request types now live in `useImportantDateTarget`; shared exact canonical reader, target/editor, request generation, mutation guards and Home/Calendar direct Sheets stay active.
- Remove 39 obsolete Page/navigation-fixture tests; migrate active direct target/editor authority to 23 tests, alongside existing Home/Calendar/CRUD regression. Add 7 current-stage interaction tests and 2 module wording tests. Important Date retained content now says 更新中; cold entry still says 正在读取. Event/Task get local Escape, Tab containment, initial heading focus and close focus return; recurring Event chooser keeps its own scope, focus and cancel semantics. Ordinary Event trash icon gets named explicit confirmation; cancel performs no write. Busy Escape cannot dismiss an unresolved mutation. No generic modal framework. Task/Important Date confirmations and all save→close lifecycle ordering remain unchanged.
- Core **48/48**, related **470/470**, full Node **732/732 PASS**, zero failures/cancellations/skips. Count changed from 739: remove 39 obsolete tests, add 23 target authority + 7 stage interaction + 2 wording cases. `npm run build` / TypeScript and `git diff --check` PASS; 1715 modules, JS **762.96 kB / gzip 220.60 kB**. Existing >500 kB bundle warning only; no code splitting.
- Isolated unsigned real React StrictMode/DOM PASS: Event/Task/Important Date initial focus, both Tab boundaries, Escape and trigger focus return; ordinary Event confirm/cancel, busy Escape guard; recurring scope chooser focus/Tab/cancel without closing parent. The browser check exposed confirmation-cancel focus falling outside the Sheet when its old form node disappeared; a local heading fallback now keeps focus inside. Built-CSS mobile geometry **6/6 PASS** (three Sheets × 375/320px), no overlap/horizontal overflow. Injected I/O only, no authenticated session or Production operation.
- READ-ONLY served 5175 and built frontend target both match linked backend. No new schema/RPC/RLS/Realtime contract; the previous capability gate still applies. No secret/config credential inspection/output, dependency, persistent cache, generic store, keep-mounted page or external project change. Prior T4/P0a/P0b implementation is preserved; only the Calendar Important Date unused navigation-origin field/type changed in its existing untracked hook.
- Docs updated: PROJECT_STATE/DEVLOG/TESTING/BACKLOG plus current navigation assumptions in DECISIONS/spec. No commit/amend/push/deploy/Production write. Stop at the final user regression listed in TESTING.

```sh
node --experimental-strip-types --test tests/important-date-target.test.ts tests/current-modules-interaction.test.ts tests/important-dates-flow.test.ts
node --experimental-strip-types --test tests/home*.test.ts tests/calendar*.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/tasks-p0b.test.ts tests/module-reentry-ui.test.ts tests/navigation*.test.ts tests/recurrence.test.ts tests/reminder*.test.ts tests/task*.test.ts tests/aggregate-*.test.ts tests/event-edit*.test.ts tests/global-create*.test.ts tests/current-modules-interaction.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

User-run final regression checklist at **http://127.0.0.1:5175** — subsequently reported PASS at final closeout:

1. Home Event/Task/Important Date → own Sheet → close/cancel/save, plus 查看全部 into the ordinary full module. Home warm return keeps all three sections, next canonical result updates them, no wrong object/Space or reopen. Calendar date/view/filter persist after direct Sheet interactions; Event/Important Date warm cards stay visible and Realtime/canonical refresh remains correct.
2. Full Important Dates from 功能中心/查看全部 and refresh/session restore: current/Past/filter/create/edit/Reminder settings/delete still work; back returns to 功能中心. Warm content uses 重要日更新中, cold entry uses 正在读取. No legacy row-to-module navigation is restored.
3. Full Tasks P0b normal behavior: switch all/single Space filters; complete open and reopen completed Tasks; open Sheet uses canonical fields, sorting/next row/Realtime/warm snapshot remain correct. If an ordinary network failure happens, verify error/retry rather than endless loading. Do not deliberately cause Production failures; status/loss/race/error cases are automated.
4. Desktop Event/Task/Important Date Sheets: initial focus is inside; Tab/Shift+Tab stay inside; Escape closes or cancels the active confirmation; closing returns focus to an existing trigger. Check ordinary Event delete cancel/confirm and recurring Event only-this/current-and-future chooser. Task and Important Date keep existing confirmations; reminder presets and save/close behavior remain natural.
5. Existing Review/Lists/我的/功能中心 navigation and session restore still work. Module disable/re-enable preserves data and removes/restores applicable projections. User-operated auth/Space boundaries remain authoritative; no special Production destructive/loss fixture is required in this stage.
6. 375px main / 320px fallback: cards, Sheets, confirmation buttons and source labels have no overlap/truncation/horizontal overflow. Keyboard/physical-device/authenticated acceptance is user-run; isolated automation does not claim it.

Final local manual regression: user reports FINAL_MANUAL_REGRESSION = PASS. The earlier pending status below is historical. No additional Production/installed-PWA-specific acceptance is claimed; normal Git closeout is separately authorized and is not deployment verification. Future major modules may warrant another whole-product consistency audit.

## Historical checkpoint (normal behavior joins final regression above) — 2026-10-05 Slice 3 Tasks P0b — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

Current user-reported Calendar Event P0a manual acceptance: **PASS**. T4 Important Date functional + retention UX: **PASS**. Tasks P0b: **local automated PASS; authenticated/manual acceptance NOT RUN**. Slice 3 remains IN PROGRESS; P1 cleanup is pending. Historical P0a manual-pending checkpoints below are superseded by the current user PASS.

- New Tasks P0b **33/33 PASS**: first filter failure exits loading with error/current-filter retry; retained refresh failure preserves rows; retry success; old-filter data only supplies picker; A1→B→A2 late success/error and batched A→B→A action cancellation before render; fresh open/completed complete/reopen; wrong status/deleted/disabled/membership/member-record/assignee/auth loss refusal; expected-status conditional UPDATE race; exact identity mismatch; synchronous duplicate click lock; late filter/role/scope/module/user/Auth/unmount requests; unknown eligibility versus confirmed loss; shared exact Sheet qualification and original channels/cleanup. Initial 25-test RED run failed 20 before the fix.
- Related **168/168 PASS** including Home Task qualification/retention, full Tasks snapshot, Task ordering/aggregation/filter/navigation and Realtime. Full Node **739/739 PASS**, zero failures/cancellations/skips; includes unchanged Calendar Event P0a/Important Date retention, T1/T2, module snapshots, Event recurrence and Reminder.
- `npm run build` / TypeScript and `git diff --check` **PASS**. Vite 1716 modules, JS **763.26 kB / gzip 220.49 kB**; existing >500 kB warning only. No code splitting/dependency change.
- Isolated unsigned real React StrictMode **PASS**: first filter error/retry, retained content + refresh failure/retry, waiting on canonical exact Task, refusing stale completed status, successful fresh complete/reopen. Actual DOM/built-CSS error-with-retained-content geometry **2/2 PASS** at 375/320px, no overlap/horizontal overflow, controls ≥44px. 320px screenshot visually inspected. Injected I/O only; no authenticated browser or Production operation.
- READ-ONLY served development/build target matches linked backend. Qualification and status predicate use existing Task/module/member/user read and UPDATE capabilities; schema/RPC/RLS/Realtime contracts unchanged. Prior backend capability gate remains applicable; no new live catalog postflight. Fixed local server remains 5175. No .env/credential inspection or secret output.

```sh
node --experimental-strip-types --test tests/tasks-p0b.test.ts tests/aggregate-tasks*.test.ts tests/task*.test.ts tests/module-reentry-ui.test.ts tests/home-important-dates.test.ts tests/home-aggregation.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

User-run P0b acceptance at `http://127.0.0.1:5175` (pending):

1. Full Tasks: all/single Space filter and completed screen still select/order correctly. If a new filter's canonical read fails, loading ends with error + retry; retry targets the selected filter. Same-filter refresh failure keeps validated rows and exposes retry. No deliberate Production failure simulation is required; automated barriers cover those failures.
2. Complete a fresh open Task; it leaves open rows and appears in completed after canonical reread. Reopen a fresh completed Task; it returns to open. Open Task Sheet still uses fresh canonical fields.
3. User-operated second account changes status/assignee or deletes the Task before the first account acts: stale complete/reopen must not repeat/reverse an obsolete operation; fresh status/permission decides, with reread/feedback. Disabled module/member loss/auth change must not permit stale writes.
4. Rapidly switch Space filters or leave the module while qualification is pending; late actions must not mutate old targets or replace the current filter's content. Home Tasks and Realtime/snapshot warm return remain correct.
5. 375px main target / 320px fallback: error/retry, rows and completed actions remain readable without overlap/overflow. Authenticated/device acceptance is performed by the user, not Codex.

No commit/amend/push/deploy/Production write or P1 cleanup in this task. Stop at manual acceptance.

## 历史自动检查点（后续用户 manual PASS）— 2026-10-05 Slice 3 P0a Calendar Event retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

Current user-reported T4 Important Date functional + same-range retention UX acceptance: **PASS**. Calendar Event P0a: **local automated PASS; authenticated/manual re-test NOT RUN**. Slice 3 remains IN PROGRESS; Task P0b and P1 cleanup are pending. Historical T4 UX-OPEN/manual-pending checkpoints below are superseded for Important Date only.

- Focused **228/228 PASS**, full Node **706/706 PASS**, no failures/cancellations/skips. Covers first load/validated display-only slot, same-range first-frame restore, pending Space refresh, mounted refresh/error/retry, fresh replacement after delete/edit/recurrence exception, complete empty snapshot, retained click waiting for canonical source, missing/inaccessible/out-of-range rejection, auth/member/role/filter/view/range/timezone invalidation, A1→B→A2 actions/reads and original Realtime reconnect/cleanup. Event Feb29 SKIP and Important Date fallback coexist unchanged. Full regression includes T1/T2, Home/full-module snapshots, navigation and Reminder.
- Isolated unsigned real React StrictMode DOM trace **PASS**: all captured warm commits contain the Event and no cold Loading; unresolved Space/canonical reads retain it; immediate click waits and opens the fresh editor; mounted refresh failure preserves rows + retry. Injected I/O only; no authenticated browser/session or backend operation.
- TypeScript/Vite build and diff-check **PASS**. 1716 modules, JS **761.61 kB / gzip 220.03 kB**; existing bundle-size warning recorded without code splitting. Actual Calendar/status SSR with final built CSS, refresh/partial/error/empty × 375/320px: **8/8 geometry PASS**, no overlap/horizontal overflow. Static evidence does not establish touch/keyboard/device acceptance.
- Read-only development/build target matches linked backend; Event/member/exception/Sheet API contracts unchanged. Previous capability gate remains applicable; no new live catalog postflight or backend change. No credential/.env file inspection or secret logging. Fixed `127.0.0.1:5175` server started for user re-test; no port change, commit/push/deploy or Production write.

```sh
node --experimental-strip-types --test tests/calendar-important-dates.test.ts tests/home-important-dates.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/event-edit-*.test.ts tests/recurrence.test.ts tests/module-reentry-ui.test.ts tests/navigation*.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

User manual re-test at `http://127.0.0.1:5175` (Event P0a only, pending):

1. Refresh the page, load a range containing Event cards, then Calendar→Home→Calendar without changing filter/view/range. Event cards must exist immediately without “正在读取日程”; Important Date cards must keep their already accepted retention behavior.
2. Click a retained Event immediately on return. It opens after current canonical reconciliation, using fresh fields; deleted/moved/inaccessible objects show feedback instead of a stale editor. Check both ordinary and recurring Events.
3. Edit/delete/reschedule/recurrence change and return to Calendar: presentation remains during reread, then canonical results replace it; date/view/filter stay unchanged. User-run second-account Realtime change should follow the same behavior.
4. If connectivity failure occurs, existing content remains with retry; retry recovers. Failed reconciliation must not authorize a stale editor. Cold first load failure keeps its normal error/retry behavior.
5. Check auth/member/Space loss removes invalid rows, and 375px/320px surfaces remain usable without overlap/overflow. This is user-operated authenticated/device acceptance; Codex does not drive those sessions.

Stop at manual re-test. No P0b/P1 implementation, Git publication, deployment or Slice 3 closeout in this task.

## 2026-10-04 — T4 retention / safe range transition — LOCAL AUTOMATED PASS / FUNCTIONAL MANUAL PASS / UX RE-TEST REQUIRED

User reports functional manual acceptance PASS for display/views/date behavior/filter/toggle/own Sheet/edit/delete/Event coexistence/basic mobile. Retention UX acceptance remains OPEN; this fix requires user re-test, not T4 closeout.

- Core focused **134/134** plus App lifecycle **4/4 PASS**. Covers cold load, validated nonempty/empty snapshot, cross-unmount warm restore before unresolved canonical/Space reads, Day→Week→Month/disjoint range, intersection-only presentation, partial coverage never published as complete snapshot, accessibility incomplete versus confirmed 0/1, same/new-range refresh errors/retry, exact fresh retained-click authority, scope/auth/filter/timezone invalidation, canonical edit/delete slot replacement, unchanged-range selection, StrictMode single actual start and A1→B→A2 slot safety.
- Related regression **545/545**, full Node **676/676 PASS**, no failures/cancellations/skips. Includes T1/T2/T3, Home Event/Task/Important Date retention/direct Sheets, full Important Dates/Past/CRUD/Reminder, v0.1.16 Tasks/Review/Lists snapshots, Event Calendar/Realtime/recurrence/Feb29 SKIP and navigation/session restore. `npm run build` and `git diff --check` PASS; 1714 modules, JS **757.28 kB / gzip 218.46 kB**. Existing bundle warning recorded, no code split.
- Actual unsigned Calendar/status SSR and built CSS, retained refreshing/partial/error-retry/validated-empty × 375/320px: **8/8 geometry PASS**; no overlap, escaped controls or horizontal/card overflow. Month cells remain ~44.7px at 375 and ~36.8×44px at 320. 320px error screenshot visually checked; no authenticated/device UX claim.
- Read-only live development configured URL and build URL match linked backend; canonical data/projection/target/editor/CRUD/Reminder contracts unchanged. Previous T4 backend capability gate and user functional PASS remain applicable; no new backend/schema/RPC/Realtime contract. No .env or credential file read, key output, authenticated browser operation, Production write or Git publication.

```sh
node --test tests/calendar-important-dates.test.ts tests/important-date-projection-flow.test.ts tests/home-important-dates.test.ts
# Also run App lifecycle cases added after core focused verification:
node --test --test-name-pattern='App.*signal rejects' tests/home-important-dates.test.ts
# Related regression: prior T3 regression command + tests/calendar-important-dates.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Minimal user UX re-test at existing `http://127.0.0.1:5175`:

1. Calendar→Home→Calendar, same filter/view/range: Important Dates remain immediately visible, no full Loading blank.
2. Day→Week→Month→next month: Event content remains independent; safe Important Date intersection stays while new-range coverage is explicitly updating, then fresh results replace it. A disjoint range may temporarily have no Important Date cards without claiming confirmed empty.

No artificial error simulation required. Keep T4 `FUNCTIONAL MANUAL PASS / UX RE-TEST REQUIRED`, Slice 3 IN PROGRESS; deferred final interaction audit follows UX PASS under separate authorization. No commit/push/deployment in this task.


## 2026-10-04 — T4 first implementation checkpoint (superseded by retention/UX checkpoint above) — LOCAL AUTOMATED PASS / READY FOR MANUAL ACCEPTANCE

- T4 focused integration **20/20 PASS**. Executes real CurrentSpaceApp/CalendarViews/T1 projection/T3 target/editor and existing Sheet callbacks with injected canonical I/O; real target adapter/CRUD/Reminder contracts remain covered by existing tests. Fixed civil dates and an injected Event read-loop timer avoid elapsed-time assertions. First rendering and direct-open tests failed before implementation.
- Coverage: exact local 1/7/42-cell bounds; past/future non-repeat; annual visible years/Dec→Jan; future anchor and Feb29 fallback; identity ties across Spaces; deterministic date-items-before-Events; all/single filter; disable/re-enable without deleting data; membership/role/auth/unmount invalidation; A1→B→A2 target and projection races; fresh canonical Reminder/timezone/raw marker; own Sheet without module navigation/Event dispatch; unchanged Event click; date/annual/start-year/repeat edit and delete reprojection; failed/missing/disabled targets; stale save callbacks; independent error/retry/unresolved refresh; foreground refresh and original Event channel notification/cleanup.
- Focused **198/198**, related regression **521/521**, final full Node **652/652 PASS** (no failures/cancellations/skips). Includes all T1 foundation tests, T2 handoff, T3 Home 80 tests, Important Date full module/CRUD/Reminder, Event recurrence/Feb29 SKIP/edit/Realtime, Tasks/Home, navigation/filter/session restore and v0.1.16 module snapshots. `npm run build` / TypeScript and `git diff --check` PASS. Vite 1714 modules; JS **754.49 kB / gzip 217.63 kB**, existing >500 kB warning only.
- Mobile unsigned static geometry **12/12 PASS** using actual Calendar/Sheet HTML and built CSS: today/week/month × view/Sheet × 375/320px, mixed Event/Important Date and long name/Space. No overlap, horizontal overflow or controls outside container; full ID card name wraps. At 375px month cells ≥44.7px both dimensions; 320px ~36.8×44px, meeting its no-overlap/overflow goal. Sheet/new row controls ≥44px high. Original Calendar header controls remain 40px. Initial 320px aspect-square/min-height overlap failed and was corrected with explicit width/min-w-0; screenshots visually inspected. Static tests do not claim real-device touch/keyboard/scroll acceptance.
- Environment gate READ-ONLY PASS: development/build target matches linked backend; fresh catalog is transaction_read_only=on, has all canonical14 columns, required tables/RLS/SELECT policies, existing CRUD/Reminder overloads and module-toggle capabilities. No new backend/schema/RPC/Edge/scheduler contract or Production write. CLI credential used internally, no credentials/.env contents logged. Codex did not operate authenticated browser sessions. Existing sender/Push Production acceptance remains historical.

```sh
node --experimental-strip-types --test tests/calendar-important-dates.test.ts
node --experimental-strip-types --test tests/calendar-important-dates.test.ts tests/aggregate-calendar*.test.ts tests/important-date-projection*.test.ts tests/important-date-handoff.test.ts tests/home-important-dates.test.ts tests/important-dates-data.test.ts
# Related regression: preceding T3 regression command below + tests/calendar-important-dates.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

User-run authenticated/manual checklist (NOT RUN):

1. Today/week/month (including adjacent-month cells) shows Important Dates; month selection reveals the day's cards.
2. Annual/non-repeat, historical/future/anchor and Feb29 dates resolve correctly.
3. All/single Space filters preserve ownership and correct source labels.
4. Disable hides that Space; re-enable restores preserved records after reread.
5. Important Date click opens its own Sheet on Calendar, with canonical Reminder/timezone settings; never EventSheet/full module.
6. Change date/month/day/start-year/repeat: old occurrence goes away, new date appears only when in range.
7. Delete: occurrence disappears after canonical reread; save/close/cancel stay on Calendar with same date/view/filter.
8. Mixed same-day Event + Important Date shows both; ID-first, Event order preserved.
9. 375px phone and 320px fallback: month/day/week/long names/Sheet, touch, keyboard/scroll, no overlap/overflow.
10. Existing Event open/create/edit/delete/recurrence/filter/Realtime and Home three-section retained return/direct Sheet/CRUD/Reminder remain correct.

Use existing `npm run dev` / `http://127.0.0.1:5175`; do not change the fixed port. T4 remains LOCAL AUTOMATED PASS / READY FOR MANUAL ACCEPTANCE; T1/T2/T3 closed, overall/Slice 3 IN PROGRESS. Deferred final Interaction Consistency & Cleanup Audit is not performed here; final Slice 3 Production/PWA acceptance follows T4 and that audit. No Git publication or deployment in this task.

## 2026-10-04 — v0.1.18 Slice 3 T3 final acceptance / closeout — CLOSED / PASS

`T3_AUTHENTICATED_LOCAL_ACCEPTANCE = PASS` (user-reported). Home Event / Task / Important Date all PASS; return to all three preserves content without Loading flash; single rows open their own Sheet directly on Home. Important Date top3, next-occurrence order, source Space, fourth-row refill after delete, disable/re-enable inclusion/order, edit/save, Reminder edit/save, delete, close/cancel staying Home, view-all entering full module, and basic mobile layout PASS. This supersedes the historical manual-pending checkpoints below. It does not establish current T3 installed Production/PWA acceptance.

Final full accumulated diff review PASS: canonical authority remains Supabase/RLS; retained rows cannot initialize stale editors or authorize mutations; exact readers and current canonical reconciliation qualify actions. Auth/scope/date/range/confirmed module invalidation, A1→B→A2, late target/list/write results, refresh-error retention, original Realtime cleanup and cross-Sheet opening tickets are covered. No new backend/dependency/Realtime/cache/store/router/framework or T4 code. T2 and full-module contracts are preserved.

- Focused **205/205 PASS**: Home Event/Task/Important Date retention/actions/direct Sheet, Home aggregation, T1 pure projection/reader/lifecycle, T2 handoff, Important Dates adapter/entry/full-module flow/UI.
- Relevant regression **501/501 PASS**: additionally Calendar/Event recurrence/edit, Event/Task Realtime, Reminder/CRUD, v0.1.16 Tasks/Review/Lists snapshots and navigation/session restore.
- Full Node **632/632 PASS**, no failures/cancellations/skips; `npm run build` / TypeScript PASS; `git diff --check` PASS. Vite 1712 modules, JS **750.17 kB / gzip 216.46 kB**; existing >500 kB warning only, no code splitting.

```sh
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/home-aggregation.test.ts tests/important-date-projection*.test.ts tests/important-date-handoff.test.ts tests/important-dates-data.test.ts tests/important-dates-entry.test.ts tests/important-dates-flow.test.ts tests/important-dates-ui.test.ts
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-*.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts tests/task*.test.ts tests/review*.test.ts tests/lists*.test.ts tests/module-availability.test.ts tests/module-reentry-ui.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

T3 CLOSED / PASS (local automated + authenticated local acceptance); overall/Slice 3 IN PROGRESS, T4 NOT STARTED. Next is a separately authorized T4 Calendar projection prompt. After T4/functional completion and before Slice 3 final closeout, perform the deferred Interaction Consistency & Cleanup Audit recorded in BACKLOG, then arrange final Slice 3 Production/PWA acceptance. Normal Git remote publication may trigger existing Vercel automation; it is not manual deployment or Production acceptance. No Production write or Codex logged-in session operation in this closeout.

## v0.1.18 Slice 3 T3 Home Important Date direct Sheet — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

User-confirmed Home three-section retained-return UX is PASS. New frozen interaction: Home single Event / Task / Important Date opens its own Sheet; title/view-all alone navigate to the full module. Important Date direct-open authenticated/mobile acceptance and full T3 acceptance are pending. Slice 3 IN PROGRESS; T4 NOT STARTED.

- TDD first reproduced Home unmount on row click. New Home tests execute real App/Home/target/editor handlers with injected network: navigation spy and page mount counter prove zero navigation/full-module mount, one exact target read, Home visible throughout and no full-list prerequisite even with unresolved list or global availability (shared target/T2 regression additionally holds real `resolveHubEligibility` Review qualification pending).
- Canonical14 authority including Reminder preset, timezone and raw `reminder_schedule_changed_at` comes from fresh exact target, never a retained row. Existing adapter verifies initial/final Auth, both identity filters, current membership/role, enabled module, Space identity and loss-vs-error semantics. Home target controller rejects mismatched returned identities too.
- Save/delete/close remain Home. Mutation tests cover canonical update/delete helpers, Reminder payload/marker ownership, retained presentation while refresh is unresolved, canonical ordering and A/B/C→B/C/D refill; no source-payload patch/full-module snapshot write. Failure keeps Home and explicit retry/confirmation, never false success. Missing/ineligible requests trigger Home reread; independent projection scope loss hides invalid rows.
- Pending cancel/unmount/sign-out/user switch/member loss/module disable/role change reject late results. Rapid A1→B→A2 publishes only A2; stale errors are masked before effects. Old save callbacks lose authority after close/scope/Auth loss; late save/delete results cannot close or refresh a newer target. Pending Event/Task↔Important Date clicks cancel existing Home opening tickets to avoid stacked Sheets.
- Full module ordinary entry/filter/Past/retained snapshot/create/edit/delete/Reminder/toggle and all 39 T2 tests PASS. Existing Home Event/Task/Important Date retention, Realtime read loops, T1 projection, Tasks/Review/Lists snapshots, Event/Calendar/recurrence, navigation/session restore and Reminder regression PASS. No snapshot shape or subscription contract changes in this task.
- Focused **135/135** (Home **80**, handoff **39**, adapter **16**); relevant regression **501/501**; full Node **632/632**, no skips. TypeScript/Vite build and `git diff --check` PASS; JS **750.17 kB**, gzip **216.46 kB**, existing >500 kB warning, no code splitting.
- Temporary outside-repo deterministic comparison uses real App/reader/Sheet, saved pre-task source and fake read-only transport: navigation **1→0**, ImportantDatesPage mount **1→0**, target reads **6→6** (Auth **2**, exact source **1**, qualification **3**). Both retain four read stages: initial Auth → canonical14 source → parallel membership/module/Space → final Auth → Sheet. After: Home remains visible, Sheet actionable before deferred Review finishes; no extra target request when global pending ends. No physical latency claim or time threshold.
- Actual shared Sheet HTML plus built CSS in isolated unsigned headless Chrome: short/long name × 375/320px **4/4 PASS**; Home stays behind overlay, z-index 40, form within viewport, no control overlap/clipping/horizontal overflow, controls ≥44px. Existing Sheet focus entry/Tab trap/Escape/focus restoration and backdrop semantics are reused; no module DOM dependency, scroll-lock or shared dialog framework added. Real device/keyboard/touch acceptance remains manual.

```sh
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/important-date-handoff.test.ts tests/important-dates-data.test.ts
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-*.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts tests/task*.test.ts tests/review*.test.ts tests/lists*.test.ts tests/module-availability.test.ts tests/module-reentry-ui.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Next user acceptance after the existing readiness gate at **127.0.0.1:5175**: all three single rows open their own Sheet on Home; title/view-all enter full Important Dates module; exact object/Space/Reminder match canonical state; close/save/delete remain Home without Loading flash; date edits/deletes reorder/refill only after reread; missing/loss/error retry and rapid clicks do not open stale/wrong objects; 375px primary, 320px no overlap/clipping/overflow, focus/keyboard/backdrop/touch behavior. Full module filter/Past/CRUD/toggle and the earlier return UX PASS must remain. Codex does not operate logged-in sessions. Built frontend target matches linked backend; required existing table/RLS/CRUD/Reminder capabilities unchanged. Previous read-only alignment evidence remains historical, not a new live postflight. No commit/amend/push/deploy/Production write.

## v0.1.18 Slice 3 T3 Important Date global-pending decoupling — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

User Home three-section return UX remains PASS; Important Date real click speed still failed the previous re-test. This implementation removes the confirmed frontend waiting relation, but does not claim real-speed PASS or full authenticated T3 acceptance. T4 NOT STARTED, Slice 3 IN PROGRESS.

- Handoff **39/39**: initial unknown/pending exact opening; real resolveHubEligibility with unresolved Review while other three qualifications finish; stable→refreshing→stable one-read publication; first confirmed valid hint without restart versus first confirmed loss; Space/member/module loss and late reply rejection; target role change invalidation versus unrelated role change; zero-eligible one-time consume/safe exit; StrictMode one actual start and pre-microtask cleanup zero starts; queued and in-flight A1→B→A2; actionable save/delete during refresh; canonical Reminder/CRUD, source identity, error/retry, background list pending/error and later confirmed loss from a pre-opening callback (also before React commits target publication), close/save/delete no reopen, sign-out/unmount, existing session navigation.
- Exact-target adapter/security tests remain unchanged: initial/final Auth, both identity filters, 14 canonical fields, post-source membership/role/module/Space qualification, confirmed loss versus transport errors and unchanged mutation helpers. Ordinary full module and retained snapshot entry regressions pass; global availability allSettled contract is untouched.
- Focused **83/83**, related regression **472/472**, full Node **603/603**, no skips; TypeScript/Vite build and diff-check PASS. Bundle JS 744.19 kB / gzip 214.77 kB; existing warning recorded, no code splitting.
- Temporary deterministic diagnostic outside the repo: actual App navigation, exact reader, module hook and Sheet; injected transport 40ms/request and Review qualification 400ms, comparing saved pre-fix Page to current source. Page mount 0.5→0.4ms; target read start 404.0→1.4ms; source end 487.3→83.3ms; qualification end 568.3→165.5ms; Sheet render/action-ready 571.2→167.6ms; publication-to-render 2.9→2.1ms. Both use six target reads. After: actionable Sheet before Review resolves (~400.4ms), no extra target read when it finishes. Assertions use pending barriers/counts/identities, not wall-clock thresholds. These figures do not measure real-account network or physical browser paint.

```sh
node --test --experimental-strip-types tests/important-date-handoff.test.ts tests/important-dates-data.test.ts tests/important-dates-entry.test.ts tests/important-dates-flow.test.ts tests/important-dates-ui.test.ts
node --test --experimental-strip-types tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-*.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts tests/task*.test.ts tests/review*.test.ts tests/lists*.test.ts tests/module-availability.test.ts tests/module-reentry-ui.test.ts
node --test --experimental-strip-types tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Next manual re-test, after the existing readiness gate: user opens Home Important Date, checks correct canonical object/Reminder/Space, click speed, close/save/delete, independent list loading/error, scope loss and 375px (320px only no overlap/clipping/overflow). Home retained-return PASS must remain. Codex does not drive authenticated sessions. Backend capability requirements remain unchanged; current built target matches linked backend, previous read-only alignment evidence remains historical, no new live catalog postflight is claimed. No commit/amend/push/deploy/Production write.

## 2026-10-04 — Home object-open latency optimization — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

User confirms Home Event/Task/Important Dates return UX (no Loading flash) PASS and correct Event/Task objects. This is not full T3 authenticated acceptance. T3 remains LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST; T4 NOT STARTED; Slice 3 IN PROGRESS.

- Focused **95/95**: Home flow/retention/action safety **51**, T2 handoff **28**, Important Date adapter **16**. Task test holds all three DB reads pending after first Auth, verifies no editor until all plus final Auth, and rejects each query failure/disable/missing/closed/auth switch/late A click; quick-complete qualification remains covered.
- Important Date tests hold the full list pending while exact-target Sheet is already actionable; the inverse ordering cannot open from a list object. List success cannot replace draft/reopen; list failure (including Auth transport failure) cannot block an independently qualified target retry. Actual sign-out closes it. Target pending supports canonical save/delete and one-time consumption. Missing, disabled/member/Space loss, query failure, identity mismatch, full 14 fields, same-label cross-Space identity, A→B→A, stale list/loss/save/delete, entry pending/confirmed loss and unmount are covered.
- Reader transport assertions: one exact important_dates SELECT by Space/id, no range/pagination or other object query; source completes before three current target qualification queries start together; first/final Auth bracket publication. Six reads, four stages. RLS SELECT alone is insufficient for module enablement. Confirmed loss supersedes a failed source read; unknown failures retain exact identity for retry. Full-list snapshots remain complete datasets only.
- Relevant regression **451/451**, full Node **592/592**, no skips. Existing Home retained content, Event/Task Realtime, T1/T2, full Tasks/Review/Lists/Important Dates snapshots, ordinary module/filter/Past/CRUD/Reminder, Event/Calendar and navigation/session restore PASS. `npm run build` / typecheck and `git diff --check` PASS. JS 743.24 kB / gzip 214.55 kB; existing bundle warning only.
- Local 40ms-per-read diagnostics use real App/handlers/Sheets and fake transport/hooks, with no Production calls or wall-clock assertions in tests. Event **3.3ms** (0 prerequisite reads), Task **124.5ms** (5 reads/3 stages, previously 206.6ms/5 stages), Important Date **164.7ms** (6 prerequisite reads/4 stages, previously 501.8ms/13 reads/12 stages), warm **162.5ms**. Independent full-list background uses 8 more reads: **14 total**, not a total-query reduction. Pagination increases background work without becoming a Sheet prerequisite.
- Readiness: built backend target matches linked project; existing read-only alignment evidence confirms required columns/RLS and prior Reminder capability. No backend/schema/RPC change, deployment or new live catalog postflight. Authenticated/browser/device acceptance remains user-owned.

```bash
node --test tests/home-important-dates.test.ts tests/important-date-handoff.test.ts tests/important-dates-data.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Manual re-test: keep all three Home return UX PASS; compare Task/Important Date opening, verify fresh name/reminder/source Space, list loading/failure independent of target editing, no reopen after close/save/delete, exact retry versus deleted/disabled/removed target, scope/auth changes and 375px mobile (320px no overflow). Existing environment alignment gate applies; no T3 authenticated PASS or remote sync is claimed.


## Home Event / Task retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

User-confirmed Important Dates return UX re-test is PASS. Home overall authenticated/manual acceptance is not complete; T3 remains LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST, T4 NOT STARTED, overall/Slice 3 IN PROGRESS.

- Actual App/Home handler fixture now 40/40: cold publication; immediate Event/Task restoration before effects/Space reads/canonical Promises; canonical replacement; full qualified Task expand beyond five; completed/deleted/assignee/horizon exclusion and replacement; retained error/retry vs cold error; ordinary/recurring Event own source authority; exact Task open; qualified/open-only completion; Event click racing Realtime; freshly disabled Task before setup; member/role/user/day/range and scope loss; warm A1→B→A2 old result/action suppression; unmount/auth-await cancellation; sign-out; notification/reconnect/cleanup; Event-only/Task-only warm gate; module/lifecycle signals. Existing 18 Important Dates Home tests remain PASS.
- Home aggregation 11/11: three-day canonical recurrence/exception semantics, complete member/source qualification, Task Home sorting/horizon, fail-closed independent sections; barriers prove parallel independent chains; 501-row Event/Task/exception pagination stays sequential and complete; fresh Task eligibility callback precedes source failure without publishing partial rows.
- Final focused 106/106; relevant regression 394/394 includes T1/T2, Home/Calendar/Event edit/recurrence, Event/Task Realtime, v0.1.16 Tasks/Review/Lists/full Important Dates snapshots, navigation/session restore and Reminder. Full Node 574/574, no skips. Build and diff-check PASS. Final JS 739.52 kB / gzip 213.59 kB; existing >500 kB bundle warning only; no code splitting.
- Isolated temporary Chrome static fixtures, no login/network business data: normal and long retained/error views at 375/320px, 4/4 geometry PASS (no overlap/clipping/horizontal overflow, controls ≥44px). This does not replace user real-browser/device/PWA acceptance. Fixed date injected into handler tests; barriers/counts are not real-network latency benchmarks.

```sh
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/home-aggregation.test.ts tests/important-date-projection*.test.ts tests/important-date-handoff.test.ts
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-edit*.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts tests/module-reentry-ui.test.ts tests/module-availability.test.ts tests/task-realtime.test.ts tests/review-history*.test.ts tests/lists-overview*.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Manual re-test after the existing environment readiness gate: return from module/own-object to Home with all three sections; Event/Task rows remain immediately, then reconcile. Immediately click retained Event (ordinary/recurring) and open/complete retained Task while refresh is pending; editors/actions must use fresh canonical qualification. Verify Event delete/reschedule/recurrence edit, Task complete/edit/delete/assignee/due changes and next-item fill, independent error/retry, module disable/membership loss, date rollover, and 375px (320px only no overlap/clipping/overflow). Important Dates previously confirmed return behavior must stay PASS.

Target verification: current built frontend matches the linked Supabase backend, local Vite stays 5175/strictPort, and this fix adds no backend capability/API requirement. Prior alignment READ-ONLY result remains historical evidence. No fresh live catalog postflight was completed in this task (installed CLI help terminated SIGKILL); do not relabel that evidence as a new live gate. No Production writes, authenticated session driving, Git publication or deployment occurred.

## v0.1.18 Slice 3 T3 validated-view retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- Previous user Home warm-return acceptance FAILED due to loading flash. This fix reuses v0.1.16 App-owned validated-view retention, independent of the full Important Dates module snapshot. Manual/authenticated PASS is not claimed; T4 NOT STARTED, Slice 3 IN PROGRESS.
- Home tests now **18/18**: first cold entry; App snapshot publication and real module/Home unmount/re-entry; immediate retained render before effects, pending Space refresh and unresolved canonical Promise; fresh name replacement; save/delete old presentation followed by canonical B/C/D replacement; update failure retains rows/error/retry; unknown availability is not disable; fresh scope loss clears before source failure; zero eligibility hides; wrong user/day/membership/role/known-disabled initial rejection; midnight/sign-out; local disable/leave/remove/delete signals. Existing T2 exact-object/Reminder/date semantics and Event/Task isolation remain covered.
- Projection flow tests **14/14** additionally verify refreshing vs fresh success/error, successful callback contains only bounded presentation, auth-read failure clears and permits fresh retry, A1→B→A2 cannot overwrite App retention, explicit invalidation suppresses late callbacks. Existing latency parallelism, strict complete pagination/auth/eligibility bounds and StrictMode/same-turn suppression remain unchanged.
- Focused **49/49**, related regression **299/299**, full Node **548/548**, no skips. `npm run build` and `git diff --check` PASS. JS 730.40 kB / gzip 210.63 kB; existing >500 kB bundle warning only. Tests inject transport/account boundaries; they do not establish logged-in network timing or physical-device acceptance.

```sh
node --experimental-strip-types --test tests/home-important-dates.test.ts tests/important-date-projection.test.ts tests/important-date-projection-data.test.ts tests/important-date-projection-flow.test.ts
node --experimental-strip-types --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Manual re-test target after the existing frontend/backend readiness gate: Home has rows → module/own-object → return Home; rows remain immediately, background reconciliation does not flash. Then verify save/delete replacement, module eligibility and 375px (320px only no overlap/clipping/overflow). The local implementation has no backend capability changes; previous alignment remains recorded, not a new live postflight. Existing Production/PWA does not contain this local worktree. No commit/push/deploy/Production write is authorized here.

## v0.1.18 Slice 3 T3 return latency — historical B/C checkpoint (retention fix above supersedes its UX boundary)

- Authenticated user feedback confirms three rows/order/Space source, but return-to-Home latency prevents manual PASS. Earlier local closure below is historical; frontend/backend alignment subsequently PASS, no backend contract changed by this fix. Resume only local user re-test; no authenticated session is driven by Codex.
- Added deterministic transport barriers/counts proving two independent candidate reads start per eligible Space before annual pagination finishes, complete 501 annual pages + non-repeat bounds equal the full canonical global top 3, and either Space's incomplete non-repeat response rejects without partial results. Pre/post module passes, 4 auth checks and 2 membership reads remain explicit assertions. Existing disabled/membership/source failures and A1→B→A2 suppression remain green.
- Real hook effect replay test proves StrictMode setup/cleanup/setup starts one canonical read and cleanup before its microtask starts none. Same-turn foreground read supersedes queued mount work. Actual App handlers prove entry from Calendar and return from own-object Sheet each reconcile once; stable renders add none. Existing close/save/delete fresh Home/top-three replacement, date semantics, foreground lifecycle and Event/Task isolation remain covered.
- Focused **33/33**, relevant **299/299**, full Node **538/538**, no skips; build/typecheck/diff-check PASS. JS 728.33 kB / gzip 209.99 kB, existing bundle warning only. No tests use real network timing thresholds.
- Controlled temporary local diagnostic uses real Vite-loaded reader/current-spaces, installed PostgREST transport and actual App/Home/Page handler runtime; replaces I/O with fixed 40ms request latency. Reader initial ~539→466ms, return ~502→454ms; return candidate phase ~85→42ms; pre/post ~200ms each, 14 projection requests unchanged. Actual navigation adds App Space refresh and existing Task module setup; no claim these totals are all Home/Event/Task traffic. StrictMode effect protocol proves duplicate complete reads 2→1. Evidence is local injected timing, not Production/user browser performance. At this historical B/C checkpoint Home still went through loading; the separately authorized existing-pattern retention fix above now supersedes that presentation boundary. Canonical reconciliation remains mandatory.

```sh
node --test tests/important-date-projection-data.test.ts tests/important-date-projection-flow.test.ts tests/home-important-dates.test.ts
node --test tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

User re-test: repeatedly return from another tab/module/own-object Sheet and assess waiting; then continue original exact-object/Reminder/close/save/delete/replacement/module-toggle/mobile checklist. Do not manufacture backend failure. Actual PWA needs an accessible secure T3 frontend; existing Production PWA does not contain the unpushed local commit/fix. T3 manual acceptance NOT PASS, READY FOR MANUAL RE-TEST; T4 NOT STARTED, Slice 3 IN PROGRESS. No commit/push/deployment/Production operation in this fix task.

## v0.1.18 Slice 3 T3 Home top-3 final review — CLOSED / LOCAL AUTOMATED PASS / AWAITING AUTHENTICATED ACCEPTANCE

- New `tests/home-important-dates.test.ts` **10/10 PASS** exercises actual App/Home/section/T1/T2/Page handlers with injected I/O and hook runtime. Covers 0/1/3/>3, global stable IDs across Spaces, canonical annual/non-repeat/future anchor/Feb29/past rules; loading vs qualified hide/confirmed empty/error/retry; mixed/all disabled, re-enable/membership loss; exact fresh object vs colliding/stale Home snapshot; view-all/title without Sheet; close/save/delete and return reread/top-three replacement; confirmed missing; auth loss/switch, rapid A1→B→A2, foreground/online/visible/midnight and cleanup. T1's existing pure/query tests remain the detailed date/completeness proof; no second algorithm is added.
- Independent real Home section checks explicitly prove Important Date error with successful Event + Task content, successful Important Dates with Event failure, and successful Important Dates with Task failure. Existing Event/Task channel setup remains; no Important Date database channel. Canonical module CRUD/Reminder handlers and navigation are real in the flow test; actual browser/backend authentication is not claimed.
- Relevant **294/294**, full Node **533/533** PASS, no skips; build/typecheck and diff-check PASS. Build 1708 modules; JS 728.24 kB / gzip 209.95 kB. Existing >500 kB warning persists with the expected projection code newly mounted (baseline 718.93 / 207.01); no code splitting/dependency change.
- Actual Home SSR markup with built CSS checked in isolated, unauthenticated headless Chrome. Normal and long names/Space source at **375/320px, 4/4 geometry PASS**: three rows, >=44px buttons, no control overlap/outside bounds or horizontal overflow; primary status remains one line. Normal screenshots inspected. Fixtures/profiles/screenshots stay under temporary paths outside the repo, not product/debug UI or Production data.
- Home read bounds are unchanged from T1: each eligible Space loads all annual pages plus at most three today/future non-repeat rows; combine then derive global top three. Pre/post qualification and stale guard remain canonical. App hints trigger membership/role/module invalidation only; they are not reading/ownership authority. Initial/return mount, focus/visible/online/retry, explicit civil-day rollover and user/scope generations refresh; unmount clears requests/listeners/timer. No active-view Important Date Realtime or polling.

```sh
node --test tests/home-important-dates.test.ts
node --test tests/home-important-dates.test.ts tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/global-create*.test.ts tests/aggregate-tasks*.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

**Authenticated/manual and fresh frontend/backend alignment: NOT RUN.** Local final review and automated verification are PASS; do not begin real-account acceptance until the existing AGENTS environment alignment gate verifies the actual local target/schema/RPC/Edge compatibility. T3 changes no backend capability, but earlier Slice 2 evidence does not substitute for that later fresh gate. User performs login/browser/device/PWA checks; no debug UI, Production fixtures or credential inspection.

Future minimal checklist, after fresh alignment:

1. Home top-three/order/date text matches the full module; Personal is 我的空间, Shared uses its name.
2. Title/view-all opens the full module; colliding rows open the exact canonical object and its Reminder setting.
3. Close/save/delete then return Home: no reopen, fresh presentation, deletion removal and replacement.
4. Disable/re-enable the module preserves data and hides/restores projections. Error isolation is automated PASS; use safe local request interception only if a later manual check is needed, no Production changes.
5. 375px / installed PWA readability and return flows; 320px only overlap/clipping/overflow safety.

Final seven-file diff review PASS, including actual App return lifecycle, qualification/error distinction, independent Home readers, listener/timer cleanup and IDs-only canonical handoff. T1/T2 REMOTE SYNCED; T3 CLOSED / LOCAL AUTOMATED PASS / AWAITING AUTHENTICATED ACCEPTANCE; T4 NOT STARTED; overall/Slice 3 IN PROGRESS. Single local T3 commit authorized; no push/deployment/Production operation or authenticated acceptance in this task. Next: T3 frontend/backend alignment gate, then authenticated/manual Home acceptance. Earlier entries below describe their historical checkpoints.

## 2026-10-03 — v0.1.18 Slice 3 T2 final review — CLOSED / LOCAL AUTOMATED PASS

- Full eight-file diff review PASS: confirmed loss consumes only the current request; true read failure retains exact identity for retry; A1→B→A2 guards reject stale loss/read/mutation replies. Recovery is one straight-line additional canonical read per current request, with fresh qualification; stable completed token and callback dependencies prevent a consumption/reload loop. Ordinary Hub entry/session restore, exact Space + object canonical Sheet authority and existing CRUD/Reminder remain intact.
- Re-run focused **24/24**, relevant T1/Important Date/Reminder/navigation/session/Home/Calendar/Event regression **255/255**, full Node **523/523**, no skips; build and diff-check **PASS**. Existing >500 kB warning only (718.93 kB JS / 207.01 kB gzip). No business/test change during this final retry; closure updates only the three governance docs within the eight-file T2 commit scope.
- Complexity/security review PASS: no generic framework, route framework, global store/cache, second authority, schema/migration/RPC/Realtime/dependency, hidden Event/Event bridge or unrelated refactor. Project State uses durable T2 CLOSED / LOCAL AUTOMATED PASS facts and the required updated trailer. Earlier READY/BLOCKED entries below are historical checkpoints, superseded by this review.
- Slice 3/overall remain IN PROGRESS; T1 CLOSED / LOCAL AUTOMATED PASS / REMOTE SYNCED; T3/T4 NOT STARTED. Next: T3 Home top-3 implementation after separate authorization; no clear blocker. No push, deployment, Production operation, authenticated-session driving or external project edit. Manual acceptance remains with T3/T4 integration after environment alignment, performed by the user; this closure claims local automated verification only.

## v0.1.18 Slice 3 T2 blocker fix — LOCAL IMPLEMENTATION / AUTOMATED PASS / READY FOR FINAL REVIEW

- The previously recorded confirmed eligibility-loss consumption blocker is resolved locally; the BLOCKED entry below records the earlier review checkpoint. T2 is not CLOSED; Slice 3 IN PROGRESS, T3/T4 NOT STARTED. No commit/push/deployment/Production testing or debug UI.
- Final `tests/important-date-handoff.test.ts` **24/24 PASS**: true source/qualification failure retains exact identity and retry; successful pre/post-source qualification removing the target consumes once without fallback; disabled/membership loss with Personal still eligible yields a fresh remaining canonical list, usable create/list and no retryable loss error. Zero eligible consumes and exits Hub, including before a later failure. If list recovery itself fails or keeps drifting, retry is for the module list, not a revived target. Target-still-eligible drift remains retryable. A1 qualification loss arriving after B or A2 cannot consume the current generation. Existing missing, same-name/Emoji/date collisions, source origins, ordinary entry, session restore, CRUD/Reminder, stale save/delete and close/save/delete no-reopen coverage remains.
- Normal handoff read bounds remain the existing full canonical list pagination plus fresh pre/post eligibility. A confirmed-loss scope mismatch with surviving eligible Spaces permits **one** additional canonical list read using that fresh qualification, followed by another eligibility pass; there is no loop. Stable remaining scope publishes only that canonical result; continued drift/errors stay explicit. No eligible Spaces needs no recovery object read. No target object snapshot or second authority is added.
- TDD reproduction: **19 pass / 3 fail**, then correction. Final focused **24/24**, relevant regression **255/255**, full Node **523/523**, TypeScript/Vite build and diff-check **PASS**, no skips; same commands as the T2 implementation section below. Existing >500 kB warning remains, without code splitting or new dependency. Final review and Git authorization remain separate next steps; no authenticated/live backend evidence is claimed.

## 2026-10-03 — v0.1.18 Slice 3 T2 final diff review — BLOCKED / NO COMMIT

- Full eight-file final diff review found one consumption mismatch: fresh post-source qualification confirms the target Space is no longer eligible while another Space remains eligible, but `useImportantDates.ts` throws scope drift and retains the target. `important-date-handoff.test.ts` currently explicitly expects this retention. Confirmed eligibility loss must instead handle/clear the target; genuine query/qualification failures must retain retry identity. This is a final-review correctness blocker, not a test-run failure.
- Re-run results: T2 focused 16/16, relevant regression 247/247, full Node 515/515 (no skips), build and diff-check PASS; existing bundle warning remains. Passing tests do not certify the incorrect loss-consumption expectation. No business code/test fix, stage, commit, push, deployment or Production operation in this review task.
- Minimal next repair, after separate authorization: deliver request-scoped confirmed eligibility to the Page so the current exact target can be handled once even when source data is rejected; distinguish confirmed target-Space loss from read failure and scope drift that preserves target eligibility. Split the corresponding tests. Keep the existing no-eligible Hub exit, no fallback, latest-generation guard and canonical Sheet authority. T2 remains FINAL REVIEW BLOCKED; T3/T4 NOT STARTED.

## v0.1.18 Slice 3 T2 — own-object handoff — LOCAL IMPLEMENTATION / AUTOMATED PASS / READY FOR REVIEW

- T1 CLOSED / LOCAL AUTOMATED PASS / REMOTE SYNCED. Slice 1/2 CLOSED / PASS; overall and Slice 3 IN PROGRESS; T3 Home UI and T4 Calendar UI NOT STARTED. This checkpoint adds only transient handoff/App wiring and the existing Important Dates read/Page flow, with tests and governance docs. No Home/Calendar projection UI, new Sheet, backend/schema/RPC/Realtime/dependency, commit/push, deployment or Production operation.
- New `tests/important-date-handoff.test.ts` **16/16 PASS** uses the real handler, Important Dates hook/Page/Sheet and navigation parser with injected React/data/auth boundaries and no network. Covers identity-only payloads, distinct generations and consume-current-only; user A→B→A isolation; home/calendar origins; canonical read without entry/snapshot authority; exact Space + object identity with colliding name/Emoji/date; existing Reminder setting; confirmed missing vs read failure/retry; disabled/module/membership/Space loss and no-eligible Hub callback without fallback; post-source qualification failure/drift; A→B and A1→B→A2 with A1 last; close/save/delete without reopen; existing CRUD canonical row and delete confirmation; entry-pending/stale scope; late-save before effect cleanup; old delete busy cleanup; source return label/back callback and eligibility loss closing an open Sheet; auth loss/unmount; page-only session restore and static Event/persistence isolation.
- Handoff-triggered reads reuse the module's full canonical list pagination (500-row pages), not T1's Home/Calendar candidate subset. They run fresh eligibility before source reads and again afterward; incomplete/error/drift blocks opening and preserves retry identity. After consumption, only the completed read token and return origin survive for that page lifetime; no target/object remains in handoff, no automatic reopen. Existing mutation adapters retain their own canonical/eligibility checks. These checks are refresh boundaries, not an atomic database snapshot or Realtime guarantee.
- Scoped production diff review confirms no added EventEditTarget, Event editor call, Event RPC/mutation, hidden Event or Event ownership reuse. Home/Calendar/Event implementation, T1 adapter/projection, existing ImportantDateSheet, navigation/session contract and dependencies are unchanged. Returning uses App's existing tab path and Space refresh; Calendar selected date/view/filter remain App-owned. Future T3/T4 callers must supply identity and reread their own projection on re-entry, never a Sheet object snapshot.
- Final focused **16/16**, related regression **247/247**, full Node **515/515**, TypeScript/Vite build and `git diff --check` **PASS**, no skips. Existing >500 kB chunk warning remains; no code splitting or dependency installation. Real authenticated/browser/device acceptance has not run; mocks do not establish Production backend acceptance.

```sh
node --test tests/important-date-handoff.test.ts
node --test tests/important-date*.test.ts tests/important-dates*.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/home-aggregation.test.ts tests/aggregate-calendar*.test.ts tests/calendar-refresh.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/mixed-source-reminders.test.ts tests/send-reminders*.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

Manual acceptance boundary: T2 has no meaningful independent Home/Calendar UI entry. Test together with T3/T4 integration; no debug UI. Before asking the user to perform these checks, Codex must complete the existing authenticated frontend/backend alignment gate; the user performs real-login/browser/PWA/device acceptance.

1. From Home and Calendar, open colliding same-name/Emoji/date objects in different Spaces; confirm the exact source, existing Reminder setting and canonical edit/delete flow.
2. Close, save, delete and return; no automatic reopen. Home rereads; Calendar retains date/view/filter and rereads projection. Refresh restores only the Important Dates page, without target/draft restoration.
3. Deleted source shows confirmed missing; read failure remains retryable; disabled module, lost membership/removed Space never falls back. With no eligible Space, return to Hub.
4. Rapid A→B→A preserves the latest target; 375px is the primary layout check, 320px only no overlap/clipping/horizontal overflow. Preserve ordinary Hub/create/list flows and existing Event/Task/Reminder behavior.

## v0.1.18 Slice 3 T1 — query / pure derivation foundation — CLOSED / LOCAL AUTOMATED PASS

- Scope is unmounted data/pure projection/request lifecycle only. Slice 1/2 remain CLOSED / PASS; overall and Slice 3 IN PROGRESS; T2 handoff, T3 Home UI and T4 Calendar UI NOT STARTED. No push/deployment, Production query/write, schema/RPC/Edge/dependency change or authenticated/device acceptance in this task.
- New `tests/important-date-projection.test.ts` **7/7 PASS**: Home 0/1/3/>3, mixed annual/non-repeat, cross-Space stable global sorting, past exclusion, future anchor and Feb29; per-Space non-repeat first-three + complete annual candidates equal full global top-three. Pure Calendar covers actual today/week/42-cell grid, cross-month/year, historical/future non-repeat, multiple annual years, future anchor, fallback, colliding name/Emoji/date across Spaces, stable ID/date identity, immutable inputs and invalid/duplicate sources. Differential assertion keeps Event Feb29 skip beside Important Date Feb28 fallback.
- New `tests/important-date-projection-data.test.ts` **8/8 PASS**: installed Supabase client + intercepted GET-only transport executes the actual PostgREST predicates/order/offset/limit. Covers Home bounds and 0/1/3/7 results, 501 annual/candidate sources through two pages, Calendar day/week/42-cell/multi-year candidate predicates, leap vs non-leap and 1900/2000/2100 boundaries, source-time membership/module/auth loss, disabled/missing/removed/empty-filter zero object queries, input snapshots before eligibility awaits, query/null/unknown-count/count-drift/duplicate/wrong-Space/truncation failures. Expected Calendar candidates come from canonical pure projection, not the production predicate builder. No network/backend fixtures or RPCs are used.
- New `tests/important-date-projection-flow.test.ts` **9/9 PASS**: real new hook with injected React runtime/reader/auth boundaries. Covers older refresh/unmount/invalidate replies, render-before-effect scope/range/user masking, rapid filters, A→B→A before effect cleanup plus exact A1 → B → A2 → A1-last (A2 retained), confirmed eligibility loss with subsequent source failure, explicit failed vs empty success, retry and focus/online/visibility/auth invalidation. Static assertions and transport spies prohibit Event mutations/RPCs, persisted occurrences, navigation and DB Realtime. No full Important Date object is retained in hook state; future click handoff still requires IDs + canonical reread in T2.

Query bounds (object requests exclude the existing eligibility passes):

- Home: for each eligible Space `s`, annual count `A_s` requires `max(1, ceil(A_s / 500))` pages; one non-repeat exact-count query returns at most `min(3, N_s)` rows with real date >= today. Total object requests `sum(max(1, ceil(A_s / 500)) + 1)`; candidate rows `sum(A_s + min(3, N_s))`. Annuals are complete by requirement, not capped to three; historical non-repeat rows are never loaded. Exact count does not imply downloading all matching non-repeat rows.
- Calendar: `D = display IDs ∩ fresh eligible IDs`; each Space has one range-filtered source stream of `C_s` candidates, requiring `max(1, ceil(C_s / 500))` pages. Total object requests `sum_D max(1, ceil(C_s / 500))`; source rows `sum_D C_s`. Non-repeat civil bounds include past/today/future real dates inside the visible range. Annual predicate has at most four branches, anchor <= segment year and canonical Feb29 fallback; projection resolves only explicit visible years. No per-day/year query fanout and no fabricated fixed-density row cap.
- Both readers perform **two canonical eligibility passes**, before source queries and after all complete. Each reuses current membership/Space paging plus exact-count module paging (500) and auth checks before/after; an empty membership list skips module queries. Zero eligible/display intersection yields **0 important_dates object queries** and a confirmed empty result only after the final eligibility pass. Stable scope mismatch rejects; no deletion, filter ownership change or fallback to another Space.
- Pagination uses existing completeRows: exact safe count, stable IDs, no duplicates/wrong Space/count drift, no silent null/truncated completion. Home first-three checks expected min(3,count) length and civil-date/ID order. This is the existing read/eligibility boundary, not a database snapshot or a realtime promise; later mutations are discovered at the next explicit/foreground canonical refresh.

Verification:

```sh
node --test tests/important-date-projection*.test.ts
node --test tests/important-date-projection*.test.ts tests/important-date.test.ts tests/important-dates-core.test.ts tests/important-dates-data.test.ts tests/important-dates-flow.test.ts tests/important-date-reminders.test.ts tests/recurrence.test.ts tests/aggregate-calendar.test.ts tests/aggregate-calendar-ui.test.ts tests/calendar-refresh.test.ts tests/space-request-guard.test.ts
node --test tests/*.test.ts tests/*.test.js
npm run build
git diff --check
```

- Results: **24/24**, **127/127**, **499/499** Node PASS, no skip; build/typecheck and diff-check PASS. Full regression includes Reminder Slice 2, Event/Task/Home, Calendar filter/render helpers and existing request lifecycle. Existing >500 kB Vite warning remains non-blocking. New SSR test servers disable env file loading; normal existing tests/build use the normal Vite configuration, without directly inspecting/printing secrets.
- User implementation report approved; final nine-file correctness/complexity/security/diff review PASS, no required findings. Calendar completeness/Feb29/cross-year/future anchor and Home per-Space top-three proof rechecked; production code unchanged during closeout. Project State freshness reviewed for local T1 closure and T2 implementation Next Action; no new version or blocker. Complexity/security/diff review: no required findings; canonical date helpers and Event/Reminder production semantics unchanged. No hidden Event, occurrence table/materialized data, schema/RPC/dependency, generic repository/query/projection framework, global store/persistent cache/source registry, DB Realtime or second editing authority. Production additions are three feature-scoped modules (one adapter extension, one pure module, one hook); no unrelated UI/App edits.
- Authenticated/manual **NOT RUN / NOT APPLICABLE TO UNMOUNTED T1**. Actual backend query/parser behavior is not asserted as authenticated acceptance. After later UI integration, first perform AGENTS backend target/capability compatibility gate, then user-owned Home error isolation, Calendar rendering/filter/click/canonical reread and 375px / 320px acceptance. T1 does not claim those later gates PASS or implement local-midnight scheduling for the future Home caller. Active-view Important Date Realtime remains deferred.

## v0.1.18 Slice 2 — final Production / installed PWA acceptance — CLOSED / PASS

- User-confirmed real Production / installed PWA Push E2E: **PASS**. Current Shared Space members receive a reminder once; no duplicate delivery; objects with 不提醒 do not send. T4 local/authenticated acceptance also PASS. Real-device acceptance is owned/reported by the user; Codex did not drive authenticated sessions or manufacture Production claims/fixtures.
- Accepted Production frontend exact source: `5222b432528bfc60e6fd0a311382b0def94dcef0`; Vercel Production deployment `6802598187` returned success / Deployment has completed. Public alias root/current JS/CSS HTTP 200; served JS contains reminder selector, repeat selector, reminder-aware RPC argument and arrow inset pattern. Backend: T2A/T2B applied once each / independent read-only postflight PASS; integrated send-reminders ACTIVE v3 / verify_jwt=false; original single once-per-minute scheduler unchanged.
- T1 due/occurrence, T2A ledger/candidate/CRUD, T2B claim/pre-send, T3 integrated sender and T4 UI all CLOSED / PASS. Existing automated/disposable/concurrency/Event-regression evidence remains in the checkpoint sections below (latest UI/flow 22/22, full Node 475/475, build and 375/320px geometry PASS); earlier pending acceptance descriptions are historical checkpoints, superseded by this final result.
- Slice 2 **CLOSED / PASS**; overall v0.1.18 **IN PROGRESS**. Active-view Important Date Realtime remains deferred, not a Slice 2 blocker. Next is Slice 3 Home / Calendar projection **READ-ONLY implementation gate**; no Slice 3 implementation or Production changes. Docs-only closeout verification: git diff --check and Project State Push Gate; no unnecessary business test/build rerun.

## v0.1.18 Slice 2 T4 — mobile select polish / authenticated acceptance

- Authenticated local acceptance checklist 1–4: USER PASS. Sole reported visual issue: repeat/reminder arrows too close to right border; reuse existing ChevronDown at 12px inset with 40px right text padding. Related UI/flow 22/22, full Node 475/475, npm run build and diff-check PASS (existing large-chunk warning). Actual Sheet SSR + built CSS in isolated no-login Chrome: create/edit at explicit 375/320px, no overlapping controls, clipping or horizontal overflow; both select computed arrow inset 12px, padding-right 40px, appearance none, height 44px. No reminder/RPC/backend behavior change. Prior T4 local-only status below is historical. Next: verify exact frontend Production deployment, refresh old tabs/restart PWA, then user-run checklist 5 natural future-due Push E2E using existing permissions/active subscriptions; no synthetic claims or scheduler changes.

## v0.1.18 Slice 2 T4 — Reminder UI — LOCAL READY FOR AUTH ACCEPTANCE / 2026-10-02

- `V018_SLICE2_T4_LOCAL_READY_FOR_AUTH_ACCEPTANCE`; implementation/automated verification PASS. Overall IN PROGRESS; Slice 2 is not CLOSED / PASS. Production backend remains READY FOR UI (T2A/T2B applied, integrated send-reminders ACTIVE v3); local Reminder UI is not pushed/deployed/publicly released. User-run authenticated/device/real Push acceptance remains pending.
- Tests-first baseline UI/data/flow run: 24 pass / 10 fail, confirming absent selector/preset payload and raw-marker guards. Final `node --test tests/important-dates*.test.ts tests/important-date*.test.ts tests/reminder*.test.ts tests/time-zone.test.ts tests/recurring-reminders.test.ts tests/send-reminders.test.ts tests/mixed-source-reminders.test.ts` **151/151 PASS**; full `node --test tests/*.test.ts tests/*.test.js` **475/475 PASS**, no skips. `npm run build` (TypeScript + Vite) and `git diff --check` **PASS**; existing >500 kB chunk warning only.
- Real Sheet handlers/SSR + data/Page adapters cover new 08:00 draft; historical null → 不提醒; explicit null/same-day/previous-day create/update overload arguments; captured creation timezone and no timezone/Space/marker edit payload; cosmetic preset/raw six-digit marker preservation; stale schedule read rejection; Shared non-creator canonical reread rather than draft/RPC-row publication; missing capability/throw/wrong returned preset rejected without retry/old-RPC fallback/success notice; optional legacy callers and existing CRUD/auth/eligibility/read/delete regressions. No browser claim/check or synthetic Production data.
- Mobile relevant checks: retained weighted annual date grid and wrap/scroll boundaries, labeled three-option 44px-high full-width/min-width-zero select, disabled busy state and existing focus handling. Actual Sheet SSR + built CSS rendered in isolated, no-network headless Chrome using explicit device metrics; create/edit at 375/320px **4/4 geometry PASS**, no horizontal overflow/overlapping controls; screenshots inspected, 320px edit actions wrap without clipping. CLI viewport/exit attempt timed out and is not counted as PASS. Static geometry is not actual device/keyboard/authenticated acceptance.
- Local acceptance readiness: existing Vite environment and built frontend target linked Production; configured 5175/strictPort remain. Fresh existing Keychain → Management read_only=true SELECT/metadata GET confirms 14-column foundation/member SELECT, full public function fingerprint `0d2772c161b5c267c3947cebcac636e5`, exact deployed reminder-aware CRUD/candidate/claim/check/private-helper body/search_path/ACL and legacy signatures, ledger source unique identity, ACTIVE v3 / verify_jwt=false and scheduler command fingerprint unchanged. No service-only RPC was invoked. No credentials were printed/persisted or .env directly inspected/edited; no new dependencies, backend writes, authenticated session driven by Codex, push or release.
- Complexity/diff/security review PASS: three production modules changed; one local draft field/selector and optional RPC argument preserve compatibility. Reuses preset/default/timezone/date/module/request-guard/canonical reread; no framework, persistent cache/second authority, member preference, new timezone engine, SQL/Edge/scheduler/ledger/claim/projection/Realtime change. Pre-mutation snapshot comparison is a frontend stale-read check, not a new transactional server concurrency token. Real backend concurrency remains the passed T2B contract.

### User-run local authenticated acceptance checkpoint

Use `http://127.0.0.1:5175` with existing real accounts against the verified Production backend. Codex does not drive these sessions. Objects/settings created here are real Space-owned data and can generate automatic Push; choose future legal occurrences whose saved-zone due time has not passed.

1. Personal new Important Date defaults to 当天08:00; save/reopen. Also explicitly save 不提醒 and 前一天20:00, verifying each after reopen. Creation keeps the browser's captured IANA zone.
2. Reopen a pre-existing null reminder object: 不提醒. Save name/Emoji only and reopen: still 不提醒. Repeat cosmetic edit on an enabled preset: preset remains; edit has no Space move control and preserves timezone.
3. A creates a Shared object; B edits the reminder. A re-enters/rereads and sees B's canonical setting. This is one shared setting, with no immediate Realtime promise. Disable/re-enable module retains the setting; disabled/removed scope cannot save.
4. On 375px (and 320px no overlap/clipping/horizontal scroll), check selector/date/actions, Sheet scrolling and keyboard. Cancel creates no object/change. A failed/offline save must not show success; re-entry reads the canonical result before retry.
5. With the intended current member devices' Push permission/active subscriptions enabled, wait for a future saved-zone 08:00 or previous-day 20:00 due and the existing natural Cron. Confirm expected current members receive once, no duplicate across later minutes; 不提醒 does not send. No manual Function/claim/check invocation or custom-time workaround. Report results before any frontend push/release or Slice 2 closeout.

## v0.1.18 Slice 2 Production backend rollout — READY FOR UI / 2026-10-02

- Reviewed rollout order completed under separate explicit authorizations: T2A `2026-10-01-v0.1.18-important-date-reminder-capability.sql` SHA-256 `f0198aae6afdc2f5b71fceccc58b517696eaa64c43bb91228576ced960aa7cd2` → T2B `2026-10-02-v0.1.18-important-date-reminder-claim.sql` SHA-256 `aea94c2a4f1c9210cd0de962f9588648c0838595be7712a8b7a3b1754d10c316` → integrated Edge. Both exact patches applied once; independent READ-ONLY postflight PASS. No replay, corrective SQL or test fixtures.
- Catalog/ACL verification used existing Keychain → Management database-query API with every postflight SELECT `read_only=true`, `current_user = session_user = supabase_read_only_user`. No SET ROLE. The initial T2A candidate execution attempt returned 42501 because this session lacks EXECUTE: postflight method mismatch, not a confirmed ACL regression. Resumed and subsequent verification used catalog queries without invoking service-only RPCs, proving exact candidate signature/return columns/body/SECURITY DEFINER/search_path, service-role-only EXECUTE and no direct service-role Important Dates table CRUD. Behavior evidence remains the disposable DB/Node tests.
- T2A ledger has nullable `event_id`, UUID `important_date_id`, validated source XOR/Important Date occurrence-required checks, and named UNIQUE NULLS NOT DISTINCT `(event_id,important_date_id,occurrence_date,subscription_id,due_at)`. Reminder-aware create/update overloads coexist with compatible old signatures and expected ACL/marker behavior. T2B claim/check exact signatures/results/bodies match the patch, SECURITY DEFINER with pinned `search_path=pg_catalog, pg_temp`, service-role-only EXECUTE; eligibility helper remains private. Old ordinary/recurring Event claims and old Important Date CRUD/marker catalog remain compatible.
- Before Edge deployment the complete production import graph/source bytes (13 files including config; 12 source/import-map upload assets) matched `92786b200671d4eabe082f92e70071ea121f42ba`; full `deno check --cached-only --no-lock --config supabase/functions/send-reminders/deno.json` over the production graph PASS. One source deployment through Management API returned HTTP 201 / version 3. First independent read confirmed ACTIVE v3 / `verify_jwt=false`, correct entry/import map and unchanged other Functions; final read matched returned bundle SHA-256 `92765c59e6449c78d79047f56c33e0bc3faa5b265df74ccc1f7d03580cc77ec7`. No temporary source change, CLI repair/install, retry or redeploy.
- Post-Edge catalog/history comparison PASS: all public function definitions/ACL fingerprint `0d2772c161b5c267c3947cebcac636e5`; public table catalog fingerprint `24edcbbc19872177cfb63d27515a86bc`. Ordinary Event claim body MD5 `2088474f9e8834c8b2f3b531566c52fb`, recurring claim `9d37cb4bce6c61fa153819b821c1f234`, unchanged signatures/search_path/ACL. Historical ledger remains 12 sent rows (5 ordinary / 7 recurring), all `important_date_id` null; full-row fingerprint `0fb37f5d48300c2a6422acb7df2803e7`, legacy aggregate `9285103ed2b4f055cc7f1dc03c667317`. No claimed/failed/duplicate identities, new FK/policy/Realtime, business fingerprint changes or subscription retirement.
- Existing scheduler remained exactly one active `send-reminders-every-minute` / `* * * * *` job, command MD5 `cd0c5b049c9c1ca9f564c2b1895c00d1`, config and 120000ms timeout unchanged. Passive post-deployment observations at 2026-10-02 01:53 and 01:54 Asia/Shanghai: two natural Cron runs succeeded; both HTTP 200 / completed, no timeout/error/truncation, failed/gone/disable/finalize/unexpected-task counters zero, no runtime cutoff. Each scanned four Event candidates, no due tasks; elapsed 174ms / 383ms. This proves observed runtime/candidate compatibility, not provider delivery or live Important Date claim/check execution. Those races/behaviors remain the passed local T2B/T3 evidence; no Production fixtures or manual Function/claim/check calls were added.
- `V018_SLICE2_BACKEND_READY_FOR_UI`; overall IN PROGRESS, T4/Slice 3 not started, Reminder UI/publication closed. Next is T4 Reminder UI gate / implementation and then user-created-object real Push acceptance. This governance synchronization changed only docs; `git diff --check` and Project State Push Gate are the relevant closeout checks, with no Node/build or Production rerun required. Earlier implementation sections below retain their historical checkpoint limits.

## v0.1.18 Slice 2 T3 — Important Date sender integration — CLOSED / PASS

- Production delta is confined to `send-reminders/logic.ts`, `index.ts` and the existing Important Date RPC adapter. T2A candidate RPC → existing stable scanner → T1 bounded occurrence/canonical due → exact raw-marker classification → current Space recipients/active subscriptions → T2B claim → T2B check → existing Web Push → existing retirement/finalize is wired. Important Dates retain a distinct task shape and `important-date:<id>` hash namespace; ordinary/recurring task payload/claim/tag contracts remain intact. No SQL/UI/scheduler change.
- All three scans use 100-row keyset pages and a required 1001st-row probe at their existing 1000-per-source cap; any overflow aborts all sources before recipient/claim/send work. Strict page order, stable nonempty ID, duplicate/repeated-cursor and incomplete transport results fail explicitly. Recurring exception pagination uses the same stable-page validation and aborts overflow/incompleteness too. Event and exception query `data=null` no longer implies an empty completed page. No new aggregate 1000 cap that would alter the established two-Event-source contract. All delivery sources share the same deterministic chronological 50-task selection, five workers and 95-second cutoff, including the post-tag/pre-claim check; async worker dispatch order can differ from selection order.
- TDD: mixed suite initially 0/12 RED on the baseline's absent branch; candidate wrapper absence and intercepted real entrypoint also failed before wiring. Final `tests/mixed-source-reminders.test.ts` **18/18 PASS**: exact three-source claims, raw marker, namespaced tag collision resistance, current memberships/subscription deduplication/expiry, submillisecond newly-past marker, each source overflow/incomplete/duplicate scans and recurring exception overflow, repeated/concurrent run idempotency, claim rejection/error, claim-to-check failure/error, one 50-task/five-worker budget, cutoff before/after acquired claim, provider outcomes, 404/410 disable success/failure, finalize zero/multiple/throw and no resend, deterministic tie ordering, previous-day New Year/Feb 29/grace/future-anchor wiring and invalid projection abort. Concurrent runs use a shared atomic ledger stub; T2B's actual PostgreSQL duplicate/post-lock mutation tests remain the authoritative DB race evidence. No new SQL test was required because schema/RPC bodies are unchanged.
- `tests/send-reminders-entrypoint.test.ts` **1/1 PASS** with seven intercepted-fetch scenarios: actual Supabase client sends exact candidate/claim/check arguments and raw microsecond marker, check false/error yields failed finalize and no provider call; Important Date/ordinary/recurring/exception incomplete results and duplicate exception pages abort before claims. Configuration is synthetic, fetch rejects every non-fixture host, clock is fixed and restored; no `.env`, network/provider/backend or login is used. Candidate RPC boundary suite **6/6 PASS**, rejecting null/malformed/missing fields/unsupported presets/error/exception results.
- Full `node --test tests/*.test.ts tests/*.test.js` **465/465 PASS**, no skip. `deno check --cached-only --no-lock --config supabase/functions/send-reminders/deno.json supabase/functions/send-reminders/index.ts` **PASS**, checking the complete production import graph without install. Deno checked `mixed-source-reminders`, `important-date-reminders`, `important-date-claim`, `important-date-candidates`, `time-zone` suites **43/43 PASS**. Deno runtime `reminder-due`, `recurring-reminders`, `send-reminders` suites **48/48 PASS** with `--no-check --allow-read`: a broader initial test check encountered pre-existing test-only narrowing/optional-payload/`never.status` typing errors. New task-union assertions were narrowed explicitly; legacy test typing was not broadened into production changes. Both Deno commands use the existing function config plus `--cached-only --no-lock`. `npm run build` and `git diff --check` **PASS**, existing >500 kB warning only.
- Temporary differential check imports exact `5210dc6d…:logic.ts` with only relative imports redirected, and compares **15/15 PASS** complete Event-only diagnostics and sorted side-effect traces: normal/claim reject/claim exception, provider failure/throw/gone, finalize zero/exception, removed membership/disabled or expired subscription/cutoff, recurring override/delete/split. Claim inputs, due instants, tag bytes, payload, retirement and finalize match. Temp files are removed; no baseline copy/framework was added to the repo. Existing ordinary/recurring due/timezone/override/delete/split and schema regressions pass the full suite.
- Five-axis complexity/security/diff review **PASS**. One explicit Important Date branch and closed task union reuse the existing recipient/filter/task/worker flow; no registration/dispatcher framework, Event disguise, new persistence, scheduler, retry/lease/queue, UI or dependency. T1/due/timezone/recurring/Web Push modules and all SQL/patches are untouched. No Production query/write, provider send, deployment, authenticated/device acceptance or push.
- T3 local **CLOSED / PASS**; no implementation blocker for a separately authorized rollout gate. Required rollout order is reviewed T2A patch → T2B patch → integrated Edge sender → capability/postflight/old Event checks, with explicit Production authorization. The new Edge must not precede its RPCs: missing candidate capability aborts the whole mixed run. Actual target capability and automatic/device acceptance are pending, so **Slice 2 backend NOT READY / Reminder publication CLOSED**, T4 UI not started. A successful pre-send check cannot retract a provider request already in flight.

## v0.1.18 Slice 2 T2B — Important Date claim / pre-send revalidation — CLOSED / PASS

- Exact SQL delta: two required-argument service-role-only SECURITY DEFINER RPCs, `claim_important_date_reminder_delivery(p_important_date_id uuid,p_occurrence_date date,p_recipient_user_id uuid,p_subscription_id uuid,p_due_at timestamptz,p_expected_reminder_kind text,p_expected_reminder_schedule_changed_at timestamptz)` → UUID/null and `check_important_date_reminder_delivery(p_delivery_id uuid,p_expected_reminder_kind text,p_expected_reminder_schedule_changed_at timestamptz)` → boolean. Pinned `pg_catalog,pg_temp` search_path; PUBLIC/anon/authenticated denied. The shared source-specific `important_date_reminder_is_eligible` predicate is private, including no service-role execution. Important Dates table CRUD remains denied to service_role. No ledger/candidate/legacy claim/CRUD change.
- Lock order: advisory Space hash → Space row → Important Date row; pre-send additionally locks/rereads the actual ledger row and requires still-claimed Important Date identity. Grace/expiry use `clock_timestamp()` only after those waits. Module, current membership, Personal owner/Shared member, recipient-owned active subscription, source existence, nonnull preset, exact raw marker, due ≥ marker and inclusive ten-minute grace all revalidate. Civil occurrence validation covers non-repeat exact year, annual optional start year and Gregorian Feb 29 fallback; it validates one supplied occurrence, without a SQL projection or UTC converter. Canonical due is supplied by the T1 service-role adapter, as for existing Event claims.
- TDD: new Node suite initially failed on missing adapter; `python3 -u supabase/tests/important_date_claim_local.py --red` proved frozen `5d5cfdc…` lacks the claim RPC. Final `python3 -u supabase/tests/important_date_claim_local.py` **PASS** on separate disposable `v018_task2_*` databases in the existing local Docker container. Fresh uses canonical schema alone; upgrade uses exact frozen T2A schema plus `2026-10-02-v0.1.18-important-date-reminder-claim.sql`. Both paths are cleaned up; no main DB/Production connection.
- Both paths: full public pg_dump catalog/ACL equality, full historical ledger JSON unchanged (ordinary/recurring plus Important Date audit), every pre-existing public function definition/ACL unchanged, atomic incompatible-baseline and replay rejection **PASS**. All **16 SQL files / 881 assertions per path PASS**, including **47 new T2B + 834 existing**. New tests cover role/default-ACL resistance, missing/null/infinite/incorrect occurrence, stale microsecond marker/preset, outsider/subscription-owner mismatch, grace/expiry boundaries, Personal/Shared eligibility, claimed shape, duplicates/cosmetic stability and finalized-failed no-reclaim. **144 cases per path** compare SQL occurrence membership against actual `resolveImportantDateOccurrence`, including 1900/2000/2100/2400 leap-century cases and future start years.
- `important_date_claim_concurrency.py`: **32 actual observed lock waits per path PASS**. Both discovery→claim and claim→pre-send reject module disable, leave/remove, source/Space delete, schedule edit, reminder off, subscription disable/delete; cosmetic edits pass without a new identity. Expiry crosses after advisory/Space/source waits in both phases and ledger wait in pre-send; grace expires while waiting in both phases. Concurrent identical claims create exactly one durable row; failed finalization during ledger wait blocks check; a due that becomes current during a lock wait uses the new clock and qualifies. Existing test barrier gained only an optional after-observed-wait callback.
- `tests/important-date-claim.test.ts` **3/3 PASS**: raw six-digit marker/exact RPC arguments, UUID/null claim boundary, pre-send only exact true, false/malformed/error/exception rejection with controlled messages. Test-only injection into unchanged `runSendReminders` confirms provider calls = 0 and existing `failed/unexpected_task_error` finalization for check rejection/exception; no production orchestrator branch was added.
- Focused `node --test tests/important-date-claim.test.ts tests/important-date-reminders.test.ts tests/important-date.test.ts tests/important-date-candidates.test.ts tests/reminder-due.test.ts tests/time-zone.test.ts tests/recurrence.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/send-reminders.test.ts tests/supabase-schema-reminder.test.ts` **128/128 PASS**. Full `node --test tests/*.test.ts tests/*.test.js` **445/445 PASS**, no skip. `deno check --no-config supabase/functions/send-reminders/important-date-claim.ts`, `npm run build`, Python AST syntax and `git diff --check` **PASS**; existing >500 kB bundle warning remains non-blocking.
- Complexity/security/diff review **PASS**: deployed Slice 1 patch byte-identical; ledger/candidate/ordinary/recurring Event behavior and orchestration unchanged. No scheduler, framework, persistent projection, timezone engine, member preference, lease/retry/queue, UI or dependency. Pre-send check is best-effort validation immediately before provider dispatch; mutations after it returns cannot retract an in-flight Push. T3 must wire this guard inside the existing send/finalize try block. No T3 prerequisite blocker, Production query/write/deploy, authenticated/device acceptance or push; T2A/T2B patches remain NOT APPLIED and Reminder publication is closed.

## v0.1.18 Slice 2 T2A — Important Date reminder DB capability — CLOSED / PASS

- Exact delta: ledger `event_id` becomes nullable and UUID `important_date_id` is added. `reminder_deliveries_source_identity_check` requires exactly one source; `reminder_deliveries_important_date_occurrence_check` requires nonnull civil occurrence for Important Dates. Existing `reminder_deliveries_occurrence_identity_key` remains the conflict target, with `UNIQUE NULLS NOT DISTINCT(event_id,important_date_id,occurrence_date,subscription_id,due_at)`. No FK, cascade, policy or Realtime addition; ledger service role remains SELECT/UPDATE-only.
- New RPC `list_important_date_reminder_candidates(p_after_id uuid,p_limit integer)` returns only `id,space_id,name,repeat_kind,month,day,year,reminder_kind,time_zone,reminder_schedule_changed_at`. SECURITY DEFINER with pinned search_path; EXECUTE service_role only; Important Dates table privileges remain denied to service_role. Filters enabled `important_dates` modules and nonnull presets, orders by UUID, uses strict `id > cursor`, rejects null/zero/negative/>100 limits (`22023`), and has no default arguments. Each call is a discovery page, not authoritative delivery eligibility or a scan-overflow decision.
- New authenticated-only overloads: `create_important_date(uuid,text,text,text,integer,integer,bigint,text,text)` and `update_important_date(uuid,text,text,text,integer,integer,bigint,text)` append required `p_reminder_kind text` to the existing named arguments. Explicit null is off; the two all-day presets are the only nonnull choices. They use the existing Space/object locks, validation and server marker trigger. Update retains canonical timezone. Old signatures/bodies remain unchanged: old create always null, old update preserves its existing preset, old delete remains canonical. No implicit capability default or historical enablement.
- Tests were written first; `python3 supabase/tests/important_date_reminder_local.py --red` proved the frozen `ead7a211…` baseline lacks the new ledger source. Updated schema identity assertion also failed before implementation. Final `python3 -u supabase/tests/important_date_reminder_local.py` **PASS**: separate disposable `v018_task2_*` databases in the existing local Docker container, always cleaned up, no main DB/Production connection. Fresh path uses canonical schema alone; upgrade uses exact frozen schema plus the recorded already-deployed ledger ACL correction, then the new T2A patch. The canonical revoke/grant pair now includes that correction, so fresh does not need a supplemental patch.
- Both paths: full public pg_dump schema/ACL equality (excluding owner/comments/random dump restrict tokens), four old ordinary/recurring ledger rows unchanged except the added null column, old claim/CRUD/marker definitions unchanged, atomic drift/replay rejection **PASS**. All **15 SQL files / 834 assertions per path PASS**: **65 new T2A**, **88 Slice 1 foundation** (two new overload ACL rows naturally add two assertions to historical 86), **681 other existing assertions**. Covers source XOR on INSERT/UPDATE, required occurrence, ordinary null-occurrence duplication, cross-source same UUID/date/subscription/due, independent Important Date source/occurrence/subscription/due, microsecond uniqueness, historical audit retention, ACL/default-grant resistance, invalid presets, legacy/new CRUD, current Shared membership, cross-Space/outsider/disabled/no-actor rejection, and exact raw marker after cosmetic edits.
- Actual SQL candidate pages for **1000 and 1001 rows on each path PASS** through the unchanged `scanReminderCandidates`: ten pages of 100 plus a one-row probe; exact 1000 completes and 1001 sets explicit `candidateTruncated`, with no silent truncation. SQL JSON retains `2026-10-01T12:34:56.123456+00:00` unchanged through Node. Production scanner/orchestration is not wired here. `tests/important-date-candidates.test.ts` **5/5 PASS** covers empty/100/1000/1001, oversized/out-of-order/duplicate/repeated-cursor pages and RPC failures, plus raw marker preservation.
- Focused `node --test tests/important-date*.test.ts tests/reminder*.test.ts tests/time-zone.test.ts tests/recurrence.test.ts tests/recurring-reminders.test.ts tests/event-reminder.test.ts tests/supabase-schema-reminder.test.ts` **134/134 PASS**; full `node --test tests/*.test.ts tests/*.test.js` **442/442 PASS**, no skip. Final scanner/schema rerun **11/11 PASS**. `npm run build`, Python AST syntax and `git diff --check` **PASS**; existing >500 kB build warning remains. No changed Edge/JS production module requires a new Deno check.
- Complexity/security/diff review **PASS**, no T2B prerequisite blocker. Existing Event claim definitions and Reminder regressions remain PASS; Slice 1 deployed patch remains byte-identical. No new claim/pre-send check/send wiring/UI, scheduler, framework, preference, hidden Event, timezone engine, persisted projection or dependency. This is local DB capability evidence only; T2B claim/revalidation, T3 integration and complete backend/publication gate remain outstanding. No Production write/query, rollout, authenticated/device acceptance or push.

## v0.1.18 Slice 2 T1 — civil-date due / bounded occurrence adapter — CLOSED / PASS

- New tests: `tests/important-date-reminders.test.ts` **12/12 PASS**; pre-extraction all-day Event output fixtures in `tests/reminder-due.test.ts` passed on the baseline implementation. New suite was confirmed RED before its module existed. Covers null/two presets, missing/invalid timezone, invalid civil overflow, exact grace bounds, future/expired due, local midnight/New Year across skipped-day transitions, independent colliding occurrences, New York spring/fall and Lord Howe half-hour DST, Feb 29 fallback/first anchor, future start's first previous-day reminder, non-repeat, large future years, raw microsecond marker/input preservation and explicit invalid-source errors.
- Focused: `node --test tests/important-date-reminders.test.ts tests/important-date.test.ts tests/reminder-due.test.ts tests/time-zone.test.ts tests/event-reminder.test.ts tests/recurring-reminders.test.ts tests/send-reminders.test.ts tests/recurrence.test.ts tests/supabase-schema-reminder.test.ts` — **120/120 PASS**. Existing Event Feb 29 skip, timed/all-day presets, timezone capture, recurrence override/delete/split and ordinary/recurring send orchestration regressions remain PASS.
- Full `node --test tests/*.test.ts tests/*.test.js` — **437/437 PASS**, no skip. A one-off temporary differential import of `reminder-due.ts` from baseline `3c003ca3a68458ee50565c17a131069100e924c7` compared **1,280/1,280 PASS** results: all seven kinds/null, timed/all-day mismatches, eight zones, year/DST/skipped-day inputs, invalid starts and missing/invalid zones. Only the unchanged timezone import was redirected to its absolute local module. No baseline copy was added to the repo.
- `deno check --no-config supabase/functions/_shared/reminder-due.ts supabase/functions/_shared/important-date.ts supabase/functions/_shared/time-zone.ts supabase/functions/send-reminders/important-dates.ts` — **PASS**. An initial broader command including unchanged orchestration encountered existing Deno npm resolution for `@mmmike/web-push@1.3.0`; no dependency was installed. The scoped T1 command checks all new/changed production code; unchanged orchestration was verified by Node regressions.
- `npm run build` and `git diff --check` — **PASS**. Existing >500 kB bundle warning remains non-blocking. Complexity/diff self-review PASS: same Event due calculation, one small source adapter, canonical annual resolver and timezone reuse; no SQL/ledger/claim/orchestration/UI/dependency or unrelated edit.
- This proves T1 pure projection, not sending or backend readiness. Adapter retains raw source marker and returns due-window candidates; newly-past classification and authoritative module/member/source/subscription checks remain T2/T3. No Production query/write, database test, sender invocation, authenticated/device acceptance, deployment or push. Reminder publication remains closed until the complete Slice 2 backend and UI gates; T2 is next and not started.

## v0.1.18 Slice 1 — final user acceptance / CLOSED PASS

- User confirms authenticated Slice 1 Important Dates CRUD, permissions, date behavior, and module toggle acceptance: **PASS**. User also confirms the public Production alias and real-device annual layout: **PASS**.
- Annual layout user results: 375px **PASS**; at 320px only action buttons wrap, with no overlap, clipping, or horizontal overflow. The 320px button wrap remains out of scope.
- Another Shared member’s edit does not refresh an already open Important Dates page immediately; leaving and re-entering performs a canonical reread. This is expected under Slice 1’s frozen no-Realtime contract. Active-view Realtime refresh remains a deferred enhancement and is not a blocker.
- Slice 1 is **CLOSED / PASS**; v0.1.18 remains **IN PROGRESS**. Next Action: **v0.1.18 Slice 2 — Date-level Push Reminder**. This is user-reported Production/device acceptance; Codex did not operate authenticated UI or make a Production write in this closeout.


## 2026-10-01 - v0.1.18 annual mobile layout acceptance

- User acceptance: **375px PASS**. At **320px**, only the action buttons wrap; there is no overlap, clipping, or horizontal overflow. The user explicitly keeps 320px button wrapping out of scope for this bounded follow-up.
- The weighted annual one-row layout fix is ready for release. No business logic or non-repeat layout change. Next Action: user Production layout recheck after the commit's Vercel Production deployment is confirmed. The public alias still requires manual mapping confirmation to the exact deployment before that recheck.


## v0.1.18 Slice 1 acceptance bounded fix — annual mobile form

- User reported narrow-phone misalignment of “开始年份（可选） / 月 / 日”. The annual date-field grid now places the year across both mobile columns with month/day beneath, restores three equal columns from `sm`, and gives numeric inputs block layout plus `min-w-0`; non-repeat retains its three-column grid. Existing two-column/width-constrained form patterns are reused; only layout classes changed.
- Added an SSR responsive-layout regression for annual and non-repeat rendering: RED before the fix, GREEN after. Focused Important Date suites **50/50**, complete Node suite **424/424**, `npm run build`, and `git diff --check` PASS. Existing >500 kB chunk warning remains; SSR checks layout contracts, not real-device geometry. User mobile/desktop visual recheck of the correction is pending.
- Actual user feedback: another Shared member's edit does not immediately refresh the continuously open Important Dates view; re-entry canonical reread works. This matches frozen Slice 1 no-Realtime semantics (spec §12). Active-view Realtime refresh is a **deferred future enhancement**, with no subscription/polling implementation in this fix.
- Slice 1 acceptance remains **IN PROGRESS / partial feedback**; no claim of full authenticated/device acceptance or exact Production alias mapping. Backend READY evidence remains unchanged. Date rules, CRUD/RLS, Reminder and Home/Calendar are unchanged; no dependencies, Production writes or authenticated UI driven by Codex. User authorized a local commit only; frontend release needs separate authorization.



## v0.1.18 Slice 1 Production backend rollout — BACKEND READY / 2026-10-01

- Explicit authorization covered exactly one reviewed forward patch: `supabase/patches/2026-09-30-v0.1.18-important-dates-foundation.sql`, SHA-256 `f9f61bb50b6cb7222a6ec781fc4c6e687397e0e99a47888de6c0105f17a19de2`. Pre-write clean `main`, HEAD `6a5ec3dbad247a697d456450936d7b8748ae20b4`, origin/main `f4f9c04c312d9018cea5a383b0219e048740ae69`, ahead/behind 1/0; file equals Task 2 and current committed trees.
- Fresh READ-ONLY preflight: linked project `ACTIVE_HEALTHY`, PostgreSQL 17.6, local Task 4 build/current public frontend/linked Production targets match. Required Space/member/module, Lists/Review, audit/membership and lifecycle capabilities present; no Important Dates table/partial functions/module rows. Module CHECK already allows the key; toggle matches exact predecessor body MD5 `eb83d1e2c407868ddfd7c3f371124695`, SECURITY DEFINER and `search_path=pg_catalog, pg_temp`. Four lifecycle RPCs and membership/private deletion helper match canonical; audit helper's only text difference is equivalent `=`/`:=` assignment.
- Apply: existing CLI binary was unusable, so the authorized request used the linked Supabase Management database-query endpoint with the existing CLI keychain credential kept in process memory. Sent the committed patch's exact UTF-8 bytes once with its original `BEGIN/COMMIT`, `read_only=false`; HTTP **201**, one attempt, no retry, split, schema replay, ad-hoc SQL, cleanup, module enablement or historical migration edit. Separate immediate READ-ONLY query confirmed persisted new objects; no additional Production mutation was issued.
- Immediate postflight **PASS**: 14 exact typed/nullability columns, 10 validated constraints (name/Emoji/repeat/month/year/real Gregorian date/Reminder/PK/only Space FK with cascade), 2 indexes, 3 enabled triggers and one member SELECT policy. Authenticated has table SELECT only; no direct runtime INSERT/UPDATE/DELETE/TRUNCATE/column write, anon/service_role have no new-table privileges. Three exact CRUD RPC signatures/results and all four private lock/trigger helpers have matching patch body MD5s, hardened search paths and expected SECURITY DEFINER flags. Only authenticated executes CRUD; runtime roles cannot execute private helpers. Extended owner toggle matches exact patch definition/allowlist, including Important Dates/Review Space locking, with authenticated-only EXECUTE.
- Important Dates rows **0**, module rows **0**; no automatic enablement, Reminder setting/publication, business fixture or new Realtime publication. All postflight/catalog comparison requests returned `transaction_read_only=on`.
- Old-capability regression **PASS**: all 14 pre-existing public tables, 61 pre-existing function signatures and 27 policies have identical catalog snapshots before/after, including column/default/ACL, constraints/indexes/triggers, function bodies/config/ACL and Realtime publication. Legacy catalog SHA-256 before/after: `8aff3304897f15b6ca368ef9a5c1a2705a54e207f3b7eba4e0d8f1971374f791`. Only new Important Dates objects and the intended toggle change are excluded. Existing module constraints, default ACL and runtime role flags are also unchanged. This is structural regression, not a live authenticated CRUD/concurrency test.
- `V018_SLICE1_BACKEND_READY`: Slice 1 backend capability/compatibility gate is ready for the Task 4 frontend release gate; Slice 1 integrated/authenticated acceptance remains pending. Next Action = **Task 4 frontend push/deployment gate**, under separate Git/deployment authorization and AGENTS.md acceptance sequencing. No frontend push/deploy, login UI, authenticated/device acceptance, Node/build rerun or extra SQL write occurred. Only TESTING/DEVLOG/PROJECT_STATE rollout records changed locally; `git diff --check` PASS. Secrets were not printed or persisted; no .env or external project file was edited.


## v0.1.18 Slice 1 Task 4 — bounded entry/navigation integration — PASS

- Baseline clean `main`, HEAD/origin/main `f4f9c04c312d9018cea5a383b0219e048740ae69`, ahead/behind 0/0. Task 4 = `PASS` / `V018_SLICE1_TASK4_PASS`; Slice 1 remains `IN PROGRESS`, integrated acceptance / rollout gate pending.
- Functional Hub now has an independent Important Dates card/error/retry path; missing/false module rows mean disabled, unknown/read failure is not confirmed disabled. Personal and Shared owners toggle only through frozen `set_space_module_enabled`; ordinary members see status and cannot toggle. Toggle tests execute the real hook with injected I/O: exact RPC parameters, canonical reread, double-submit lock, denial, read failure, missing row and stale Space/unmount replies.
- One `important-dates` page identity extends the existing strict parser and user-scoped sessionStorage. Restore validates current eligibility: confirmed no eligible Space returns Hub; transient read failure leaves a retryable module page. No row, filter, draft or Sheet target enters navigation storage; no router was added. Existing Tasks/Review/Lists/navigation/lifecycle tests remain passing.
- App only adds bounded entry, page/restore wiring and one account/scope-bound in-memory display snapshot (rows/filter/Past expansion). Ordinary Hub re-entry displays a safe snapshot and rereads complete canonical Dates using the valid session scope without repeating Space/module discovery. The dedicated reader accepts an optional read hint and checks the user before/after the read; CRUD independently revalidates eligibility exactly as in Task 3. Foreground/reconnect/visibility, midnight, retry and mutation rejection rediscover eligibility. Pending/unknown/mismatched scope blocks actions; confirmed source or Hub scope loss hides affected content; mismatched canonical membership requests current Space/Hub revalidation. Auth epoch/user isolation is retained. No persistent business cache, generic loader or Realtime was added.
- Shared Space two-step permanent-delete text now names 日程、任务、回顾、清单和重要日. Existing lifecycle RPCs, cascade/lock semantics, Important Date CRUD/date rules/RLS and Reminder publication remain unchanged. No Reminder UI, Home/Calendar projection, Task Reminder or sender/claim/ledger work is included.
- Focused command: `node --experimental-strip-types --test tests/important-dates*.test.ts tests/module-availability.test.ts tests/module-reentry-ui.test.ts tests/lists-overview-ui.test.ts tests/navigation*.test.ts tests/task-navigation-regression.test.ts tests/space-management.test.ts tests/space-lifecycle-ui.test.ts tests/space-modules.test.ts` — **84/84 PASS**. New entry contract cases were RED before implementation. Full `node --experimental-strip-types --test tests/*.test.ts tests/*.test.js` — **423/423 PASS**, including **19/19** Push Gate cases. `npm run build` and `git diff --check` — **PASS**; the existing >500 kB chunk warning remains (713.54 kB current bundle). SSR/injected handler tests do not claim authenticated browser/device acceptance.
- Correctness, maintainability, architecture, permissions and performance self-review: no unresolved blocker. App adds wiring only; the narrow optional read hint reuses Task 3 complete pagination, canonical object validation and Task 1 pure-date implementation. No dependencies, SQL/Edge Function/production data or external project files changed; no real secrets/.env were directly read or printed.
- Next gate: verify actual frontend backend target and required Important Dates table/RLS/CRUD/toggle capability/feature compatibility before any user-run real-login or Shared/PWA/device acceptance. The Task 2 forward patch is still only locally tested and has NOT been applied to Production. Prepare the reviewed backward-compatible backend rollout and integrated acceptance plan under separate authorization; user drives authenticated sessions. Slice 2 reminder publication and Slice 3 projections are separate work. This Task 4 checkpoint has no push, deployment, Production write or authenticated/manual acceptance.

## v0.1.18 Slice 1 Task 3 — Important Dates module core — LOCAL PASS / 2026-10-01

- Baseline: clean `main`, HEAD/origin/main `205175d8aed0a722ba68b1afcb8b63c21f5b744d`, 0/0. Task 3 is `PASS` for local implementation/automated verification; Slice 1 remains in progress.
- Focused: `node --test tests/important-date.test.ts tests/important-dates-core.test.ts tests/important-dates-data.test.ts tests/important-dates-ui.test.ts tests/important-dates-flow.test.ts tests/space-request-guard.test.ts tests/lists-data.test.ts tests/task.test.ts` — **53/53 PASS**, including 21 new Task 3 tests. Core/UI/data tests were first RED against the absent implementation.
- Full: `node --test tests/*.test.ts tests/*.test.js` — **410/410 PASS**. `npm run build` and `git diff --check` — **PASS**. Build retains the existing >500 kB chunk warning; the unconnected module is not added to the App bundle entry.
- Data adapter verifies exact Task 2 RPC payloads, pre/post user identity, current member/enabled target, canonical content/object/Space/audit/timezone identity, Shared non-creator mutation authority, invalid timezone rejection, RPC rejection without replay, and hard-delete void response plus canonical absence. Reads use existing `completeRows`, exact counts and stable ID ordering: 1,001 records span three pages; null/unknown/drifting counts, empty pages, duplicate/wrong-Space/invalid-date rows fail explicitly. Disabled sources are excluded.
- Render and injected hook/handler tests verify explicit Personal/specific-Space defaults, missing/disabled/removed target refusal without fallback, target retention across background changes, deliberate target change, edit Space immutability, date validation and duplicate-save lock. Real page handlers invoke canonical update and reread; opening delete does not invoke RPC and only explicit confirmation proceeds. Rows show Space context and use the single Task 1 helper for Day 1, anniversaries, annual/no-year, non-repeat Past, February 29 and future anchors. Past defaults collapsed. Sheet/content render no Reminder UI.
- Request-guard tests exercise the actual hook with injected I/O: newer refresh wins, invalidation/unmount/auth change rejects late replies, transient errors retain known rows and disable actions, confirmed eligibility loss removes affected rows before a subsequent read failure, and confirmed empty eligibility alone invokes the return callback. Focus/reconnect/visibility/civil-midnight rereads and listener cleanup are covered. `eligibilityRevision` provides the future local-module-change reread seam without App integration.
- Quality/security review: module-specific helper/adapter/hook/page/Sheet, no generic store/loader/cache, no copied date arithmetic, no direct business-table writes or creator ownership gate. UI retains existing tokens/mobile widths, labelled controls, focus containment/Escape/return and scrollable Sheet. Source fetch uses O(N) memory; derived grouping/sort uses O(N log N); page size stays 500 with no source cap.
- Limits: these are local Node/SSR/injected-handler checks, not real browser/device/authenticated/backend acceptance. No SQL rerun was needed because Task 2 schema/RPC files are unchanged. ModuleHub/navigation/App entry, Home/Calendar projections, Realtime, Reminder UI/sender/claim/ledger and Task Reminder are absent from this task. Production backend remains unrolled out; verify environment compatibility before any future user-run acceptance. Next is Slice 1 Task 4 (entry/navigation integration and remaining Slice 1 boundary work under its own authorized scope). No dependencies, external project files, secrets, push, deploy or Production write were changed.


## v0.1.18 Slice 1 Task 2 — Canonical database foundation — LOCAL PASS / 2026-10-01

- Run `python3 supabase/tests/important_dates_local.py` with the existing local `supabase_db_cross-platform-shared-calendar` container. The runner creates two uniquely named `v018_task2_*` disposable databases from `template0`, uses synthetic Auth/users only, and drops only those databases in `finally`. It accepts no database URL or Production credentials. Existing concurrency scripts are imported with their `PSQL` target overridden to the disposable database before execution; the local main business database is not a fixture target.
- Upgrade starts from committed `012d151` bootstrap plus the already-recorded `2026-09-21-v0.1.8.2-reminder-delivery-acl-correction.sql`; fresh bootstrap also includes that existing correction. This is explicit fixture preparation: the old bootstrap alone retains broad service-role ledger grants under the simulated permissive default ACL. No historical patch or Reminder implementation was changed. Both paths include broad default table/function privileges so the new foundation's explicit revokes are tested.
- Full public schema/ACL `pg_dump` equality **PASS** between fresh bootstrap and baseline plus the single new forward patch. Preflight SECURITY DEFINER drift and replay are rejected atomically. Fourteen legacy business/module/ledger table fingerprints remain identical across the upgrade, including populated Event, Task, Review, List and sent ledger fixtures; Important Dates module rows remain zero until explicitly enabled by tests.
- New pgTAP: **86/86 per path**. Covers exact canonical columns, only Space FK, date/name/Emoji/timezone constraints, immutable identity, schedule marker and server audit, SELECT-only member RLS, RPC/private-helper ACL, denied direct INSERT/UPDATE/DELETE/TRUNCATE, Personal isolation, Shared non-creator CRUD, invalid target rejection, disabled retention/all-CRUD rejection/reopen, leave/remove/rejoin/transfer, and FK deletion while disabled. Create fixes `reminder_kind=null`; edit cannot change Space, audit, timezone or Reminder setting. Service role has no Important Dates read/write/EXECUTE grant in Task 2.
- SQL/shared pure-date validation parity: **1,596/1,596 per path**, covering annual/none, nullable/negative/small/future/century/large years and the shared safe-ordinal upper boundary, invalid month/day and leap/overflow rejection. No second occurrence engine was added; the persisted canonical fields remain the input to Task 1's helper.
- Important Dates concurrency: **19/19 per path**. A second connection's actual `pg_stat_activity` advisory/transaction-ID wait is observed before committing the holder. Disable/leave/remove/Space-delete first reject each waiting create/edit/delete; deleted object identity is reread; mutation-before-disable retains data; transfer revalidates owner toggle and preserves ordinary member CRUD; parent-row-only membership removal and Auth cascade are revalidated after waiting. No deadlock or stale write passed.
- All **13 existing SQL files / 681 assertions per path PASS**, including Tasks, multispace, Review/date chronology, Lists, lifecycle, Event recurrence, Push and ordinary/recurring Reminder. Existing concurrency also **PASS per path**: Review 4/4, Lists 17/17, lifecycle 9/9. Three old SQL assertions now use the remaining unsupported `memo` key / expanded toggle message; their other behavior is unchanged.
- Full `node --test tests/*.test.ts tests/*.test.js` **389/389 PASS** (including focused Important Date/date/Event regressions); `npm run build`, Python source syntax check, and `git diff --check` **PASS**. Existing >500 kB build warning remains non-blocking. Self-review found no unresolved permissions, lock-order or upgrade blocker.
- These are local foundation results, not Production capability or authenticated acceptance. No UI/navigation/Home/Calendar/Realtime, candidate discovery/sender/claim/ledger extension/Task Reminder, dependency installation, Production connection/write, deployment or push. Task 3 is next; backend rollout/postflight and user-run authenticated acceptance still require their own authorization/readiness gate. Reminder publication remains closed through the complete Slice 2 gate.

## v0.1.18 Slice 1 Task 1 — Pure-date contract — PASS / 2026-09-30

- Shared implementation: `supabase/functions/_shared/important-date.ts`; tests: `tests/important-date.test.ts`. Four pure APIs validate fields, resolve one target-year occurrence, find next including today, and derive typed display states. No UI copy, system-clock input, local-midnight duration arithmetic, Event engine mutation, or third-party date dependency.
- Important Date **15/15 PASS**. Covers real-date rejection, optional annual start/full non-repeat date, `2028-02-29` first occurrence and `2029-02-28` first anniversary, no occurrence before the `2030-09-30` anchor, Day 1/positive anniversary secondary target, true calendar anniversaries, yearless countdown/today, Past elapsed versus inclusive count, cross-year/leap/century/small-year/overflow cases, and input immutability. Separate processes under UTC, America/New_York and Pacific/Auckland prove identical civil results across DST boundaries.
- Focused command: `node --test tests/important-date.test.ts tests/recurrence.test.ts tests/time-zone.test.ts tests/reminder-due.test.ts tests/recurring-reminders.test.ts tests/event-reminder.test.ts` — **75/75 PASS**, including the 15 Important Date tests. Existing Event yearly February 29 still skips non-leap years.
- Full `node --test tests/*.test.ts tests/*.test.js` — **389/389 PASS**; `npm run build`, `deno check supabase/functions/_shared/important-date.ts`, and `git diff --check` — **PASS**. Build retains the existing >500 kB chunk warning. The shared file is explicitly included in app TypeScript checks; it has no runtime imports and needs no browser/Edge wrapper.
- Task 1 verification is pure-date/compatibility evidence only. No schema/RLS/RPC/SQL test execution, module UI/navigation, sender/ledger/claim, Home/Calendar projection, dependencies, Production write, deployment, push or authenticated/device acceptance. Slice 1 remains in progress; Task 2 canonical database foundation is next.

## v0.1.18 重要日 — Design Freeze checks / historical NOT STARTED checkpoint

Canonical contract and acceptance boundaries: [v0.1.18 Specification](./v0.1.18_IMPORTANT_DATES_SPEC.md). This round is docs-only: governance/spec consistency and `git diff --check` are the required checks; no business code, schema, migration, Edge Function or dependency changes, and no new build/SQL/authenticated/Production/Push acceptance are claimed. The prior read-only audit's 113/113 existing Node tests are reuse evidence only, not v0.1.18 feature tests. All three implementation Slices and feature acceptance remain `NOT STARTED`.

Freeze verification: diff-check, governance/spec consistency and six-doc-only scope review `PASS`; Current version/Next Action/Blockers/Version Index/Deployment agree, existing version history is preserved, and local documentation links resolve. This is documentation verification, not feature acceptance.

Future verification checkpoints:

| Slice | Required coverage before claiming implementation/acceptance |
| --- | --- |
| 1 — core | Day 1, real anniversaries, annual without year, valid date/Past cases, Feb 29 fallback, future-year first occurrence and absence before start; explicit target/no fallback; Personal/Shared and nonmember RLS/ACL; immutable identity; disabled retention/rejection/reopen; leave/remove/transfer/cascade; navigation and confirmed deletion; accurate bounded Space deletion copy; no exposed nonfunctional Reminder UI |
| 2 — Push | exact all-day presets/default, preserved IANA timezone/DST, first legal occurrence (including previous-day preset), bounded discovery/grace/year boundary, raw schedule marker precision, current recipients, claim and pre-send member/module/source/subscription rejection, deleted/edited/disabled source, concurrent claims, source-aware ledger uniqueness and historical upgrade, old ordinary/recurring Event regression, shared run budget and existing scheduler/send/finalize |
| 3 — projections | same date helper across list/Home/Calendar/Reminder; top three ranked by next occurrence; eligibility/filter independence; historical non-repeat and annual start boundary; Today/Week/42-cell month range; Emoji/default icon and own edit path; independent errors/completeness/stale guards; unchanged Event behavior |

Use disposable DB bootstrap/ordered-upgrade, pgTAP and concurrency tests for SQL/ledger/ACL behavior. For code implementation run relevant focused Node tests, `node --test tests/*.test.ts tests/*.test.js`, `npm run build`, and diff-check; do not install dependencies or apply Production changes through a test command. Slice 2 Reminder publication requires all candidate/due/ledger/claim/revalidation/subscription/send/idempotency/Event-regression checks and the actual backend capability gate, not just field persistence.

Before user-run real-login/shared/iPhone/Android/PWA/manual Push acceptance, Codex must verify actual frontend target and backend schema/RPC/Edge Function compatibility under AGENTS.md. Backend rollout/postflight, Git release and deployment require separate authorization. The user drives authenticated sessions/devices; no v0.1.18 end-to-end acceptance has happened. Local acceptance address remains `http://127.0.0.1:5175`.

## v0.1.17 Final Acceptance — CLOSED / PASS

- Implementation / automated verification: focused Lists Node **20/20 PASS**; full Node **374/374 PASS**; `npm run build` and `git diff --check` **PASS**. The build's existing >500 kB chunk warning remains non-blocking.
- Local authenticated acceptance: **PASS**. The user confirmed Lists 全部空间 → `+` preselects Personal; Personal filter preselects that Personal Space; Shared filter preselects that Shared Space. The user changed the Space in the form and confirmed the saved List belongs to the form-selected target.
- Production/PWA acceptance: user-reported **PASS** on the deployed Vercel build for the all-Space, Personal, and Shared default selections. Android-specific acceptance was not reported. No backend change or Production write was required for this frontend-only correction.

## v0.1.17 Local Authenticated Acceptance — PASS / PRODUCTION-PWA PENDING (initial checkpoint)

- User-reported `LOCAL_AUTHENTICATED_ACCEPTANCE = PASS`: Lists 全部空间 `+` preselected Personal; specific Personal `+` preselected that Personal Space; specific Shared `+` preselected that Shared Space. After changing the Space inside the create form and saving, the new List belonged to the form-selected Space, not the outer filter. These are user-run real-account checks; Codex did not operate the authenticated session.
- The local implementation and automated results are recorded below. v0.1.17 has not passed Production/PWA acceptance and is not `CLOSED / PASS`. No backend change or Production write was needed.

## v0.1.17 Space-aware Lists Create Default — LOCAL AUTO / MANUAL AUTHENTICATED ACCEPTANCE PENDING (initial checkpoint)

- Focused Lists Node **20/20 PASS**; full `node --test tests/*.test.ts tests/*.test.js` **374/374 PASS**; `npm run build` and `git diff --check` **PASS**. The build retains the existing >500 kB chunk warning. Tests cover 全部空间/Personal/eligible Shared defaults, disabled Personal and sole eligible Shared without automatic fallback, invalid specific filter requiring re-selection, a newly ineligible Shared target shown as blocked, visible and changeable Sheet target, target stability after opening, and canonical insert payload. Existing Tasks, Review, Calendar aggregate no-create, and Lists ownership/eligibility tests remain passing regression gates. SSR and source-contract tests do not replace authenticated browser acceptance.
- The previously passing read-only frontend/backend alignment gate remains applicable: the frontend Supabase target code/config, Lists schema/RLS/RPC contract, and backend capabilities are unchanged in this frontend-only correction; v0.1.15 Lists Production backend postflight and v0.1.16 alignment are recorded below. The fixed-port local Vite server responds HTTP 200 at `http://127.0.0.1:5175` without login. The user checks that address in their authenticated browser: Lists 全部空间 → `+` shows Personal; specific Personal → `+` shows Personal; specific Shared → `+` shows that Shared; change the Sheet target explicitly and confirm the new List belongs to the chosen Space. Codex does not operate this logged-in session. Manual acceptance is pending; no Production deployment or write is implied.

## v0.1.16 Final acceptance — CLOSED / PASS

- Implementation and automated verification: full Node **371/371 PASS**, `npm run build` **PASS**. Local authenticated desktop acceptance **PASS** after the initial Tasks re-entry failure and three-module retention correction.
- User reports Production installed-PWA acceptance **PASS** on deployed commit `543fa4956dbb58cdc1671b91bafb5b46da98adc0`: after first validated load, Hub → Tasks/Review/Lists each restores content immediately; the repeated full-loading re-entry problem did not recur. Android-specific acceptance was not reported. Earlier pending checkpoints below remain historical.
- First-entry business-data loading was intentionally outside scope; no partial publication, prefetch, persistent business-data cache, Hub business-data preload, or timing/benchmark framework. This is non-blocking unless real use shows material latency.

## v0.1.16 Local Authenticated Acceptance — PASS / PRODUCTION RECHECK PENDING

- User reports `LOCAL_AUTHENTICATED_ACCEPTANCE = PASS`: after first validated loading, Tasks Hub re-entry is fast without the former full-loading cycle; Review immediately restores validated history; Lists immediately restores its validated overview and has no second full-page loading flash during background/SUBSCRIBED refresh. The first Tasks attempt had FAILED before the read-only RCA and bounded three-module correction; that history remains recorded below.
- This is local authenticated desktop acceptance. Production/Vercel mobile/PWA recheck is pending; v0.1.16 is not `CLOSED / PASS`. First-entry latency was deliberately not redesigned and is not a blocker absent a demonstrated correctness defect. No partial publication, prefetch, business-data cache, Hub business-data loading, or timing framework was added.

## v0.1.16 Re-entry Retention Correction — LOCAL AUTO PASS / MANUAL RECHECK PENDING

- First authenticated Tasks Hub re-entry **FAILED** because unmount discarded validated business rows. The accepted RCA and `V016_REENTRY_RETENTION_DESIGN_FROZEN` now cover Tasks, Review, and Lists with user- and scope-bound display snapshots; v0.1.16 stays `IN PROGRESS`.
- Focused SSR React remount tests exercise Hub → each module → Hub → module and show validated Tasks rows, Review history, and Lists overview on the second mount without loading copy. Scope tests reject unsafe hints, changed module eligibility, and membership loss. Existing loader, stale-guard, completeness, rounds → entries, exact-count, permission, and Realtime helper coverage remains passing. Full Node **371/371 PASS** and `npm run build` PASS. These SSR tests do not execute browser effects; authenticated re-entry, SUBSCRIBED convergence, subscription teardown, account switch, and token-refresh behavior require user manual confirmation.
- The earlier read-only frontend/backend alignment gate remains applicable: this correction changed no frontend target, SQL, backend capability, RPC, or Realtime publication. No new Production action was taken.
- Manual checkpoint at `http://127.0.0.1:5175`: first entry may load; on each repeated 功能中心 → Tasks/Review/Lists entry, the last validated view should appear immediately while canonical refresh runs. Verify Tasks/Lists subscriptions stop when leaving and resume only when visible, Lists initial SUBSCRIBED keeps restored rows, module disable/membership loss clears affected content, account switch/sign-out cannot show prior-user rows, and routine same-user token refresh keeps safe views. User acceptance is pending; no CLOSED/PASS claim.

## v0.1.16 Module Entry Responsiveness — LOCAL AUTO PASS / MANUAL PENDING

- Focused Node **33/33 PASS** plus TaskSheet eligibility-gate coverage; full `node --test tests/*.test.ts tests/*.test.js` **365/365 PASS**; `npm run build` and `git diff --check` **PASS**. The existing >500 kB bundle warning remains. Warm-entry mocks show zero duplicate current-Space/module discovery for Tasks and Lists while canonical business and needed member reads still run; Review warm entry renders its selected Space immediately. Tests cover parallel eligible-Space reads, per-Space pagination, exact counts/consistency, rounds → entries order, stale guards, and row-preserving background paths. The Lists SUBSCRIBED/loading assertion is a source contract; authenticated browser behavior still needs user acceptance.
- Read-only alignment gate: local frontend target equals the linked Supabase project. Linked catalog reports required Tasks/Review/Lists and Space/module tables, RLS, `create_review_round`/`delete_list`, and Tasks/Lists/List Items Realtime publication present. This version adds no backend capability or first-run persistent-state change. No credentials were printed and no Production write or authenticated session was used.
- User manual checkpoint on `http://127.0.0.1:5175`: repeat 功能中心 → Tasks/Review/Lists navigation and inspect that warm entry has no duplicate Space/module discovery or avoidable second full loading; verify Lists initial SUBSCRIBED, routine focus/reconnect and Realtime rereads keep confirmed content; toggle modules / change membership and confirm lost content/actions disappear; verify rejected mutation is not replayed; sign out/switch accounts and confirm no prior-user rows; confirm same-user token refresh preserves session content; perform two-account Realtime and device/PWA responsiveness checks as applicable. Manual results are pending, so v0.1.16 is not CLOSED/PASS.

## v0.1.15 Shared Lists final acceptance — CLOSED / PASS

- User-reported desktop authenticated, dual-account Realtime collaboration and mobile/PWA acceptance **PASS**. Slice 4 Item drag on device and long-list auto-scroll **PASS**; Slices 1–4 and v0.1.15 are **CLOSED / PASS**. Prior full Node **356/356 PASS** and build **PASS** remain valid; this docs-only closeout uses `git diff --check`.
- `STALE_REORDER = AUTOMATED PASS / MANUAL NOT REQUIRED` from Slice 1 backend stale-set/concurrency and Slice 4 rejection → canonical reread → no replay tests. Section drag is **DEFERRED / NON-BLOCKING**; the existing >500 kB bundle warning is non-blocking. No authenticated session or Production operation was performed by Codex for this closeout.

## v0.1.15 Shared Lists Slice 4 desktop authenticated acceptance — PASS / MOBILE PENDING

- User-run desktop authenticated results: ungrouped, same-Section and completed Item drag **PASS**; reopen canonical position **PASS**; drag handle and ordinary scrolling **PASS**; keyboard sorting/cancel **PASS**; dual-account Realtime reorder convergence **PASS**. No repeat of these accepted checks is required.
- `STALE_REORDER = AUTOMATED PASS / MANUAL NOT REQUIRED`: Slice 1 backend stale-set/concurrency validation and Slice 4 tests cover rejection, canonical reread and no automatic replay. It was not manually forced. Local evidence remains full Node **356/356 PASS**, `npm run build` **PASS**, `git diff --check` **PASS**. Section drag is **DEFERRED**; Slice 4 mobile/PWA drag acceptance remains **PENDING** after deployment. v0.1.15 remains `IN PROGRESS`.

## v0.1.15 Shared Lists Slice 4 Item ordering — LOCAL AUTO PASS / AUTHENTICATED ACCEPTANCE PENDING

- Focused `node --test tests/lists-detail-ui.test.ts tests/lists-detail.test.ts tests/lists-detail-data.test.ts tests/lists-reorder.test.ts`: **17/17 PASS**. Full `node --test tests/*.test.ts tests/*.test.js`: **356/356 PASS**. `npm run build` and `git diff --check`: **PASS**. The existing >500 kB JS warning remains; main JS is 675.50 kB / 195.39 kB gzip versus pre-install 573.86 kB / 162.16 kB gzip.
- Automated coverage includes four exact group payloads, crossed-region/list/Space rejection, unchanged hidden canonical slots, confirmed-only display projection, later canonical convergence, stale failure without local success or automatic replay, drag-ready render deferral, closed/open completed fold rendering, handle separation, Section collapse preservation, and no Section drag control. Browser touch/auto-scroll and authenticated two-account behavior are not proven by these Node tests.
- Slice 4 requires a fresh frontend/backend acceptance environment alignment gate before user-run desktop/dual-account testing. After authorized deployment, user-run iPhone/Android/PWA acceptance remains pending. Section drag is explicitly **DEFERRED**; Slices 1–3 remain `CLOSED / PASS`, v0.1.15 remains `IN PROGRESS`. Codex did not operate authenticated sessions or Production.

## v0.1.15 Shared Lists Slice 3 final acceptance — CLOSED / PASS

- User-confirmed Vercel Section-delete correction active; “仅删除分组” and “删除分组及其中内容” both responsive on device. Desktop authenticated detail, Shared dual-account Realtime, filtered Item/Section DELETE convergence, drafts/detail restore, prior responsiveness rechecks, and mobile/PWA acceptance all **PASS**. No repeat of accepted desktop or two-account checks is required.
- Final automated evidence: full Node **352/352 PASS** and `npm run build` **PASS**. Slice 3 is `CLOSED / PASS`; Slice 4 remains `NOT STARTED`. This docs-only closeout runs `git diff --check`; no business code or test behavior changed.

## v0.1.15 Slice 3 Section-delete responsiveness — LOCAL PASS / USER RECHECK PENDING

- User-reported mobile/PWA acceptance otherwise **PASS**. Section-delete responsiveness is the sole pending user recheck. Previously accepted desktop authenticated, two-account detail Realtime including Item/Section DELETE, draft/restore, and earlier responsiveness checks remain **PASS**.
- Focused `node --test tests/lists-detail.test.ts tests/lists-detail-ui.test.ts tests/lists-detail-data.test.ts`: **13/13 PASS**. Full `node --test tests/*.test.ts tests/*.test.js`: **352/352 PASS**. `npm run build` and `git diff --check`: **PASS**. The tests cover confirmation-only destructive and preserve updates, ungrouped append order without client `sort_order` edits, dialog closure path, failure, UI state retention, background canonical convergence, and stale-read guarding. Existing >500 kB chunk warning is non-blocking.

## v0.1.15 Shared Lists Slice 3 desktop authenticated acceptance — PASS / MOBILE-PWA PENDING

- User-reported desktop authenticated detail acceptance **PASS** for Personal/Shared flows, draft preservation and detail restoration. Shared dual-account detail Realtime, including Item and Section DELETE, **PASS**. User recheck of quick-add, Section create/rename and related responsiveness correction **PASS**. Do not repeat these accepted desktop checks.
- Local automated evidence: focused affected Node **25/25 PASS**, full Node **349/349 PASS**, `npm run build` and `git diff --check` **PASS**. No SQL/backend/RPC or dependency change. Slice 3 remains open: Vercel deployment verification and user-run mobile/PWA acceptance are **PENDING**; push success alone is not acceptance.

## v0.1.15 Shared Lists Slice 3 responsiveness correction — LOCAL PASS / USER RECHECK PENDING

- The user reported successful desktop Item/Section mutations with multi-second mutation-to-visible latency. Confirmed RPC/UPDATE rows now update local detail before background canonical reread; Item delete removes only its confirmed target. Structural Section deletes continue to await canonical ordering and relocation. Independent Section and Item detail reads run in parallel after List validation.
- Focused affected Node tests **25/25 PASS**, full Node **349/349 PASS**, `npm run build` and `git diff --check` **PASS**. Tests cover confirmation before a deferred reread, later canonical convergence, failure without local success, quick-add draft rules, and Section-delete boundary. The user must recheck actual desktop latency and focus; no Codex authenticated browser or Production operation occurred.

## v0.1.15 Shared Lists Slice 3 — LOCAL AUTO PASS / AUTHENTICATED ACCEPTANCE PENDING

- Focused `node --test tests/lists-detail.test.ts tests/lists-detail-data.test.ts tests/lists-detail-ui.test.ts tests/lists-overview-ui.test.ts tests/navigation-persistence.test.ts`: **23/23 PASS**. Full `node --test tests/*.test.ts tests/*.test.js`: **347/347 PASS**. `npm run build` and `git diff --check`: **PASS**. The existing >500 kB bundle warning remains non-blocking.
- Automated coverage includes canonical region/order derivation, complete Section/Item pagination, exact narrow mutation payloads, zero List row versus eligibility loss versus transient error, user-scoped navigation restore, quick-add draft settlement, ordinary reread preserving drafts/folds/collapse, invalid Section draft recovery, accessible completed fold rendering, and detail Realtime subscription/cleanup source boundaries. The repository has no React DOM interaction framework; input focus and mobile keyboard behavior require user acceptance.
- Slice 3 is **not closed**. Before requesting real-account acceptance, verify the actual local frontend target and deployed Slice 1 schema/RPC/grants/publication compatibility. The user then tests Personal and Shared detail flows and real two-account Item DELETE, both Section DELETE modes, and whole-List DELETE while the partner has detail open. Slice 2's filtered DELETE result does not prove these new detail subscriptions. Codex did not operate authenticated sessions or Production. Mobile/PWA acceptance remains after a separately authorized frontend deployment.

## v0.1.15 Shared Lists Slice 2 — CLOSED / PASS

- Automated: full Node **338/338 PASS** and `npm run build` **PASS** for the accepted Slice 2 frontend. Desktop authenticated acceptance **PASS**: ModuleHub entry; Personal and Shared Lists; independent listFilter; Personal-default ownership and explicit Shared selection; create, rename, two-step delete; module disable/re-enable; navigation refresh; session-scoped availability; and the common Tasks/Review/Lists at-least-one-current-member-Space visibility rule.
- User-run two-account Realtime **PASS**, including filtered DELETE + RLS + canonical reread. User-reported Vercel Production deployment of commit `3b9dfd7` **PASS** and post-deployment mobile/PWA acceptance **PASS**. Slice 1 remains `CLOSED / PASS`, v0.1.15 `IN PROGRESS`, and Slices 3–4 `NOT STARTED`. Earlier pending entries below record their historical checkpoints.

## v0.1.15 Slice 2 final desktop acceptance — PASS / MOBILE-PWA PENDING

- User-reported desktop acceptance now includes immediate ModuleHub return, Tasks hidden when all current member Spaces disable it and restored when one enables it, alongside the previously accepted Personal/Shared Lists, filtering, ownership-safe create, rename, two-step delete, module disable/re-enable, navigation refresh and dual-account Realtime flows. Real two-account filtered DELETE + RLS + canonical reread is `PASS`.
- Full Node **338/338 PASS**, `npm run build` **PASS**, `git diff --check` **PASS**. The existing >500 kB bundle warning is the only build warning. Vercel Production deployment verification and user mobile/PWA acceptance are pending; Slice 2 is not closed. Codex did not operate authenticated browser sessions or the Production backend.

## v0.1.15 Slice 2 ModuleHub three-module visibility — LOCAL PASS / USER RECHECK PENDING

- User recheck confirmed immediate Hub return `PASS` and found Tasks remained visible with Tasks disabled in every current Space. Reused existing authenticated, paginated `loadTaskEligibility` in the session snapshot; Tasks, Review, and Lists now share the same at-least-one-enabled-current-member-Space visibility rule. All three disabled is an explicit empty state. Canonical toggle success patches the known set and revalidates; failed toggles leave it unchanged. Cold loading, background failure retention, retry, and account isolation remain.
- Focused Node **17/17 PASS**, full Node **338/338 PASS**, TypeScript/Vite build and `git diff --check` PASS. User-reported remaining desktop Slice 2 functional acceptance and dual-account filtered Realtime DELETE + RLS/canonical reread remain `PASS`; Tasks visibility awaits recheck. Mobile/PWA remains pending until Vercel deployment. Slice 2 remains open. No backend/SQL, dependency, Production operation, commit, push or deployment.

## v0.1.15 Slice 2 ModuleHub session availability — LOCAL PASS / USER RECHECK PENDING

- `CalendarApp` now owns an in-memory Review/Lists eligibility snapshot for its authenticated user lifetime. Startup reads both canonical eligibility paths once after Spaces bootstrap; ordinary Hub navigation reuses the snapshot. Foreground/online return, successful module toggles, Space lifecycle and eligibility rejection trigger background refresh. The Hub stays visible during refresh; failed reads retain last-known cards and show retry, while a true cold start shows loading. Account changes remount the user-keyed app and discard prior state. Tasks card and ordering are unchanged.
- User-reported desktop authenticated Slice 2 functional acceptance and two-account filtered Realtime DELETE + RLS/canonical reread remain `PASS`. Mobile/PWA acceptance remains pending until Vercel deployment; Slice 2 stays open. Focused Node **18/18 PASS**, full Node **337/337 PASS**, TypeScript/Vite build and `git diff --check` PASS. No backend/SQL, dependencies, Production operation, commit, push or deployment. User recheck of this navigation UX is next.

## v0.1.15 Shared Lists Slice 2 — DESKTOP AUTHENTICATED PASS / HUB UX RECHECK PENDING

- User-reported desktop authenticated flows passed for Personal/Shared Lists, ownership-safe create, filter independence, rename, two-step delete, module disable/re-enable, refresh restoration, and two-account rename and DELETE Realtime. Filtered Realtime DELETE + RLS + canonical reread is now `PASS` based on the user's real two-account test. Codex did not operate the authenticated browser session.
- ModuleHub stagger reproduction failed before the fix: initial render showed Tasks while Review/Lists remained unresolved. Updated UI tests cover initial/partial loading, together-and-ordered final cards, a single focus-refresh result after both reads, confirmed disabled modules, and distinct Review/Lists error-retry states. Focused affected tests **14/14 PASS**, full Node **334/334 PASS**, `npm run build` **PASS**, and `git diff --check` **PASS**. Existing >500 kB bundle warning remains non-blocking.
- The new Hub loading presentation awaits user recheck. Mobile/PWA acceptance is intentionally deferred until after Vercel deployment. Slice 2 is not closed; the frontend is uncommitted and undeployed.

## v0.1.15 Shared Lists Slice 2 — LOCAL AUTOMATED PASS / AUTHENTICATED ACCEPTANCE PENDING

- Focused Lists data, overview and UI tests cover eligibility, absent/disabled module rows, Personal-default ownership with disabled Personal requiring explicit Shared selection, complete pagination/incomplete-result rejection, empty/mixed/completed progress, deterministic grouping, narrow create/rename/delete payloads, two-step destructive copy, Hub visibility/error retry, Realtime burst coalescing/channel cleanup, and eligibility-before-overview reread. Navigation and Space management regressions cover overview restoration, confirmed-loss fallback, transient-read preservation, account-scoped storage, and owner-only Lists controls.
- Full Node suite **333/333 PASS**; `npm run build` passed TypeScript and Vite. The existing >500 kB bundle warning remains non-blocking; `git diff --check` passed. No frontend authenticated session, local real-account acceptance, Production query/mutation, deployment, commit, or push was performed.
- Before requesting user real-login/manual acceptance, run the repository environment-alignment gate for the actual local frontend target and deployed Slice 1 backend contract. The user then validates Personal/Shared switches, Hub visibility, all-Space default, ownership-safe create, shared rename/delete, progress/grouping, Realtime, and mobile/PWA behavior. Filtered Realtime DELETE + RLS with real two-account subscriptions/canonical reread remains `NOT YET PROVEN` for later collaboration acceptance.

## v0.1.15 Shared Lists Slice 1 — CLOSED / PASS

- Production read-only preflight passed on PostgreSQL 17.6 with the intended linked project and the expected predecessor state. The exact SHA-256 `6e16b311a853d6cc227006cdfb9ebcfb46ecf060b9ed28b5118e4df457da4a8b` forward patch was applied once with its `BEGIN/COMMIT`; no retry or repair SQL was run.
- Read-only postflight passed: three empty Lists tables; expected columns, constraints, indexes, six triggers, seven RLS policies, narrow column grants, eight authenticated mutation RPCs and private lock helper; owner-only module toggle accepts Lists without creating a Lists module row; three Lists tables joined `supabase_realtime` with FULL replica identity while Events/Tasks stayed published. All 10/10 existing business-data counts/fingerprints matched preflight; no unrelated catalog change was found. This closes the DB foundation only. Filtered DELETE delivery under RLS with real two-account subscriptions and canonical reread is `NOT YET PROVEN` and remains a later authenticated acceptance checkpoint.

- The frozen contract is [v0.1.15 Shared Lists Specification](./v0.1.15_SHARED_LISTS_SPEC.md). The working local DB received an initial patch iteration and a local function correction after pgTAP found an unqualified constraint name. The **exact final** forward patch was applied once to a disposable prior-schema database. Focused pgTAP passed **135/135** on the working DB and on each of the fresh/upgrade disposable paths; full working-DB regression passed **13 files / 681 assertions**. Existing Review concurrency passed **4/4** and Space lifecycle concurrency passed **9/9**.
- `python3 supabase/tests/shared-lists-concurrency.py` passed **17/17** local dual-session checks: append/reorder/delete serialization, completion and reopen versus stale reorder, completion versus Item/Section deletion, two explicit completion writes, Section-delete versus insert, List-delete versus child creation, contiguous final positions, and no orphan Items or deadlock. Python syntax check passed.
- A fresh canonical schema and prior schema plus the exact forward patch bootstrapped in two disposable local databases. **109** relevant catalog records matched across columns, constraints, indexes, triggers, RLS policies, table and column ACL, RPC definitions, publication, and replica identity; focused pgTAP passed **135/135 on both paths**. The upgrade path preserved a synthetic existing Space/member/Event/Task row fingerprint. Both disposable databases were removed after verification.
- No frontend business code or dependency changed; no frontend build was required for this DB-only Slice. Prior local `git diff --check` passed. Frontend Slices 2–4 and authenticated two-account acceptance, including filtered DELETE delivery under RLS, remain pending. Metadata alone does not prove DELETE delivery; Codex did not operate logged-in user sessions.

## v0.1.14.1 Final Acceptance — CLOSED / PASS

- 用户报告 Production authenticated refresh `PASS`：Calendar、Tasks、已有 Review 历史/相关页面、同一 Space Detail 刷新恢复；深页 logout 后另一账号登录不继承目标。Production 没有 Review 数据，故本轮没有 Review Detail 数据场景的线上重测或 fixture；自动 integration 与本地 authenticated acceptance 覆盖该目标。未验证 browser back/forward、可分享深链、PWA 完全关闭后重启或未保存草稿跨刷新恢复。
- 最终证据链：导航相关 targeted **22/22 PASS**、full Node **320/320 PASS**、Project State gate **19/19 PASS**、`npm run build`、`git diff --check` 与静态范围扫描 PASS；bounded integration review PASS；用户本地 authenticated acceptance PASS；Vercel Production deployment/public smoke PASS；用户 Production authenticated refresh acceptance PASS。此 closeout 仅为文档变更，不重跑完整 Node/build/DB 或真实账号测试。

## v0.1.14.1 Production Public Smoke — PASS / Auth Recheck Pending

- GitHub exact commit `8212cc820c7708e3766e9bf8cc9da84b15a5e5aa`：Vercel `Production / success`。公开 Production 根 HTML **200**、当前 JS **200**、CSS **200**、manifest **200**；未登录页面正常，JS 包含 `sessionStorage`、导航 key 和 Review 重试文案标记，未见缺失 Supabase 配置占位。
- 这只是无认证静态核验。Production authenticated refresh recheck 仍由用户执行；Codex 未使用真实登录会话，也未重新运行此前已通过且本轮未改代码的 full Node/build。

## v0.1.14.1 Local Authenticated Refresh Acceptance — USER-REPORTED PASS

- 用户在本地真实浏览器确认 Calendar、Tasks、Review 相关页面、Space Detail 与其他已测深页刷新恢复，以及 logout → 另一账号登录不恢复前一账号深页，均 `PASS`。Codex 未驱动登录会话或重复人工测试。
- Production authenticated refresh acceptance 仍 `PENDING`。未验证 browser back/forward、可分享深链或 PWA 完全关闭后的恢复。此前 integration review 的 targeted 22/22、full Node 320/320、Project State gate 19/19、build PASS 仍为本次发布代码的自动证据；仅文档记录无需重跑完整测试。

## v0.1.14.1 Navigation Persistence Bounded Integration Review — PASS

- 临时 Auth 读取错误的 Review 详情回退测试先失败后通过；只有明确的 `ReviewUnavailableError` 才退出详情，其他读取错误显示重试且保留 sessionStorage 目标。
- 定向导航/Review/Space/Tasks：`node --test tests/navigation-persistence.test.ts tests/navigation.test.ts tests/task-navigation-regression.test.ts tests/review-detail-ui.test.ts tests/review-history-ui.test.ts tests/space-management.test.ts`，**22/22 PASS**。完整 `node --experimental-strip-types --test tests/*.test.ts tests/*.test.js`，**320/320 PASS**。Project State gate **19/19 PASS**；`npm run build` 与 `git diff --check` PASS。静态扫描未发现 Router/history/hash 导航、导航 localStorage、Review 草稿持久化、SQL 或依赖变更。
- 用户待执行的最小真实浏览器刷新验收：日历、任务、指定 Space 的回顾历史、回顾详情、Space Detail；再检查 logout 后登录不会恢复前一用户的深页。仅保证同一 browser/tab session 的刷新；不覆盖 PWA 完全关闭再启动或 browser history。

## v0.1.14.1 Navigation Persistence — LOCAL PASS / Manual Acceptance Pending

- `node --test tests/navigation-persistence.test.ts tests/navigation.test.ts tests/task-navigation-regression.test.ts tests/review-detail-ui.test.ts tests/review-history-ui.test.ts tests/space-management.test.ts`：**21/21 PASS**。定向测试覆盖 user-scoped sessionStorage、严格解析、异常存储、首页/日历/功能中心/我的、任务/已完成、回顾历史/详情、空间管理/详情、失效目标、Review eligibility 读取失败、dirty 取消与临时 `justCreated` 不持久化。新测试先红后绿。
- `node --experimental-strip-types --test tests/*.test.ts tests/*.test.js`：**319/319 PASS**。`node --test tests/project-state-push-gate.test.js`：**19/19 PASS**。`npm run build`：**PASS**，保留既有 >500 kB chunk warning。`git diff --check`：PASS。仓库无 lint script。
- 后续用户真实浏览器验收：在已登录的同一 tab 分别刷新首页、日历、功能中心、任务/已完成、回顾历史（指定 Space）、回顾详情、我的、空间管理、Space Detail；核对未保存内容不跨刷新保存、正常站内离开详情仍需确认、筛选互不影响。Codex 未操作 OTP、登录会话、iPhone 或 installed PWA。PWA 完全关闭后的页面记忆、browser history 与深链不在本版本承诺内。

## v0.1.14 回顾 Final Production Acceptance + Cleanup — CLOSED / PASS

- 用户执行并明确报告 Production authenticated acceptance **PASS**。覆盖 Review module enablement、ModuleHub 入口、Personal / Shared、双账号读写边界、本人编辑/对方只读、四种 entry 状态、history/create、previous-plan、日期更正、date chronology、same-day duplicate rejection、authoritative count、无用户可见轮次、desktop / 320px responsive behavior 与 unsaved-draft navigation protection。Codex 未操作用户登录 session；数据库 security/concurrency/lifecycle 结论仍来自既有自动测试和 Production postflight。
- Final date-chronology recheck **PASS**。三篇 Personal fixture 分别使用 2026-09-25、2026-09-26、2026-09-27 验证按日期排序、上一份计划和同日拒绝。随后 exact-ID transaction 在锁内重新验证全库 3 rounds / 3 entries、Space/日期/编号/participant metadata，删除集合与 whitelist 完全一致；FK cascade 后 rounds `3 → 0`、entries `3 → 0`，orphans 0、duplicate groups 0、三个 IDs remaining 0。
- Cleanup postflight：Shared 与 Personal Review module rows 仍为 enabled；spaces 4、memberships 5、modules 6、Events 4、Tasks 5、reminder deliveries 12，六组 aggregate fingerprints 前后一致。`UNIQUE(space_id, review_date)`、`UNIQUE(space_id, round_no)`、previous-plan RPC 与 create/correct date-conflict guards 仍存在。无其他 Production write、schema patch、deployment 或 repo change。
- Closeout 为 docs-only；没有重跑 full Node、DB regression、build 或 authenticated test。最终自动证据仍为 Review targeted Node **39/39**、full Node **313/313**、Project State gate **19/19**、build PASS、production dependency audit 0 vulnerabilities，以及此前记录的 DB/concurrency suites。

## v0.1.14 回顾 Frontend Production Deployment — Public Smoke PASS

- Normal `git push origin main` advanced `origin/main` from `f10d140` to `189f055`; the repository pre-push Project State hook passed. GitHub's exact-commit Vercel status for `189f055f350daae3fe118137e23c3bb938a748ea` was `success` with `Deployment has completed`.
- Unauthenticated Production smoke: root HTML **200**, current JS `/assets/index-CaBYwzOG.js` **200**, current CSS `/assets/index-BmUtdkZG.css` **200**, `/manifest.webmanifest` **200** with name `共享日历`. The deployed JS contains `回顾`, `上一份计划` and count-copy markers; the public login page does not show the missing-Supabase-environment error.
- A minimal Production read-only sanity confirmed 0 Review rounds / 0 entries / 2 enabled Review modules. No full Node/build rerun was performed because no code changed after the passing pre-deploy gate. No authenticated browser/PWA/device test, Magic Link/OTP, Review fixture, module mutation, Supabase write or full backend postflight was performed. User-run Production authenticated minimal recheck remains pending.

## v0.1.14 回顾 Frontend Pre-deploy / Push Gate — PASS

- Integrated review covered the seven local commits from `origin/main` through the date-chronology rollout record. A new focused regression proved that a successful date correction refreshes the just-created detail's date-driven previous-plan context; it failed before the bounded fix and passed after it.
- `node --experimental-strip-types --test tests/review-entry.test.ts tests/review-entry-data.test.ts tests/review-history.test.ts tests/review-history-data.test.ts tests/review-history-ui.test.ts tests/review-detail.test.ts tests/review-detail-data.test.ts tests/review-detail-ui.test.ts tests/navigation.test.ts tests/supabase-schema-review-date.test.ts`: **39/39 PASS**.
- `node --experimental-strip-types --test tests/*.test.ts tests/*.test.js`: **313/313 PASS**. `node --test tests/project-state-push-gate.test.js`: **19/19 PASS**. `npm run build`: **PASS** with the known 521.79 kB chunk warning. Production dependency audit: **0 vulnerabilities**. `git diff --check`, sensitive-value scan, old user-visible round-copy scan, Review debug/dev-address/Realtime scan and frontend/Production RPC parity checks: **PASS**. The repository has no lint script.
- Production read-only catalog/data check confirmed `review_rounds` / `review_entries`, RLS and participant policies; `create_review_round(uuid,date)`, `correct_review_date(uuid,date)`, `save_my_review_entry(uuid,text,text,text,text)`, `mark_my_review_filled(uuid)` and `get_my_previous_review_plan(uuid)` match the frontend and retain authenticated-only EXECUTE. Counts remain 0 rounds / 0 entries / 2 enabled Review modules. No Production write, cleanup, authenticated session, push or deployment occurred.
- Responsive review is static/SSR only: Shared desktop two-column, 320px mine/counterpart tabs with both panels mounted, Personal single column, fixed-height internal scrolling and bounded touch controls are covered by source/render tests. Final Production authenticated recheck remains user-run after deployment; refresh-to-home remains deferred.

## v0.1.14 回顾 Date Chronology Production Backend Rollout — PASS

- Pre-apply freshness: local patch SHA-256 `7adf5a8dfa34c0bfca8ab05b7b2467bcfe088d262c50213d6e24fbae939cb82f` matched HEAD; Production had 0 rounds, 0 entries, 0 duplicate groups, no date unique constraint or previous-plan RPC, the original create/correct definitions, and two enabled Review module rows. The preceding exact-ID acceptance-data cleanup removed 4 rounds / 7 entries and preserved all protected core fingerprints.
- Apply: `supabase db query --linked --file supabase/patches/2026-09-26-v0.1.14-review-date-chronology.sql --output json` completed once with exit code 0. The patch's own `BEGIN/COMMIT` remained intact; no SQL error, partial retry, ad-hoc correction, canonical schema replay, cleanup or Production fixture occurred.
- Catalog/security postflight: `review_rounds_space_review_date_key` is `UNIQUE(space_id, review_date)` and the existing `UNIQUE(space_id, round_no)` remains. Production create/correct/get-previous-plan definitions match the committed target semantics; each is `SECURITY DEFINER` with fixed `pg_catalog, pg_temp` search path, and the previous-plan function is `STABLE`. PUBLIC/anon/service-role EXECUTE are absent and authenticated EXECUTE is present. Review RLS remains enabled with the two participant SELECT policies unchanged.
- Data-safety postflight: rounds 0, entries 0, orphan entries 0, duplicate groups 0; both Review modules remain enabled. Spaces 4, memberships 5, all module rows 6, Events 4, Tasks 5 and reminder deliveries 12 retained their pre-apply counts and row fingerprints. No automated suites or frontend build were rerun because the deployed artifact was the already verified exact SQL patch and the repo change is documentation-only.
- Remaining gate: local frontend Slice 2–4, integration and both acceptance fixes are not pushed or deployed. After frontend pre-deploy/push review and Vercel rollout, the user must perform the minimal authenticated date-chronology recheck; this backend rollout does not mark v0.1.14 closed.

## v0.1.14 回顾 Date Chronology Acceptance Fix — Local PASS

- Forward patch: `supabase/patches/2026-09-26-v0.1.14-review-date-chronology.sql`（147 行，SHA-256 `7adf5a8dfa34c0bfca8ab05b7b2467bcfe088d262c50213d6e24fbae939cb82f`）。它在事务内先拒绝 existing duplicate dates，再增加 named unique constraint、替换 create/correct RPC 并新增窄 previous-plan read RPC；没有 delete、truncate、自动改日期或重编号。
- 新增 `supabase/tests/2026-09-26-v0.1.14-review-date-chronology.test.sql`：**41/41 PASS**。覆盖 named date unique constraint、RPC ACL/search_path；Personal/Shared 同日第二篇拒绝且 entries 不增加；跨 Space 同日、同 Space 不同日期；9/26 先建、9/25 后补、9/27 再建的日期关系；占用日期更正原子拒绝与空闲日期成功；日期更正动态关系；Personal/Space 隔离；direct insert 唯一约束；立即上一篇无本人 entry 或空 plan 时不 fallback；leave/rejoin 与非 participant 拒绝。
- `supabase test db --local`：**12 files / 546 pgTAP assertions PASS**。`python3 supabase/tests/review-foundation-concurrency.py`：**4/4 PASS**，覆盖同 Space 同日并发恰好一成一败、无孤立 entries；不同日期均成功且业务顺序按日期；两项既有 module toggle race。`python3 supabase/tests/space-lifecycle-concurrency.py`：**9/9 PASS**。
- Targeted Node（review detail/history UI+data 与 schema/patch contract）：**21/21 PASS**；完整 Node：**312/312 PASS**；`npm run build`：**PASS**，保留既有 >500 kB bundle warning。schema/patch changed-function parity、forward-only/no-cleanup 静态检查 PASS。仓库无 lint script。
- Forward patch 仅应用到本地测试库。Production 未执行 preflight、清理或 patch；由于真实账号验收可能留下同 Space 同日重复测试 rows，Production rollout 前必须只读列出 exact review IDs，由用户确认后另行 exact-ID cleanup，完成 postflight 后才能应用唯一约束 patch。

## v0.1.14 回顾 Authenticated Acceptance Feedback Fix — Local PASS

- 用户已完成本地真实账号广泛验收并反馈两项 bounded UX 调整。本轮自动覆盖历史/详情无可见 `round_no`、日期身份、无障碍名称、0/1/47 authoritative exact count、游标分页不覆盖总数、Space 切换清空旧总数、创建成功进入 canonical 详情，以及「上一份计划」文案。数据读取仍通过 `review_rounds` 既有 participant RLS；无 SQL/RPC 改动。
- `node --experimental-strip-types --test tests/review-history-data.test.ts tests/review-history-ui.test.ts tests/review-detail-ui.test.ts`：**11/11 PASS**。完整 Node suite：**305/305 PASS**。`npm run build`：**PASS**；Vite 保留既有 >500 kB bundle warning。仓库无 lint script。
- 本轮未操作真实登录态、Production 数据或设备；用户只需执行 tiny recheck：历史/详情无「第 N 次」、Space 总数准确、文案为「上一份计划」、新建后回到历史总数更新。刷新浏览器回首页是已记录的未来 UX 事项，不属于本修正验收。

## v0.1.14 回顾 Frontend Integration / Pre-deploy Review — Local PASS

- 基线为 `main` HEAD `b1bb24741e19512720fc0efdc6acc6ec40fa5d0c`，相对 `origin/main` 领先三份 Slice 2–4 提交且检查前工作区干净。审查 Hub、独立 Space 选择、日期/编号游标历史、新建 canonical id、详情、上一轮计划、本人编辑/对方只读、日期更正、返回刷新、过期请求与失权路径。发现并修复底部导航绕过 dirty 确认；回归测试先红后绿。
- `node --experimental-strip-types --test tests/navigation.test.ts tests/review-detail.test.ts tests/review-detail-ui.test.ts`：**7/7 PASS**；全量 Node：**302/302 PASS**；`npm run build` 与 `git diff --check`：**PASS**。构建产物已核对仅指向关联的 Production Supabase 目标；生产依赖官方 npm 安全审计为 **0 漏洞**。Vite 的 >500 kB bundle 警告仍在，未阻断构建。
- Production 只读查询核对 `create_review_round`、`save_my_review_entry`、`mark_my_review_filled`、`correct_review_date` 及 `set_space_module_enabled` 的参数/返回类型/EXECUTE，回顾两表的列、RLS、SELECT 策略和直接写权限，以及授权函数体中的当前成员+当轮 participant 与模块条件；与本地前端所用契约一致。未查询用户回顾正文或执行任何写入。无 authenticated 浏览器/320px/桌面/设备手动验收结论；该部分由用户在本地 5175 前端执行。

## v0.1.14 回顾 Slice 4 — Responsive Detail Local PASS

- `node --test tests/review-detail.test.ts tests/review-detail-data.test.ts tests/review-detail-ui.test.ts tests/review-history-ui.test.ts tests/navigation.test.ts`: **12/12 PASS**。覆盖 participant snapshot 的本人/对方映射、Personal 单列、Shared 移动切换两 panel 持续挂载与桌面双列、只读四字段固定高度/框内滚动、历史打开与刚创建临时导航区别、同 Space 精确 `round_no - 1` 上一轮计划（无轮、无本人 entry、空白均无计划）、日期 RPC 精确参数/服务端结果/拒绝传播、返回 dirty 确认逻辑。
- `node --test tests/*.test.ts tests/*.test.js`: **301/301 PASS**；`npm run build`（TypeScript + Vite）、`git diff --check`: **PASS**。Vite 仍提示 bundle >500 kB，构建成功。仓库无 lint 或 React 交互测试脚本；SSR/静态检查不构成真实浏览器、320px、账号或设备验收。
- 详情重新聚焦刷新 RLS 可见轮次与对方内容，不重载已挂载的本人 editor；若 canonical 读取证明已失去访问条件，则移除正文。本人多端并发没有 backend expected-revision 参数，前端不声称冲突检测。日期更正返回历史后由历史组件重新挂载并读取 canonical 日期排序。上一轮计划只在刚创建的临时导航上下文中显示，失败不阻断当前轮编辑。
- Slice 4 不改 SQL/RLS/RPC/DB tests，Production backend 保持 Slice 1 PASS；Slice 2–4 本地前端未 push、未部署，Production 前端仍为 v0.1.13、没有回顾 UI。真实账号与设备 acceptance 未开始；下一步先做完整前端 integration / pre-deploy review 和 backend compatibility gate。

## v0.1.14 回顾 Slice 3 — History / Create Frontend Local PASS

- `node --test tests/review-history.test.ts tests/review-history-data.test.ts tests/review-history-ui.test.ts tests/navigation.test.ts tests/task-navigation-regression.test.ts`: **12/12 PASS**。覆盖 review module eligibility、缺行/关闭、Shared 单成员历史与双成员创建门槛、独立选择与失效纠偏、participant snapshot 状态、Slice 2 状态 helper、20 轮日期/编号游标分页、去重、精确创建 RPC 参数及服务端返回、错误传播、过期请求 guard、模块 owner/member 控件、Hub/历史初始静态结构和 Tasks 路径回归。
- `node --test tests/*.test.ts tests/*.test.js`: **293/293 PASS**；`npm run build`（TypeScript + Vite）和 `git diff --check`: **PASS**。Vite 报告既有 bundle >500 kB 警告，构建成功；仓库无 lint 或 React 交互测试脚本。
- 本地静态/SSR 验证没有真实登录、浏览器点击链或设备结论。History SELECT 依赖已部署的 participant RLS；列表读取四项正文列仅为复用 canonical「全空」状态判断，不展示正文。分页以 `(review_date DESC, round_no DESC)` 唯一游标加载（Space 内 `round_no` 唯一），并对跨页 ID 去重。后台日期更正等并发重排可通过页面刷新获取 canonical 顺序。
- Slice 3 未改 SQL、RLS、RPC 或 DB tests；Production backend 保持 Slice 1 PASS，Production frontend 仍是 v0.1.13，v0.1.14 用户真实账号/移动/PWA acceptance 未开始。完整详情、上一轮计划、日期更正 UI 属于 Slice 4；其后 authenticated acceptance 前必须执行 frontend/backend compatibility gate。

## v0.1.14 回顾 Slice 2 — Entry Frontend Local PASS

- `node --test tests/review-entry.test.ts tests/review-entry-data.test.ts`: **8/8 PASS**。覆盖 persisted 四状态、空白/常见空白字符、null 与空串的可见草稿比较、编辑后还原的 dirty 清除、已知 backend 拒绝文案、本人 participant 读取、精确 save/mark RPC 参数、服务端 canonical revision/时间返回、backend error、登录变化及异常响应 fail-closed。本机 Supabase 只读 SELECT 还核对了普通空格、制表符、不换行空格和全角空格的 PostgreSQL `[:space:]` 分类。
- `node --test tests/*.test.ts tests/*.test.js`: **284/284 PASS**；`npm run build`（TypeScript + Vite）及 `git diff --check`: **PASS**。仓库无 lint 脚本，也无 React 组件交互测试框架；因此本 Slice 没有组件自动交互或浏览器验收结论。
- 自审确认没有 Review 直接表写入、客户端 revision 推算、自动保存或新 backend primitive；组件未挂到导航。Production backend 仍为 Slice 1 PASS，用户可见 Production 前端仍为 v0.1.13，v0.1.14 真实账号/设备验收未开始。后续正式详情接入前仍须做目标 backend compatibility gate。

## v0.1.14 回顾 Slice 1 — Production Backend Rollout / Postflight PASS

- Exact forward patch: `supabase/patches/2026-09-26-v0.1.14-review-foundation.sql`（306 行，SHA-256 `41cb53b1e7c373e82dcf372261047fe066d5a395851d019456903b6d8d3abf34`）。Pre-apply read-only freshness confirmed absent Review objects, unchanged lifecycle/module definitions, and the previously recorded data baseline. `supabase db query --linked --file` executed the committed file once inside its own `BEGIN/COMMIT` transaction, exit 0 with no SQL error.
- Read-only structure postflight: `review_rounds` / `review_entries` have the canonical columns/defaults; 8 constraints include positive and unique Space round numbering, participant primary key, revision bounds and required cascade FKs. Four indexes, three enabled identity/updated-at triggers, two SELECT policies and RLS on both tables match the patch. `review_entries.user_id` has no FK to cascading membership rows.
- ACL/RPC postflight: both tables have only `authenticated=SELECT` among application roles; anon and service_role have no direct Review table grant, and authenticated has no direct business write or TRUNCATE. The read helper and four write RPCs are `SECURITY DEFINER`, hardened `search_path`, and authenticated-only EXECUTE. Their function-body MD5s, both identity guard bodies, and the owner-only Tasks/Review module toggle body match the committed patch; no role-inheritance bypass was found. Module toggle retains its existing Tasks behavior and authenticated EXECUTE.
- Data comparison (pre-apply → postflight): Spaces **4→4**, memberships **5→5**, module rows **4→4**, Events **4→4**, Tasks **5→5**, reminder ledger rows **12→12**. Full-row MD5s were identical for Spaces `aed85fac9990b7bd21a1e8a7ac9a7083`, members `1ee9d2977ed5b63dddfc0a0431c1f9a5`, modules `3c7ac0cb0158f36f7e29388841f041f5`, Events `0d70932bf90dbf8607cbd9e0fef3be2d`, Tasks `ae266f6c38e6e20578b702adcaf2e7dc`, and reminder ledger `9285103ed2b4f055cc7f1dc03c667317`. Space invite fingerprint also matched. Review rounds, entries and `review` module rows remain **0**; no Production test data was created.
- Four existing lifecycle function fingerprints remained unchanged. Deployed create/read/write definitions retain Space advisory + row lock ordering, `max(round_no)+1` with unique fallback, current membership plus historical participant checks, own-entry mutation, module enablement, same-content revision stability and blank-entry mark rejection. Production mutation RPCs and lifecycle actions were not invoked for testing. The pre-existing `touch_updated_at()` `:=` syntax variant remains unchanged.
- Slice 1 Production backend: **PASS**. v0.1.14 frontend and authenticated/device acceptance: **NOT STARTED**; version overall remains in development. Slice 2 will reuse deployed `save_my_review_entry` and `mark_my_review_filled` rather than recreate backend primitives.

## v0.1.14 回顾 Slice 1 — Backend LOCAL PASS / Production Preflight PASS (pre-rollout checkpoint)

At this pre-rollout checkpoint, the canonical contract was [v0.1.14 回顾规格](./v0.1.14_STRUCTURED_CHECKIN_SPEC.md). The one-time forward patch had been applied only to the local Supabase test database; Production was still at the v0.1.13 backend baseline.

- `supabase test db --local`: **11 files / 505 pgTAP assertions PASS**. The new review file contributes **117 PASS** across schema/FKs/constraints, Personal and Shared eligibility, direct API ACL, RLS isolation, revisions/blank marking, date correction, module disable/re-enable, leave/remove/rejoin, transfer and Space deletion. Existing module and lifecycle regression files also pass.
- `python3 supabase/tests/review-foundation-concurrency.py`: **3/3 PASS** for concurrent create assigning rounds 1/2, disable-first rejecting create, and create-first retaining history before disable. `python3 supabase/tests/space-lifecycle-concurrency.py`: **9/9 PASS**.
- SQL review: the review foundation, module toggle and RPC ACL blocks in `schema.sql` and the forward patch match. The patch creates new objects and narrowly replaces `set_space_module_enabled`; it does not reset, truncate, backfill or delete existing business data. No frontend/build, Production write, or authenticated browser/device test was run for this backend-only slice; the Production read-only preflight is recorded below.

- Production READ-ONLY preflight: **PASS**. Production 的 v0.1.13 schema 与 patch assumptions 兼容；review tables/functions/policies/triggers/index 不存在，`space_modules` 已允许 `review` 且当前 review rows 为 0。4 个 Space、5 条成员关系无 owner/capacity/member anomaly；lifecycle definitions 与 repo canonical 一致。RLS/ACL/RPC boundaries、并发锁前置条件、existing-data safety、schema/patch parity 均通过，blockers 为 `None`。
- Preflight 只读记录：4 Spaces、5 memberships、4 Tasks-module rows、4 Events、5 Tasks、12 reminder ledger rows；Production 未发生写入，数据检查未发现 blocker。回顾 patch 尚未应用，Production backend 仍为 v0.1.13。
- Next checkpoint: 在 Slice 1 implementation 与 preflight 记录推送后，按独立授权应用唯一 forward patch 并执行 read-only Production postflight。前端和 authenticated/device acceptance 尚未开始。

Before any later real-login/two-account/mobile/PWA acceptance, run the frontend-target/backend-capability compatibility gate. The user performs authenticated/device acceptance.

## v0.1.13 Final Regression + Closeout — CLOSED / PASS

- Focused lifecycle/Space Management regressions: **46/46 PASS**. Full Node suite: **276/276 PASS**. `npm run build` and `git diff --check`: **PASS**.
- Read-only Production checks: Vercel deployment `6662531970` for source `c08e9f1bd2d583a65fb42d68588b531ca6e0216c` is `success`; the public entry and current JavaScript/CSS assets returned HTTP 200. Supabase catalog confirmed all four lifecycle RPC signatures and authenticated-only EXECUTE grants with hardened function configuration. No Production mutation occurred.
- **User-reported authenticated real-account, mobile and installed-PWA acceptance: PASS.** Codex did not operate login, OTP/Magic Link, authenticated sessions or PWA and did not repeat the user's acceptance.
- v0.1.13, Slice 1 and Slice 2 are `CLOSED / PASS`. No further real-account acceptance is requested by this closeout.

## v0.1.13 Slice 2 — State review correction

- New automated cases cover leave/delete success clearing selection and detail before a delayed/failed list refresh, persistent selection removal scoped to the current user, remove/transfer retaining detail, RPC rejection retaining selection pending canonical refresh, and Calendar/Task eligibility fallback for an invalid filter target. Focused Node: 46/46 PASS; full Node: 276/276 PASS; `npm run build` (TypeScript + Vite) and `git diff --check`: PASS.
- The lifecycle result path does not write Calendar or Task filters. Existing filter normalization may choose `all` when its target becomes ineligible. Real-account/device acceptance remains user-owned and pending.

## v0.1.13 Slice 2 — Local UI review checkpoint

- Focused Node 8/8 and full Node 271/271 pass. Tests cover Personal/Shared role controls, other-member target validation, four exact RPC names/arguments, canonical pre-submit recheck, stale/error rejection, confirmation and duplicate-submit guards, list/detail refresh, and absence of lifecycle filter mutation. Existing Space Management regression remains in the focused run. `npm run build` (TypeScript + Vite) and `git diff --check` pass.
- At this local review checkpoint, real-account acceptance was pending. Before that later acceptance, the four deployed RPC signatures/grants and backend alignment were checked read-only. The user subsequently reported all real-account, mobile and PWA acceptance passed; see the final closeout above. Codex did not operate any real-account session or PWA.

## v0.1.13 Slice 1 — CLOSED / PASS

- Local database: `supabase test db --local` passed all 10 files / 388 pgTAP tests, including lifecycle, existing Event/Task/recurrence/reminder/RLS regressions. `python3 supabase/tests/space-lifecycle-concurrency.py` passed 9/9 two-session orderings. `node --test tests/*.test.ts tests/*.test.js` passed 266/266; `npm run build` and `git diff --check` passed.
- ACL gate: `has_table_privilege` is false for `TRUNCATE` on `profiles`, `spaces`, `space_members`, `events`, `event_occurrence_exceptions`, and `tasks` for each of `anon`, `authenticated`, `service_role` (18 checks). Actual `TRUNCATE ... CASCADE` attempts as application roles fail with `42501`. Other privileges and unrelated table ACLs are unchanged.
- Slice 1B Production preflight passed: 4 Spaces, 5 members, zero owner/capacity/Event reference anomalies, expected dual membership FKs, four lifecycle RPCs absent, 5 sent historical orphan reminder rows, and aligned trigger/function/RLS/ACL state. Only the reviewed Slice 1A forward patch was applied.
- Production postflight passed: four authenticated-only lifecycle RPCs, restricted deletion helper, valid owner index, five enabled new triggers, 18 denied app-role TRUNCATE privileges, unchanged FK/RLS/policy state, and exact preflight/postflight counts and fingerprints for Space/member/Event/exception/Task/module/subscription/reminder data. All 12 reminder ledger rows, including 5 sent historical orphans, remain unchanged. Reminder scheduler has one active job, with 60 successful and zero failed runs in the previous 60 minutes. No Production test fixtures were created; Slice 2 UI and authenticated browser acceptance remain outside this rollout.
- Acceptance: `v0.1.13 Slice 1 — CLOSED / PASS`. Next Action: Slice 2 Space Detail lifecycle controls, beginning with the frontend/backend compatibility gate.

## v0.1.12 Slice 4 — Final Regression + Production/PWA Acceptance (CLOSED / PASS)

- Final release gate on accepted commit `9847a0761e117234e10e219ec9c8d4bae25a850e`: full applicable Node suite **266/266 PASS**, `npm run build` **PASS**, and `git diff --check` **PASS** with a clean tree. GitHub recorded the commit as the latest successful Vercel Production deployment. The public app shell, JavaScript, CSS, manifest, and service worker returned HTTP 200; the public bundle contained the new navigation and Tasks markers. The frontend target matched the previously verified Supabase host; no backend change or migration was required.
- **Final authenticated Production and installed-PWA acceptance: PASS (user-reported).** This closes Slice 4 and v0.1.12. Codex did not operate a real-login session or the installed PWA. Dedicated iPhone Safari acceptance is not separately claimed. The accepted structure is 首页 / 日历 / 功能中心 / 我的; 功能中心 contains only 任务; Tasks aggregate eligible Spaces with all/single filter, canonical actions and scoped Realtime; 我的 → 空间管理 provides Personal/Shared details. Space remains the canonical ownership boundary.
- Accepted deferred items: unified UI visual refinement, unused `MemberSheet.tsx` cleanup, `space_modules` Realtime, and Calendar all-Space create. They are not v0.1.12 blockers.

## v0.1.12 Slice 3 — One-time Navigation Switch + Aggregate Tasks UI (CLOSED / PASS)

- Automated scope: exactly four primary tabs with 功能中心 replacing 空间; Tasks-only Module Hub; independent eligible-Space taskFilter, invalid-filter normalization, complete all/single-Space Task reads, source `space_id` identity even for duplicate names, Open/Completed filter retention, Personal/single-Space create defaults and disabled-Personal safety, canonical Task actions, per-Space Realtime scope/cleanup, stale-response guard, old Hub retirement, and Home/Calendar/My regressions. Pre-closeout Slice 3 focused Node tests `24/24`, full Node suite `266/266`, form/UI retest `7/7`, post-review create tests `5/5`, `npm run build`, `git diff --check`, and unauthenticated local `5175` HTTP `200` passed. Final closeout rerun: focused tests `19/19`, full Node suite `266/266`, `npm run build`, and `git diff --check` all PASS. Static 320px/390px previews covered the four tabs, Hub, Task rows/filter, and Sheet; Production device behavior remains for Slice 4 acceptance.
- Read-only readiness gate: the local frontend target matches the linked Supabase project. The linked backend has Task and module tables, member SELECT, Task member CRUD guarded by Tasks enablement, the status-owner trigger, and Task Realtime publication with replica identity FULL. No schema, RPC, Edge Function, or backend deployment change is required. Codex did not operate a real-login session.
- **User-run local authenticated acceptance: PASS (user-reported).** The user verified the implemented Slice 3 functionality and reported it working. This closes Slice 3 functional acceptance; Codex did not operate the authenticated session. The accepted scope is 首页 / 日历 / 功能中心 / 我的; Tasks-only Hub; aggregate Personal/Shared Tasks, source labels, all/single eligible-Space filter shared by Open/Completed, safe create targets and canonical mutations, and preservation of Home, Calendar and My → Space Management.
- Slice 4 is `NEXT` for final regression, environment/deployment readiness, and Production/iPhone/PWA acceptance. No Slice 3 Production or device acceptance is claimed by the local PASS.

## v0.1.12 Slice 2 — My → Space Management → Space Detail (CLOSED / PASS)

- Automated scope: My entry and existing profile/notification/logout structure; Personal/Shared list and duplicate-name distinction; Personal/Shared detail boundaries, roles, invite controls and owner/member Tasks switch; management and legacy create/join reuse; selected Space separation from Calendar/Task filters; old four-tab and Hub regressions. Existing `space-selection`, `space-modules`, navigation, Task, Home and Calendar tests remain applicable. The v0.1.10 SQL test retains the disable → Task rows preserved → re-enable and owner/member authorization assertions.
- Local results: focused Node regressions **61/61 PASS**; full Node suite **261/261 PASS**; `npm run build` and `git diff --check` **PASS**. The existing Vite server serves this repository on fixed port `5175`; an unauthenticated `http://127.0.0.1:5175/` check returned **HTTP 200**. These are automated/static checks, not authenticated browser acceptance.
- Read-only backend gate: local frontend target matches linked Supabase. Linked catalog confirms `spaces`, `space_members`, `space_modules`, `tasks`, `ensure_personal_space()`, `create_space_with_invite(text)`, `join_space_by_invite_code(text)`, `rotate_invite_code(uuid)` and `set_space_module_enabled(uuid,text,boolean)` exist. Linked `space_members`/`space_modules` RLS, module SELECT and RPC EXECUTE grants, owner-only toggle guard, and Personal invite-code guard also passed. No backend change is required. No login, OTP, authenticated browser session or Production write was performed by Codex.
- **User-run authenticated acceptance: PASS (user-reported).** The accepted functional scope covers 我的 → 空间管理; Personal and Shared Space lists and details; member/role display; invitation-code behavior; Tasks module toggle; create/join reuse; `selectedSpaceId` limited to management/detail responsibility; and keeping the old Space Hub temporarily for the Slice 3 transition. No authenticated session was operated by Codex.
- UI visual refinement is intentionally deferred to a later unified UI/design pass and is not a Slice 2 blocker. Slice 2 is `CLOSED / PASS`; v0.1.12 remains `IN PROGRESS` with Slice 3 next.

## v0.1.11 Slice 4 — Home Quick Create / Global Create Safety (CLOSED / PASS)

- Automated verification: focused Slice 4 tests **10/10 PASS**; full applicable Node suite **246/246 PASS**; `npm run build` and `git diff --check` **PASS**. Previous unauthenticated local HTTP check on `http://127.0.0.1:5175/` returned **200**.
- 只读环境 gate：本地前端配置目标与 linked Supabase 项目一致；linked backend 中 `spaces`、`space_members`、`events`、`tasks`、`space_modules`、Personal 初始化及模块检查 RPC 存在。Event/Task/module RLS 开启，Event/Task insert policy、Event owner trigger、Task assignee 外键及模块 SELECT 权限已核实。现有 v0.1.10 后端能力与这次纯前端新增入口兼容；没有后端 rollout。检查只返回能力布尔值，没有输出环境变量、凭据或业务行。
- **用户报告真实账号 Desktop 本地验收 PASS：**首页标题无旧创建按钮；“近期日程 +”和“需要处理的任务 +”分别直达对应表单；日程与任务默认目标均为 Personal Space，并能主动切换 Space。日程、任务分别切换到 Shared Space 后，二次确认的目标、首页即时摘要、目标 Space 内对象和实际归属均正确。关闭 Personal Tasks 后没有自动转存 Shared，须主动选已启用任务模块的 Space。取消二次确认后草稿保留且没有记录；确认阶段关闭后重开没有残留确认状态；快速连续确认只产生一条记录。日历单 Space 日程 `+` 仍按当前筛选 Space 直接保存；空间任务“新建任务”仍在当前 Space 直接保存。结果由用户执行并报告，Codex 未操作真实登录态。
- **Production installed PWA acceptance: user-reported PASS.** The Production URL served the Slice 4 frontend at commit `f916dc0f0a1962facca44f4174241031b4f44bf2`. User confirmed the final Home entries and direct forms, successful Event and Task creation, Personal default and Shared target selection, correct confirmation and saved ownership, immediate Home refresh, normal layout, no evident safe-area/keyboard/overflow/blocking issue, normal top-level navigation, the single-Space Calendar Event `+` regression, and no white screen, hang, or obvious interaction regression. Codex did not operate the authenticated session or the installed PWA.
- **Dedicated final iPhone Safari acceptance: `NOT RUN`.** Do not mark Safari `PASS` or infer it from the installed PWA result. This is not a Slice 4 blocker; the user's final Production mobile acceptance was completed in installed PWA. No local 5175/LAN phone acceptance was performed.
- Combined with the Desktop results above, the user-reported manual acceptance for Slice 4 is `PASS`. The additional Desktop checks include disabled Tasks with no Shared fallback, cancel without a write while retaining the draft, close/reopen clearing confirmation state, duplicate-submit protection, and direct local Calendar/Space create regressions.

## v0.1.11 Slice 3 — Home Aggregation (CLOSED / PASS)

- Focused Home tests cover the three local calendar days, same-day all-day ordering, old recurring sources, moved-in override, only-this deletion, this-and-future child identity, a later-Space read failure, Task overdue/today/seven-day/undated ordering and assignment exclusions, disabled/missing/error module handling, plus section loading/empty/error and five-row expand/collapse. The navigation regression covers the module re-read state/render sequence and Tasks/Completed fallback contract. Existing calendar-refresh tests cover reused dirty-read, burst, pause/stop and retry guards.
- Final applicable Node suite `node --test --test-reporter=tap tests/*.test.ts tests/*.test.js`: **236/236 PASS**. `npm run build` and `git diff --check`: **PASS**. Environment alignment passed earlier for this frontend-only Slice; no backend rollout is needed.
- User-reported authenticated manual acceptance: **PASS** on desktop, Vercel Production, iPhone Safari, and installed PWA. The four tabs, Home default, Home leave/return, narrow viewport, and Space → Tasks navigation fix passed.
- Event acceptance: **PASS** for Personal + Shared aggregation and source Space labels; three-day window; same-day all-day-before-timed ordering; five-item default with expand/collapse; Home Event opening the canonical Event Sheet; ordinary Event editing; and the existing recurrence flow.
- Task acceptance: **PASS** for eligible cross-Space aggregation and ordering (overdue → today → future within seven days → no due date); no-due inclusion; assigned-to-other and >7-day exclusion; five-item default with expand/collapse; Home Task opening the canonical Task Sheet; editing/completing; and Tasks module disable/re-enable. A/B Event and Task Realtime passed.
- Production deployment and device acceptance: **PASS** (user-reported); Production includes Slice 3. Codex did not operate authenticated sessions or perform the user-run browser/device acceptance.
- **NOT RUN / DIFFICULT TO SIMULATE SAFELY:** independent Event/Task section error/retry under real backend/network failures; no failure was deliberately induced. Second Shared Space is **N/A / NOT RUN**; no extra Space was created. These are unrun coverage, not PASS claims or blockers.

## v0.1.11 Slice 2 — Aggregate Calendar (CLOSED / PASS)

- Focused Node tests cover all/one filter and `selectedSpaceId` separation, Personal/Shared labels and member context, same-title/time Event identity, multi-page Event reads, bounded/multi-page exception batches, duplicate/count/Space checks, fail-closed aggregate reads, mixed-Space recurrence/only-this override/delete/this-and-future, projection error display, dirty/stale request invalidation, debounce, teardown, and refresh retry. Existing Space/Hub static regression remains green.
- Final focused Node tests 16/16 PASS; full applicable Node suite `node --test --test-reporter=dot tests/*.test.ts tests/*.test.js` 228/228 PASS. `npm run build` and `git diff --check` PASS. These are local automated/static results, separate from the user-run acceptance below.
- Read-only integration gate: the configured local frontend URL matches the linked Supabase project. Linked Production catalog confirms existing `spaces`, `space_members`, `profiles`, `events`, `event_occurrence_exceptions`, Event/exception RLS, four recurrence RPC names, Event Realtime publication and FULL replica identity. No backend rollout is needed for this frontend-only Slice. No authenticated browser, OTP, A/B, iPhone or PWA session was operated by Codex.
- User-run local authenticated functional checks 1–10: **PASS**. Coverage includes default all with Personal/Shared aggregation, source and owner labels, all/single create and explicit target, Hub → 查看日历, Shared-Space personal Events and permissions, recurrence with ONLY-THIS / THIS-AND-FUTURE, A/B Realtime, filter switching, stale-data behavior, refresh/re-entry and basic recovery. Today previous/next day, Week previous/next week, Month previous/next calendar month across year boundaries, and the corresponding current-period actions passed manual revalidation. Calendar Header UI is frozen.
- User-run bounded Production smoke: **PASS**. Production showed the Slice 2 frontend; default aggregate and source labels, all/single create behavior, Event open/edit Space context, Today/Week/Month navigation and current-period actions, Hub → Calendar single-Space filter, rapid filter switching without stale Space data, and A/B Realtime create/update/delete passed. This was user-performed acceptance; Codex did not operate authenticated sessions.
- Slice 2 is **CLOSED / PASS**. No backend rollout was required or made because this Slice is frontend-only. Dedicated Slice 2 check 11 iPhone Safari, 12 installed PWA and 13 final 320px device acceptance remain **DEFERRED / NOT RUN**; check 14 second Shared Space remains **N/A / NOT RUN**. These are coverage limits and are not PASS claims or blockers.

## v0.1.11 Slice 1 — Final Review, Production Rollout and Post-Deploy Acceptance (CLOSED / PASS)

- User-run local authenticated desktop checks: **PASS** for default Calendar; only `日历 / 空间 / 我的` and no Home; Personal and existing Shared Space list/current marker/create/join entries; Shared → Personal and Personal → Shared list→Hub→Calendar flows; members/invite/Tasks module; remembered selection after refresh without cross-Space pollution; Open/Completed Tasks; Tasks disable hiding the business entry and re-enable restoring the entry and original data; My display-name edit with refresh persistence and restored original name; this-device notification settings; logout to login, refresh staying logged out, and relogin without old navigation or Space state leakage. These are the user's results, not Codex-driven sessions.
- Full applicable automated suite: `node --test --test-reporter=dot tests/*.test.ts tests/*.test.js` — **213/213 PASS**. `npm run build`, implementation `git diff --check`, and final diff/code review — **PASS**. Review found no off-scope business query, Task architecture, backend, dependency or Home/aggregation/filter/global-create change. The Project State headings, exact no-blocker text and Version Index were checked.
- Production rollout: **PASS**. The user confirmed the official Production URL `https://cross-platform-shared-calendar.vercel.app/` displays the new Slice 1 three-item navigation after implementation commit `3bc8d89642c687998acef17b3f1ef064baea2358` and Project State freshness commit `885fe901a9304f1a36c290324e845aa1031612f9` were pushed. This rollout changed frontend navigation only; Slice 1 made no backend/schema/RPC or dependency changes.
- Desktop authenticated acceptance: **PASS**. Default Calendar; only `日历 / 空间 / 我的` and no Home; Personal/Shared list, selected Space marker, both switch directions, list→Hub→Calendar, remembered selection after refresh without cross-Space pollution; Open/Completed Tasks; disable/re-enable hiding/restoring the entry with data intact; My display-name edit and refresh persistence with original name restored; device notification settings; logout, refresh while logged out, and relogin without stale navigation/Space state. User performed the checks; Codex did not operate authenticated sessions.
- Post-deploy iPhone Safari acceptance: **PASS** for three-item navigation, Personal ↔ Shared, Event Sheet, Task Sheet, safe area and bottom-navigation clearance. Installed PWA acceptance: **PASS** for the same navigation and Space flows, safe area/bottom navigation, and Event/Task Sheets.
- At the Slice 1 closeout, overall v0.1.11 remained `IN PROGRESS` and Slices 2–4 had not started. No Slice 2 acceptance was included in this Slice 1 record.

## v0.1.11 Slice 1 — Navigation Foundation (LOCAL AUTOMATED PASS)

- Local implementation displays only `日历 / 空间 / 我的`. Calendar remains scoped to the validated concrete `selectedSpaceId`; Space list/create/join leads to the existing Hub; Tasks/Completed remain inside the Space domain; My contains display name, this-device notifications and logout. Home, aggregation, filter and global create are not implemented.
- `node --test --test-reporter=dot tests/*.test.ts tests/*.test.js`: 213/213 PASS. This includes navigation state, static Calendar/Hub/Space/My UI, existing invalid selected-Space fallback, ensure failure degradation, stale request guards, Personal/Shared Event identity, Tasks module/Realtime, recurrence, Reminder and Push regressions. `npm run build`: PASS. Static review confirms 320px minimum width, `viewport-fit=cover`, bottom safe-area spacing, 48px navigation controls, and Sheets above the bottom nav. The subsequent authenticated iPhone/PWA verification is recorded above.
- Environment readiness: the local frontend URL matched the linked Production Supabase project without printing credentials. Linked Production read-only catalog checks confirmed the required tables, all 11 frontend RPC names, RLS on required tables, and Event/Task Realtime publication. No new backend dependency or first-run write was introduced by Slice 1; the later Production frontend rollout is recorded above.
- At the initial `MANUAL_AUTH_ACCEPTANCE_CHECKPOINT`, desktop acceptance had not yet been performed; its subsequent PASS is recorded above. The later post-deploy iPhone Safari and installed PWA checks also passed as recorded above. Codex does not operate real OTP/Magic Link, A/B authenticated sessions or authenticated PWA. No Slice 2 aggregation acceptance is included.

## v0.1.11 Design Freeze — verification and future acceptance boundary

At the Design Freeze checkpoint, the [canonical specification](./v0.1.11_NAVIGATION_AGGREGATION_SPEC.md) was frozen before any v0.1.11 business code, authenticated acceptance or deployment. That docs-only update required `git diff --check` and governance/status review, not a frontend build. Each implementation slice requires focused tests and `npm run build` before its checkpoint.

Before any user-run authenticated test, Codex must verify the local frontend's actual backend target, required Production schema/RPC/Realtime capabilities and frontend/backend compatibility. The user, not Codex, performs OTP/Magic Link, A/B browser, iPhone/Android and PWA authenticated acceptance. Slice 2 can use Personal plus the existing Shared Space to test aggregate/all/one/isolation; record Shared ↔ Shared as `N/A` if no second Shared Space already exists. Do not create one in Production merely for acceptance. Slice 1 Home remains invisible until Slice 3 gives it all-Space semantics; Slice 4 must verify zero enabled Task targets before opening a Sheet.

## v0.1.10 Slice 3 — Tasks Module Enablement + UI Text Closeout (CLOSED / PASS)

- Focused frontend tests: `node --test tests/task.test.ts tests/space-request-guard.test.ts tests/space-ui.test.ts tests/space-modules.test.ts` — 20/20 PASS. Coverage includes true/false/absent/error module reads, ordered RPC-then-authoritative-refresh, RPC versus refresh failure, duplicate toggle blocking, stale cross-Space module response, Personal/Shared owner controls, Shared member read-only display, enabled/disabled/error Hub entry visibility, safe Hub rendering for blocked Tasks/Completed screens, delayed mutation completion after Task read-gate deactivation, and Chinese user-facing Task-domain errors across uppercase/lowercase variants.
- Full Node suite: `node --test tests/*.test.ts tests/*.test.js` — 212/212 PASS. `npm run build` and `git diff --check` PASS. Final read-only review passed. Source review confirms Tasks list/Realtime setup occurs only when enabled, toggle-in-progress hides the business entry, blocked state remounts the Tasks area to close sheets and discard local cache, and inactive `TasksArea` cannot start a new old-Space Task read or continue pagination. The existing database remains the mutation authority. Static/pure tests cannot establish real browser layout, authenticated state transitions, or Production data retention.
- Implementation commit `d14b73f898b3015564960a91c4e17035ee0f8272` reached Vercel Production deployment `6630561119` with `success` status and matching source SHA. The public URL and active JS/CSS assets returned HTTP 200; the unauthenticated login entry rendered without an observed initialization failure. Active JS contained the Slice 3 module state/toggle, disabled-state, and Chinese Task markers. Linked read-only SQL returned 4 Spaces, 4 Tasks enabled, 0 disabled, and 0 missing module rows. At deployment verification time, no Production module toggle or authenticated session was used; the user's later authenticated acceptance is recorded below.
- This Slice adds no `space_modules` Realtime publication. Another member's already-open page may temporarily display old state; refresh or re-entry reads the current row. Database RLS rejects Task mutations while disabled. Before the first real toggle, users must close/refresh old Production tabs and fully restart PWA runtimes; a still-running Slice 2 bundle continues showing the Tasks business entry even after the backend rejects disabled writes.

### User-run authenticated Production acceptance — PASS

- Personal Space owner disabled Tasks after preparing one Open and one Completed Task. The business entry and pending count disappeared while module management stayed visible; the owner re-enabled Tasks, both original rows and their contents/status returned, and edit / complete / reopen / delete worked.
- Shared Space owner disabled and re-enabled Tasks; the business entry disappeared and original Task data returned. Shared member had no toggle; refresh/re-entry showed the owner's current module state.
- Personal and Shared module states remained isolated during Space switching. iPhone/PWA module panel and basic disable/re-enable operation passed without an obvious layout or interaction issue.
- Known characteristic / future consideration: a Shared member who already has the Space open does not receive an immediate module-state update because `space_modules` is not published to Realtime. The old page may temporarily show the Tasks entry; refresh/re-entry updates it, while database policy immediately rejects disabled mutations. This is not a Slice 3 failure and does not reopen v0.1.10.
- The user performed the authenticated acceptance. Codex did not operate Magic Link / OTP or a user session. No module-state Realtime change is included.

### Acceptance coverage completed by the user

The acceptance above covered Personal and Shared owner disable/re-enable, Open/Completed history restoration and CRUD, Shared member read-only state and refresh, Personal/Shared module isolation, and iPhone/PWA behavior. The user completed these checks after closing or refreshing old Production tabs and restarting PWA runtimes.

## v0.1.10 — Personal Space + Multi-space + Module Enablement Foundation (CLOSED / PASS)

Slice 1: `PRODUCTION BACKEND ROLLOUT PASS`; Slice 2: `CLOSED / PASS`; Slice 3: `CLOSED / PASS`. This closes v0.1.10. Shared Spaces retain the two-member cap. Cross-Space aggregation, final four-destination navigation, global `+`, Lists / Important Dates / Review implementation, and module-state Realtime remain deferred. Next: v0.1.11 Navigation + Aggregation Experience — Scope / Architecture Audit (`NOT STARTED`).

## v0.1.10 Slice 2 — Selected / Current Space Vertical Flow (CLOSED / PASS)

Status at Slice 2 closeout: Slice 1 backend `PRODUCTION BACKEND ROLLOUT PASS`; Slice 2 `CLOSED / PASS`; its authenticated Production acceptance `PASS` and frontend rollout `PASS`. Slice 3's final review, Production rollout, and authenticated closeout are recorded above. This closes Slice 2 only, not the full v0.1.10 foundation.

### User-run authenticated Production acceptance — PASS

The user completed acceptance in real Production browsers and on iPhone/PWA after the compatible Slice 2 frontend was deployed. Codex did not open or operate Magic Link/OTP, enter credentials, or control any authenticated user session.

- Bootstrap and Space isolation: A's Personal Space was automatically created at login; A initially remained in the original Shared Space and could switch Shared ↔ Personal. Personal Calendar showed no Shared Calendar data. B's first-upgrade/default behavior and Personal Space behavior passed; A and B could not see each other's Personal Space. A/B remembered Space selections remained isolated, valid selection restored after refresh, and no random Space selection was observed.
- Personal Events: the audience selector (“我的 / 对方 / 共同”) was absent. Create, edit, and delete passed for A and B; Personal Events did not leak into Shared Space.
- Personal Tasks: assignment selector was absent. Create, edit, complete, Completed Tasks list, reopen, and delete passed for A and B; Personal Tasks did not leak into Shared Space.
- Shared behavior and live updates: Shared Event and Task regression passed; A/B Realtime passed. Rapid Shared ↔ Personal switching showed no cross-Space data in Calendar, Tasks, or members, no stale response repopulation, no Realtime leakage, and no white screen or endless loading. Shared create/join entry points and existing behavior had no observed issue.
- Devices and layout: 320px layout and iPhone/PWA smoke passed.

### Scenarios not run (N/A; not failures)

- Sheet-open Space switch: `N/A — current modal/sheet UI prevents Space switching while the sheet is open`. The user could not operate the Space selector with an Event or Task sheet open. This is not a Slice 2 blocker. The existing `selectedSpaceId` change → sheet reset/close behavior remains as defensive protection; no UI change was made for this scenario.
- Shared ↔ Shared switching: `N/A — no current acceptance account has two Shared Spaces`. The user did not create an extra real Shared Space for testing. Existing local automated logic and the `selectedSpaceId` contract remain the evidence for selecting between multiple Shared Spaces; this scenario is not reported as a real Production test.

No other failure was reported. The real-user acceptance above is distinct from local automated verification and the prior unauthenticated deployment checks.

### Automated and deployment verification

- Focused frontend Node tests: 19/19 PASS. Mocked bootstrap covers ensure-before-list order, Shared-first and Personal-only defaults, valid/stale remembered selection, user A/B storage isolation, ensure failure with readable Shared Space, list failure, no readable Space, explicit retry preserving current Shared selection even without device storage, ambiguous RPC response with a readable Personal Space, and Shared create/join result selection. Request-guard tests cover Shared A → Personal → Shared B with late Event/Task/member responses and newer same-Space refresh. Static rendering checks Personal/Shared form controls and selector entries.
- Full Node suite: 204/204 PASS. `npm run build`: PASS. `git diff --check`: PASS. Source review confirms the old one-Space `.limit(1).maybeSingle()` lookup is gone, current content follows membership-validated `selectedSpaceId`, both Event/Task Realtime channels are removed on unmount, and old requests are invalidated.
- Implementation commit `d7e13e1d81472bfee956920e232c443f15f042e5` reached Vercel Production successfully. The public alias and its Slice 2 JS/CSS assets returned HTTP 200; unauthenticated login entry loaded and the active JS contained the Space-switch and Personal bootstrap identifiers. Post-deployment read-only counts were 2 Spaces, 3 memberships, and 0 Personal Spaces before user acceptance. The docs-only redeployment also succeeded with the same frontend JS/CSS assets.

## v0.1.10 Slice 1 — Data / Permission Foundation (PRODUCTION BACKEND ROLLOUT PASS)

- The guarded forward patch was applied to the existing local Supabase test database and, exactly once without repair, to an isolated disposable replay database built from commit `08bec32f`'s v0.1.9 `schema.sql`. A second disposable database used the current fresh-install schema. Only the replay database received synthetic old data: one Shared Space with owner/member and invite, a shared Reminder Event, a Shared-Space personal Event, an open unassigned Task, and a completed assigned Task. Full-row snapshots of Space, membership, Event, and Task records matched after migration; the old Space became `shared`, gained `tasks=true`, kept its invite code, and no Personal row was created.
- Transactional post-patch checks in the replay database passed for multi-Space create/join, Shared two-member cap and duplicate rejection, idempotent Personal ensure and sole-owner guards, Personal invite/identity/Event restrictions, module owner/member privileges, cross-Space isolation, disabled Task SELECT and every mutation class, and re-enable restoration. Fresh-install versus migrated schema matched on 210 relevant catalog records covering columns, constraints, indexes, triggers, RPC definitions, RLS policies, effective table/function privileges, and Event/Task Realtime publication. These isolated databases used minimal local Supabase Auth prerequisites and synthetic users; they are not Production evidence.
- Focused pgTAP: 58/58 PASS. It covers legacy Shared defaults, multiple Shared memberships, Personal ensure idempotence and uniqueness, sole-owner membership guards, invite rejection and direct Personal invite-code update denial, Personal Event/Task rules, module owner/member privileges, absent/disabled module state, disabled Task create/edit/complete/reopen/reassign/delete, historical SELECT and re-enable, and cross-Space isolation. True concurrent `ensure_personal_space()` calls were not executed; the RPC uses a per-user transaction advisory lock plus the partial unique index.
- Full local database regression: 330/330 PASS across nine files. Full Node suite: 185/185 PASS. `npm run build` and `git diff --check`: PASS. The two task-created disposable databases were removed after verification; the existing local Supabase database and its volume were not reset or deleted.
- Production READ-ONLY preflight passed on PostgreSQL 17.6; just before rollout, the linked project and clean Git baseline were reconfirmed and v0.1.10 objects were still absent. The final `supabase/patches/2026-09-23-v0.1.10-multispace-foundation.sql` ran once in its own transaction on Production project `ximazjhxvmktpcdbypka` with no repair. Immediate postflight counts were unchanged: Spaces 2, memberships 3, Events 13, Tasks 0. Deterministic aggregate MD5 fingerprints were unchanged: Spaces `0d5796080933486b18088101f207b796`, memberships `6b540934b983d14453a6067fddb81a92`, Events `65ab2e25e6fdb04d7a79106fac9963e9`, Tasks `d41d8cd98f00b204e9800998ecf8427e`, invite data `ebffddcb4872beb5bf702b34caf85060`. No user content or invite code was printed.
- Postflight confirmed 2 old Shared Spaces with `tasks=true`, Personal Space count 0, absent one-user-one-Space index, valid partial Personal unique index, no `UNIQUE(kind, created_by)`, expected module PK/FK/check and RLS, member SELECT without direct anon/authenticated writes, authenticated owner-only toggle/ensure RPC grants, enabled Personal membership/Event triggers, Task SELECT preserved and all Task mutation policies gated by module state, unchanged Task identity/status-owner triggers, existing create/join/rotate signatures, and Event/Task Realtime publication with full replica identity. Anonymous PostgREST calls to the new RPCs returned `401 / 42501` rather than a missing-schema error; no business write was possible for that role. The existing Vercel frontend returned HTTP 200.
- Old frontend compatibility at the Slice 1 rollout checkpoint: no Personal Space had yet been created, old create/join RPC signatures and Event/Task calls remained compatible, and Tasks were enabled for all existing Spaces. Production Task count was 0 at backend rollout; later Slice 3 authenticated acceptance exercised disable/re-enable data retention. Next at that checkpoint: Slice 2 selected/current Space flow.

## v0.1.9 Shared Tasks MVP Acceptance and Verification

Status: `v0.1.9 CLOSED / PASS; SLICE 1/2/3 CLOSED / PASS`. The canonical behavior and boundaries are defined in [v0.1.9 Shared Tasks Spec](./v0.1.9_SHARED_TASKS_SPEC.md). The Production backend was applied/postflight verified, the Vercel frontend was deployed, and v0.1.9 was the latest accepted user-facing Production capability at that milestone.

### Slice 3 Production acceptance — PASS (user-reported, 2026-09-23)

- Production page loaded and existing Calendar behavior worked. `👥 共享空间 · {space.name} ›` opened Space Hub → Tasks.
- In Desktop A/B Production sessions, A created a Shared Task and B saw it without refresh. Title, assignment, and due-date changes synchronized in real time.
- Either current member could Complete/Reopen a Shared Task. Only the assignee could Complete/Reopen an Assigned Task; the other member could not accidentally activate those controls. A member could first reassign a Task to self, then complete it.
- Complete, Reopen, and Delete synchronized in real time. Delete required a second confirmation, and the Completed page worked.
- iPhone Production smoke passed for the Tasks page and Create/Edit Task Sheet. Assignment and due date were operable; no material horizontal overflow or obstructed controls were observed.
- This is user-run authenticated Production evidence. Codex did not drive logged-in sessions. No new full Reminder delivery acceptance or separate Production non-member isolation test is claimed here.

Slice 2 UI is implemented locally. The original all-member complete/reopen rule was corrected after real A/B acceptance found A could complete B's assigned Task. The user completed real A/B and 320px browser acceptance after the correction and Space-entry fix; Codex did not drive authenticated sessions. Final automated results are recorded below.

### Slice 2 real-browser manual acceptance — PASS (user-reported, 2026-09-23)

- Navigation: the Calendar header `👥 共享空间 · {space.name} ›` was recognizable as the current Space entry; Calendar → Space Hub → Tasks worked. Returning to Calendar preserved the selected date and Today/Week/Month view.
- CRUD/Realtime: A created a Shared Task and B saw it without refresh. A's title, assignee, and due-date edits synchronized to B without refresh. Complete, Reopen, and Delete synchronized in real time; Delete required a second confirmation. A current Space member other than the creator could edit and delete.
- Status ownership: either current member could Complete/Reopen Shared Tasks. For a Task assigned to B, A could neither Complete nor Reopen after completion, while B could do both. A could reassign the Task to A, then Complete in a separate action. The same-UPDATE reassignment-plus-status bypass is separately rejected by the focused database test; the UI follows the two-step flow.
- Mobile: the Space Hub and Tasks page worked at 320px; Create/Edit Task Sheets had no material horizontal overflow, blocked controls, or unreachable actions. Ellipsis on the dynamic Space name at extreme narrow width was accepted and is not a blocker.
- This acceptance covered the local new frontend against the aligned Production Task backend. It is Slice 2 acceptance, not Vercel/frontend Production deployment or Slice 3 acceptance.

### Slice 2 final automated verification — PASS

- Focused Task frontend/schema-contract Node tests: 16/16 PASS.
- Focused Task foundation pgTAP: 58/58 PASS; focused status-ownership pgTAP: 15/15 PASS.
- Existing Node regression suite: 185/185 PASS. All eight local database regression suites: 272/272 PASS.
- `npm run build`: PASS. `git diff --check`: PASS.
- No frontend Production deployment or Slice 3 acceptance was performed by these checks.

### Authenticated Integration Readiness Gate and backend-first sequence

- Before any real-login, A/B, Realtime, or authenticated mobile/PWA manual test, Codex verifies the frontend's actual backend target, the target's required schema/RPC/Edge Function capabilities, and frontend/backend feature-version compatibility. A mismatch blocks the request for browser acceptance.
- For a reviewed, tested, backward-compatible additive backend change: apply the backend first, complete backend postflight, then test the local new frontend against the Production backend with real accounts. After manual acceptance passes, request explicit authorization before committing/pushing the frontend for Vercel.
- Narrow compatibility exception: when the new authenticated frontend's first run changes persistent Production state so the currently served frontend becomes incompatible, do not use local/Preview plus real Production accounts for pre-deployment acceptance. After environment alignment, local automated/static checks and code review, obtain explicit Git/deployment authorization, commit/push/deploy the compatible frontend, verify its unauthenticated/static Production assets and that the old frontend is no longer the active entry point, and have users close/refresh old tabs and restart PWA runtimes. The user then performs authenticated acceptance. This is not a general deploy-before-test rule. For v0.1.10 Slice 2, `ensure_personal_space()` can create a second membership that v0.1.9 `.limit(1).maybeSingle()` cannot handle; once created, v0.1.9 is not a safe rollback target for that account.
- Frontend defects remain local until fixed and retested. Backend corrections use a new reviewed forward migration; do not edit the already-applied Production migration, casually rollback, or reset the database. Breaking/destructive changes need their own rollout, compatibility, and rollback plan.
- Codex runs automated checks and this environment gate. The user runs Magic Link/OTP, A/B real-account, logged-in browser-session, and iPhone/Android/PWA acceptance on real browsers/devices. No Auth bypass or Codex-controlled authenticated browser testing.

### Slice 1 Production backend alignment — 2026-09-23

- The reviewed Slice 1 patch was unchanged from HEAD. The local 5175 frontend's remote target matched the CLI-linked Production project. Preflight found PostgreSQL 17.6, required Space/member helpers and composite uniqueness, and no Task table/function/index/publication entry.
- Applied only `supabase/patches/2026-09-22-v0.1.9-shared-tasks-slice1.sql`. Postflight verified nine columns, six expected constraints, the column-specific same-Space assignment FK, four member RLS policies, immutable-identity and `updated_at` triggers, CRUD grant, list index, Realtime publication, `REPLICA IDENTITY FULL`, and exactly zero Task rows. The non-Task public schema fingerprint was unchanged; an unauthenticated, read-only zero-row PostgREST request returned HTTP 200.
- At this backend-alignment checkpoint, the Vercel frontend was not deployed and manual acceptance was still pending; the later Slice 2 and Slice 3 acceptance results are recorded above.

### Slice 2 Task status-ownership correction — 2026-09-23

- TDD reproduction: before the corrective trigger, A's status UPDATE and same-UPDATE B→A reassignment plus completion succeeded incorrectly; 3/14 focused pgTAP assertions failed. After applying the reviewed corrective patch locally, focused pgTAP passed 15/15 and all eight database suites passed 272/272. Existing non-member and collaborative CRUD regressions remained green.
- The database checks `OLD.assigned_to_user_id` only when `status` changes. Shared Tasks allow any current Space member to complete/reopen under existing RLS; assigned Tasks require the current assignee. Title, due date, and assignment edits remain collaborative. A takeover requires a separate reassignment UPDATE before the new assignee changes status.
- Applied only `supabase/patches/2026-09-23-v0.1.9-task-status-ownership.sql` to Production after a clean preflight: PostgreSQL 17.6, original nine columns/six constraints/four RLS policies/two triggers intact, correction absent, zero Task rows. Postflight confirmed the new BEFORE UPDATE trigger enabled and function bound to OLD assignment; prior schema fingerprint unchanged, existing Task data untouched, zero rows. The 5175 frontend still targets the linked Production backend; no frontend deploy or real-account Codex browser test occurred.

### Slice 1 — Task persistence and authorization — LOCAL PASS

- Focused Task pgTAP: 58/58 PASS.
- Full database regression: 257/257 PASS across seven pgTAP files.
- Relevant schema-contract tests: 14/14 PASS.
- `git diff --check`: PASS.
- Verified local target: PostgreSQL 17.6. The composite assignee FK with column-specific `ON DELETE SET NULL (assigned_to_user_id)` preserved the Task and `space_id` while clearing assignment.
- Scope audit: no frontend, Event, Reminder, recurrence, Multi-space, dependency, Production, or deployment change.

- Verify the exact `tasks` fields and one-table complexity budget, required/default/nullability rules, title canonical-value constraint, `open` / `completed` status check, date-only `due_on`, timestamps, and one reasonable list-oriented index.
- Verify `space_id` and `created_by` are immutable; authenticated creation cannot forge another creator.
- Verify a non-null assignee is a current member of the same Space and cross-Space/former-member assignment is rejected.
- Verify removing an assigned membership clears the assignment to shared without deleting the Task. Test the selected minimal target-compatible mechanism directly.
- Verify current members can select/insert/update/delete under the frozen collaborative policy while former/non-members cannot read or mutate rows.
- Verify RLS remains the final row-level boundary and authenticated table grants do not broaden it.
- Verify `tasks` is present in `supabase_realtime` and uses the compatible replica-identity behavior required for Space-filtered DELETE delivery.
- Verify the incremental patch and fresh-install `schema.sql` converge on the same Task contract and do not modify Event/Reminder objects.
- Run the focused v0.1.9 pgTAP suite, all existing database regressions, relevant schema source-contract tests, and `git diff --check`.

### Slice 2 — Minimal CRUD, UI, and Realtime

- **Space-entry discoverability defect resolved and manually accepted:** Calendar header presents an icon-labeled `共享空间 · {space.name}` control with a chevron. User-run acceptance confirmed the entire pill opens the Hub, returning keeps the selected date and Today/Week/Month view, and extreme-width ellipsis does not block 320px use.
- At `http://127.0.0.1:5175`, start in Calendar. Tap its header Space name, confirm the Hub shows the actual Space name, member count/action, existing invite copy/rotate controls, and only one `Tasks / N 项待完成` module row. Go Hub → Tasks → Completed Tasks and back through each header. Confirm Calendar returns to its former date/view and existing Calendar controls/InvitePanel still work. No old top-level `Calendar / Tasks` switch, full navigation, or future-module placeholders appear.
- Confirm Tasks shows only Open rows, live `待完成 · N`, page-local `+`, assignment/date secondary labels, and one `已完成 · N >` entry. Completed page shows every completed row with view/edit and delete through its edit Sheet; `重新打开` appears only for Shared or self-assigned Tasks. The main page does not expand completed rows. Check that a list exceeding a server row limit is not silently truncated, without adding pagination UI. Test both empty lists and zero counts.
- Confirm Open ordering by `due_on` ascending, nulls last, then `created_at` and `id` ascending; equal-date and no-date fixtures should be deterministic. Completed uses the same stable ordering and makes no completion-recency claim.
- Confirm `+` opens the existing-style bottom Sheet with exactly title, assignment, and optional date; create defaults to Shared and no date. Edit preserves status while changing those fields. Title is trimmed and constrained to 1–200 characters; failures stay visible with input intact. Date can be set and cleared. Close/cancel discards unsaved changes.
- Confirm an eligible left Open circle completes without opening edit and moves the row to Completed; tapping any Task title opens edit without completing. `重新打开` returns an eligible Task to the sorted Open list. For a Task assigned to the other member, neither status control is clickable, but title/due date/assignment editing remains available. Delete exists only inside edit, requires a named second confirmation, and cancel leaves the Task intact. A failed write does not leave a false completed/deleted state.
- Confirm assignment shows `共同` plus only real current Space members. Prefer `profiles.display_name`; in the current two-member v0.1.9 UI, when it is empty use contextual `我` / `对方` labels relative to each signed-in account. Verify those labels are presentation only and writes use member IDs. One-member Space shows no invented partner; no email/Auth metadata label is displayed. Future Multi-space / multi-member display must use generic member logic, not a persisted `partner` identity.
- At 320px narrow mobile width and a typical mobile viewport, verify one column, wrapped titles, distinct circle/title/reopen targets, readable count/chevrons, no horizontal scrolling, Sheet keyboard/safe-area behavior, and keyboard/accessibility labels for icon controls.
- With A and B independently authenticated in the same Space, open Hub/Tasks in both and do not refresh either session: (1) A creates an open Task and B sees the row plus Open/Hub counts; (2) B edits title and A sees it; (3) A assigns to B, then Shared, and B sees each change; (4) B sets then clears a due date and A sees both values and resulting order; (5) A completes via circle and B sees the row leave Open and appear in Completed with both counts updated; (6) B reopens and A sees it return to Open; (7) A deletes through edit and confirmation and B sees it disappear from both lists/counts. Reverse A/B writer roles on a second Task. Verify no manual reload, including when the observer is on Hub or Completed.
- Corrective re-acceptance with A/B real sessions: create a Task assigned to B. A sees no clickable Complete/Reopen control but can edit title/due date and reassign. B can Complete and Reopen. A may reassign B→A and then Complete in a separate action; one UPDATE combining reassignment and completion must be rejected by the database. Repeat Shared Task Complete/Reopen from both accounts. Verify all results synchronize without refresh.
- Verify a non-member cannot receive or query another Space's Tasks and Realtime does not bypass RLS.
- Run focused Task Node tests, the full relevant frontend regression suite, `npm run build`, and authenticated desktop/narrow-mobile smoke at `http://127.0.0.1:5175`.

### Slice 3 — Production acceptance and closeout

- Requires separate Production/deployment approval after Slice 1 and Slice 2 acceptance.
- The authorized backend-first Slice 1 Production patch and structural postflight are recorded above; do not reapply it.
- Before any frontend deployment, review the user-run Slice 2 authenticated acceptance evidence and obtain separate approval for Slice 3.
- Deploy only the compatible reviewed frontend.
- In two authenticated Production sessions, verify Task create/edit/assign/complete/reopen/delete persistence and Realtime, plus non-member/RLS isolation and supported mobile layout.
- Confirm Task due dates do not create Events and no Task enters Reminder persistence, sender, ledger, Cron, or Web Push paths.
- Update canonical docs only after observed Production results; correct only concrete acceptance defects rather than adding polish.

### v0.1.9 Explicit Regression Boundaries

- Existing Event CRUD, recurrence, Calendar Today/Week/Month views, member identity, Email OTP, Push subscription lifecycle, ordinary/recurring Reminder delivery, scheduler, and keep-alive behavior remain unchanged.
- No new dependency, Edge Function, Cron job, queue, local persistence, external storage, Task Reminder, Multi-space implementation, or UI overhaul is part of v0.1.9 acceptance.

## Filesystem Persistence Boundary

- Tests that exercise filesystem persistence must use temporary directories or injected paths.
- Ordinary tests must not write the real `/Users/wp/Projects/_project-data/cross-system-shared-calendar/` root.
- This project currently has no filesystem-level persistent business data; Supabase remains the canonical cloud persistence and is not mirrored locally for filesystem governance.

## Project State Push Gate

运行独立 gate 集成测试：

```bash
node --test tests/project-state-push-gate.test.js
```

测试使用临时 Git repository、bare remote、临时 Git identity 与临时
`GIT_CONFIG_GLOBAL`（并设置 `GIT_CONFIG_NOSYSTEM=1`），只用本地路径且不访问网络。
覆盖 branch 的 `updated` / `verified-current` 分类、PROJECT_STATE 增改删、trailer
边界、首次与 force push、branch/tag 删除、lightweight / annotated / non-commit tag、
多 ref、tip 冲突、remote OID 缺失、真实 bare remote pre-push 接线、安装脚本首次安装/
幂等/冲突拒绝，以及含空格或非 ASCII 的路径。

Gate 实现还包含 forward-only version governance：对 branch push，只检查相对远端新增到
`Current version` 或 `Version Index` 的正式版本 token，并要求其为纯数字 canonical
version（例如 `v0.8`、`v0.8.2`、`v0.6.6.1`）。既有 legacy token 不做回溯验证；tag
不做 PROJECT_STATE tree 或 version-diff 分类。

Gate 语法检查：

```bash
sh -n .githooks/pre-push
sh -n scripts/check-project-state-push.sh
sh -n scripts/install-git-hooks.sh
```

Gate 检查新正式版本 token 的 forward-only canonical 格式，并检查最终 branch tip 的
trailer 是否与 PROJECT_STATE tree diff 一致；tag 只验证目标 commit 的合法 trailer。
`git push --no-verify` 可以绕过本地 hook；gate 不判断状态内容真实性，不会自动 commit
或 push，也不替代用户明确授权。

## v0.1.8 Mobile Push Reminder Acceptance Plan

Status: `v0.1.8 — Mobile Push Reminder` is `CLOSED / PASS`. Push Infrastructure, ordinary Reminder Slice A/B/C, Slice 3 Recurrence Reminder Integration, and final cross-platform acceptance are complete.

### Final Cross-Platform / Android Acceptance — CLOSED / PASS

- Mac Production Push and automatic Reminder: PASS.
- iPhone Production Push and automatic Reminder: PASS.
- Android acceptance was performed on Android Studio Emulator, not physical Android hardware.
- Android notification permission/subscription: PASS.
- Android `send-test-push` delivery: PASS.
- Android ordinary automatic Event Reminder delivery: PASS.
- Android audible notification: PASS.
- Android notification-shade delivery: PASS; pulling down the shade showed the delivered notifications, so no missing delivery was found.
- Android heads-up/top-screen banner: not observed. This is classified as emulator/Chrome notification presentation behavior, not a Push or Reminder delivery failure. Physical Android hardware heads-up presentation was not validated and is non-blocking.
- Notification-click/open PASS is not recorded because the supplied final evidence did not independently confirm it.
- Final read-only Production health review: project Healthy; displayed recent request success 100%; zero displayed Postgres/Edge Function warnings or errors. The accepted `send-reminders` v2, `send-test-push` v4, exactly one active scheduler, healthy recent Cron/pg_net HTTP results, no stuck claims, no unexpected subscription disablement, and no duplicate delivery identities remain the canonical state. No Production mutation was required.
- Existing Future Consideration remains unchanged: semantic due is exact; once-per-minute `pg_cron` + async `pg_net` + Web Push may add sub-minute to approximately one-minute visible latency; v0.1.8 adds no `-60s` early-dispatch allowance. Revisit only for material real-use feedback or future native OS-level local scheduling.
- Optional future consideration: casually revalidate heads-up presentation on physical Android hardware if convenient. This does not reopen v0.1.8.

### Slice 3 Recurring Reminder Production Acceptance — CLOSED / PASS

Production rollout and acceptance on 2026-09-22:

- Applied only the reviewed Slice 3 forward DB patch once. Postflight passed for nullable `reminder_deliveries.occurrence_date`, recurrence-aware `UNIQUE NULLS NOT DISTINCT` identity, preserved ordinary ledger rows, RLS/no-policy/no-Realtime state, service-role SELECT/UPDATE-only table access, and the exact service-role-only hardened recurring claim with no SQL recurrence expansion. Historical recurring Events were not auto-enabled.
- Deployed only `send-reminders` v2 with source-controlled `verify_jwt=false`; `send-test-push` remained v4. The deployed frontend contains recurring source Reminder controls. The unique once-per-minute scheduler stayed active and healthy without Vault/secret/Cron changes.
- Normal recurring automatic E2E passed: semantic start 11:55 and due 11:45 were exact; iPhone and Mac received the automatic Push; two subscription-specific rows finalized as `sent`; repeated work did not duplicate. The approximately one-minute visible delay was traced to asynchronous scheduler/pg_net/Web Push processing, not due calculation.
- ONLY-THIS override acceptance passed with inherited/read-only 10-minute Reminder, effective moved start/title, automatic Push, original scheduled occurrence identity, and no duplicate delivery. ONLY-THIS delete acceptance passed immediately without waiting: one unambiguous delete exception, zero canonical occurrence, zero Reminder candidate/effective due/ledger/claim/send, preserved neighboring occurrences, and structural stale-snapshot claim rejection.
- THIS-AND-FUTURE split acceptance passed: exactly one child source inherited Reminder/timezone/rule and logical identity, received a fresh marker, and projected the split boundary/future while the parent cutoff excluded them. There were no duplicate logical dates, no catch-up ledger, no per-occurrence Reminder field, and the prior override/delete semantics remained intact.
- Final health: `send-reminders` ACTIVE v2; one active scheduler; 10/10 recent Cron runs and pg_net HTTP 200 responses healthy; zero stuck claims, duplicate delivery identities, split-created ledger rows, or unexpected subscription disables. The prior ordinary Reminder regression remains PASS.
- `ALLDAY_PRODUCTION_REALTIME_WAIT_NOT_REQUIRED`: the deployed contracts and focused 26/26 automated verification remain authoritative for recurring all-day same-day 08:00, previous-day 20:00, canonical timezone, DST gap/overlap, a non-1-hour transition, and a full date-line/day transition. No next-day real Push wait was required.
- Future consideration — Web/PWA Push delivery precision: semantic due remains exact; once-per-minute `pg_cron` + async `pg_net` + Web Push may occasionally add sub-minute to approximately one-minute visible latency. v0.1.8 adds no `-60s` early-dispatch allowance and keeps ordinary/recurring timing under the same semantic rule. Revisit only for material real-use UX impact or future native OS-level local notification scheduling.

### P3C Automatic Scheduler E2E — CLOSED / PASS

Production acceptance on 2026-09-22:

- Confirmed exactly one Vault `REMINDER_CRON_SECRET` by name without retrieving its value. Enabled only `pg_cron` in `pg_catalog` and `pg_net` in `extensions`; `cron.schedule`, `cron.unschedule`, and `net.http_post` are available.
- Created exactly one active `send-reminders-every-minute` job on `* * * * *`. The exact stored command targets Production `send-reminders`, performs the Vault lookup at execution time, uses a 120000 ms request timeout, and contains neither plaintext secret nor service-role bearer. Unschedule-first is the canonical failure containment.
- Automatic no-due verification passed with zero enabled ordinary Reminder candidates and zero selected/claimed/sent/failed work. The ledger and subscription state remained unchanged.
- The scheduler discovered one disposable personal timed `Automatic Reminder E2E Test` without any manual curl or Function invocation. Both iPhone and Mac automatically received the real Reminder.
- Ledger postflight confirmed two rows for one due across two distinct active subscriptions: `sent = 2`, `claimed = 0`, `failed = 0`, duplicate identities `= 0`, and unexpected subscription disables `= 0`.
- Four repeated due-window scheduled responses produced eight aggregate claim rejections with no extra claim, row, send, or notification. A bounded 120-minute postflight recorded 120/120 successful Cron runs and HTTP 200 responses, at most one run in any minute, zero timeouts/errors, zero stuck claims, and zero sensitive diagnostic markers.
- C1 remains PASS; `send-reminders` remains ACTIVE v1 / `verify_jwt=false`; `send-test-push` remains ACTIVE v4 reviewed-equivalent. Slice C is `CLOSED / PASS`; Slice 3 recurrence Reminder integration and final Android/cross-platform acceptance remain separate.

### P3B send-reminders Production Manual E2E — CLOSED / PASS

Production acceptance on 2026-09-22:

- `send-reminders` is ACTIVE with `verify_jwt=false`; `send-test-push` remains ACTIVE v4 / `verify_jwt=true`. The Edge `REMINDER_CRON_SECRET` is confirmed by name only; its value was never exposed.
- Missing and invalid Authorization returned HTTP 401 before database work. The authorized no-due invocation returned HTTP 200 with `due_eligible = 0`, `claimed = 0`, `sent = 0`, and `failed = 0`.
- The disposable personal timed Event used `timed_10m_before`; one recipient had two active subscriptions. The first due-window invocation returned HTTP 200 with `due_eligible = 1`, `recipients = 1`, `active_subscriptions = 2`, `delivery_tasks = 2`, `claimed = 2`, `sent = 2`, `failed = 0`, and `finalize_failures = 0`.
- iPhone received the real Reminder; title/body and click behavior passed. Mac backend delivery succeeded, while visible presentation was initially suppressed by Sleep/Focus. After disabling that state, the existing Mac `send-test-push` regression passed.
- The repeat invocation returned `claim_rejected = 2`, `claimed = 0`, `sent = 0`, `failed = 0`, and no duplicate notification.
- Ledger postflight confirmed two finalized `sent` rows, zero remaining `claimed`, zero `failed`, zero duplicate `(event_id, subscription_id, due_at)` identities, zero unexpected subscription disablement, and zero unexpected ledger rows. The disposable Event is not present in the current aggregate check; no ledger rows were deleted.
- Cron remains OFF; Vault Reminder secret, pg_cron, and pg_net remain absent. P3C scheduler activation requires separate authorization.

### P3A Production C1 Foundation Final Closeout — CLOSED / PASS

Production ACL correction and bounded postflight on 2026-09-21:

- Applied only `supabase/patches/2026-09-21-v0.1.8.2-reminder-delivery-acl-correction.sql` once to canonical Production. Final direct/effective ACL is `service_role` SELECT / UPDATE only; INSERT / DELETE / TRUNCATE / REFERENCES / TRIGGER / MAINTAIN are denied. All eight privileges remain denied for anon/authenticated.
- `reminder_deliveries` remains empty with 10 expected columns, five constraints, UUID primary key, unique `(event_id, subscription_id, due_at)`, zero foreign keys, enabled updated-at trigger, RLS enabled, zero policies, and no Realtime publication.
- `claim_reminder_delivery(...)` remains one UUID-returning SECURITY DEFINER function with hardened search path, unchanged definition hash and reviewed body contract, service-role-only execution among application roles, and no Production invocation.
- Events, Push subscriptions, and Space members structural fingerprints matched pre-correction exactly. Five Reminder persistence constraints and the schedule-marker trigger remain intact.
- `send-test-push` remained ACTIVE v3. `send-reminders`, Edge/Vault Reminder secrets, pg_cron, pg_net, and Reminder Cron remain absent or untouched; no Push, Event/test data, or subscription mutation occurred. `C1_PRODUCTION_FOUNDATION = PASS`; stop before P3B.

### P3A C1 ACL Corrective RCA — HUMAN REVIEW PASS / APPLIED

- Production read-only catalog evidence classified the source as `DIRECT_OR_DEFAULT_TABLE_GRANT`: owner `postgres` has a schema-`public` default table ACL granting all privileges to `service_role`, and those grants were materialized directly in `reminder_deliveries.relacl`. `service_role` is not owner/superuser, has no inherited roles, and has no PUBLIC or other-role privilege path.
- Catalog reasoning confirms a table-local `REVOKE ALL PRIVILEGES ... FROM service_role` followed by `GRANT SELECT, UPDATE ... TO service_role` is sufficient. Default privileges affect future object creation and do not reapply to the existing table after the revoke.
- Added the four missing negative assertions for TRUNCATE, REFERENCES, TRIGGER, and MAINTAIN to the existing C1 pgTAP suite. Before the local correction they failed exactly 4/67; after applying the new corrective patch to the local database only, the suite passed 67/67.
- Bounded human/code review found no issues in the corrective SQL, full privilege contract, or governance scope. Production was not modified during the RCA/review itself; the reviewed correction was later applied in the bounded final closeout above.

### P3A Initial Production C1 Foundation Attempt — ACL GATE FAILED (historical)

Production execution and structural verification on 2026-09-21:

- Repository baseline was clean at `7c5c08634e7d689f9df1ae02388a06d02d75f619`; the exact C1 patch SHA-256 matched `81c40c715d6cd52cecc5f4f19835b6612ddafc7daaecdd1aa82d85b6bb6de629`. Linked-project identity matched canonical Production project `ximazjhxvmktpcdbypka`.
- Read-only preflight confirmed both C1 objects absent, all 14 required columns present, all five Slice B constraints and the schedule trigger present, `touch_updated_at()` present, `pg_cron` / `pg_net` absent, and `REMINDER_CRON_SECRET` absent. Structural fingerprints were captured for Events, Push subscriptions, and Space members.
- Applied exactly `supabase/patches/2026-09-21-v0.1.8.2-reminder-delivery.sql` once. Postflight confirmed 10/10 expected columns, five expected constraints, UUID primary key, unique `(event_id, subscription_id, due_at)`, zero foreign keys, enabled `touch_updated_at` trigger, RLS enabled, zero policies, no Realtime publication, and zero initial ledger rows.
- `claim_reminder_delivery(...)` exists once, returns UUID, is SECURITY DEFINER with exact `pg_catalog, pg_temp` search path, matches the reviewed revalidation/idempotency body contract, and is executable by `service_role` but not anon/authenticated.
- Existing Events, Push subscriptions, and Space members column/constraint/index/RLS-policy/trigger/publication fingerprints matched preflight exactly. `send-test-push` remained ACTIVE v3; `send-reminders`, Reminder secret, pg_cron, and pg_net remained absent.
- ACL gate failed: effective and direct ACL inspection showed `service_role` had INSERT / DELETE / TRUNCATE plus other broad table privileges, not only SELECT / UPDATE. No correction or cleanup was attempted during that run. This historical stop condition was resolved by the separately authorized correction and final closeout recorded above.

### Slice 2C2 Phase 2 — send-reminders Core Orchestration

Local implementation verification on 2026-09-21:

- Confirmed TDD RED before implementation because the `send-reminders` module did not exist. A later review-found cutoff regression also failed before the implementation added an immediate pre-claim budget recheck after asynchronous tag generation.
- Passed `node --test tests/send-reminders.test.ts` (26/26). Coverage includes exact bearer auth and zero unauthorized work, fixed run context, stable 100-row keyset pagination, exactly-1000 acceptance, explicit 1001st-row abort, canonical due/grace/marker semantics, current personal/shared recipients, active multi-install subscriptions, deterministic 50-task selection, all sender result mappings, raw-marker C1 claim, claim rejection, 404/410 retirement, exact-one-row finalize checks, aggregate-only diagnostics, five-worker concurrency, and the 95-second claim cutoff.
- Passed the complete repository suite: `node --test tests/*.test.ts tests/*.test.js` (153/153).
- Passed `deno check --no-lock --node-modules-dir=none --config supabase/functions/send-reminders/deno.json` for `logic.ts`, `index.ts`, and the existing shared Web Push sender. The function reuses the existing exact dependency pins and adds no root dependency or lockfile change.
- Passed `npm run build` and `git diff --check`.
- Scope audit: only the new `send-reminders` function, its focused Node test, and canonical status/testing docs changed. No database/schema/C1, recurrence, frontend, Service Worker, shared sender, `send-test-push`, root dependency, Cron, Vault, real secret, deployment, commit, push, or Production change was made. C1 remains undeployed; human/code review passed with no BLOCKER / MAJOR / MINOR findings, and commit/push closeout is the next authorized step.

### Slice 2C2 Phase 1 — Shared Web Push Sender Extraction

Local implementation verification on 2026-09-21:

- Confirmed RED before production refactoring because `supabase/functions/_shared/web-push.ts` did not exist and the new source-contract assertions could not read it.
- Passed `node --test tests/web-push.test.ts tests/send-test-push.test.ts tests/send-test-push-source.test.ts` (29/29). Coverage includes 2xx, 404, 410, provider rejection, timeout, network failure, invalid sender results, allowed/disallowed endpoints, VAPID loading, TTL 60, timeout 10000 ms, normal urgency, hostname/status-only diagnostics, no sensitive result leakage, shared-module usage, preserved CORS/auth/installation/fixed-payload/disable/response contracts, exact package pinning, and exclusion from the browser tsconfig/root package.
- Passed the complete repository suite: `node --test tests/*.test.ts tests/*.test.js` (123/123).
- Passed `deno check --no-lock --node-modules-dir=none supabase/functions/_shared/web-push.ts` and `deno check --no-lock --node-modules-dir=none --config supabase/functions/send-test-push/deno.json supabase/functions/send-test-push/index.ts`, using the Deno global cache for already-pinned function dependencies and adding no root dependency or lockfile.
- Passed `npm run build` and `git diff --check`.
- Passed required real-device regression after deploying only `send-test-push`: Desktop Chrome/macOS and iPhone installed PWA actual notification, unchanged safe diagnostics, correct title/body, and unchanged notification-click behavior. Desktop repeated-banner behavior was separately classified as pre-existing fixed-tag behavior and is non-blocking.
- Scope audit: no `send-reminders`, candidate scan, delivery ledger/claim, Cron, secret, Vault, database, or Service Worker change. Only `send-test-push` was deployed; commit/push closeout remains separate.

### Slice 2C1 — Minimal Delivery Ledger + Atomic Claim

Local implementation verification on 2026-09-21:

- Confirmed TDD RED from `supabase/tests/2026-09-20-v0.1.8.2-reminder-delivery.test.sql` before implementation because `public.reminder_deliveries` and `claim_reminder_delivery(...)` did not exist.
- Passed the final C1 pgTAP contract 63/63. Coverage includes the exact ledger fields and `smallint` provider status, minimum constraints, no audit foreign keys, RLS/ACL/Realtime/function privileges, first/duplicate claim, all frozen eligibility rejections, exact marker matching, valid grace, and audit survival after Event/subscription deletion or disablement.
- Passed a real local concurrency probe with four PostgreSQL sessions calling the identical claim after the same synchronization delay: exactly one call returned a UUID and the final ledger count was one. The fixed-UUID test fixture was removed afterward. No `dblink`, extension, or dependency was added.
- Passed the complete local database suite: 5 files and 161/161 assertions. Slice B remains 28/28.
- Passed `node --test tests/*.test.ts tests/*.test.js` (114/114), `node --test tests/reminder-due.test.ts` (9/9), `node --test tests/recurrence.test.ts` (25/25), both existing Deno checks, `npm run build`, and `git diff --check`.
- Marker contract: future callers must pass the database `reminder_schedule_changed_at` value without lossy JavaScript formatting or precision truncation. C1 itself is DB-only and has no caller, sender, candidate scan, Cron, secret, provider integration, or Production migration.

### Slice 2A — Timezone Primitives + Reminder Due Calculator

Local verification on 2026-09-20:

- Passed `node --test tests/recurrence.test.ts tests/reminder-due.test.ts` (34/34). Coverage includes null/invalid inputs, all seven frozen reminder kinds, timed/all-day mismatch, real-minute offsets, Event-local previous-day arithmetic, all-day 08:00/previous-day 20:00, DST gap/overlap policy, and the absence of `ends_at` from the calculator contract.
- Passed the full repository Node suite: `node --test tests/*.test.ts tests/*.test.js` (101/101).
- Passed `npm run build`, proving the Vite/browser TypeScript project imports the shared runtime-neutral timezone implementation.
- Node imports passed through both recurrence and Reminder tests. Existing recurrence behavior is locked by new DST characterization tests: a nonexistent wall clock advances to the first instant after the spring gap, while an overlapped wall clock selects the earlier instant.
- Passed with system Deno 2.9.7: `deno check supabase/functions/_shared/time-zone.ts` and `deno check supabase/functions/_shared/reminder-due.ts`. Deno remains a system verification tool rather than a project dependency.
- Scope audit passed: no database/schema/migration, Event UI, sender, Cron, Service Worker, Push Subscription, Supabase/Vercel configuration, dependency, deployment, commit, or push change.

### Slice 2B — Reminder Persistence + Event Mutation/UI

Local implementation verification on 2026-09-20:

- Passed the Slice B schema/migration static contract: 4/4. It covers the exact three columns, five minimum constraints, one validation/marker function + trigger, historical recurring-only timezone backfill, no historical Reminder activation, no legacy offset, and split-child timezone inheritance.
- Passed the complete repository Node suite: `node --test tests/*.test.ts tests/*.test.js` (114/114). New coverage includes timed/all-day defaults and mapping, null preservation, controlled timezone capture failure with no UTC fallback, existing timezone preservation, historical capture boundaries, semantic partial payloads, seconds/milliseconds preservation, and protected identity-field exclusion.
- Passed `deno check supabase/functions/_shared/time-zone.ts`, `deno check supabase/functions/_shared/reminder-due.ts`, `npm run build`, and `git diff --check`.
- Added `supabase/tests/2026-09-20-v0.1.8.2-reminder-persistence.test.sql` with 28 planned assertions for structure, constraints, marker behavior, direct marker mutation defense, and split-child timezone inheritance. Existing recurrence pgTAP fixtures now provide their authoritative Event timezone.
- Passed disposable ordered-upgrade from the committed pre-Slice-B schema with historical ordinary/recurring/personal fixtures. Verified historical-null policy, recurring timezone backfill, marker initialization, constraints/trigger, split-child timezone inheritance, RLS, personal ownership, and Realtime preservation.
- Passed Slice B pgTAP 28/28 and the complete local database regression suite 98/98. The recovered local database initially lacked the existing v0.1.8.1 prerequisite; applying that already-approved additive patch locally restored the expected baseline before the final green run.
- Production preflight, application of only `supabase/patches/2026-09-20-v0.1.8.2-reminder-persistence.sql`, and read-only postflight passed. Historical reminders remained disabled, ordinary timezones remained null, recurring timezones matched their rule, and existing RLS/owner validation/Realtime/Push infrastructure were preserved.
- Production human acceptance completed on 2026-09-20 against the deployed frontend — PASS: new timed defaults to 10 minutes before and new all-day defaults to 08:00; timed/all-day conversions preserve the non-null/null rule; timed 1-hour and all-day previous-day 20:00 presets persist; saved timed and all-day reminders persist after reopen; disabling remains 不提醒 after reopen; recurring Events force 不提醒 and disable the other Reminder options; title-only/description-only edits leave start/end unchanged; ordinary schedule edits reopen correctly without Reminder anomalies; A-created-B-owned personal Events remain read-only to A and editable by B; shared CRUD, own personal CRUD, ordinary Event create/update/delete Realtime, and shared Reminder Realtime all pass.
- Historical ordinary Event browser coverage was N/A because Production had no pre-Slice-B ordinary fixture. This is not a failure: ordered-upgrade and Slice B pgTAP covered `historical reminder_kind = null`, `historical ordinary time_zone = null`, and no historical Reminder auto-enable. Timezone detection failure and seconds/milliseconds preservation remain automated semantic checks; the browser acceptance verified the visible schedule was not rewritten by title/description edits.
- Scope audit: no delivery table, claim function, sender, Cron, retry, recipient resolution, Push delivery, recurring Reminder delivery, dependency, deployment, commit, or push change.

### Slice 1 — Push Infrastructure Foundation

Local automated verification updated on 2026-09-19:

- Passed 29/29 Node tests across `tests/push-notifications.test.ts`, `tests/send-test-push.test.ts`, `tests/send-test-push-source.test.ts`, `tests/service-worker.test.ts`, and `tests/supabase-schema-push.test.ts`; the full repository suite passed 90/90.
- Passed `npm run build` (TypeScript project build plus Vite production bundle).
- Passed an Edge static/type check against the exact `@mmmike/web-push@1.3.0` package declarations. Sender diagnostics cover accepted 2xx, gone 404/410, rejected 401/403/429/5xx, and network/runtime failure while returning only upstream status, provider hostname, delivery flags, and a stable non-sensitive error code.
- Added `supabase/tests/2026-09-18-v0.1.8.1-push-infrastructure.test.sql` with 22 assertions for table/RPC structure, privileges, authenticated registration/upsert, endpoint ownership, current-installation disable, and isolation. Its local run is pending because the local Supabase database was unavailable; Production was not used as a substitute.
- The v0.1.8.1 Push Infrastructure pgTAP suite passed as part of the complete 98/98 local database regression run on 2026-09-20.

Real Push Infrastructure acceptance on 2026-09-19:

- **iPhone installed PWA — PASS:** notification permission, subscription, test push, delivery after returning to the home screen, and lock-screen delivery passed.
- **Desktop Chrome/macOS — PASS:** notification permission, local `Notification`, Service Worker `showNotification`, FCM upstream acceptance, and final test-push display passed. The diagnostic result was `status = 201`, `delivered = true`, `provider = fcm.googleapis.com`, and `gone = false`.
- **Desktop recovery evidence:** the initial browser subscription produced FCM acceptance but no displayed Push. Closing notifications, enabling them again, and creating a fresh subscription restored delivery. No evidence indicates a Push architecture, VAPID, Edge Function, or Service Worker blocker.
- **First-line Push recovery:** retry; unsubscribe/resubscribe; restart the browser/PWA. Escalate to deeper RCA only if these do not restore delivery or safe sender diagnostics show provider rejection.
- **Android deferred by validation strategy:** permission, subscription, foreground delivery, background delivery, closed-app delivery, notification click, and logout lifecycle will be validated together during final v0.1.8 cross-platform acceptance. This is not a blocker for Slice 2.

- Register a root-scope Service Worker that handles Push and notification clicks only; verify that it adds no offline cache or `fetch` caching behavior.
- Request notification permission only after an explicit user action. Cover granted, dismissed/default, denied, unsupported-browser, and iPhone-not-installed guidance.
- Persist subscriptions by `user + installation`, not by Space. Desktop and iPhone used independent installations; final Android multi-device coverage remains part of final v0.1.8 acceptance.
- Verify current-installation logout disables/unsubscribes that installation without disabling another device, and invalid/expired endpoints are retired safely.
- Desktop and iPhone diagnostic system-notification smoke passed. Android system-notification and lifecycle smoke is deferred to final v0.1.8 acceptance and does not block reminder-semantics work.
- Confirm this slice does not add Event reminder persistence, reminder scheduling, recurrence delivery, Email reminder delivery, SQL beyond subscription persistence, or offline caching.

### Slice 2 — Reminder Persistence + Ordinary Event Delivery

- Verify nullable `events.reminder_kind` accepts only `timed_at_start`, `timed_10m_before`, `timed_30m_before`, `timed_1h_before`, `timed_previous_day_same_time`, `all_day_same_day_08`, and `all_day_previous_day_20`; `null` means no reminder. Reject timed kinds on all-day Events and all-day kinds on timed Events after the visible conversion step.
- Verify nullable `events.time_zone` accepts canonical IANA timezone names rather than fixed offsets. New Events capture `Intl.DateTimeFormat().resolvedOptions().timeZone`; later device timezone changes do not silently rewrite existing Events. Recurring Events require equality with `recurrence_rule.time_zone`.
- Verify the database default and every historical Event remain `reminder_kind = null`, with historical ordinary `time_zone = null`; no migration guesses a timezone or enables notifications. Historical recurring sources may initialize `time_zone` only from their existing authoritative `recurrence_rule.time_zone`. Enabling a timezone-dependent reminder on a historical null-timezone Event captures the current device IANA timezone explicitly as part of that mutation.
- Verify new UI-created timed Events default to `timed_10m_before` and new UI-created all-day Events default to `all_day_same_day_08`; these are UI defaults, not database defaults.
- Verify at-start/10m/30m/1h use the effective absolute start and real-minute subtraction. Verify `timed_previous_day_same_time` preserves the same wall-clock time on the prior Event-local calendar day and reuses the existing recurrence gap/overlap policy rather than subtracting 1440 minutes.
- Verify all-day same-day 08:00 and previous-day 20:00 derive one canonical instant from effective Event date plus Event timezone, independent of receiving-device timezone. Confirm the current all-day representation safely supports this calculation before proceeding; do not add date-only storage or exclusive-end behavior in Slice 2.
- Verify timed-to-all-day keeps null or maps any non-null timed reminder to `all_day_same_day_08`; all-day-to-timed keeps null or maps any non-null all-day reminder to `timed_10m_before`. The final option must be visible before save.
- Verify multi-day timed/all-day Events use only their effective range start/first date; `ends_at` never creates daily, end, journey, or intermediate reminders.
- Verify start/date and preset edits update `reminder_schedule_changed_at` and derive a new current due; the old due naturally leaves the candidate path without mutation-time ledger maintenance. Title/description edits keep the marker and due unchanged. An already-sent reminder is not withdrawn, while moving an Event to a future due may create one new legitimate delivery.
- Verify create/edit/enable/preset changes whose newly derived due is past do not immediately Push or compensate. Verify approximately ten-minute grace applies only when an already-valid due was missed by infrastructure: 10:00 → 10:07 may send, while 10:00 → 10:30 skips; apply the same rule to all-day 08:00.
- Verify shared events resolve all current active Space members at send time, personal events resolve only `owner_user_id`, former members receive nothing, and members without active subscriptions naturally receive no device notification.
- Verify Reminder UI copy tells the editor that a shared Event reminder notifies current Space members.
- Verify ordinary one-off uniqueness on `(event_id, subscription_id, due_at)`, atomic current-state revalidation/claim, `reminder_schedule_changed_at` snapshot matching, and approximately one-minute normal scheduler precision. Do not pre-generate pending rows or mutate the ledger when an Event schedule changes.
- Verify Production best-effort delivery on Desktop, iPhone installed PWA, and Android installed PWA, including repeated Cron/Edge Function invocation, multi-device delivery, and no duplicate notification on the same subscription/due time. Provider failures and ambiguous timeouts are terminal failed results in this slice and do not enter an automatic retry framework.
- Confirm Email, SMS, Bark, multiple reminders, arbitrary custom minutes, per-user reminder preferences, snooze, sound customization, notification inbox/history, native alarms, multi-space implementation, and UI overhaul remain outside v0.1.8.

### Slice 3 — Recurrence Reminder Integration

Local implementation verification on 2026-09-22 — automated PASS; one reviewed projection blocker corrected; final human/code re-review PASS with no remaining findings:

- Passed focused recurrence/Reminder tests 46/46 and full repository Node regression 169/169. Coverage includes inherited reminders, effective-title and moved-in/moved-out overrides, newly-past marker behavior, delete/cutoff suppression, split projection, all-day same-day 08:00 and previous-day 20:00, canonical timezone, DST gap/overlap, a non-1h transition, collision-safe tags/identities, caps, ordinary delivery regression, UI inheritance/read-only behavior, and a daily Event whose duration spans more than 500 intervals. The long-duration test proves Reminder projection discovers the current due occurrence without mutating the source while canonical calendar expansion retains its existing duration-overlap guard behavior.
- Passed all six local pgTAP files, 199/199 assertions. Slice 3 adds 32 assertions for nullable occurrence identity, atomic claim ACL/search path, exact source/exception race rejection, membership/subscription checks, schedule marker, grace, idempotency, colliding due instants, and unchanged ordinary identity. Slice B now has 30 assertions including split Reminder/timezone inheritance and a fresh child schedule marker.
- Passed strict Deno checks for `send-reminders/logic.ts`, `send-reminders/recurring.ts`, `send-reminders/index.ts`, the canonical recurrence module, and the shared Web Push sender. Passed `npm run build` and `git diff --check`.
- The implementation imports the canonical `src/lib/recurrence.ts` engine; SQL does not expand recurrence. The bounded timezone/calendar window plus the complete capped exception set discovers moved-in overrides without materializing occurrences.
- Production, deployed Functions, scheduler, Vault/Cron/secrets, Push subscriptions, and Production data were not modified. Android final acceptance remains deferred and overall v0.1.8 remains OPEN.

## v0.1.7.3.3.2 Frontend Scope Integration

Passed locally on 2026-07-19:

- `node --test tests/recurrence.test.ts tests/event-edit-target.test.ts tests/event-edit-draft.test.ts tests/event-edit-mutation.test.ts tests/event-edit-ui.test.ts` (41 tests).
- Coverage includes ordinary-event route regression; occurrence only-this and this-and-future routes; final split/future-delete RPC parameter payloads; source all-day/rule/revision preservation; exactly two occurrence scopes and their copy; and projection of old/child split segments without a duplicate split date.
- The UI helper coverage now asserts save/delete action-chooser copy for both scopes; the sheet no longer renders a persistent scope control.
- `npm run build` and `git diff --check` passed.
- Refresh error propagation is implemented so EventSheet's awaited `onSaved()` path retains the sheet when either events or exceptions reload fails; initial-load and Realtime fire-and-forget callers handle the resulting rejection after the page error is set.
- Authenticated local UI smoke passed: only-this edit, this-and-future edit, only-this delete, this-and-future delete, and the save/delete action chooser.
- Local PostgREST cache recovery: database inspection confirmed `delete_occurrence_and_future(uuid, date, timestamptz)` already exists; a local `NOTIFY pgrst, 'reload schema'` completed and PostgREST logged a 15-function schema cache. The existing v0.1.7.3.3.1 patch was subsequently applied once to Production, its cache was reloaded, and the final RPC signatures/permissions were verified. No SQL file changed.

Production acceptance completed on 2026-07-19:

- Passed on Production Desktop and iPhone Standalone PWA: 「仅修改当前事件」、「修改当前及未来事件」、「仅删除当前事件」and「删除当前及未来事件」.
- Passed: the Production alias serves the v0.1.7.3.3.2 build and the recurrence action chooser retains the sheet until the selected mutation succeeds and refresh completes.
- iOS Standalone PWA cannot actively refresh itself. This is an iOS system limitation, not an application defect; the smoke scope verified the supported manual interaction flow.
- Deferred by product decision: `delete_logical_series` remains an available backend RPC but has no frontend entry point. Whole-logical-lineage deletion requires a separately approved UX and safeguard slice.
- Two-session Realtime and DST-zone behavior remain separate verification work. Recurrence-rule and all-day changes remain out of scope for occurrence edits.

## v0.1.7.3.3.1 Split RPC Correctness Patch

Passed locally on 2026-07-18. `supabase db reset --local --yes` resets the local Supabase instance but does not load this repository's `supabase/schema.sql`; the validated fresh bootstrap explicitly loaded that file through the local Postgres container. `schema.sql` is the latest complete bootstrap artifact, while `supabase/patches/*.sql` are ordered upgrades from an older database state.

- Standalone bootstrap: v0.1.7.1 foundation pgTAP 18/18; v0.1.7.3 series-editing pgTAP 30/30; total 48/48.
- Ordered upgrade from `e7decd1` bootstrap through v0.1.7.1, v0.1.7.3.1, and v0.1.7.3.3.1 patches: 48/48.
- Node recurrence/edit regressions: 34/34; `tests/supabase-schema-recurrence.test.ts`: 1/1; total 35/35. The schema test guards recurrence lineage, exception foundation, helpers, final RPCs, SECURITY DEFINER/search_path, and child `recurrence_until` inheritance.
- Passed: `npm run build` and `git diff --check`.

## v0.1.7.3.2 Frontend RPC Integration

Verified on 2026-07-18 with localhost:5175 connected to Production Supabase project `ximazjhxvmktpcdbypka` after the v0.1.7.3.1 patch and PostgREST schema-cache reload:

- Passed: opening a non-first recurring occurrence hydrates the sheet from the occurrence projection, including its own date and time rather than the source event baseline.
- Passed: editing title/time for one occurrence writes an only-this override; surrounding occurrences remain unchanged and the projection remains correct after refresh.
- Passed: deleting one occurrence writes an only-this deletion; surrounding occurrences remain and the projection remains correct after refresh.
- Passed: ordinary non-recurring event edit/delete regression.
- Passed: `node --test tests/recurrence.test.ts tests/event-edit-target.test.ts tests/event-edit-draft.test.ts tests/event-edit-mutation.test.ts tests/event-edit-ui.test.ts` (34 tests), `npm run build`, and `git diff --check`.
- Passed locally: `supabase test db --local supabase/tests/2026-07-18-v0.1.7.3-series-editing.test.sql` (15 pgTAP assertions).
- Scope: only-this occurrence mutation only. Recurrence-rule and all-day controls are unavailable for an occurrence because the override RPC contract accepts only `title`, `description`, `starts_at`, and `ends_at`.

## v0.1.7.3.1 Series Editing Database RPC Foundation

Verified locally on 2026-07-18, then applied and structurally/RPC-verified on Production project `ximazjhxvmktpcdbypka` before the v0.1.7.3.2 authenticated smoke:

- Passed: `supabase test db --local supabase/tests/2026-07-18-v0.1.7.3-series-editing.test.sql` (15 pgTAP assertions). Coverage includes only-this override/delete, source-timezone candidate validation, non-member denial, split cutoff/child lineage/no exception migration, stale `updated_at` rejection, and logical-series deletion of root, child, and exceptions.
- Passed regression: `supabase test db --local supabase/tests/2026-07-18-v0.1.7.1-database-foundation.test.sql` (18 pgTAP assertions).
- Passed Production: preflight found the v0.1.7.1 prerequisites and no existing v0.1.7.3.1 RPCs; the reviewed patch was applied once, PostgREST schema cache was reloaded, and all four `SECURITY DEFINER` RPCs were recognized by PostgREST. Frontend only-this integration and authenticated smoke are recorded above; split and logical-series UI remain outside this slice.

## v0.1.7.1 Recurrence Exceptions Database Foundation

Implemented locally on 2026-07-18, pending database execution:

- Added pgTAP coverage for migration structure, deleted/override exception insert and update, exception delete, and member/non-member RLS behavior in `supabase/tests/2026-07-18-v0.1.7.1-database-foundation.test.sql`.
- Pending: run `supabase test db --local supabase/tests/2026-07-18-v0.1.7.1-database-foundation.test.sql` after a local Supabase/Postgres instance is configured and the additive v0.1.7.1 patch has been applied there. The 2026-07-18 attempt failed to connect to local Postgres; no linked or Production test was attempted.
- The pgTAP prerequisite `permission denied for table events` is addressed in `supabase/schema.sql` by policy-matched `authenticated` table grants. Re-run locally to verify that existing RLS policies, rather than missing base privileges, control access.
- Passed: `node --test tests/recurrence.test.ts` (17 tests), `npm run build`, and `git diff --check`.

## Current Smoke-Test Status

- Passed: local production build.
- Passed: Supabase schema, RPC, RLS, and Realtime validation.
- Passed: two-user desktop flow for space creation/join and event create/update/delete.
- Passed: v0.1.1 personal owner-only management and non-owner read-only details.
- Passed: direct API enforcement for personal events and immutable event identity fields.
- Passed: third-user capacity rejection and non-member RLS read/write isolation.
- Passed: iOS Safari layout and add-to-home-screen behavior.
- Passed: Android Chrome layout and creation of a home-screen shortcut.
- Passed: v0.1.2 Vercel Production deployment and first-round HTTPS smoke testing.
- Passed: desktop User A Production Magic Link, session restoration, shared/personal CRUD, and same-account two-window Realtime.
- Passed: iPhone Production page, logged-out layout, manifest/icons, add-to-home-screen, and home-screen launch.
- Passed: User B Production Magic Link login.
- Passed: two-account Production shared Realtime create/update/delete.
- Passed: two-account Production personal-event owner/read-only permissions and Realtime propagation.
- Passed: authenticated iPhone User B Production login, mobile layout, shared CRUD, and desktop Realtime propagation.
- Passed: v0.1.3 local production build.
- Passed: v0.1.3 real-browser shared/personal event form UX smoke test.
- Passed: v0.1.3 all-day functional regression.
- Passed: Android Chrome Production compatibility smoke test on Xiaomi 14 / Android 16.
- Passed: Android Chrome Magic Link login, session restore, event CRUD, Realtime, permissions, and PWA home-screen flow.
- Passed: Supabase keep-alive Cron registration, unauthorized 401 check, and first scheduled Production invocation with HTTP 200.
- Passed: v0.1.4 local TypeScript/Vite production build and diff hygiene.
- Passed: v0.1.4 Production Supabase patch, constraint/trigger/RLS verification, and local two-account desktop smoke.
- Passed: v0.1.4 deployed-frontend two-account Production desktop smoke, including member identity, owner permissions, CRUD, and events Realtime.
- Passed: v0.1.4 Production iPhone Safari browser smoke and Android Chrome/PWA smoke.
- Pending: v0.1.4 new-user first-login behavior and the safe single-member-space scenario.
- Passed: v0.1.5 local Email OTP acceptance for existing/new users, new-user space creation, member display-name update, and existing-session regression.
- Passed: v0.1.5 Production acceptance on Desktop, iPhone Safari, iPhone standalone PWA, Android Chrome, and Android PWA.

## v0.1.6.1 Recurring Events Foundation

Completed locally on 2026-07-17:

- Passed: `node --test tests/recurrence.test.ts` (10 tests). Coverage includes one-off projection, daily interval, weekly weekday selection and interval anchor, monthly numeric day and `last_day`, yearly date and leap day, invalid rule rejection, and the 500-candidate failure path.
- Passed: `npm run build` and `git diff --check`.
- Passed: static review confirms the new patch only adds nullable `events.recurrence_rule`, a recurrence validation function/trigger, and no RLS or Realtime changes.

Database acceptance completed against the linked Production Supabase project on 2026-07-17:

- Passed: preflight confirmed `recurrence_rule` was absent before migration; recorded baseline events triggers, four RLS policies, Realtime publication, and `FULL` replica identity.
- Passed: `supabase/patches/2026-07-17-v0.1.6.1-recurring-events-foundation.sql` applied successfully once.
- Passed: post-apply schema reports `events.recurrence_rule` as nullable `jsonb`; all four legacy events have `recurrence_rule = null`.
- Passed: existing `events_validate_owner` and `events_touch_updated_at` triggers remain, with only `events_validate_recurrence_rule` added. The four original RLS policies and `supabase_realtime` / `FULL` metadata are unchanged.
- Passed: rollback-only two-account RLS simulation: both members read/update a shared recurring event; the personal owner updates their event; the non-owner update affects zero rows. Final check confirmed no test events persisted.

Still required before UI integration or release:

- Verify live Realtime propagation of a committed `recurrence_rule` update between two separately authenticated subscribed clients. A 2026-07-17 automated attempt using two isolated email/password accounts stopped before subscription because Production requires email confirmation and issued no sessions. The temporary accounts were removed (zero temporary users/spaces remain). The database publication metadata alone is not end-to-end delivery proof; use two existing Email OTP-authenticated browser sessions for this check.
- Confirm timezone behavior in the supported browsers before claiming DST-zone support. No timezone dependency was added.

## v0.1.6.2 Calendar Integration

Completed locally on 2026-07-17:

- Passed: `CalendarViews` projects source `events` through `expandRecurringEvents()` for the active visible range before all Today, Week, and Month filtering/rendering.
- Passed: Today covers the selected local day, Week covers Monday through Sunday, and Month covers the full 42 visible grid cells. Existing duration intersection semantics remain applied to display occurrences.
- Passed: one-off source events project once; recurring display entries use `occurrence_id` keys and occurrence start/end values while source events remain the edit/delete identity.
- Passed: `node --test tests/recurrence.test.ts` (12 tests), including source-list projection and Today/Week/42-cell range construction; existing daily, weekly, monthly, yearly, range, and candidate-limit coverage remains green.
- Passed: `npm run build` and `git diff --check`.

Deferred by the v0.1.6.2 scope:

- No recurrence create/edit/delete UI, series-management copy, exception behavior, or single-occurrence operation has been added.
- Run the real two-client Realtime subscription check after recurrence UI is complete; source-row reload and re-projection are connected, but the prior authenticated-client transport checkpoint remains unobserved.

## v0.1.6.3 Recurrence UI Implementation

Completed locally on 2026-07-17:

- Passed: event-sheet recurrence controls serialize `null` for 不重复 and the supported v1 daily, weekly, monthly, and yearly shapes for source-event creates and updates.
- Passed: the browser timezone is obtained with native `Intl.DateTimeFormat().resolvedOptions().timeZone`; the existing rule parser rejects invalid interval, weekday, and yearly date combinations before the Supabase write.
- Passed: recurring source events are edited through the existing source ID. The sheet labels whole-series edit/delete behavior and has no single-occurrence, exception, or future-occurrence control.
- Passed: `node --test tests/recurrence.test.ts` (17 tests), including non-recurring/daily/weekly/monthly/yearly rule construction, saved-rule edit conversion, invalid selectors, source identity, range projection, and candidate limit behavior.
- Passed: `npm run build` and `git diff --check`.

Still required for final acceptance:

- Use two existing independently authenticated Email OTP browser sessions to create/edit/delete a shared recurring source event, confirm all rendered occurrences update as a series, and observe the second client receive/reproject the source-row Realtime UPDATE.
- Run the same recurrence form smoke on supported narrow iPhone Safari and Android Chrome/PWA layouts, including DST-observing timezone behavior before claiming that support.

## v0.1.5 Email OTP

Supabase SMTP and the passwordless email template are configured to deliver `{{ .Token }}` as 8-digit Email OTP codes.

Production acceptance completed on 2026-07-15:

- Desktop, iPhone Safari, iPhone standalone PWA, Android Chrome, and Android PWA Email OTP login passed.
- Existing-user and new-user OTP login passed; a new user created a shared space successfully.
- The existing `profiles` trigger and display-name editing behavior passed after OTP login.
- Existing-session restoration/regression passed.
- iOS standalone PWA login now completes in the standalone container through OTP input, removing the previous Magic Link return limitation.

Future observation: monitor Production email delivery, resend/cooldown/error UX, and session restoration during normal use.

## v0.1.4 Member Identity & Space Members

For an existing environment, do not rerun `supabase/schema.sql`. Execute `supabase/patches/2026-07-11-v0.1.4-member-display-name.sql` only once per environment.

Static SQL review completed locally:

- The patch transactionally blocks concurrent profile writes, converts whitespace-only names to `null`, trims valid legacy values, and truncates legacy non-empty values to 20 characters before the check constraint is added.
- The constraint permits `null` and otherwise requires a trimmed 1–20-character name.
- `handle_new_user()` inserts `display_name = null`; it no longer reads Auth metadata, email, or email prefixes.
- Existing `profiles_select_same_space` and `profiles_update_self` policies are unchanged. No profile/member Realtime publication or subscription is added.

Verified against the current Production Supabase project on 2026-07-11:

- The v0.1.4 patch completed successfully. The three existing profiles needed no whitespace cleanup, trimming, or truncation.
- `profiles_display_name_format_check` exists; the post-patch data check returned zero edge-whitespace, over-limit, and empty values.
- `handle_new_user()` now writes `display_name = null`, keeps `SECURITY DEFINER`, `search_path = public`, the trigger return type, and `on conflict (id) do nothing`; it no longer reads Auth metadata or email data.
- The existing profiles, space-members, and events RLS policies were confirmed unchanged.

Verified in a local two-account desktop smoke test on 2026-07-11:

- A and B entered the same two-member space and each saw the correct 「成员 · 2」 list, current-user marker, and self-only edit control.
- Name editing, trim behavior, local immediate refresh, and refreshed second-session display passed; A/B name labels remained correct in event cards, owner choices, and details.
- Today, week, and month labels showed the concrete personal owner name or 「共同」; no deprecated relative event labels appeared.
- Shared, A-owned personal, and B-owned personal creation passed. Non-owners remained read-only, owners managed their personal events, and either member managed shared events.
- Shared and personal events propagated through the existing events Realtime create/update/delete flow. Temporary smoke events were deleted successfully after verification.
- Same-name owner regression also passed: ownership and editability continued to use user IDs, not display names.

Verified against the deployed Production frontend on 2026-07-14:

- Two-account desktop smoke passed: header member count, member sheet, current-user marker, self-only name editing, local immediate update, refreshed second-session update, today/week/month labels, shared/personal CRUD, owner-only personal access, same-name owner regression, and events Realtime create/update/delete.
- iPhone Safari browser smoke passed. The standalone PWA can be added to the home screen and its non-login UI checks passed, but it keeps a separate session and Magic Links normally open Safari rather than returning to the standalone app. Standalone authenticated login is therefore not verified and remains an iOS platform/Auth UX limitation outside v0.1.4.
- Android Chrome smoke passed. Android home-screen PWA existing-session use, browser-Gmail Magic Link completion, narrow layout, keyboard, member UI, shared/personal flow, and events Realtime passed.
- Android Gmail native-App limitation: its Magic Link does not return to the PWA. This is a cross-app handoff limitation, not a v0.1.4 application failure.
- Non-blocking browser observation: native `datetime-local` controls follow browser/system locale (Chrome 24-hour vs Safari 12-hour presentation); stored and rendered event times were correct.

Still pending:

- New-user first-login behavior with a newly created Auth account.
- The single-member-space UI path, which was intentionally not tested by removing a real member.

## Android Production Compatibility

- Date: 2026-07-06.
- Device: Xiaomi 14.
- Android version: 16.
- Browser: Chrome.
- URL: https://cross-platform-shared-calendar.vercel.app/.
- Network: mobile network.
- Test accounts: User A on desktop, User B on Android.
- Production page opened successfully.
- Android Chrome Magic Link login passed.
- Login session restore passed.
- Today, week, and month views passed.
- Mobile layout passed.
- New shared event default end time equals start time plus 1 hour.
- New personal event default end time equals start time plus 1 hour.
- Changing start time updates the end time while the end time has not been manually edited.
- Manually edited end time is not overwritten by later start-time changes.
- Editing existing shared and personal events does not reset the stored end time.
- Shared Realtime create, update, and delete passed.
- Personal read-only permission behavior passed.
- User A creating a personal event for User B transferred management permissions to User B as expected.
- Android Chrome add-to-home-screen passed.
- Home-screen PWA launch passed.
- Creating and deleting events from the PWA synced to desktop through Realtime.
- Issues found: none.
- Note: Android Chrome initially reported that it was still adding a previous site to the home screen; restarting Chrome resolved it. This was treated as a browser state issue, not a project bug.
- Conclusion: Android compatibility smoke test passed, including the previously pending authenticated Android CRUD, Realtime, and PWA compatibility scope.

## Supabase Restore Minimum Smoke Test

Run this if the Supabase Free project is restored after an inactivity pause:

- Production page opens.
- Magic Link login works.
- Session remains available after refresh.
- Calendar data can be read.
- Shared event create, edit, and delete work.
- Basic two-client Realtime sync works.

## Supabase Keep-Alive

- Endpoint: `/api/supabase-keepalive`.
- Schedule: daily Vercel Cron at `0 3 * * *`.
- Auth: `Authorization: Bearer <CRON_SECRET>`.
- Data access: three sequential anon-key, head-only reads from `spaces`.
- Expected unauthorized result: missing or incorrect bearer token returns `401`.
- Expected local missing-env result: correct token without required Supabase env vars returns `500` without printing env values.
- Expected success result after env setup: `200` with `{ "ok": true, "checks": 3 }`.
- Success response must not include query rows, space IDs, user data, Supabase keys, or `CRON_SECRET`.
- Production verification on 2026-07-09:
  - Passed: Cron Job registered for `/api/supabase-keepalive` at `0 3 * * *`.
  - Passed: unauthenticated browser request returned `401 unauthorized`.
  - Passed: first scheduled Production invocation returned HTTP 200.
- Vercel Dashboard checks after deploy:
  - `CRON_SECRET` is configured for Production.
  - The deployment includes `/api/supabase-keepalive`.
  - Continue checking Cron Jobs and Function logs to confirm later invocations return HTTP 200.
  - Function logs should show success/failure only and must not print secrets or query data.
- Supabase follow-up:
  - Confirm the project remains Active after several daily Cron runs and over longer periods.
  - The first successful invocation does not prove that the project can never be paused.
  - If the project still pauses, reassess whether a dedicated read-only RPC or Supabase Pro is needed.

## v0.1.3 Event Form UX Defaults

- Confirm `npm run build` passes.
- Create a new shared event and confirm the default end time is the default start time plus 1 hour.
- Create a new personal event and confirm the default end time is the default start time plus 1 hour.
- Create a new event, change the start time before touching the end time, and confirm the end time follows the new start time plus 1 hour.
- Create a new event, manually change the end time, then change the start time, and confirm the manually chosen end time is not overwritten.
- Create a new all-day event without manually editing the end time and confirm there is no UI or save regression.
- Create or edit an all-day event after manually editing the end time and confirm the existing behavior of saving the user-entered end value is preserved.
- Edit an existing shared event and confirm the stored end time loads from the database and is not reset to start plus 1 hour.
- Edit an existing personal event and confirm the stored end time loads from the database and is not reset to start plus 1 hour.
- Confirm a non-owner personal event still opens as read-only, without save or delete controls.
- Confirm Realtime create, update, and delete propagation still works between two authenticated sessions.
- Confirm desktop local or Production smoke test passes.
- Confirm iPhone smoke test passes.

Verified in a real browser on 2026-06-24:

- New shared and personal events defaulted the end time to start plus 1 hour.
- New-event start changes kept the end time at start plus 1 hour until the end time was manually edited.
- After manually editing the end time, later start changes did not overwrite the end time.
- Existing shared and personal events kept their original end times when opened for editing.
- Non-owner personal events remained read-only.
- Realtime create, update, and delete continued to work.
- All-day functional regression passed; no UI or save abnormality was observed. Database-field behavior was protected by the save-payload logic, but this manual pass did not separately inspect the stored database field.

## v0.1.2 HTTPS Production

- Production URL: https://cross-platform-shared-calendar.vercel.app/
- Vercel deployment completed successfully.
- Confirm the Production page loads without a Supabase configuration error.
- Confirm `VITE_SUPABASE_URL` uses only the Supabase project base URL ending in `.supabase.co`; it must not contain `/rest/v1/`.
- Supabase Auth Site URL is configured to the Production URL.
- Redirect URLs include the Production URL with and without a trailing slash.
- Local redirects currently include `http://localhost:5175`.
- `http://192.168.10.6:5175` is retained only as a temporary LAN phone-test redirect, not as a stable deployment address.
- Verified desktop User A Magic Link login, logout, repeat login, and session restoration.
- Verified the post-login URL remains on the Production domain; an empty `/#` is acceptable.
- Verified User A shared event create, update, and delete operations, including correct state after refresh.
- Verified User A personal event create, update, and delete operations.
- Verified Realtime create, update, and delete propagation between two browser windows using User A.
- Verified `/manifest.webmanifest`, `/icons/icon-192.svg`, and `/icons/icon-512.svg` are accessible.
- Verified iPhone Safari can open the Production URL.
- Verified the app can be added to and launched from the iPhone home screen.
- Verified the logged-out iPhone layout displays the email login entry point correctly.
- Verified User B can log in to the Production URL via Magic Link from an incognito window and reach the calendar page.
- Verified A and B pages both remain normal after B login and show the same invite code, confirming they are in the same shared space.
- Verified two-account shared Realtime:
  - A creates `ab realtime create test`; B sees it without refreshing.
  - B edits it to `ab realtime edit test`; A sees the update without refreshing.
  - B deletes it; A sees it disappear without refreshing.
- Verified A-owned personal permissions and Realtime:
  - A creates `a personal readonly test`; B sees it without refreshing and it is labeled as the other person's event.
  - B opens it read-only, with no save button, no delete button, and non-editable title/time fields.
  - A edits it to `a personal owner edit test`; B sees the update without refreshing.
  - A deletes it; B sees it disappear without refreshing.
- Verified B-owned personal event creation from A's session:
  - A creates `b personal ownership test` as a personal event belonging to B.
  - B sees it without refreshing and it is labeled as mine.
  - A sees it as the other person's event and can only open it read-only, with no save/delete controls.
  - B can edit and delete it as owner.
  - After B deletes it, A sees it disappear automatically.
- Verified authenticated iPhone Production flow:
  - iPhone logs in with User B and ends on the Production domain.
  - iPhone reaches the calendar page with normal mobile layout.
  - iPhone B creates `iphone shared test`; desktop A sees it without refreshing.
  - iPhone B deletes it; desktop A sees it disappear without refreshing.
- Pending: authenticated Android CRUD because the Android device is temporarily unavailable.

## Local Build

- Run:

  ```bash
  npm run build
  ```

- Expected result: TypeScript and Vite production build pass.

## Local Development Server

- Run:

  ```bash
  npm run dev
  ```

- Expected result: Vite starts on fixed port `5175`.
- Browser acceptance testing should open `http://127.0.0.1:5175`.
- `http://localhost:5175` is also valid for desktop local testing.
- Do not use Vite's default `5173` port for this project.
- The dev script uses `--strictPort`, so startup should fail instead of falling back to another port when `5175` is occupied.

## Supabase Schema

- Execute `supabase/schema.sql` in the Supabase SQL Editor.
- Confirm tables, indexes, triggers, RLS policies, and RPC functions are created.
- Confirm RLS is enabled for `profiles`, `spaces`, `space_members`, and `events`.
- Confirm `public.generate_invite_code()` can create a code without a `gen_random_bytes` lookup error.
- Confirm PostgREST can query `space_members` with `profiles(display_name)` through the direct profile foreign key.
- Confirm `public.events` is included in the `supabase_realtime` publication.
- Confirm `public.events` uses `replica identity full` so filtered DELETE events include `space_id`.

For an existing environment, do not rerun the full schema. Before applying the v0.1.1 patch, run this preflight query:

```sql
select id, space_id, scope, owner_user_id
from public.events
where (scope = 'shared' and owner_user_id is not null)
   or (scope = 'personal' and owner_user_id is null);
```

- Expected result: zero rows.
- If any row is returned, stop and inspect the data before applying the patch.
- When preflight passes, execute `supabase/patches/2026-06-20-v0.1.1-personal-permissions.sql`.

## Magic Link

- Configure Supabase Auth redirect URLs for local development and deployment domains.
- Request a Magic Link from the login page.
- Open the email link on desktop and mobile.
- Confirm the app restores the Supabase session after redirect.

## Two-User Flow

- User A creates a shared space.
- User A copies the invite code.
- User B joins with the invite code.
- User A creates, edits, and deletes an event.
- User B creates, edits, and deletes an event.
- Confirm both users can see shared updates.
- Keep User B open while User A creates an event, and confirm it appears without refreshing.
- Delete the event in User B's session and confirm it disappears from User A's session without refreshing.
- Confirm "我的", "对方的", and "共同的" labels render correctly from each user's perspective.

## Personal Event Permissions

- User A creates a personal event owned by A.
- User B can view it and open a read-only detail sheet.
- User B does not see save or delete controls.
- The read-only detail sheet remains fully visible or scrollable within the viewport on desktop and mobile.
- User A can edit and delete it.
- User A creates a personal event owned by B.
- User A can only view it after creation; User B can edit and delete it.
- Either member can edit and delete a shared event.
- Allowed edits and deletes continue to propagate through Realtime.

## Direct API Permission Checks

- As User B, attempt to update and delete a personal event owned by User A.
- Expected result: RLS rejects the operation or affects zero rows; the stored event remains unchanged.
- As an authorized event manager, separately attempt to change `space_id`, `created_by`, `scope`, and `owner_user_id`.
- Expected result: the event validation trigger rejects each identity-field change.
- Verified on 2026-06-21: non-owner personal UPDATE/DELETE affected zero rows; all four identity-field updates raised the expected trigger errors.

## Space Capacity

- User C tries to join the already full space.
- Expected result: the join RPC returns a clear error and User C is not added.

## RLS Isolation

- A non-member attempts to read spaces, members, and events.
- Expected result: non-members cannot read or modify private space data.

## Mobile Browsers

- Test on iOS Safari.
- Test on Android Chrome.
- Confirm login, onboarding, event creation, event editing, event deletion, and calendar navigation work on narrow screens.

## PWA

- Open the app on mobile.
- Add it to the home screen.
- Launch from the home screen.
- Confirm the app opens with standalone PWA presentation where supported.

## Final governance closeout — 2026-10-14

用户确认Profile Card Compact + Avatar v1正式Production人工验收PASS，最终状态CLOSED / PASS；Space Rename真实Production功能及最终UI也为CLOSED / PASS。Avatar已验收功能发布Source SHA：fcd3c8ad1b91bd7ec137c331e3d721ea8fae6cac。12预设及猫F+02「陶粉与燕麦」保持冻结。该整体验收不扩大为跨设备、照片替换/默认恢复、真实失败/断网重试、退出最后共同Space的新签拒绝、5分钟签名续期及iOS/Android/PWA全部边界已通过；未完整验证项继续在观察期记录。

暂停常规功能开发，进入约两周真实使用观察（2026-10-14起，约至2026-10-28）；记录实际使用问题与未完整覆盖的边界，再决定是否需要后续修正。未来独立待办：整理测试数据，三个测试账号保留两个；保留账号选择与清理需另行确认，本轮不执行，也不是当前阻塞项。不创建新版本或启动新功能。

Prior preparation/test checkpoints above are historical; their pending wording does not reopen the completed release. Existing957/957,49/49,TypeScript/Build and222 local SQL evidence retained; docs-only closeout runs diff-check only.
