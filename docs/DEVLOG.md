# Development Log

## 2026-12-07 — 重复事件编辑静态说明框移除（前端发布授权）

- 用户已在iPhone实际页面确认双周全天改期能够修改并保存，记录 USER_REPORTED_IPHONE_RESCHEDULE_SAVE=PASS；不扩大为其他设备、Realtime或所有边界验收通过。
- 本次仅删除App.tsx内以“修改或删除时”及“双周全天日程”开头的整块浅绿色静态说明（6行）。上方归属提示、编辑范围选择、真实报错、保存／改期规则及数据库源码不改。
- 用户后续选择“测试通过后就上线”，明确授权仅此UI改动的Commit／Push／既有Git→Vercel前端发布，替代最初本地限制。远端／正式公开构建基线463088c一致，旧源码生产配置复刻主包逐字节一致；Node26/26、离线Chrome／WebKit30/30、TypeScript／生产Build／精确diff检查通过。首次WebKit沙箱启动失败，使用现有浏览器正常权限重跑通过；无新增依赖，不重跑数据库或无关全量。
- 修改文件仅App.tsx、DEVLOG／TESTING／PROJECT_STATE。生产实际提交／部署／正式40资源SHA256／说明移除和归属保留证据见 `/private/tmp/calendar-event-help-release/RELEASE_RECEIPT.md`。新UI视觉仍待用户刷新查看，不操作真实会话或数据库；沿用既有构建提示及225项无关遗留。

## 2026-12-06 — 双周全天改期 Production发布授权／数据库已核验

- 用户明确要求“直接部署”，本轮授权精确Production函数补丁及配套Commit／Push／Vercel，替代之前仅本地限制；按此次明确指令，在正式前端核验后由用户自行PWA验收，不驱动真实登录。范围仍仅已审核12文件，8份实现／测试指纹保持，未增加功能或新版本。
- main／远端／既有Production基线均1fcdfab。CLI项目名、linked ref、正式公开bundle目标一致为ximazjhxvmktpcdbypka。相关四函数正文等于HEAD；旧split仅一处换行差异，实际MD5 5cda7e42d3ae26362e6d46a52b884c9f。独立发布审核通过。
- 已执行一次带事务前后严格catalog guard的原前向函数补丁，独立回读新bodyMD5 `7ea96ba7c6e6bbe036d8fb23209152c3` PASS。102个public函数的签名／ACL／owner／config及其余body、public结构／RLS／策略／索引均保持；无表、其他函数或权限修改，无业务记录读取／测试写入。
- 旧源码以线上已公开配置复刻主包逐字节一致；同配置新源码TypeScript／Production Build PASS，envFile:false。官方npm生产audit零漏洞（原镜像不支持audit接口，未改配置）；保留已有bundle／Browserslist提示。本地既有通过证据及225项lazy遗留不重跑。
- 前端经既有Git→Vercel Production；具体Source／部署／40静态资源哈希／匿名smoke／post-push freshness实绩以 `/private/tmp/calendar-biweekly-release/RELEASE_RECEIPT.md` 为准，不预写成功。回退基线1fcdfab／7A8t2c15n7pwsPywE5oNQki7Y7dE；前端失败时可保留兼容后端，不回写用户记录，数据库修正须审核后前向处理。真实账号／双人Realtime／手机PWA仍待用户验收。下方LOCAL／未授权记录为历史检查点。

## 2026-12-06 — 双周全天「当前及未来」跨日改期（LOCAL VERIFIED / NOT DEPLOYED）

- 用户澄清目标为改日期、保持全天，并批准最小规则扩展；原调查保留如下，仅代表当时合同。根因是 `split_recurring_event` 限制新起点必须同日，且编辑态结束日期不跟随，导致跨周保存被拒，日期控件本身未禁用。
- 前端复用源规则时区与日历日期工具，同步移动结束日期、保留长度及空值；补充能力／拒绝边界提示。后端仅以新前向补丁替换既有split函数并同步canonical：单星期几／双周／全天／无截止及后续独立分段；旧scheduled key切历史，新段按新日期重新锚定，取消与单次内容／相对日期偏移原子迁移，缺失／null字段保持。
- 不可映射、历史或例外重叠、已取消切分目标及超范围规则明确拒绝且回滚。独立审核发现跨夏令时的历史绝对时长可能多覆盖一日，已先补真实SQL反例RED，再按现有投影的绝对时长修正GREEN。仅新跨日分支保守拒绝基线绝对时长或当地日期跨度≥13天、例外当地日期跨度≥13天；不为复杂长跨度重做重复引擎。
- 实测：相关Node81/81；隔离PostgreSQL新建／升级各46新断言＋92既有断言共276，通过；真正双会话竞争各一路，通过（阻塞后40001、只一个child、历史正确）；额外既有提醒32/32通过（含停用订阅、过期／权限／去重），函数定义fresh／patch一致。Chrome／WebKit实际卡片→表单→范围→真实隔离RPC各3例共6/6；沿用未变前端普通／同日等30/30合成浏览器结果。TypeScript／Build通过（envFile:false，不读取.env；既有bundle／Browserslist提示保持）。全量Node1108项：883通过、225项均为已知React替身lazy失败，无新增失败，不扩修。首轮本次过时schema静态断言已同步并通过。
- 独立只读审核未见Blocking；提醒完整唯一键含due_at与subscription_id，沿用同key不重发，不修改提醒代码／账本。无表、RLS、ACL、依赖、账号或其他模块改动，未读取真实业务数据、未主动打开或输出凭据；既有全量Vite测试默认环境加载边界见TESTING。无Commit／Push／Deploy。测试仅唯一临时数据库及模拟用户；证据路径与正式启用门禁见TESTING。本地HEAD仍1fcdfab，正式版本v0.1.21及线上保持。

## 2026-12-06 — 重复事件时间编辑调查（仅本地，规则扩展待决定）

- 独立处理用户“编辑重复事件时间不允许，可能与全天有关”的反馈，不接续旧回顾或其他项目。基线main／HEAD为1fcdfab，初始工作区干净；无真实账号、Production、数据或环境文件操作。
- 从实际日历卡片→CurrentSpaceApp.openEvent→EventSheet→修改范围→合成RPC复现。开始／结束datetime-local未禁用；重复实例的全天开关由eventEditUiState主动禁用，两个现有范围（only-this／this-and-future）均如此。两个实例编辑范围的save_event_edit只接受title／description／starts_at／ends_at；split_recurring_event继承source.all_day并要求开始日期等于选中实例日期，属于既有产品及后端合同，不是单纯前端误禁用。
- 已有指定时间的重复事件可在原日期改时刻，普通事件可切换全天状态及改日期。仅本次可移动日期；当前及未来跨日期按现有SQL合同被拒绝。全天实例即使写入新时刻，all_day仍为true，日历按formatTime继续显示“全天”，不能据此声称已转定时。开始晚于已有结束的提交也会被校验拒绝；编辑已有事件时结束时间不会自动跟随开始调整。界面“当前仅此事件”提示与两个范围都受限的实际合同存在解释不清，但未擅自改规则或补造转换能力。
- Chrome／WebKit各15项（共30/30）合成检查通过，涵盖实际卡片入口、四种普通／重复×全天／定时组合、两范围改时刻／日期、普通事件全天转换、结束早于开始。使用真实前端投影验证：only-this仅改变指定scheduled key，this-and-future保留之前日期、仅影响当前及以后；范围及校验的RPC是根据仓库SQL建立的模型，不等于真实数据库／RLS验收。
- 相关Node54/54通过：event-edit-ui／draft／mutation／target、recurrence、event-reminder。证据、临时夹具与截图在 `/private/tmp/calendar-recurring-time-investigation/`；全部浏览器请求拦截在127.0.0.1:5175，读取／写入模拟数据，不连接Supabase。Vite离线夹具编译通过；旧CJS／Browserslist提示未处理，未装依赖。业务未改，不跑全量、npm run build或真实PWA验收；既有225项遗留不扩修。
- 结论：目前未发现可直接解除禁用的前端逻辑缺陷；与用户描述最吻合的场景是已知全天转换限制，用户原始操作／错误尚不能完全还原。按任务边界不改业务、SQL、权限或重复规则，仅更新DEVLOG／TESTING／PROJECT_STATE。若需支持全天重复事件转定时，建议先单独决定“当前及未来”转换语义，再评审写入与提醒兼容；本轮不实施、不Commit／Push／Deploy。真机／真实后端未验证，不请求实际登录验收。

## 2026-11-16 — PWA Branding Update CLOSED / PASS

- 用户已完成手机PWA人工验收，明确确认保留v3作为最终图标，验收结果PASS；记录为 `USER_REPORTED_MOBILE_PWA_ACCEPTANCE=PASS`。仅记录用户报告的手机PWA范围，不补写未明确报告的平台、设备或逐项场景PASS。
- 已验收业务Source为 `947c0a974bff3cfe8b3718446c41d70156b803b0`。沿用发布阶段Vercel Production成功、40个正式资源HTTP200／哈希匹配、Manifest no-cache，以及既有Node15／双浏览器静态验证／Build证据；本轮不重复测试或构建。v1、v2、v3原图及全部历史图标资源保留。
- 收口前本地main、origin/main与远端main均为947c0a9，工作区干净。仅更新DEVLOG、TESTING、PROJECT_STATE并按用户授权正常Commit／Push；PROJECT_STATE记录关闭状态及稳定后续动作，正式版本v0.1.21不变，不新增版本任务。不改业务、设计、图标、数据库、权限、通知或其他功能，不主动创建部署或改配置；其他模块验收状态及225项已知遗留问题保持。

## 2026-11-16 — PWA 品牌图标 v3（最终审查通过／发布授权）

- 用户确认v3为最终设计，使用 `assets/branding/shared-life-pwa-icon-v3.png` 并授权本轮Commit／正常Push／Vercel Production。保留1254×1254、不透明sRGB原图，SHA-256 `8ad82e7caa3b4f99b17a380468af051796acf84ed62571c5a9279af0a1063dab` 未变；沿用已有Sharp 0.35.5／Lanczos3整图等比缩小为16／32／180／192／512 PNG及16／32帧ICO，不调色、不裁切、不单独缩放主体或修改设计，无新增依赖。原图一并版本管理。
- 仅更新index的Apple／Favicon与Manifest两项src，新6个派生资源带内容哈希前8位。v1、v2原图／PNG／ICO及旧SVG全部保留；Manifest URL、name／short_name、start_url、无显式id／scope状态及其他字段、Vercel Manifest no-cache／Cron、业务、数据库、权限、SW及通知全部保持。
- 独立Pillow解码、尺寸／哈希／帧像素／无EXIF或XMP检查通过；512输出绿色主体最大中心半径为边长37.96%，在40%安全圆内，圆形／圆角／安全圆视觉检查通过。Node相关15/15、Chrome／WebKit各2轮构建静态引用／解码／刷新、Production配置TypeScript／Build及diff检查PASS。应用主包与发布前Production逐字节一致；已有大包提示保持，225项旧React替身失败仍为遗留，本轮不重跑无关全量。
- 最终diff审查PASS，仅v3原图／6派生图／index／Manifest及3治理文件共12文件，不删旧资源。证据和实际Source／部署状态／正式资源／响应头／post-push freshness以 `/private/tmp/calendar-pwa-branding-v3-release/RELEASE_RECEIPT.md` 为准，不预写部署成功。预览为 `/Users/wp/.codex/visualizations/2026/11/15/01a1debb-4acf-7bf0-853f-4aee3640af01/pwa-icon-v3-preview.png`；发布后停在手机PWA人工验收，不驱动真实登录会话，不更改通知订阅、不清站点数据。已有图标可由系统延迟更新。

## 2026-11-16 — PWA 品牌图标 v2（最终审查通过／发布授权）

- 用户确认 `assets/branding/shared-life-pwa-icon-v2.png` 并授权本轮Commit／正常Push／Vercel Production。保留1254×1254、不透明sRGB原图，SHA-256 `4a8677a3e566a3f3e75d7b87d094af07c56bdc722086d742488a5bf738276598` 未变；沿用已有Sharp 0.35.5／Lanczos3整图等比缩小为16／32／180／192／512 PNG及16／32帧ICO，不调色、不裁切、不单独缩放主体或修改设计，无新增依赖。原图一并版本管理。
- 仅更新index的Apple／Favicon与Manifest两项src，新6个派生资源带内容哈希前8位。上一版原图／PNG／ICO及旧SVG保留；Manifest URL、name／short_name、start_url、无显式id／scope状态及其他字段、Vercel Manifest no-cache／Cron、业务、数据库、权限、SW及通知全部保持。
- 独立Pillow解码、尺寸／哈希／帧像素／无EXIF或XMP检查通过；512输出绿色主体最大中心半径为边长37.96%，在40%安全圆内，圆形／圆角／安全圆视觉检查通过。Node相关15/15、Chrome／WebKit各2轮构建静态引用／解码／刷新、Production配置TypeScript／Build及diff检查PASS。应用主包与发布前Production逐字节一致；已有大包提示保持，225项旧React替身失败仍为遗留，本轮不重跑无关全量。
- 最终diff审查PASS，仅v2原图／6派生图／index／Manifest及3治理文件共12文件，不删旧资源。证据和实际Source／部署状态／正式资源／响应头／post-push freshness以 `/private/tmp/calendar-pwa-branding-v2-release/RELEASE_RECEIPT.md` 为准，不预写部署成功。预览为 `/Users/wp/.codex/visualizations/2026/11/15/01a1debb-4acf-7bf0-853f-4aee3640af01/pwa-icon-v2-preview.png`；发布后停在手机PWA人工验收，不驱动真实登录会话，不更改通知订阅、不清站点数据。已有图标可由系统延迟更新。

## 2026-11-16 — PWA 品牌图标适配（最终审查通过／发布授权）

- 按用户确认原图 `assets/branding/shared-life-pwa-icon.png`（1254×1254、sRGB、不透明）等比缩小，原图 SHA-256 `500532bc53a703a84d120901772b3009712b4f95a88570d767cdd065b7bda7cd` 保持。使用已有宿主 Sharp 0.35.5、Lanczos3，不安装或新增项目依赖；不裁切、调色、重绘或预切圆角。生成192／512 PNG（any maskable）、180 Apple Touch PNG、16／32 Favicon PNG及含16／32帧的ICO，文件名带各自内容哈希前8位。
- 仅更新 `index.html` 图标链接、Manifest icons，以及 `vercel.json` 中仅匹配 `/manifest.webmanifest` 的 `Cache-Control: no-cache`（允许缓存但要求重新验证）。原 Manifest URL、无显式 id／scope 状态、start_url、name／short_name、主题、SW scope及其他安装身份配置保持；旧SVG保留、Cron不变。没有修改业务、数据库、权限、通知或Service Worker逻辑。
- PNG尺寸／色彩／哈希／无EXIF或XMP检查通过；Pillow独立解码全部6文件，ICO两帧与相同尺寸PNG解码像素相同。绿色主体最远约为边长32.93%的半径，处于40%安全圆内；圆形、圆角及安全圆预览人工视觉检查通过。原图自然留白完整保留。
- Node相关测试15/15、Chrome／WebKit各2轮构建静态引用／解码／刷新检查、TypeScript／Vite Build、diff检查通过。浏览器检查隔离于127.0.0.1:5175，不执行应用JS或真实登录；静态验证不代表iOS／Android安装或线上缓存验收。既有大包提示保留，225项旧React替身失败仍为遗留，本轮无业务修改，未重跑全量。
- 核验记录在 `/private/tmp/calendar-pwa-branding/`，遮罩预览为 `/Users/wp/.codex/visualizations/2026/11/15/01a1debb-4acf-7bf0-853f-4aee3640af01/pwa-icon-preview.png`。发布后已有安装图标更新由系统控制，iOS不保证立即替换；不清理站点数据、不注销SW或改变通知订阅。实现阶段仅本地，无外部项目或秘密文件操作。用户随后明确授权最终确认的品牌原图一并纳入版本管理，并完成Commit／正常Push／既有Vercel Production。最终diff审查PASS，无其他业务变更；实际Source、部署状态、静态资源／Manifest响应头及推送后只读状态审查记录于 `/private/tmp/calendar-pwa-branding-release/RELEASE_RECEIPT.md`，不预写部署成功。完成后停在手机PWA人工验收，不提前关闭。

## 2026-11-15 — 回顾上一份计划持续显示修复（最终审查通过／发布授权）

- 用户确认最小方案后实施。根因：`ReviewDetailPage` 同时以 `justCreated` 限制参考内容的查询与渲染；历史重进及刷新导航恢复为 false，导致参考消失。移除两处限制，保留新建自动编辑行为。
- 每次详情读取成功、窗口聚焦或日期更正后，复用 `readPreviousPlan()`／`get_my_previous_review_plan(p_review_id)`。仍以当前回顾 ID 定位同空间、日期紧邻上一篇的本人计划，不查“最新一轮”、不跳过空计划、不复制到草稿；原请求过期保护、空态与重试保持。无 UI 样式、生命周期、保存、数据结构、RLS 或 RPC 改动，无依赖增删。
- TDD：新增 WebKit／Chrome 4 项测试修复前因参考区缺失失败，修复后通过。相关 Node 76/76、回顾 UX／填写冲突浏览器 45/45、TypeScript／Vite Build、脚本语法与 diff 检查通过。全量 Node 900/1125 通过、225 失败；临时目录内未修改 HEAD 基线同样 900/1125、同名 225 失败，均为既有 React 测试替身 `lazy is not a function`，无新增失败，未扩大范围修复。
- 代码／安全复核未发现本次阻断项：查询仍经详情可访问性检查、RPC 调用前后身份校验及既有请求过期保护；无客户端参与者参数、新权限或持久化路径。复核历史日期定位、双方只读／独立填写、保存及冲突流程。跨设备以独立浏览器上下文和模拟服务器已保存内容覆盖；刷新夹具使用 sessionStorage 模拟服务器草稿持久化，不向业务引入本地草稿存储，也不承诺恢复未保存输入。真实账号／设备功能尚未验收。实现阶段未 Commit／Push／部署；本轮用户现已明确授权正常 Git→Vercel Production 发布，最终 diff 审查 PASS。225项既有失败按用户要求只记录遗留。正式公开构建目标及原 RPC 存在／匿名拒绝已核验，无后端写入；Production 配置构建通过。实际 Source、部署状态、资源比对、回退基线及只读 post-push freshness 记录于 `/private/tmp/calendar-review-plan-release/RELEASE_RECEIPT.md`，不预写成功。发布后停在真实 App 人工验收检查点。

## 2026-11-09 — 账号注销 Production 正式开放

- GA 提交 `aa1346c` 已推送 `main`。生产应用准备 RPC 补丁后，清除试点名单，先开启 Edge，再开启数据库受理。回读确认 Edge 新受理为 `true`、试点名单变量已移除，DB 为 `enabled=true`、`allowed_user_ids IS NULL`。
- Vercel Production `8i3sakL6DYDAmLWs8RbSp3a6VD4e` 为 Ready，正式域名实际加载全局入口构建，仍要求登录身份。生产 Edge 拒绝匿名注销请求（401）及无凭据 Worker 请求（403）。试点任务仍为 `completed`，两个 Cron 最近均运行成功，Vault 唤醒条目存在。
- 邮箱验证、共享空间所有权检查、最终确认和共享数据权限已通过隔离测试。真实 Production 注销邮件投递及涉及共享数据的真实注销仍未验证。

## 2026-11-09 — 账号注销正式开放准备

- 新增前向 SQL 补丁，将准备 RPC 的 NULL 名单行为与最终受理对齐。默认关闭、空名单拒绝、显式名单、账号锁、会话和 ACL 保持原有约束。前端与 Edge 已支持全量配置，复用 OTP、Owner 转让、最终确认、Worker 和回执。
- 隔离验证通过。Production 只读确认仍为关闭的试点状态，DB 与 Edge 名单一致、既有任务完成，两个 Cron 最近成功，Vault 条目和私有 wrapper 存在。正式产物仍是已验收的关闭全量入口构建。开启顺序及紧急关闭见 runbook。

## 2026-11-09 — v0.1.21 最终治理收口

- 本轮开发和账号 A 的真实 Production 注销试点 CLOSED / PASS。邮件修复代码及测试已随 `1ff994e3` 推送 GitHub main。试点完整验收覆盖最终页面、回执、Worker、Auth 和相关私人数据清理。
- Vercel 前端沿用已验收的 `ba5c3d3` Ready 部署。`1ff994e3` 只改 Supabase 文件、测试和文档，前端构建输入一致。未见该 SHA 的新 Vercel 部署记录，原因未确认。Supabase Magic Link 模板及 `account-deletion` v6 已独立发布，后续只读验收通过，Edge 为 ACTIVE、JWT OFF，Worker、Cron 和 Vault 正常。
- DB 与 Edge 双受理关闭，A-only 名单保留，普通用户尚未开放。真实 Production 注销邮件发送及共享数据的真实注销场景未验证。本地与线上邮件主题差异保留，postflight 诊断粒度继续列为低优先级工具改进项。

## 2026-11-09 — v0.1.21 账号注销试点与邮件模板收口准备

- 账号 A 完成真实 Production 永久注销。用户确认前端、回执、Worker、Auth 及相关私人数据清理通过。该试点未验收涉及共享空间、共同内容和历史回顾的真实注销后保留场景。试点结束后 DB 与 Edge 双受理关闭，A-only 名单保留，唯一试点任务为 `completed`。
- Magic Link 模板沿用 Production 原结构、品牌、主题及验证码，仅为精确注销 Redirect URL 增加用途文案。Production 已回读确认正文 SHA-256 为 `56e80d3c69a4ff52a3af5ca8063c0c738dfcf9e10dab666b20c285e3ce397e65`，主题仍为 `Your Shared Calendar verification code`。Supabase `account-deletion` v6 ACTIVE、JWT OFF，五个部署文件逐字节匹配。
- 发布脚本最后的合并断言曾报不匹配，执行时的逐项快照未保存，具体差异无法追溯。随后独立只读验收通过，确认正文、精确 Redirect URL、双受理及名单、Cron 1/2、Vault 和 Worker 正常。脚本的诊断粒度列为低优先级工具改进。邮件文案经隔离 Auth／Mailpit 验证，真实 Production 注销邮件发送尚未执行。
- 仓库 Magic Link 主题仍为「你的登录验证码」，用于本地 Supabase。直接对 Production 执行 `supabase config push` 有覆盖线上英文主题的风险，需作为独立配置变更审查。Git `main` 推送将触发 Vercel Production 构建，本轮准备待提交范围，未 Commit、Push 或重新部署。

## 2026-11-08 — 账号注销单账号试点／仅本地

- 按用户决定以原计划注销的账号 A 为唯一真实 E2E 目标，B 保留用于核验共享数据。全局入口保持关闭，新增公开构建配置 `VITE_ACCOUNT_DELETION_PILOT_USER_ID`，只匹配 A，独立状态核对和回执能力保留。最终确认页补充备份、审计、日志与无法远程收回的副本提示。
- 增量 SQL 补丁在现有账号锁之后、写入准备记录之前校验 DB 受理和明确名单，NULL/空名单拒绝。现有 RPC 授权、OTP、正式受理和 Worker 删除流程不变。历史补丁保留，验证见 TESTING。
- 既有 Production 暗发布人工验收记录保留。本轮仅本地修改及自动化测试，未配置 A UUID、未改 Production、未 Commit/Push/Deploy。v0.1.21 不变，Production 试点及正式开放分别待授权。

## 2026-11-08 — Production 暗发布人工验收

- Vercel Production 自动部署成功。Source SHA `6bc5b6151a834a58d38f4e62b81f58b616abd2ac`，Deployment ID `FW8xahANz1TCiAZt4QVQaHzBM2MJ`。正式域名新版产物指向既定 Supabase 项目，保留账号状态核对与回执能力。
- 用户确认 **Desktop Production E2E：PASS**、**Mobile PWA Production E2E：PASS**。原有功能正常，账号注销入口隐藏。沿用发布后只读复核：Edge 和 DB 双受理关闭，两侧未配置 allowlist，注销任务及已受理任务均为 0。
- 合成账号测试尚未开始。最终确认文案须先说明平台备份和日志边界，并确认受控前端的访问方案。仅允许另行授权的合成账号和合成空间，Edge/DB 必须采用同范围的明确 UUID 名单。
- 正式版本仍为 v0.1.21，本次范围未 CLOSED。本轮仅同步治理与审查，无业务代码或 Production 配置变更，无 Commit、Push 或部署。

## 2026-11-08 — 账号注销后台验收收口／前端暗发布预检

- Production P1～P5、account-deletion Edge 暗部署、Worker Secret、Vault、`private.wake_account_deletions()` 权限及手动空跑均 PASS。手动空跑请求 68457 为 HTTP 200 / idle。
- **WORKER_WAKE_CRON_PASS**。唯一注销 Cron `account-deletion-every-minute`（job ID 2，`* * * * *`）两次自然调度为 succeeded：北京时间 15:53（run 68486 → request 68487）、16:00（run 68500 → request 68501），均 HTTP 200 / `{"status":"idle"}`。原提醒 Cron job ID 1 配置未变、运行正常。Edge 与数据库双受理关闭，Edge 未配置 allowlist、数据库 allowlist 为 NULL，注销任务与已受理任务均为 0。
- **FRONTEND_DARK_RELEASE_READY** 仅指本地：53 项 Node、44 项 Chrome/WebKit 模拟浏览器、TypeScript 和暗发布构建通过。前端尚未正式发布或由用户在真实登录浏览器/PWA 验收。最终确认文案须在合成账号测试前补齐平台备份与日志边界。
- 用户已在 Vercel Dashboard 核验连接的 GitHub 仓库为 `ping177/cross-platform-shared-calendar`，Production Branch 为 `main`，Push 到 main 自动部署。仅 Production 的两个 Config 变量为 `VITE_ACCOUNT_DELETION_RUNTIME_MODE=production`、`VITE_ACCOUNT_DELETION_ENABLED=false`，`VITE_SUPABASE_URL` 和 `VITE_SUPABASE_ANON_KEY` 已配置。
- 既有只读证据显示 GitHub main 与本地 origin/main 均为 4b1032e，最新成功的 GitHub Production 部署记录 7565048535 同 SHA，正式别名公开产物指向预期 Supabase 项目。治理记录同步清除上一轮 Vercel 配置阻塞，保留部署后 Source 和正式别名核验。待推送范围包含前后端，Git Push 与其触发的 Production 暗发布需另行授权。
- 前端仍未 Push 或暗发布，真实登录浏览器/PWA 人工验收及合成账号完整注销闭环均待办，正式开放另需授权。正式版本仍为 v0.1.21，本次范围未 CLOSED。本轮仅治理文档，无业务代码或 Production 变更，无 Push 或 Deploy。

## 2026-11-06 — E4关闭与Production模式最小本地准备

按用户E4返回event_trigger/owner/事件标签/无public CREATE及包装提示关闭调查，未新增E5/E6。固定HTTPS项目/CORS的Edge模式与verify_jwt单函数配置本地准备；新受理默认关闭，work/receipt/cancel独立。核对直调RPC发现仅Edge开关不足，P3/canonical加owner-only唯一受理配置行及持锁检查，默认false并支持合成UUID限制，不改删除算法/空间权限。前端正式运行与入口分离保持Root/回执/历史标记，不改布局。真实本地17项、828 SQL/28并发、31 Node/44浏览器/类型/Build通过；隔离测试转发/文件名修正后重跑，不放宽保护。runbook列五patch与Edge/Secrets/Cron/前端顺序/停止条件。正式v0.1.21/f259f0d，旧修改保留，无Production/真实账号/凭据或其他项目变更，无安装依赖、Commit/Push/Deploy。


## 2026-11-06 — P2精确历史兼容／E1–E3证据收口

使用已有隔离runner先复现历史baseline drift RED，再仅为P2两签名各增加已核实历史MD5 OR分支，canonical/运行时/其余patch不变。runner增加历史定义路径和两函数未知注释版本原子拒绝，历史/canonical各794 SQL/28并发/2隔离及fresh/upgrade ACL一致。Docker首轮沙箱权限失败不当RED；正常权限仅缓存无网络自有tmpfs容器完成，已清理。解释E1起表过滤与E3无view，Dashboard schema名单补足scope；rls_auto_enable仍缺返回类型/事件绑定，仅追加不执行该函数的E4元数据。报告/TESTING/PROJECT_STATE及必要合同说明已更新，保留全部旧修改，正式v0.1.21/f259f0d，无Production/真实账号/凭据读取、其他项目文件修改或Commit/Push/Deploy。


## 2026-11-06 — Production Catalog Evidence Review / Migration Compatibility HOLD

用户已执行Q1–Q5并提供摘要；不再把旧超时当当前阻塞。只读本地提取函数体MD5，Production两实际值精确匹配v0.1.10历史patch，canonical差异仅空白排版，P2后版本另有账号断言；现有P2仍严格拒绝，未修改patch/白名单。官方最新pg_net资料明确平台默认PUBLIC授权、不支持项目自行改平台表grants/RLS；修正旧队列ACL门禁，改核实际Data API、包装RPC/view与LOGIN信任链。新增E1–E3仅metadata补充，不输出源码/请求头/Secret。报告/SPEC/覆盖/PROJECT_STATE更新，所有原修改保留；无Production调用/写入、无业务代码/其他项目/密钥或用户行读取，无Commit/Push/Deploy。


## 2026-11-06 — Production catalog查询拆分／等待Dashboard反馈

审查旧查询无业务写入；本轮进一步收窄为Q0及六条独立catalog SELECT，移除大聚合中的多域耦合、SET/事务控制与bucket/Cron/迁移配置表取行。保留16个阶段摘要及缺对象安全的有效ACL查询，新增CATALOG_MANUAL_GUIDE。先SELECT 1；失败即停止，仅看健康/资源/平台状态，不改配置。未重试Supabase远程通道；公开文档读取因本机代理不可达失败，不当数据库证据。未取得catalog，五patch适用性NOT VERIFIED。保留HEAD f259f0d和所有已有未提交文件，无业务代码/其他项目/Production变更、密钥或用户行读取、Commit/Push/Deploy。


## 2026-11-06 — 前端本地Commit与Production只读预检

按授权精确暂存已审查31文件，建立f259f0d503b8a4ff9666c4a87f715952585b5677（feat: add account deletion frontend locally），提交后clean；相对本地origin/main为2/0，未fetch/Push。Node42/42、Build/diff通过；未重复真实删除/全套测试。随后仅新增本地预检报告、元数据只读SQL及必要治理更新，保持未提交。

只读GitHub main与最新成功Production记录均4b1032e，公开别名仍旧JS/SW；不可变部署URL跳转vercel.com/login，不当应用核验。Supabase functions/secrets/projects及显式READ ONLY catalog查询全部有界超时；不宣称线上对象不存在或已适用，不读取业务行/凭据。Vercel控制面无可靠授权入口，实际Source/自动规则未核验。报告明确五patch次序、旧客户端兼容条件、网关/内部身份、Vault/pg_net请求头ACL及本地模式/共用开关的上线阻塞；本轮不修业务或配置。

PROJECT_STATE已更新为PRODUCTION_READINESS_REVIEW/HOLD，Version Index/正式v0.1.21保持。无Production写入、账号创建/删除、Push/Deploy；不安装依赖、不读.env或提取/输出密钥、不改其他项目文件。停止等待审查，后续先补只读证据，再单独授权最小上线适配。

## 2026-11-06 — 前端本地里程碑核对／只读预检获授权

用户/ChatGPT已接受前端阶段，明确授权31文件限定本地Commit `feat: add account deletion frontend locally`。核对Git diff、未跟踪来源、密钥模式、canonical/forward块及44浏览器/真实Auth集成既有记录一致；必要Node42/42、Build/diff复核通过，不重复完整测试或启动删除。PROJECT_STATE已更新已接受与只读预检Next Action，版本/Version Index不变，Production未部署。只暂存已审查清单，不Push/Deploy；之后的只读预检报告独立保留本地。

## 2026-11-06 — Account Deletion前端本地闭环／待审查

后端已按用户明确授权本地Commit 7bc144f（39份限定文件），未Push/Deploy。其后增量前端保持未提交：复用UI v2账户/导出/空间管理，说明/跳过导出、Owner核对/原转让、OTP、最终同意、Root隔离/短期回执恢复、完成清理及可靠历史身份。正常账户页面布局保持，可选返回文案默认不变。两个必要窄RPC解决未受理撤销与Review参与者范围标记；旧后端算法/权限模型不重做，Edge仅补本地CORS。

真实合成浏览器、SMTP自然过期/重发/重放、原空间转让、关页后Cron及Auth删除后重开/Review标记通过；模拟组件与真实API证据分开。42 Node、44浏览器（注销26/邮箱4/导出14）、Build/cached Deno/语法/diff通过，命令与限制见TESTING，安全合同见覆盖报告§10。实际查看确认/处理中截图。原后端四补丁与治理证据保留。最终审查补充跨账号未知请求不得撤销/丢弃旧回执、固定session的Edge cancel、无回执不误称未完成、无效响应中文提示及只清理绑定账号偏好。

FRONTEND_READY_FOR_REVIEW仅本地，正式v0.1.21/Version Index不变。PROJECT_STATE已同步，停止等待ChatGPT与用户审查；无第二Commit、Push/Deploy、Production/真实账号操作或新依赖。只有测试临时桥/容器/图片在项目外，自有资源清理；不读取/输出真实凭据、OTP/JWT/回执。

## 2026-11-06 — 后端本地里程碑检查通过／前端获授权

用户/ChatGPT已接受本地后端阶段，授权39文件限定Commit `feat: implement account deletion backend locally`。逐项核对来源/文件类型/密钥模式、canonical与patch、53真实服务/822 SQL/28并发/121 Node/Build证据，均一致；无缓存/容器产物/真实凭据。PROJECT_STATE已更新本地已接受、前端Next Action及未部署Production边界，Version Index不新增版本。按明确清单暂存，不Push/Deploy；前端实现另保持未提交待审查。

## 2026-11-06 — Final Execution & Offline Recovery／本地待审查

在用户新授权内追加execution patch/canonical块和既有专用Edge执行模块：固定已受理job、随机租约/代次、分阶段Storage API清理/复查、复用Personal事务、Auth hard delete及独立不存在确认、严格completed、短期状态回执、退避/needs_attention与owner-only恢复。原审计/barrier/trusted算法保留；原清理函数service直调已收紧为租约包装，不用owner运行时凭据。普通Personal与Shared/Review权限不变。

真实缓存Cron/Net/Vault在自有隔离栈通过；发现并修复实际owner grant/revoke及pg_net待发Authorization头可被应用角色读取的本地配置问题，以实际ACL断言拒绝无效REVOKE。Edge Auth删除后SIGKILL，真实90秒租约到期后双Cron在无用户/PWA时继续完成。精确职责/平台边界见覆盖报告§9，53真实服务、SQL822/并发28/隔离2、Node121、类型/Build及检查命令见TESTING。fresh/upgrade结构/ACL一致；Shared整行、头像字节、Review历史权限保持。

FINAL_EXECUTION_READY_FOR_REVIEW仅本地后端阶段，不是CLOSED或Production PASS。原33个未提交路径保留增补；只删除本轮隔离栈新建合成Auth/文件，所有自有资源清理。无UI、新依赖、Production、真实secret读取/输出、Commit/Push/Deploy。PROJECT_STATE已同步，正式v0.1.21，停止等待用户与ChatGPT审查；下一阶段和Production仍需单独授权。

## 2026-11-06 — Trusted Acceptance & Personal Cleanup／本地待审查

在已有状态/屏障上追加trusted patch和canonical对应块：同UUID/原session/意图的真实Email OTP许可、原子受理及受限NOLOGIN Personal业务清理。普通Personal保护保留，Shared按原生命周期清理本人归属/成员/指派，其他共享内容及Review正文权限不动；失败整笔回滚。修正accepted重放持账号门闩等job的潜在锁环，不改变Space锁顺序。默认关闭、仅本地HTTP后端的专用Edge草案，无正式入口/部署配置。

验证：真实本地SMTP/Auth/PostgREST/Edge升级54＋fresh7＝61项；SQL822＋28双会话＋2隔离检查；Node119/119；cached Deno、Build（既有chunk提示）、语法/diff通过。完整命令、真实/模拟分层及异常边界见TESTING，权限矩阵见覆盖报告§8。共享整行JSON、末尾故障15表回滚、重试/旧generation、Owner及历史参与者反向权限均有本地证据。原审计/barrier补丁与专项、通知Edge及既有测试指纹保持；25个既有路径保留增补。

结果TRUSTED_ACCEPTANCE_AND_PERSONAL_CLEANUP_READY_FOR_REVIEW，仅本轮范围。清理后processing/storage和business_cleaned_at，Auth/Storage仍未完成，无completed、Auth Admin删除、Cron/离线执行器、状态回执或UI。无Production、真实账号/文件删除、依赖安装、环境secret读取/输出、Commit/Push/Deploy；正式v0.1.21不变。PROJECT_STATE已同步，等待ChatGPT及用户审查，不继续实施下一阶段。

## 2026-11-06 — Storage Drain & Recovery Gate／本地设计待审查

仅新增Storage故障专项，复用真实隔离bootstrap；29项专项、17项头像Node及语法/diff通过。硬上传崩溃可留本地孤立blob，公开API无法发现，正确记录needs_attention而非完成；正常metadata失败、超时、删除崩溃及丢确认重试已有证据。官方自动清理说明与本地默认无持久队列/扫描的差异已分层记录，不推导上传硬上界。

按用户本轮授权区分应用对象清理/发布屏障与供应商底层生命周期，建议CROSS_SERVICE_GATE_PASS_FOR_LOCAL_DESIGN；完整注销/Production未完成。详见TESTING和覆盖报告§7。原24路径业务实现保持，更新五份记录及PROJECT_STATE；无业务SQL/前端/Edge变化，无新依赖、Auth删除、Cron、Production或Commit/Push/Deploy。测试自有匿名卷/容器/网络已清理，等待审查。

## 2026-11-06 — Account Deletion Cross-Service Integration Gate／PARTIAL

仅新增3个隔离测试文件及验证记录，原21路径业务实现未改。真实缓存Auth/PostgREST/Storage/两Edge入口112项HTTP与后置条件、Node113/113、Build/语法/diff通过；使用真实合成Session/JWT，外部Push为替身，不是OTP/PWA验收。结果和命令见[TESTING](./TESTING.md)，详细权限审查、版本、隔离及Storage方案见[覆盖报告§6](./ACCOUNT_DELETION_BARRIER_COVERAGE.md#6-cross-service-integration-gate--2026-11-06)。

Storage空列表与成功DELETE可同时存在在途blob；本地正常迟到提交被拒绝并清理，但崩溃/清理失败恢复及硬排空上界未证实，因此PARTIAL，不开始Slice 3、不开放受理/删除。初次CLI误拉新镜像后已中断，新增缓存保留；最终harness强制pull=never，仅用启动前缓存、自有内部网络/tmpfs并清理自有资源，现有业务库未启动或改写。未读项目.env/真实凭据、无Production/Auth删除/Commit/Push/Deploy；v0.1.21不变，PROJECT_STATE已更新，等待审查。

## 2026-11-05 — Account Deletion Slice 2内部状态/SQL屏障／PARTIAL

基线HEAD4b1032e、本地main/origin-main0/0；记录11路径SHA256，保留全部前轮成果，原审计patch/SQL/Tasks测试逐字未变，canonical旧前缀hash不变。新增独立状态/屏障forward patch与同体canonical块；详细入口/锁/权限清单见[覆盖报告](./ACCOUNT_DELETION_BARRIER_COVERAGE.md)。private job绑定user/request唯一身份，无OTP/JWT/邮件字段，prepare/accept/status不授予任何应用角色；completed本轮不可写入。仅新增账号restrictive policy/触发器及九个必要definer/eligibility补充，保留原Space/归属/参与者规则；新旧客户端不可借旧JWT继续SQL业务读写。

受理只更新private job，不持账号排他锁等Space/Push行；正常写共享门闩后重查，非READ COMMITTED读写失败关闭。提醒增加100用户一批的service-only预过滤，避免accepted接收者占满预算；测试推送getUser后和发送前caller-only复核。两个现有Edge仅本地源码改变，无部署；无新正式Edge/Cron或完整注销/Personal删除。

TDD先复现4项缺失合同及“仅RLS仍可经definer读/写”的入口失败。最终fresh/upgrade各59新屏障+338关联断言，共794 SQL PASS；28个真实双会话场景及2个非默认隔离检查PASS，113相关Node、两入口Deno cached-only类型、TS/Build/语法/diff PASS，既有chunk warning保持。测试harness修正合成邀请码大小写/升级样本作用域，未放松保护；public/private/Storage SQL夹具schema/ACL一致，补丁重放拒绝、安装不改业务行。每次只用自有无网络tmpfs容器并清理，不碰原本地业务库/Production。

状态PARTIAL：Auth/claim仅SQL模拟，Storage最小SQL夹具及拦截fetch不是真服务E2E，实际角色/隔离/在途blob与signed URL尚未验证，旧头像URL有既有有效期。本轮禁止开放受理/删除入口，不把内部owner调用当OTP可信证明；Personal专用删除、完成/自动恢复仍待后续。PROJECT_STATE与必要治理更新，正式v0.1.21不变；无真实数据删除、秘密主动读取/打印、外部项目文件变更、依赖安装或Commit/Push/Deploy。停止等待审查。

## 2026-11-05 — Account Deletion Slice 1：审计子集本地验证／PARTIAL

基线4b1032e、main与本地origin/main一致0/0；六份未提交设计/治理内容和指纹先核对保存，修改记录前仍逐字一致，未覆盖前轮工作。用户本轮仅授权本地SQL/测试及必要记录，不授权Production/Git发布。canonical仅四行创建者FK定义改为不可变UUID快照，新增独立forward patch；扫描public全部九条Auth/Profile FK，保留五条活身份引用，未知依赖/动作漂移/重放拒绝。无RLS、Trigger、RPC、grant变更，无状态表/执行角色/清理入口。

已复现两项baseline语义RED：审计FK仍存在、退群创建者Profile删除会级联丢Shared Task。最终隔离fresh/upgrade各44专项+294关联回归，共676 SQL断言PASS；包括双方Review完整正文/identity/revision、后来成员与新Owner拒读、Shared Task全行/日程/清单关联/重要日保留、历史创建者Auth SQL stub删除及后续系列派生、空/非空Personal保护、现有Owner/生命周期回归。迁移前后15表测试数据指纹保持、仅四FK DDL差异、fresh/upgrade public schema+ACL一致，未知FK与重放拒绝。48相关Node、TypeScript/Build、Python AST/Node语法与diff通过，既有大chunk提示保留。具体命令和未验证范围见TESTING。

测试先恢复本机Docker Desktop，仅用已缓存17.6.1.127镜像运行无网络/端口/bind mount的tmpfs随机容器；未启动/写入原Supabase业务库，无下载/安装依赖。初始化UTF-8与pg_dump对象标题比较问题在harness中修正，未放松数据库保护；每次临时容器均清理。没有Production或真实账号/空间/文件操作、主动读取/打印.env或密钥；Build仅使用既有配置。

完整Slice 1为PARTIAL：Personal专用删除依赖尚未建立的可信accepted授权，不用fixture假冒可用授权、不提前开放例外。本轮明确停止于安全边界，规格澄清依赖顺序；专用删除正向、真实Auth/Session/Storage、屏障/并发及自动恢复NOT VERIFIED，未自动实施Slice 2。PROJECT_STATE/规格及必要治理已更新；版本v0.1.21不变，未Commit/Push/Deploy，等待用户与ChatGPT审查。

## 2026-11-05 — Account Deletion Design Freeze／仅文档

基线4b1032e1924ee64d6f7f5faa24f36ec7af831161，本地main/origin-main相同、ahead/behind0/0、开始clean；未重新联网核验远端或Production。前轮READ_ONLY_COMPLETE与本轮用户正式决策为输入，未重复完整调查。新增[ACCOUNT_DELETION_SPEC](./ACCOUNT_DELETION_SPEC.md)，记录已冻结产品规则、数据保留/删除边界、同UUID OTP、服务端接受不可逆点、受限Personal清理、四类创建者UUID快照候选迁移、账号屏障、分阶段事务、最小Cron/Edge持久恢复、严格完成判定、四个未实施Slice及独立Production门禁。

同步DECISIONS/BACKLOG/TESTING与PROJECT_STATE当前状态/Next Action/交接；不改Version Index或下一版本号。产品规则已冻结，技术设计待审查/本地验证，Production安全性NOT VERIFIED，功能NOT IMPLEMENTED。数据导出已验收关闭、历史Review反向权限真实验收未验证、旧暂缓项保留。

本轮只改六份docs文件，无业务代码、SQL/RLS/Trigger/FK、依赖、Auth配置、部署资源或Production变化；未读取/打印.env或密钥，未操作真实账号/Storage，未Commit/Push/Deploy。docs-only执行git diff --check与相对文件链接/范围核对；不运行Build或会创建账号/修改数据库的测试。状态DESIGN_READY_FOR_REVIEW，完成后停止，等待ChatGPT与用户审查。

## 2026-11-05 — 数据导出Governance Closeout

个人/共享Space ZIP生成→文件App保存→解压/12类CSV、中文文件名/表头、Numbers阅读和最终页面交互已获用户确认。验收Source feb729c8608b30f6d714e8a7d037fed39ff83a16，按该范围CLOSED / ACCEPTED。历史回顾参与者RLS真实多账号反向验证仍NOT VERIFIED，不因共享导出成功记为PASS；其他未明确执行边界保持TESTING的证据分层。

本轮仅治理文档，不改业务/格式/后端/真实数据，不重跑代码测试或创建新版本。Git/Production元数据核对原Source成功；用户后续明确允许Git自动触发同应用产物部署，授权继续正常Push；不主动创建部署或修改配置。必要diff/范围/Push Gate检查按实际执行记录。

下一优先项：用户自主注销账号的设计与安全调查，尚未开始；本轮不实施、不删除账号或记录。正式v0.1.21及format_version=2不变，下方旧等待验收/发布记录为历史。


## 2026-11-04 — 导出短说明正式发布授权

用户授权仅三个既有文件Commit/Push/现有Vercel自动发布；基线a2b7f73无分叉，仅页面说明一行变化，ZIP/CSV/权限/操作不改。Chrome/WebKit2/2、375/390布局、TypeScript/Build/diff复验通过。正常Push Gate与实际部署Source/21资源/未登录验证、Post-Push Freshness见/private/tmp/calendar-export-copy-release/RELEASE_RECEIPT.md，不预写成功。不改正式v0.1.21或后端/真实数据，不提前关闭全部验收。

## 2026-11-04 — 导出页面说明压缩（仅本地）

用户报告真实iPhone PWA导出成功，并在电脑Numbers确认CSV字体显示一致，CSV无需修复。本轮基线a2b7f73、起始clean，仅将DataExportPage长说明替换为“选择空间，导出你有权访问的数据。”，沿用原样式/间距；不增加说明按钮或弹窗。状态、错误、容量提示及所有操作不变，详细权限/非事务/容量/不可恢复说明仍在原ZIP README，CSV/映射/格式/读取器均无改动。

既有Chrome/WebKit定向2/2通过，375/390截图已实际查看，选择区随说明缩短上移，无额外占位或不合理间距；TypeScript（tsc -b）/Build/diff-check通过，原大chunk提示保持。证据/private/tmp/calendar-export-copy/。仅源码一行及必要治理记录，未提交/Push/Deploy，不改Production或其他项目，不读取真实业务/密钥。

## 2026-11-04 — 中文导出UX发布授权

用户授权当前17文件限定Review、Commit/正常Push与现有Vercel自动Production，未授权后端/真实数据操作。Fetch确认40e57c5无分叉，17/17前轮指纹一致；中文12CSV/102字段及manifest格式2完整，保存/取消/技术失败/按需备用和更新重读逻辑无阻塞。必要Node15/15、Chrome/WebKit14/14、独立ZIP回读、TypeScript/Build/语法/diff复验通过，既有大chunk提示保持。版本v0.1.21不变，无依赖/读取器/Schema变更。

实际Push/部署Source/公开21资源、未登录页面及Post-Push Freshness见/private/tmp/calendar-export-ux-release/RELEASE_RECEIPT.md，不预写成功。新UX/中文ZIP/Numbers或Excel由用户正式iPhone验收，不记CLOSED/ACCEPTED。旧个人格式1真机成功仅保持原范围，不启动账号注销。下方本地未授权记录为历史。


## 2026-11-04 — 数据导出两项操作最后收口（仅本地）

用户认可整体UI，只要求“更新导出文件”和备用下载按需出现。核对40e57c5及前轮17/17工作区指纹，无回退/覆盖；仅改导出页和对应浏览器测试，保留中文12文件/102列格式2及读取器。更新重新读最新授权业务数据，既有File保存/分享只复核权限；备用“直接下载 ZIP”仅无系统分享能力或技术失败时出现，主动取消不触发。失败保留重试，分享成功和旧结果失效清理对应标记，URL/账号/选择/导航保护保持。

目标Node15/15、Chrome/WebKit14/14、独立Python最新ZIP/中文字段回读、375/390渲染、TypeScript/Build/语法/diff通过；新DOM测试先红后绿。实际比较多次分享同一File且不重读业务表，更新读取到新标题并撤销旧URL。详情见TESTING最新节。无新功能/依赖/后端/Production或真实数据操作；格式/项目版本不变，未Commit/Push/Deploy，LOCAL VERIFIED / READY FOR REVIEW，完成后停止。


## 2026-11-04 — 数据导出中文格式／保存UI本地优化

用户报告已发布个人Space ZIP在真实iPhone PWA成功保存并解压，12类CSV存在；本轮授权中文文件名/表头及保存易用性本地优化，不授权Commit/Push/Deploy。基线40e57c5、clean。格式修订2独立于正式v0.1.21，新增12文件/102字段展示映射，CSV按业务优先列顺序、manifest保持原始name＋中文label和文件对应。读取白名单/查询顺序及全部原值/安全编码/权限/关联不变。

生成后突出“数据已准备好”和Space数/大小，隐藏完整技术文件名；主保存/分享、折叠备用下载、无分享直接下载、次级重新生成；复用同一能力检测，保存前权限核验/第二次用户手势、取消失败重试及失效清理保持。未另起风格或改相邻功能。README简洁解释中文文件/技术列、类型前缀、权限/时间/容量与不可恢复限制。

Node68/68、相关浏览器41/41、终稿直接23/23＋原账户8/8＋布局2/2、独立Python26文件逐格回读、TypeScript/Build/语法/diff通过。375/390/1024截图已实看；完整映射与证据见DATA_EXPORT_FORMAT/TESTING。无依赖/后端/全站样式变更，无真实业务读取/秘密输出，外部仅/tmp合成证据。格式2对旧外部解析器需要适配，已有ZIP不改；新UI/格式不宣称Production/真机PASS。治理已更新，LOCAL VERIFIED / READY FOR REVIEW，未提交/发布；完成后停止。


## 2026-11-04 — 数据导出正式发布授权

用户明确授权四Slices及必要治理记录正常Push origin/main并经现有Git/Vercel Production发布，不授权后端/真实数据/账号操作。起始HEAD5a46412、main ahead4/behind0/clean；Fetch及独立远端核对a48b938未变。32路径限定检查无敏感/临时导出或无关文件；应用源码与21份已测试Build指纹固定，Node66/66、浏览器39/39、TypeScript/Build/ZIP/语法/diff通过，生产依赖官方审计0。原镜像审计接口不支持，单次改用官方registry只读审计，不改配置/依赖。

仅补必要治理授权与稳定人工Next Action，不扩改业务/版本。实际Push、自动Vercel部署Source/URL、公开资源/未登录验证与Post-Push Freshness记录在/private/tmp/calendar-export-release/RELEASE_RECEIPT.md；不预写成功。用户真实登录/RLS/文件落盘/PWA容量仍待验收，不关闭导出、不启动注销。后端capability来源与匿名零行边界保持，后续遇认证类型/权限错误停止人工验收并反馈。


## 2026-11-04 — 数据导出 Slice 4独立本地收口授权

用户授权限定Review、必要本地修复与Slice 4独立本地Commit，不授权Push/Deploy/Production写入。17/17前轮指纹匹配；实际权限/分页/关系/失效/保存/格式Review无阻塞，仅补齐UI失败提示数字预算及ZIP README容量边界与分Space建议，回归先红再绿。复验Node66/66、WebKit/Chrome定向8/8、独立Python12类CSV、TypeScript/Build/语法/diff通过；既有完整浏览器39/39＋原账户8/8/布局证据保持。

Production公开配置与本地Build相符；28次不可能命中的anon零行GET/HEAD中11次成功、17次预期权限拒绝，无业务行/真实Session/私密凭据读取及任何写入。只确认部分API字段/JSON cast/空父过滤/零行count响应；受限7表、bigint/JSON实值、非空分页、真实RLS/Realtime及iPhone保存容量仍待用户登录态/真机验收。没有在线catalog或SQL检查，不把匿名拒绝当缺陷或认证PASS。

SLICE4_REVIEW=PASS，READY_FOR_RELEASE_AUTHORIZATION（仅申请后续授权）；保留8MiB读取/16MiB组装与单Space超限限制。治理正式v0.1.21不变，不新建版本或关闭Production。按授权保存本地检查点，SHA/工作区以live Git为准；不Push/Deploy。无其他项目修改，外部仅/tmp合成/脱敏验证产物，未主动读取/打印.env/密钥。下一步等待Push/Deploy授权。


## 2026-11-04 — Slice 3检查点／Slice 4完整授权范围本地完成

Slice 3限定review15/15指纹一致、核心24/24复验，无新增阻塞或敏感/临时产物，独立本地Commit 6f458ec208fe7ea3fd8559169cd37881c199ca77。Slice 4工作区实现Review可见父轮次→分批完整entries读取/复合身份/统一count postflight及原参与者关联；不读隐藏历史统计/不调用派生计划或特权RPC，不以Owner/模块开关越权。12类CSV全部接入，scope authorized-spaces、README/manifest/UI准确说明权限和非事务限制。格式字段/编码不改，旧阶段profile保留回归兼容；AbortSignal取消压缩worker，清除/重试保持。

Node66/66、直接浏览器39/39＋原账户8/8、布局复验2/2、独立Python26文件逐格回读、TypeScript/Build/语法/diff通过，375/390/1024真实CSS已核验。新增长历史/难压缩正文样本证实8MiB会限制部分多年用户，分Space可减轻但单Space超限仍不支持；计费无重复，现有内存放大与无iPhone证据不支持随意提高限额。保留8MiB读取/16MiB组装，详细数值与限制集中TESTING/DATA_EXPORT_FORMAT，不引入后台。

无新增依赖/正式版本/数据库/RLS/Auth/Edge/Cron/Production变更，无真实账号操作或数据接触，未主动读取/打印.env或密钥，外部仅/tmp合成验证产物。更新治理，Slice 4 LOCAL VERIFIED / READY FOR REVIEW，未Commit/Push/Deploy；Production cast/空in/RLS/Realtime及真实PWA/容量仍NOT VERIFIED。完成后停止，等待后续授权。


## 2026-11-04 — Slice 3 本地检查点 Review

按用户本轮授权限定复审15份文件，指纹15/15与前轮验证一致，核心Node24/24及diff-check通过。成员关系授权、完整分页、统一postflight、关闭模块历史、容量和账号清理无新增阻塞；未纳入真实数据、凭据或临时ZIP。保存为独立本地检查点，随后开始Slice 4；不Push/Deploy，真实RLS/cast/PWA仍未验证。

## 2026-11-04 — Slice 2检查点／Slice 3 LOCAL VERIFIED，未提交

限定review核对Slice 2的16份指纹与前轮一致，核心16/16复验；cached检查仅发现夹具末尾多空行，清理后通过。按用户明确授权独立本地Commit ee15fec017d1d561f86f77e29f489acd7437006f；无真实数据/凭据/临时ZIP或错误新增Production声明入库。随后Slice 3只留工作区，不Commit/Push/Deploy。

新增space-export读取器与直接Mock测试，复用原personal-export的分页/actor/列白名单原语；成员派生空间名单和所选ID核验，现有Session/RLS，无created_by归属过滤。10类表真实查询，不过滤enabled；清单/例外每100父ID分批、每批完整分页，空父集合也请求并核对0。bigint/JSON ::text无降级，合法NULL指派/未分组保留，按精确sort_order排序。所有Space读取后统一postflight再验资格；关系由复用组装校验验证。Review两表未查询/未实现。

DataExportPage本地多选，默认personal、全选/取消全选/零选禁生成；改选同步清旧ZIP。成员/Space通知刷新并取消旧操作，focus重验名单；Auth/导航/保存前保护与二次主动确认保持。白卡/标题/返回/右滑不变，原生checkbox20px沿用accent色，不改全站筛选器。scope=core-spaces，10类CSV/Space，Review not_included且无文件，README/UI/manifest明确非完整备份。

Node57/57；直接WebKit/Chrome37/37（19导出含容量＋14原保存＋4邮箱）、原账户8/8；TypeScript/Build/语法/diff通过。Python独立核验22文件双Space与空/分页/关联/格式/精度。移动端320/375/390无溢出，两引擎390截图已查看。主要新增测试包括低cap、501/1001各来源及子表、未授权ID/成员移除、关闭模块历史、NULL/大整数、缺数据/查询失败/容量失败；不跑全项目审查。

容量：10000合成条目原文7312066B、Chrome ZIP128904B，主线程JS堆before3236567B/采样peak53312775B/after16198274B（非完整浏览器/worker内存，不代表iPhone）。独立Node进程ZIP约128905B，heap before8379552B/afterRead30971416B/afterZIP51741152B、过程peak RSS197040KiB；含runtime/夹具，未测真实网络耗时。首次stdin --input-type=module基准与依赖worker执行模式冲突，普通.mjs独立进程完成；未修改生产worker。读取时精确CSV字节8MiB预算＋超长原文下界检查，最终组装16MiB；超限整包失败提示分Space，单Space超限明确本阶段不支持。

Review补强：前一Space在读取后一Space时新增记录的回归先失败，计数复核移到所有读取之后再通过，避免提前结束前一Space的检查。非事务同数量变化/通知延迟仍为边界。记录在/private/tmp/calendar-export-slice3-{node,browser,account-browser,build,postflight-red}.log，容量JSON和ZIP/截图仅/tmp，未入库；无其他项目修改、未主动查看或输出.env/密钥。无新依赖/数据库/RLS/Auth/Edge/Cron/Production变更，正式版本仍v0.1.21；完成后停于review。

## 2026-11-04 — Slice 2 本地检查点授权

用户授权Slice 2独立本地Commit及Slice 3本地实现，Slice 3不提交、不Push/Deploy。限定review核对16份文件与前轮指纹完全一致，导出核心16/16复验、diff-check通过；沿用既有49/38、Build及回读证据。成员来源、逐页核验、失效清理与not_included范围标记无新增阻塞。未纳入真实业务导出、凭据或临时ZIP/日志，测试源夹具按设计保留。Production/真机门禁保持未验证。

## 2026-11-04 — Slice 1检查点／Slice 2 LOCAL VERIFIED，未提交

Slice 1受限review核对18份指纹与前轮一致，核心12/12复验及staged diff-check通过，无真实业务/凭据/临时下载或错误新增Production声明纳入。按本轮明确授权创建唯一新本地Commit 9c3c237d96ad10e1e23d02bff0c3d0b5e7468816；不Push/Deploy。随后仅本地实现Slice 2，未提交。

新增personal-export读取器，无目标Space输入；从当前用户与实际成员关系交集定位唯一personal Space。显式字段、JSON ::text、稳定分页、每100事件ID读取例外且各批继续分页，复用completeRows，末尾精确count核验。压缩后/保存前重新核验权限；AbortSignal、revision、Auth/成员通知、恢复焦点及卸载清理，真实File/URL不持久化。账户增加有效导出入口，复用局部History/右滑和视觉；叶页惰性加载、导入失败可返回，原邮箱/退出handler保持。异步核验后用户确认保存，10秒确认过期需重新核验。

合同增加personal-calendar阶段覆盖，保留12类字段定义与编码，但只生成4类已读CSV＋README/manifest；其他表not_included，complete_backup=false，避免“空表即完整”误导。SQL/RLS/Auth/Edge/Cron/Production、依赖、其他模块无改动。

Node49/49（含读取分页0/500/501/1000/1001/37条cap、501例外分页、异常/账号/取消与原功能回归）；浏览器个人链路12＋Slice 1保存14＋邮箱4=30/30，原账户返回/视觉/退出8/8。Python独立回读读取器Mock ZIP、空/501日程ZIP，验证CRC、6文件、覆盖、原文/JSON大数与关联。Mock为合成输入，synthetic=false只是读取器输出协议；无真实数据接触。TypeScript/Build/语法/diff通过，移动端320/375/390无溢出，两引擎390截图已查看。日志/private/tmp/calendar-export-slice2-{node,browser,account-browser,build}.log，产物/private/tmp/calendar-export-slice2/browser/。

测试修正：WebKit大CSV触发ZIP worker，被原夹具拦截Blob请求；允许同源Blob后通过，未改生产ZIP worker逻辑。原手写React替身补齐已有useId与新增lazy/Suspense，并明确profile effect，不放宽操作断言。收尾review先复现权限失效后旧成功提示残留，再修复同步清除；迟到结果与下载失败重试已覆盖。

仍未验证Production JSON ::text/真实RLS会话/Realtime投递、iPhone standalone PWA或原生分享落盘；不得按Mock结果宣称可发布。保持版本v0.1.21及旧关闭结论，不要求用户真实登录验收。治理状态已更新；无其他项目修改，外部仅临时验证产物，未主动查看或输出.env/密钥。完成后停止，等待review与后续授权，不提交Slice 2。

## 2026-11-04 — 导出 Slice 1 本地检查点授权

用户授权将 Slice 1 单独本地 Commit，然后本地实现 Slice 2；不 Push/Deploy，Slice 2 不提交。针对性 review 核对18份文件与前轮指纹全部一致，核心12项复验通过、diff检查通过；没有新增格式阻塞，没有真实业务数据、凭据、ZIP或临时日志纳入仓库，保留既有54/14、Build与回读证据。合成夹具是有意保留的测试源文件，不是临时下载文件。Production cast与真机PWA仍未验证。后续仅个人Space日程/例外，阶段覆盖必须显式标记，不包装完整备份。

## 2026-11-04 — 用户数据导出 Slice 1／LOCAL VERIFIED／READY FOR REVIEW

用户明确授权仅本地格式合同、合成ZIP与保存验证；基线main a48b938、工作区干净，正式版本保持v0.1.21。阅读治理与真实Schema/查询/RLS；沿用三个已确认补充决策，不重启全项目审查。新增格式/组装/保存三份小模块、合成/DEV夹具与直接测试；既有App、账户页、权限/业务读取链路保持。详细可执行合同见DATA_EXPORT_FORMAT，不复制全字段到治理。

12类CSV字段与SQL对照，拒绝缺列/额外列；UTF-8 BOM/CRLF/CSV引号，NULL与空串及所有原文前缀可逆。文本text:/JSON json:/bigint int:/date:/time:保护原文、公式与类型；JSON保留原始文本，bigint拒绝JS number。安全Space目录、计数/身份/关联、回顾原参与者和历史对方、16MiB本地保护失败关闭。没有实际查询器，输入校验不冒称权限/分页已验证。fflate0.8.3精确新增，安装禁用scripts，lock仅新增该包、无无关升级；动态ZIP块不进当前主应用。

核心入口先缺实现失败后通过；最终新增12项＋相关既有42项，Node54/54；WebKit/Chrome14/14，真实Blob下载到临时目录后Python解压/CRC通过，原生分享只模拟API成功/取消/失败/重试。初次沙箱WebKit启动失败，受控本地执行恢复；初版夹具缺React默认导入导致启动失败已修正，macOS WebKit默认Tab跳过按钮改为显式聚焦＋键盘激活测试，没有修改应用业务或放宽业务断言。两引擎实际canShare ZIP能力为true，但未打开原生分享面板，不记系统保存PASS。

TypeScript含独立TSX夹具、Build、运行时npm audit（0漏洞）、diff检查通过。主应用19个Build文件与任务前SHA256逐一相同；只有DEV夹具构建按需产生fflate块11062B/gzip5486B。375/390布局与320无溢出、两引擎390截图已查看。日志/private/tmp/calendar-export-slice1-{node,browser,build}.log，产物与回读在/private/tmp/calendar-export-slice1/。不改其他项目；外部仅临时验证文件/已授权npm缓存，未主动查看或打印.env/密钥。

另外实际启动无env文件的固定5175 Vite DEV，两引擎真实访问夹具并下载ZIP成功，外部/业务请求0、pageerror0，结束关闭服务；回执在/private/tmp/calendar-export-slice1/dev-route.json。收尾review发现普通日程错误系列根的关联输入遗漏，补测试失败后修正；父链和回顾条目分组检查使用已有结果避免重复扫描。真实PostgREST bigint/JSON cast及iPhone standalone PWA（HTTPS、原生分享、存储到文件、取消/后台恢复）NOT VERIFIED，留后续独立授权。治理记录更新，没有新正式Version Index条目；不Commit/Push/Deploy、不改Production，完成后停于review。

## 2026-11-03 — 账户管理UI视觉范围正式关闭

2026-11-03 — **账户管理UI Follow-up CLOSED / ACCEPTED（视觉范围），USER_REPORTED_IPHONE_PWA_VISUAL_ACCEPTANCE=PASS**。用户在正式iPhone PWA查看最新Production后明确确认“我认为可以通过了”。已验收业务Commit为65c08749911ada567ca762c4a534a1e8188ff52e，Production部署7517726063成功、Source匹配及七项资源核验记录保留。v0.1.21已接受范围CLOSED / PASS、Slice 1 DEFERRED及注销独立待办保持。

最终设计、分层测试证据与人工边界见TESTING最新节。本轮仅PROJECT_STATE/DEVLOG/TESTING文档治理，用户授权正常Commit/Push；不改业务、UI、Supabase或Production配置，不读取/输出密钥，未执行新业务验收。完成后停止，不自动启动注销或新功能。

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


## 2026-11-02 — Slice 5与版本范围治理收口

2026-11-02 — **Slice 5 Reminder Capacity CLOSED / PASS；v0.1.21 CLOSED / PASS（已接受范围）**。用户明确接受Production观察并授权收口。Slices 2–5 CLOSED / PASS；Slice 1仍DEFERRED，未实施、未完成，风险POTENTIAL/数据库实测NOT VERIFIED保留。仓库BACKLOG允许NO ACTION / DEFERRED、不强制全部修复，据此关闭已接受版本范围，不抹去暂缓项。Notification Cleanup用户确认不需要，不是未解决缺陷。后续回顾编辑入口为独立本地UI follow-up，不重新打开已关闭Slice。下方Pending/HOLD均为历史。

业务发布48b032907929576bbb34a465b087f2d2afb463e0；send-reminders ACTIVE v6、verify_jwt=false，三份改动源码独立回读一致；用户REST Gate 2 PASS（非空仅2条），全量Node1066/1066、针对85/85、类型/Build/语法/diff通过，Vercel Source匹配。用户提供Dashboard截图并确认可接受：部署约12分钟，新版以来11次调用无报告错误；最近一小时57次调用、4xx/5xx均0%，页面平均1554ms/最大8998ms。小时汇总跨越旧/新版本，不全部归属v6；无Production高负载或重复发送E2E实测。部署后唯一Cron复核曾超时，发布前确认唯一active每分钟任务，本次未修改调度。上述观察与边界不阻碍用户已接受范围收口；不补造人工故障/负载PASS。

## 2026-11-02 — Slice 5 Gate 2补齐 / Capacity正式发布授权

接受用户本人已完成的Production SQL、Dashboard及真实REST脱敏证据，Gate 2 PASS；空读200/0、非空与20精确身份200/count2/rows2、分页206/count2/rows1被原guard拒绝。只2条真实样本，不声明20条负载或长期验收。Codex复用现有CLI登录读取ACTIVE v5/verify_jwt=false，执行通道已恢复；不重复SQL、REST、钥匙串或登录，不读取输出密钥。

10份业务/测试指纹匹配，沿用Node1066/1066、85/85、Edge类型/TypeScript/Build/语法证据，仅更新发布治理，保留全部既有最小实现与回归。用户本轮授权Commit、正常Push及Edge Production部署；实际实绩见`/private/tmp/calendar-slice5-release-20261102/RELEASE_RECEIPT.md`，不预写成功。回退准备为保留部署前v5已回读且匹配基线的六份源码，并从该基线提取完整本地import图；CLI下载未完整结束，不冒称整包已回读。如新版本出现阻塞异常，停止并报告，仅在明确决定后重部署旧源码，不自动修改数据库/调度。

用户确认历史通知由用户自行管理，Notification Cleanup无需开发，本版本不实施且非收口缺陷；未来真实需求再评估。Slice 1暂缓，Slices 2–4关闭、Slice 5最终验收仍待完成，整体版本IN PROGRESS。OTP独立待办保留，本轮不改认证或其他Slice。

2026-11-02 — **CLI RECOVERED / REST INCOMPLETE / RELEASE HOLD**。按用户本轮明确授权，仅执行一次Homebrew受控reinstall：Supabase 2.107.0→2.120.0（当前公式无依赖）。启用NO_AUTO_UPDATE/NO_INSTALL_CLEANUP/NO_INSTALLED_DEPENDENTS_CHECK，未upgrade/cleanup其他软件。新路径/opt/homebrew/bin/supabase指向Cellar/supabase/2.120.0/bin/supabase；arm64，codesign --verify --strict报告valid on disk并满足Designated Requirement，--version正常。Cellar快照仅supabase版本变化，重装前后全部15份既有未提交文件哈希一致。用户已确认的Production Ledger SQL/权限/唯一索引/EXPLAIN/单一每分钟调度和旧Edge运行证据予以保留，不重测、不当作新版验收。剩余：恢复CLI后的Production函数列表读取挂起；沿用现有本机代理的一次30秒有界读取、关闭agent交互的一次20秒读取均未取得响应，无服务端认证错误可据以判定失效。CLI可执行性已修复，不将网络/授权访问等待混同签名问题。无凭据连通性只返回401，不能作为service_role REST证据。未登录、未提取或输出Token/Service Role Key，REST真实非空读取/count/range仍INCOMPLETE。用户仅授权恢复和只读检查，本轮不Commit/Push/Deploy，不更改Production；Notification Cleanup DEFERRED，Slices 2–4保持关闭。

安装来源核对为homebrew/core官方bottle，无运行时依赖；仅Supabase发生Cellar变化，Node/其他包未动，未关闭Gatekeeper/SIP，未手动重签名/移除xattr或更改项目依赖/lockfile。CLI提示2.122.0更新，本轮未继续安装。functions list第一条挂起命令核对精确进程后终止；Python timeout结束的子进程不代表新的签名故障。对api.supabase.com和目标rest/v1/仅做无凭据可达性检查均401；没有输出任何真实业务身份或API错误正文，也未调用claim/sender/Cron。

安装和诊断未修改项目15份既有变更；随后依AGENTS必要记录仅向PROJECT_STATE/DEVLOG/TESTING追加恢复及未完成门禁状态，原修改保留。业务/测试10份指纹继续一致，不重跑1066项。无Commit/Push/Deploy，无其他项目修改；外部仅/private/tmp/calendar-cli-recovery-20261102存安装前哈希/版本清单及无凭据元数据。当前项目仍12 modified+3 untracked，全未暂存。

2026-11-01 — **Slice 5 MANUAL GATE 2 CHECKPOINT / RELEASE HOLD**。有限只读诊断确认PATH仅一套Homebrew Supabase CLI 2.107.0，darwin-arm64与macOS arm64匹配；codesign --verify --strict和spctl --assess均明确报告invalid signature (code or signature have been modified)，二进制为adhoc/linker签名。无效签名与SIGKILL相符，但未判定损坏/修改来源，不等于数据库不兼容。未重签名、重装、移除xattr或更改系统安全设置。工具无Supabase/SQL连接；已检查浏览器入口，未建立受控Dashboard SQL会话，不提取登录态。已准备[手动只读门禁](./SLICE5_MANUAL_GATE2.md)两组可复制SQL和预期结果：catalog/grant/claim线索/唯一调度，既有service_role限量汇总读取与20个虚构身份EXPLAIN（无ANALYZE）。SQL尚未执行；不能预写PASS，且SQL不替代PostgREST count/limit响应及已部署Edge身份/version/config的实际证据。业务/测试10份指纹保持；无Commit/Push/Deploy。首次注册8位OTP统一已独立登记BACKLOG待核查/待实施，不改Auth、认证代码或模板。Notification Cleanup仍DEFERRED，Slices 2–4保持关闭，Slice 5/整体未关闭。

本轮仅治理/手动核验文档，未改业务/测试/已安装工具；type -a、Homebrew安装收据、file/uname、codesign、spctl只读。未发现PATH多版本；未扫描凭据或Vault，未输出秘密。受控浏览器无已连接Dashboard会话，原生Chrome观察较慢且当前窗口无Dashboard入口，因此不扩大自动化或访问不相关项目/会话。准备SQL保留事务只读、8秒局部超时与ROLLBACK；只回传元数据/汇总，绝不输出真实投递身份、Cron命令/凭据，不调用claim/发送接口。没有可连接的本地SQL parser/数据库，SQL仅人工审阅与读写边界检查，不能冒称已在Production执行。业务/测试指纹完全匹配，diff-check通过，不重跑已通过1066/85。未Commit/Push/Deploy，其他项目未改；手动文档为新增治理文件，当前12 modified+3 untracked，全部未暂存。

2026-11-01 — **Slice 5 Capacity RELEASE HOLD（Gate 2 Production只读核验未通过）**。用户仅授权所有门禁通过后Commit/Push/Edge部署。当前14文件范围符合预期，10份业务/测试指纹与已测试版本一致；沿用Node1066/1066、相关85/85、Build/TypeScript证据，本轮cached-only --no-lock Edge类型、语法及diff复核PASS。关键Production门禁未获证据：已安装Supabase CLI连--version也SIGKILL，functions list --project-ref ximazjhxvmktpcdbypka同样失败；无可用Supabase/SQL连接工具，也未发现已配置PGSERVICE/PGHOST/PGDATABASE/SUPABASE_DB_URL或.pg_service.conf/.pgpass。psql程序可运行，但这不建立受控Production连接。未读取凭据值、未绕过登录或修复全局CLI。尚未直接确认真实表/状态/唯一键、service-role权限、新批量读取/count截断/查询计划、已部署Edge版本/verify_jwt及单一调度合同，不以仓库schema或离线测试替代。遵照用户硬门禁HOLD，不Commit/Push/Deploy。代码仍LOCAL VERIFIED，待受控只读能力恢复后继续Gate 2；Notification Cleanup DEFERRED，Slices 2–4保持关闭、Slice 1暂缓，Slice 5/整体未关闭。下方READY FOR RELEASE仅表示本地验证，不代表Production门禁通过。

本轮仅更新原范围内四份治理记录，不改变业务/测试。未暂存，HEAD/origin/main仍d84775245038289614eee1fc3c34920469c6563e；Post-Push Freshness不适用（没有push），工作区保留12 modified+2 untracked。未真实登录、读写Production业务数据、发送通知或主动触发sender/Cron；其他项目无修改。CLI失败是进程SIGKILL而不是自动审批拒绝，原因未判定。外部仅/private/tmp/calendar-capacity-local保存本地检查日志及空的失败CLI输出；不宣称数据库不兼容，仅访问证据不足。

2026-10-30 — **Slice 5 Capacity LOCAL VERIFIED / READY FOR RELEASE（未发布、未收口）**。采用20身份一批的精确ledger预过滤，按原排序收集最多50个未处理候选，再执行原子claim/权限/发送；不使用逐claim补位。55条三轮发送/claim均[50,5,0]、ledger查询[3,3,3]；100条均[50,50,0]、查询[3,5,5]，无重复。1000已处理身份为50次只读查询、0 claim。现有claimed/sent/failed均因唯一键+DO NOTHING不可重新claim，按此合同过滤，不把failed/claimed冒称送达；未知/畸形状态失败关闭。源分页/排序/50预算/5并发/95秒claim截止/宽限/权限保持。全量Node1066/1066、相关85/85、Deno Edge类型检查、Build含TypeScript、语法/diff PASS。仅本地，未Commit/Push/Deploy或改数据库配置；Notification Cleanup DEFERRED，Slice 1 DEFERRED、Slices 2–4 CLOSED / PASS，v0.1.21仍IN PROGRESS。下方HOLD为上一轮逐claim原型的历史结论。

业务仅send-reminders/logic.ts、index.ts和新ledger.ts；7份直接测试/夹具配套（既有55/100回归保留），四份必要治理更新。service_role既有SELECT grant/RLS bypass、6列NULLS NOT DISTINCT唯一索引和四种claim ON CONFLICT DO NOTHING支持精确点查；不改SQL。每批最多20，编码filter<=6500字符，count exact对比data长度并用batch+1 limit检测截断；每个候选本轮最多读取一次（最后批次可含最多19个预算外身份），数组单调推进、95秒前后检查，失败不回退claim扫全量。正常最多50原子claim，竞争仍由SQL拒绝，拒绝不触发本轮新补位；后续轮次ledger过滤使其不持续占位。

全量首次发现两个旧fixture缺少新lookup边界，补齐空ledger替身后最终1066/1066；未放宽权限/时间断言。Edge cached-only类型检查PASS；工具首次自动生成的deno.lock已移至/private/tmp/calendar-capacity-local/deno-generated.lock保留，不纳入仓库，最终检查--no-lock，无依赖或配置变更。Build与语法/diff通过，chunk提示既有非阻塞。代码/安全审查确认用户侧不可读ledger、exact身份无业务字段猜重，Series root与状态/失败不重试合同不变。

仅本地验证，无Production catalog/真实SQL计划或耗时实测、无真实通知/会话/数据操作，未手工读取或输出秘密（构建按既有配置加载但不输出环境）。其他项目未改，外部仅临时诊断。停止等待发布授权，不实施Notification Cleanup，不关闭Slice 5。负载明细见TESTING首节。

2026-10-29 — **Slice 5 Reminder Capacity：HOLD / NOT IMPLEMENTED**。用户授权仅本地容量修复，Notification Cleanup明确DEFERRED。新增5项跨轮回归，55/100身份在当前代码下失败（只发送前50）。逐claim补位试验可分别达到[50,5,0]/[50,50,0]且不重复，但100身份全部已处理后每轮仍100次claim，较现状50次翻倍；已触发用户“明显增加数据库负载时停止”约束，停止扩大，撤回本轮试验性业务改动，logic.ts与HEAD一致。仅保留失败回归/治理及临时试验证据。当前相关38项：36 PASS、2预期缺陷FAIL；原有33项全通过，不声称修复完成。需评估既有ledger精确身份批量过滤后再原子claim的低负载方案；尚未实施或证明必须改数据库。Slices 2–4保持CLOSED / PASS、Slice 1 DEFERRED，整体v0.1.21 IN PROGRESS；无Commit/Push/Deploy或Production操作。下方只读/尚未启动为历史。

本轮只新增tests/send-reminders.test.ts的5个跨轮回归（0/7/50/55/100身份），以及PROJECT_STATE/TESTING/BACKLOG/DEVLOG治理。试验源备份、RED/GREEN负载计数及恢复后日志位于/private/tmp/calendar-capacity-local；不是可发布实现。现存业务源码全部保持HEAD，不改DB/schema/RLS/RPC/Edge配置/Cron，也没有向用户发送通知。未触碰Slices 2–4和通知清理；无真实账号/数据或密钥读取输出，其他项目未改。后续需在既有ledger读取能力/索引/精确多来源身份、并发claim冲突与请求上限之间完成最小方案评估，不先引入框架或数据库改动。

2026-10-29 — **Slice 4 CLOSED / PASS**，用户正式iPhone PWA最终验收PASS；交付、分阶段证据与人工边界见[TESTING](./TESTING.md)首节。跨刷新/关闭重开恢复不在范围，故障注入仅自动化覆盖，保存耗时未测量/未优化。整体v0.1.21 IN PROGRESS；Slice 1暂缓、Slices 2–3/回顾Follow-up保持关闭，Slice 5只读调查获授权、未实施。下方旧状态为历史。

本轮仅六治理文件收口，diff/非治理树检查；按授权Governance Commit/正常Push后只读Freshness及Git核验。Phase A成功后只读调查Slice 5，不再修改文件或新增Commit，不重跑业务测试或数据库。

2026-10-29 — **Slice 4 Follow-up RELEASE AUTHORIZED / FINAL ACCEPTANCE PENDING**。用户明确授权本次7文件Commit、正常Push origin/main及既有Vercel Production；只发布App.tsx等待状态文案与重试按钮渲染条件，三份测试/夹具和三份治理。源码/测试指纹保持，沿用Node151/151、WebKit/Chrome62/62及14项先失败后通过证据，不重复全量。UUID/原始内容绑定、权限复核、提交锁、迟到响应及普通/重复保存规则不变；不声称改善保存耗时。发布Source、七项资源、Supabase目标和Git结果由`/private/tmp/calendar-create-wait-release/RELEASE_RECEIPT.md`记录，不预写成功。用户此前核心功能PWA验收PASS，本提示补丁仍待最终人工确认；Slice 4不提前关闭，Slice 2/3保持CLOSED / PASS，Slice 1暂缓、Slice 5未启动。下方未授权/本地未发布为历史。

## 2026-10-29 — Slice 4 保存等待提示Follow-up（仅本地）

- 用户正式iPhone PWA：普通创建/刷新/编辑PASS、重复创建PASS，未观察到重复；仅记录报告范围，不关闭Slice 4。
- 根因：createIntent.pending表示已经发送但尚未完成的意图，包含正常等待。EventSheet将createLocked或新建busy共用一个分支，该分支总渲染重试按钮，busy时仅disabled；正常路径复现为按钮可见但disabled，尚无正常路径实际可点击的证据。正常晚到成功不是先报失败再恢复，没有计时触发或新增请求循环。
- 业务仅src/App.tsx两行：busy文案改为保存中，重试按钮仅!busy时渲染。未降低安全要求、修改超时、UUID/原始payload绑定或请求流程。既有请求前后verify和busy/锁持续覆盖异常读回与权限复核。
- Slice 4正常成功路径相对之前新增提交后完整validateCreateTarget复核，以及前后verify各一个额外auth.getUser（父级验证器本身已有前后auth和Space/成员读取），存在额外串行等待。仅异常才精确读回events；正常成功不读回对象。没有Production网络计时，不能归因所有慢保存，也不在UI修复中删除安全核验。
- 三份测试/夹具补充慢前置校验、慢insert正常成功、慢后置复核（普通/重复）、未知结果重试过程中隐藏操作，保留丢失响应/冲突/并发/权限/账号/Space往返/卸载与Calendar回归。新增14浏览器断言修改前14失败，修改后所有62/62 PASS；相关Node151/151、Build含TypeScript、语法/diff PASS；没有本补丁后全量Node重跑，历史1048/1048属于原发布阶段。既有chunk提示非阻塞。
- 更新PROJECT_STATE/TESTING本地状态，未Commit/Push/Deploy、无Production数据或数据库/配置改动、未操作真实登录、未手工读取或输出秘密；其他项目未改，仅/private/tmp/calendar-create-wait-followup保存诊断。Slice 2/3保持CLOSED/PASS，Slice 5未启动，等待本补丁发布授权。

2026-10-29 — **Slice 4 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权本次13文件Commit、正常Push origin/main及既有Vercel Production。七份业务/测试指纹匹配，沿用全量Node1048/1048、相关46/46、WebKit/Chrome20+52项通过证据；业务无扩改。Production catalog未直接核验：无可用SQL连接工具，已安装Supabase CLI调用被系统SIGKILL，未读取数据库凭据或绕过登录。仓库UUID/schema/RLS/grant合同支持本实现；线上真实创建行为仍由用户验收，不宣称Production写入已验证。发布Source/资源/目标/Git结果见`/private/tmp/calendar-slice4-release/RELEASE_RECEIPT.md`，不预写部署成功。刷新/关闭重开不恢复意图，跨意图重复风险保留。Slice 4不提前关闭；Slices 2–3/Follow-up保持关闭、Slice 1暂缓、Slice 5未启动。下方LOCAL/未授权为历史。

## 2026-10-29 — Slice 4 创建意图最小幂等保护（LOCAL VERIFIED / 未发布）

- 业务仅`src/App.tsx` EventSheet接入与`src/lib/event-create-intent.ts`局部助手。首发前通过目标成员及auth校验后固定UUID/原始payload；后续异常、超时、响应丢失沿用原ID+原文。服务端PK阻止同ID并行插入，客户端原提交锁和意图锁防止双回调。
- 所有发送后异常均尝试在当前权限下以Space+ID精确读回，逐字段核对（timestamps按同一瞬间、JSON字段不依赖key顺序），并拒绝非根/已截断系列；主键冲突本身不证明成功。再次核验账号、原始归属成员、空间及请求代次，未确认保持冻结状态，不静默创建新意图。没有upsert或按业务字段去重。
- 未知结果替换编辑区域为明确说明/原始重试，Space禁用；关闭/Escape需确认“可能已保存，重开可能重复”，取消恢复焦点；等待网络时关闭/修改不可用。卸载或账号/Space换回旧上下文的迟到结果不回调成功。没有新缓存、持久化、全局框架或额外重试调度。
- 既有schema显式UUID/RLS/grant/trigger核对通过，未做Production查询/变更；普通/重复日程均只保护系列根insert，编辑/删除/recurrence与Calendar读取和Snapshot代码不改。
- 全量Node1048/1048、相关46/46；WebKit/Chrome创建20/20+既有Calendar/Space52/52（分轮）PASS；tsc、Build、语法、diff PASS。失败修正及命令详见TESTING首节；原有chunk提示保留，无fail/skip。代码/安全/范围审查通过，无本地技术阻塞。
- 更新六份必要治理，PROJECT_STATE为Slice 4 LOCAL VERIFIED / READY FOR RELEASE；Slices 2–3及Follow-up保持关闭，Slice 1暂缓，Slice 5未实施。仅本地修改，未Commit/Push/Deploy；未读/打印.env或真实会话凭据，Build按既有工具配置加载环境但未输出值；外部仅临时诊断日志，未改其他项目。
- 明确剩余边界：刷新、退出、确认关闭后重开无持久意图恢复，独立意图可重复；未知状态不能证明服务端没有创建。待正式发布授权及环境门禁，真实账号/设备验收尚未执行，不宣布Slice 4 CLOSED / PASS。

2026-10-29 — **v0.1.21 Slice 3 CLOSED / PASS**。USER_REPORTED_PRODUCTION_PWA_ACCEPTANCE = PASS：用户在正式iPhone PWA确认日/周/月切换、范围未完整误报修复、完整快照后台更新提示修复及日历基本使用正常。交付含REST/Realtime解耦、Important Dates Snapshot范围包含/覆盖保留、完整快照静默刷新。最终业务发布b90b81b6eac5dcee85e084e3e123b41260bc97f7，Production7403767389 success、Source匹配、七项资源与Build逐字节一致，Supabase ximazjhxvmktpcdbypka。最终相关Node130/130、Browser28/28、TypeScript/Build/语法/diff PASS；历史全量1020/1020属于范围修复阶段，不是静默提示修改后全量重跑。用户无实际日程，真实非空日历MANUAL E2E NOT RUN；Realtime故障以自动化覆盖。v0.1.21整体IN PROGRESS，Slice 1 DEFERRED、Slice 2/Follow-up保持关闭；Slice 4仅获只读调查授权，Slices 4–5未实施。下方旧Pending为历史。

本次仅六治理文件收口，检查diff/非治理树及Push Gate，授权Commit/正常Push后只读复核freshness/远端/CLEAN；不重跑业务测试或数据库。Phase A成功后直接进行Slice 4只读调查，不修改文件或实施。

2026-10-29 — **静默刷新补丁 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权本次9文件Commit、正常Push origin/main及既有Vercel Production。业务仅CalendarImportantDates.tsx一行提示条件，源码/测试/已测试Build指纹匹配；沿用Node130/130、Browser28/28及TDD6项失败→通过证据。实际部署Source/状态、资源和Git结果由`/private/tmp/calendar-quiet-release-20261029/RELEASE_RECEIPT.md`记录，不预写成功。发布后用户在正式iPhone PWA复验已覆盖范围切换/返回静默、新范围仍提示未完成、基本刷新正常；真实非空数据未人工验收。Slice 3不提前关闭，Slice 2/Follow-up保持关闭，Slice 1暂缓，Slices 4–5未启动；下方旧本地未授权为历史。

本轮按原9文件范围发布，重建Build/语法/diff及生产依赖audit后核验指纹；无代码扩改。Project State Push Gate及唯一updated trailer，正常Push后只读freshness、Source、七项公开资源/Supabase目标核验，执行实绩见回执。无后台/配置或真实账号操作，异常停止、不自动扩修。

2026-10-29 — **Calendar Important Dates静默刷新修正 LOCAL VERIFIED / READY FOR RELEASE**。用户确认Production范围修复有效；常规后台刷新仍反复显示更新提示，根因仅提示未区分calendarComplete。业务只改CalendarImportantDates.tsx一行：有有效完整快照时静默刷新；首次/未覆盖及错误/重试提示保留，读取和快照生命周期不变。Node130/130、WebKit/Chrome28/28、TypeScript/Build通过，未Commit/Push/Deploy。Production已知5a6b02c7，Slice 3仍FINAL ACCEPTANCE PENDING；Slice 2/Follow-up保持关闭，Slice 1暂缓，Slices 4–5未开始。旧发布授权不延伸本补丁。

TDD6项先失败后通过，相关Node130/130、Browser28/28及tsc/build/语法/diff通过。只改提示条件、两份直接测试及必要治理；无新缓存/请求框架或依赖，未读真实登录态/操作Production数据，未手工读取或输出.env/凭据，构建工具按既有配置加载环境。无其他项目改动。等待新发布授权；代码/安全复核无本地技术阻塞。

2026-10-29 — **Snapshot范围补丁 RELEASE AUTHORIZED / USER ACCEPTANCE PENDING**。用户明确授权已审核10文件Commit、正常Push origin/main及既有Vercel Production；四项源码/测试指纹保持，沿用Node128/128、全量1020/1020、Browser28/28证据。实际部署Source/状态及资源比对记`/private/tmp/calendar-snapshot-release-20261029/RELEASE_RECEIPT.md`，不预写部署成功。发布后仅用户在iPhone PWA确认日→周→日、月→周→月、已覆盖范围不误报未完整确认、新范围正常读取及刷新；允许正常后台更新提示，真实非空数据未人工验收。Slice 3不提前关闭，其他Slice状态保持；下方未授权/未发布为历史。

本轮只更新发布治理，不扩改代码/测试。重建Build、语法/diff及生产依赖audit后核验原指纹，正常Push Gate通过后发布，Post-Push只读核验；执行结果见发布回执，无Production数据/登录态操作。

## 2026-10-29 — Important Dates 范围补充修复（LOCAL VERIFIED / READY FOR RELEASE）

- Repo-first：HEAD/origin/main=a9fd99aeb49d97af8362a4ad14f518b5baccfaa1且CLEAN，治理/AGENTS齐全。Production已发布REST/Realtime修复，验收发现既有范围判定缺陷；上轮只读比较及空/非空内存复现证明不是Slice 3引入。用户本轮批准包含关系修复，并明确要求跨视图往返不因子范围成功而丢掉有效大范围覆盖。
- 业务只改useImportantDateProjection.ts（18增5删）：civil包含判断；当前完整成功后，若安全旧snapshot同scope且包含target，仅替换target内occurrences并保留原边界及外侧最后验证展示；不合并未验证区间、不增加全局/多view缓存或读取权威。原分页/数据reader、Auth/成员/模块/Space/filter/时区失效、request generation/卸载、后台revalidation/提示、编辑保存权限及useCalendarEvents/App未改。
- TDD先加7项：4个空/非空周→日→周/月→周→日→周→月，区间内更新/删除为空及不虚扩覆盖，失败/迟到读与Event/卸载保护；修复前6失败、既有保护1通过，修复后相关Node128/128、全量1020/1020通过。新增真实React StrictMode/CurrentSpaceApp/投影/状态组件浏览器8项，两引擎验证往返、App-owned快照重挂载、子范围变化/新范围、竞态与Event读取隔离；与既有REST/Realtime20项最终组合28/28 PASS。无fail/skip。
- 初次组合Browser既有20项通过，新夹具少isSupabaseConfigured导出导致构建失败；只补夹具导出，保留3秒超时和全部断言。最终新8/8、完整组合28/28通过。TypeScript、npm run build、mjs/ts语法、diff-check PASS，JSX由Vite实际编译并在两引擎运行验证。仅既有bundle>500KB提示。
- 正确性/简洁性/架构/安全/性能复核无BLOCKER。范围外仅最后验证显示，较大视图返回仍后台重读，不承诺所有数据实时最新；用户/权限与旧响应保护不放宽。Build公开目标仍ximazjhxvmktpcdbypka；reader/App/编辑/Realtime契约与a9fd99ae一致，无新增后端能力要求，不进行live数据库审计。
- 本地日志与四项源码/测试及Build SHA256清单：/private/tmp/calendar-snapshot-fix-20261029/。仅本轮代码/直接测试及必要治理，未Commit/Push/Deploy、未操作真实登录态/Production业务数据，无依赖/后台/配置或外部项目改动；未手工读取或输出.env/凭据，构建工具按既有配置加载环境。固定5175规则保持；等待正式发布授权，Slice 3不提前CLOSED/PASS。

## 2026-10-28 — Slice 3正式发布授权与门禁

用户报告本地日历基本操作正常，明确授权Commit/正常Push origin/main及既有Vercel Production。开工HEAD/远端main=66d024d6、8 modified+2 untracked、未暂存；原10文件精确范围保持。重新Build与上轮已测试产物逐字节一致，四项业务/测试SHA256锁定并在治理更新后复核；语法/diff-check及生产依赖audit0通过（镜像不实现audit，改用官方接口，无依赖修改）。全量Node1013/1013、Browser96/96和TDD红绿证据沿用，不无故重跑大规模测试。

仅治理刷新发布授权与人工范围；业务仍仅useCalendarEvents.ts，无后端/配置/保存规则/其他Slice扩改。发布前Project State字段审查及唯一updated trailer，通过Push Gate后正常Push；只读Post-Push freshness、远端/工作区、Vercel Source与success及七项公开资源/Supabase目标核验。执行实绩记`/private/tmp/calendar-v0121-slice3-release-20261028/RELEASE_RECEIPT.md`，不预写发布成功、不自动追加治理Commit。

用户当前无实际日程，不能写真实非空日历PASS；Production最终仅用户确认打开、日期/月切换和刷新无异常，故障场景以自动化为证，不主动制造故障。Slice 3不提前关闭；异常停止报告，回退需另行授权。无Production数据库/真实登录态操作，未手工读取或输出秘密，外部仅临时证据目录，不改其他项目。

## 2026-10-28 — v0.1.21 Slice 3 本地实施（LOCAL VERIFIED / READY FOR USER ACCEPTANCE）

- Repo-first：HEAD/origin/main=66d024d6df7d46b8619eb3595fd8a041f763fa15、CLEAN，六份治理文件/AGENTS齐全。用户本轮已批准只读调查提出的最小方案和本地实施，明确不授权Commit/Push/Deploy。
- 根因及改动：原首次读取等待全部SUBSCRIBED，失败时pause并作废canonical/请求。现在仅useCalendarEvents.ts业务改动（7增6删），独立start；三种频道失败只setSyncError，有效REST结果可提交。每个新/恢复频道调用原changed补偿，各频道不相互阻塞，重复状态不重复读取。原无Space错误、REST错误、完整分页/成员核验/旧响应隔离/保存回调/公共读取循环不改。
- TDD：新增12个Node回归及调整1个旧用例（断线本身应保留已确认编辑资格；重连补偿仍须等新canonical）。选中13项在修复前0/13，修复后相关96/96。全量Node1013/1013、双引擎相关Browser96/96（新增20+筛选26+表单24+UI26）、独立tsc/build、mjs/ts语法与diff-check PASS，无fail/skip；既有bundle>500KB提示保留。
- 浏览器使用真实React StrictMode/Hook/完整reader/成员adapter，仅Supabase I/O内存替换；新夹具覆盖502来源分页/重复例外、故障/重试/保存后刷新、恢复补偿、权限/账号/Space/logout/unmount。首轮受沙箱浏览器启动限制，授权范围内提升启动后发现新夹具模块求值过早；改延迟访问内存client，未放宽3秒timeout或断言。最终完整四文件Browser96/96通过。JSX由Vite实际编译验证（node --check不支持.jsx扩展名）。
- 五轴及安全复核PASS，无明确BLOCKER：唯一数据业务变更在该Hook；相关调用/保存/权限/分页与公共loop保持，无后端、依赖、其他模块实现修改。Build公开目标仍为ximazjhxvmktpcdbypka；对照已验收66d024d6业务树，所需表/adapter/权限契约完全不变，本轮无新增后台能力要求，不冒称重新审计Production数据库。
- 仅必要治理同步当前状态/下一步与验收边界，不新版本、不重开Slice2。未手工读取/输出.env或凭据，构建工具按既有配置加载环境；无真实账号或Production业务操作，无外部项目变更。临时日志/private/tmp/calendar-v0121-slice3-local-20261028/。本地5175已由本仓库Vite监听，未更换端口；下一步用户本地验收，Git/发布等待独立授权。

2026-10-28 — **独立 Review UI/UX Follow-up = CLOSED / ACCEPTED（按实际验收范围收口）**。用户确认最终 Production 视觉满意并明确结束本轮，不再追加人工验收。阅读页右滑返回由用户真机验证 PASS；最终“标记已填写”的位置、字号、布局获视觉确认，阅读页与编辑页两个入口保留。编辑态右滑、dirty 取消四字段保留/确认离开、阅读态标记/已完成去重及旧 revision 拒绝等未逐项真机检查，记录为 AUTOMATED PASS / MANUAL NOT RUN，不冒称人工 PASS，且不再作为本轮待验收阻塞。

已发布业务基线 `412ad4f8c5ac3ce13df7d46f6a9d8f2d2890269b`；Vercel Production `7379031279` success、Source 匹配，HTML/JS/CSS/manifest/SW/两个图标 7/7 与最终 Build 逐字节一致。既有 Node1000/1000、WebKit/Chrome46/46及最终布局针对性 Node31/31、WebKit/Chrome39/39、TypeScript/Build PASS 证据沿用，本次仅治理，不重跑业务或数据库。

v0.1.21 整体 IN PROGRESS；Slice 2 CLOSED / PASS、Slice 1 DEFERRED 保持。Slice 3 仅获只读调查授权，尚未实施；Slices 4–5 NOT STARTED。不新建版本条目。下方 Follow-up 的 LOCAL/PENDING/未发布及人工验收清单均为历史检查点，由本次范围收口接续。

本次授权仅提交六份治理文件；检查 diff、Project State Push Gate 与非治理树一致性。正常 Push 后只读复核 freshness、远端与工作区，并核对自动部署 Source/公开业务资源；执行结果以本轮报告为准。阶段 A 后直接进行 Slice 3 只读调查，完成后停止等待实施授权。

2026-10-28 — 用户确认最终视觉满意并明确授权正常Commit/Push origin/main及Vercel Production：阅读页“标记已填写”在填写状态右侧，无边框/色块、至少44px触摸高；卡片下独立编辑入口保留，两项字号字重一致且低于区域标题，编辑页保留原入口。只发布最终布局，旧实心/描边方案已否决。视觉确认不等于正式PWA功能验收；Follow-up保持PWA ACCEPTANCE PENDING，Slice 2 CLOSED / PASS、Slice 1 DEFERRED、Slices 3–5未开始。无数据库/权限/Realtime/手势或保存逻辑变更。实际部署Source/状态/资源结果由/private/tmp/calendar-review-final-release-20261028/RELEASE_RECEIPT.md确认，不预写成功。

下方LOCAL/未授权/视觉PENDING为历史检查点，由本轮视觉确认及发布授权接续；未扩写功能人工验收PASS。

2026-10-28 — 回顾阅读页最终操作布局仅本地：用户否决实心/描边方案，现“标记已填写”为本人填写状态右侧轻量文字操作（无边框/色块，至少44px触摸高），编辑入口独立保留卡片下方；两项沿用text-ui-meta/font-ui-semibold，小于区域标题。编辑页入口及所有保存、revision、权限、右滑逻辑保持。上一轮文案与相关测试保留，不Commit/Push/Deploy；Slice 2仍CLOSED / PASS，独立Follow-up视觉及完整PWA人工验收PENDING。

2026-10-28 — 回顾按钮微调仅本地：阅读页完成操作改现有灰绿色轻量描边，与编辑入口同字体/触摸高度/对齐；阅读与编辑均显示“标记已填写”，保留两处入口及原已填写隐藏规则。无业务、右滑、SQL/RPC/权限变更，不Commit/Push/Deploy。Follow-up仍待用户验收，Slice 2 CLOSED / PASS保持。

2026-10-28 — 独立Review UI/UX Follow-up正式发布获授权；本地iPhone Safari仅阅读态左缘右滑由用户确认PASS。编辑态、dirty取消四字段保留/确认离开、阅读态标记/已完成去重及旧revision拒绝均待正式PWA人工验收。Node1000/1000、WebKit/Chrome46/46证据及代码指纹保持，不以自动化代替真机。仅原两项前端，正常Commit/Push和既有Vercel Production；部署Source/状态/七项资源结果见/private/tmp/calendar-review-ux-release-20261028/RELEASE_RECEIPT.md，不预写部署成功。无数据库操作；Slice 2 CLOSED / PASS、Slice 1 DEFERRED、Slices 3–5未开始保持。

下方本地未授权/未部署为历史检查点，由本轮授权接续；Follow-up不提前CLOSED。

## 2026-10-28 — 独立Review UI/UX follow-up（LOCAL VERIFIED / USER ACCEPTANCE PENDING）

- 用户授权本地实施A/B，不授权Commit/Push/Deploy。开工main/HEAD=be5cf7ef7bd019887753ec3fbf6d9336031cfcc2且clean；Slice 2仍CLOSED / PASS，本次不是重新打开，也不启动Slice 3或新版本。
- 根因：ReviewHistoryPage已接useMobileSwipe，ReviewDetailPage漏接；现复用同一Hook及App共享点击抑制器，阅读/编辑态都调用原back与未保存确认。输入、垂直滚动、模态、非右向/短距离/取消手势沿用原排除规则，未改全局手势或路由架构。
- 阅读态本人已保存且未标当前版本时显示单一“我已填写”，复用原markFilled→markMyReviewFilled与expected content_revision；空白无完成按钮、已填写只保留状态，对方仍只读。阅读态可见失败提示，冲突保留原稿、查看最新不替换、确认后才载入。请求忙态同步上报以阻止返回/编辑，未改保存、权限或版本语义。
- TDD先复现3个阅读态Node缺口和8个浏览器手势/按钮缺口。首轮19/21浏览器通过，两处同名阅读区域定位歧义修正；联合45/46暴露effect上报忙态的窗口，新增同步通知红灯测试并修正。最终全量Node1000/1000、WebKit/Chrome46/46、TypeScript/Build/语法/diff-check PASS，详见TESTING；原chunk>500KB提示不扩修。
- 仅3前端文件、直接测试/夹具及必要治理；SQL/RPC/权限、默认个人空间、Realtime、依赖和其他模块保持。公开Build目标为既有Production主项目，能力沿用已验收新RPC，未读.env/真实Session/凭据、未访问生产数据库或驱动真实用户操作。外部临时证据/private/tmp/calendar-review-ux-20261028/，不修改其他项目。
- 本地5175预览已启动；等待用户iPhone Safari本地验收，installed Production PWA新交互必须在单独授权发布后再验。未Commit/Push/Deploy，不将本地PASS当真机或发布PASS。

## 2026-10-28 — v0.1.21 Slice 2最终Governance Closeout（CLOSED / PASS）

- 用户明确确认Production真实验收全部PASS，完整逐项记录见TESTING首节。正式关闭Slice 2并解除本次Review维护；Codex未操作真实登录态，未把自动化代替真机验收。
- 已验收功能Commit069f6fe5e22356991ee4eda2d409f6a100886ff8，origin/main/远端main与开工HEAD一致且clean。既有Vercel Production7374948037成功、Source匹配、正式七项资源与Build逐字节一致；数据库Patch/Postflight/Negative Probes及匿名Schema Cache由用户确认PASS。最后代码Node996/996、WebKit/Chrome14/14、TypeScript/Build PASS仍有效，本次不重跑业务测试或数据库操作。
- 仅README与PROJECT_STATE/DEVLOG/TESTING/BACKLOG/DECISIONS六份治理文档：更新Slice 2最终验收、维护解除、现有版本条目、下一步及交接，登记四项独立反馈；不改业务/SQL/测试/依赖/配置。v0.1.21整体仍IN PROGRESS，Slice 1 DEFERRED，Slices 3–5未开始，v0.1.20 CLOSED / PASS保持。
- 检查docs差异、非治理文件指纹与Project State Push Gate；正常Commit/Push后只读freshness核验，若既有Vercel自动部署则核对Source/状态和业务资源不变。执行实绩仅由`/private/tmp/calendar-v0121-slice2-closeout-20261028/`回执确认，不预写Git或部署成功。未读环境秘密、未连接Production数据库、未改外部项目；下一项工作等待用户选择与授权。

## 2026-10-28 — v0.1.21 Slice2兼容前端正式发布

用户确认Production数据库及真实匿名Schema Cache 4/4通过，明确授权Git Commit/Push origin/main、既有Vercel Production及验证。Repo-first：main/HEAD/远端main=608fcd1，17 modified+5 untracked；16个业务/SQL/测试原始指纹逐一一致。旧临时READINESS_REPORT已不在原路径，本轮按保留治理记录及对话原始SHA核验并重新测试，证据另存release-20261028目录。

Node996/996、WebKit/Chrome离线14/14、TypeScript/Build/diff-check通过，仅既有bundle提示；复核无Slice2外业务/依赖/配置修改。只提交审核22文件和必要发布状态，不含任何生产探针、临时报告、真实数据或凭据；数据库不重跑。Git/Vercel/Source/正式资源结果以独立回执记录，未取得证据不预写成功。Next Action为真实设备验收，用户验收前仍维护、不CLOSED/PASS；v0.1.20与Slice1状态保持。

## 2026-10-19 — v0.1.21 Slice2 缓存确认与兼容前端发布准备

用户报告Production唯一Patch、Postflight和4个负向探针通过；Codex未执行数据库变更。重核全部22文件实施指纹后，Node996/996、离线WebKit/Chrome14/14、TypeScript/Build通过，业务代码/SQL/测试无变更。匿名NULL参数新签名HTTP探针只用Build公开客户端配置，DNS ENOTFOUND、无HTTP响应，缓存保持NOT VERIFIED；不重试CLI/替换网络通道，不读真实Session/私密key，不制造业务行。原bundle提示保留。

仅更新必要发布状态记录：兼容前端发布准备READY，等待单独授权；缓存未确认时真实写入验收HOLD；维护停写持续至兼容前端上线，用户先做只读登录预检，发布后才实际保存/冲突/PWA验收。Git/Vercel另行授权，不恢复旧无条件RPC、不重跑Patch、不启动Slice3。完整验证/门禁见TESTING首节，外部证据frontend-ready目录；v0.1.20 CLOSED/PASS与Slice1 DEFERRED保持。

## 2026-10-17 — v0.1.21 Slice 2 本地条件保存与冲突保护

- Repo-first基线608fcd1066752070e9d93ace51d5bc1cafaffa5d、clean。用户批准实施现有content_revision CAS；未继续Slice1，未动邀请码/Membership/提醒/日历或历史SQL Patch，无新依赖/字段。
- 新增2026-10-17-v0.1.21-review-entry-conflict.sql，并同步canonical：新保存/标记签名必填expected，数据库UPDATE含版本条件；零行区分冲突/不存在/同版本no-op。旧签名拒绝且中文提示保留输入后刷新，detail为REVIEW_CLIENT_UPDATE_REQUIRED。原锁/授权/快照/历史/日期/四状态保持。
- ReviewEntryEditor保留冲突时四字段及基线，禁止直接保存/标记重试；最新内容只读展示；重新载入须window.confirm，取消/失败均不清稿，generation隔离迟到响应。按最新授权范围采用明确丢弃确认，不实现设计候选中的备份/合并系统。
- 完整验证、初次失败原因及最终结果见TESTING首节，日志/截图/本地API脚本仅/private/tmp/calendar-v0121-slice2-implementation/。本轮临时库/容器/合成登录角色已清理；未读真实凭据、未访问生产API/数据库、未使用真实账号。构建产物检测为远端Supabase，禁止在后端未部署时要求真实本地验收。
- 当前仅LOCAL VERIFIED / REVIEW PENDING，Production v0.1.20 CLOSED / PASS保持；无Commit/Push/Deploy，等待用户与ChatGPT审核。

## 2026-10-16 — v0.1.20 最终 Governance Closeout（CLOSED / PASS）

- 用户明确确认整轮六项UI/UX与补充六项创建Space菜单真实installed Production iPhone PWA验收全部PASS，逐项范围见TESTING首节；不是Codex自动验收。此前本地自动/本地iPhone Safari及正式部署核验均PASS，正式记录v0.1.20全域UI/UX及补充修复CLOSED / PASS，无阻塞性验收项。
- 收口前main/HEAD/origin-main/远端main均b021a41d4d02543e565a121ba6a8cdb17c988361、working tree clean；最新Production对应同SHA。GitHub7114613389 / Vercel jcaKrzrRQuptpwkHUGi2P8Udey2U success，正式7项资源与已验收业务发布一致。最后代码Node990/990、Browser105/105、TS/Build/语法/diff-check证据保留，本次不重跑、不宣称新增自动化结果。
- 仅PROJECT_STATE/DEVLOG/TESTING/DECISIONS/BACKLOG与README当前阶段索引：更新当前关闭状态、完成证据、现有v0.1.20条目、Next Action/Deployment/Handoff，历史记录保留且明确由最终验收接续，不批量改写旧Pending。不创建新版本。
- 非阻塞保留普通日历编辑通用“我的空间”来源文案与既有bundle提示；后续独立工程稳定性审查仅登记未启动，等待另行指示先只读。关闭不代表所有其他业务E2E或整个项目正式试用完成。
- 本次不修改产品源码/CSS/测试实现/依赖/配置/数据库/后台，不读环境文件/输出凭据，不继承用户Session；无外部项目更改，临时核验证据仅 `/private/tmp/calendar-v020-closeout/`。文档/diff/Project State Gate及Git/既有自动部署实绩由该目录独立收口报告记录，正常Commit/Push、不force或跳hook，不手动部署或改Vercel设置。

## 2026-10-16 — 创建表单 Space 补充修复正式发布准备（LOCAL ACCEPTED / PRODUCTION PWA PENDING）

- 用户确认日历/任务/清单/重要日及首页快捷新建本地 iPhone Safari 全部 PASS，授权本次 Commit、正常 Push 及 GitHub→Vercel 自动 Production。此前整轮六项正式 PWA PASS 保留；本次正式 PWA 尚未验收，不最终 CLOSED/PASS。下方旧 LOCAL ONLY/待本地状态为历史检查点。
- Repo-first：main/HEAD/origin-main/远端 main=e70c66f，21 modified+3 untracked无暂存；24项均为5旧生产+1新薄包装、11旧直接测试+2新fixture/browser、5治理记录，未知变更为0。代码/测试与已验收工作区指纹一致，本轮仅更新治理发布阶段，不重改UI或业务。默认/资格/ownership/API/编辑只读/顶部筛选保护保持，无“全部空间”归属项，无第二套框架、后台或依赖/配置更改。普通日历编辑来源文案保留为非阻塞遗留。
- 最终源码完整Node990/990、WebKit/Chrome105/105（原81+表单24），均无fail/skip；TypeScript/Production Build、browser脚本及hook语法、diff-check PASS；生产依赖audit0。此前首页真实入口12/12及375/430并排证据与源码/CSS一致，可复用；本次又生成完整forms/ui/filter/Space截图与测量。没有删除断言、放宽timeout或跳过测试。
- 发布前正式7项资源HTTP200，公开目标/publishable客户端/VAPID与最终Build一致，后端契约无变化。没有真实Session、OTP、生产业务API/数据库/后台操作，也未读取环境文件或输出凭据；临时日志和截图仅仓库外 `/private/tmp/calendar-space-release/`。
- Project State freshness review：Current version保持v0.1.20，无新Version Index；Current status/Next Action/Deployment转为本次发布检查点，Blockers为“暂无明确阻塞。”；单一提交使用Project-State-Review: updated，正常现有hook。提交前Production release/PWA acceptance均PENDING；实际Commit/Push/部署/资产核验以独立发布报告为准，不把授权当部署成功。用户正式PWA PASS前不追加最终closeout提交；如异常仅停止报告，不自行回滚或扩修。

## 2026-10-16 — 表单 Space 选择器补齐（LOCAL ONLY / USER SAFARI PENDING）

- Repo-first：main/HEAD/origin-main 均 e70c66f，开工 clean。用户确认此前六项正式 Production iPhone PWA PASS，补充发现创建表单原生 Space 菜单遗漏；保留旧 PASS，不将新问题提前最终收口。
- 检查真实入口：日历及首页日程共用 EventSheet/CreateTargetSelector，任务页及首页共用 TaskSheet/CreateTargetSelector；清单概览创建共用 ListEditorSheet，概览/详情改名归属只读；重要日页、首页快捷、日历投影编辑共用 ImportantDateSheet。四类创建原生 select 均替换，所有编辑原有不可迁移限制保留；Review 新建/更正/填写没有 Space 控件，保持页面具体 Space 上下文。
- SpaceTargetDropdown 仅固定 allowAll=false 并委托原菜单引擎。表单模式 portal 位于现有 dialog、避开 Sheet body overflow，按 safe/visual viewport 选择上下方、最大384×320、内部滚动；监听随关闭卸载清理。支持禁用项、异步资格变化、Tab/IME/Escape 只关闭内层并恢复焦点；原页面筛选行为保持。不重新选择当前 ID，保留原生日程 audience/任务 assignment 不重置语义。
- 父级仍构造同样 options/defaults/disabled：Task 只含已启用及当前选中项，List 保留 Personal 未启用提示且不能提交，Important 保留所有成员空间的禁用标记及主动选择占位；不改变 ownership、验证、保存、权限或 API。实际提交测试检查最终 space_id、草稿及忙态单次提交。
- 真实截图核对发现新增 background 简写遮掉原有 Chevron；先新增真实 computed background-image 断言并 WebKit RED，再改为 background-color，保留16px现有箭头。未以共用 class 代替视觉检查。旧 Node 原生 option 断言及 hooks 注入改为新控件契约/局部注入，业务断言与测试数量保留。
- 全量 Node 990/990；WebKit/Chrome 全部105/105（原81项+新24项），首页真实入口额外12/12。最后单条 Chevron CSS 修正后直接浏览器50/50、首页再验12/12、最终TypeScript/Build/语法/diff-check PASS，截图已刷新并查看，详见 TESTING。早期失败为旧 select 测试契约/React注入兼容问题，并非删断言或放宽超时；箭头问题单独真实复现修复。未改任何超时。
- 375/430创建、只读编辑、长名称、多选项滚动与低字段向上展开并排；真实控件16px/400/24行高/44px热区、12px左内距/48px右预留/12px圆角。证据、矩阵和完整文件清单 `/private/tmp/calendar-space-targets/REPORT.md`，截图 index.html/verified/，全部合成数据。桌面WebKit不等于真机软键盘、动态浏览器栏或安全区最终PASS。
- 实际5175新源码、LAN可达及公开配置对齐已核实，沿用未变后端能力契约，无OTP/Session/真实业务API；未读环境文件或输出凭据。生产代码仅5旧文件+1新薄包装，另直接测试及5治理记录；无依赖/数据库/配置/外部项目更改，无Commit/Push/部署/版本或最终CLOSED/PASS。

## 2026-10-16 — 全域UX正式发布检查点（LOCAL ALL PASS / PRODUCTION PWA PENDING）

- 用户明确确认本轮全部本地iPhone Safari验收PASS，授权Commit、正常Push及既有GitHub→Vercel自动Production；仅整轮收尾，不新设计/功能/版本。开工main/origin-main与远端main均5533b329，25 modified+4 untracked完整快照保护。
- 累计范围复审：UX-01至UX-09、Review贴边/焦点、Space原hook右滑、登录浅色/去标语、折叠入口/分组及首页三标题；15前端+10直接测试/夹具+5治理文件。日历时间/周期、SpaceFilterDropdown实现、所有lib数据/资格/ownership/默认创建规则、后台/配置/依赖未改。Auth/OTP/Push处理函数保持，React转义及原资格保护保留，无第二套菜单/弹窗/手势框架。
- 首次全量Node989/990：唯一失败是sheet-date-layout静态断言要求ui-safe-bottom位于class末尾，无法接受已验收桌面宽度class。仅改为精确class成员断言（另确认共享Sheet类），保留所有安全区/滚动约束和真实DOM测试；应用源码本轮未再修改。定向5/5，最终完整990/990无失败/跳过。原并行完整Browser81/81（UI26+筛选26+删除18+Space11），旧Chrome Calendar tap超时本轮未复现，未放宽timeout/删断言。
- 最终npm run build含TypeScript、相关mjs/js语法、diff-check PASS；官方registry生产依赖audit0，未安装升级。既有chunk>500KB提示保留。375/430四模块/空结果/展开收起、Hub精简、Review外部底距0最终真实截图/DOM通过；首页10场景证据与最终源/CSS指纹一致，复用无重复截图。
- 提交前Production公开静态资源7项HTTP200；目标/anon客户端/VAPID与新Build相同，backend契约未变。无真实Session/OTP/业务API、环境文件或凭据输出，不改Supabase/Edge/Cron等。发布实绩和准确Source/资产核验独立记录于本次报告，证据 `/private/tmp/calendar-ux-production-release/`；提交前Production release/PWA acceptance均PENDING。保持正式PWA人工检查点，用户确认前不最终CLOSED/PASS或追加closeout提交。

## 2026-10-16 — 首页三板块标题最后定向调整（LOCAL VERIFIED / FINAL USER LOCAL PENDING）

- 用户确认四模块顶部/空状态、次级折叠入口、Review两Sheet贴边、空间右滑、登录和功能中心本地iPhone Safari PASS，本次不再修改。开工main/origin-main5533b329，23 modified+4 untracked全部保护；另保存原本clean的两个首页文件。仅HomePage的HomeSection与HomeImportantDatesSection两处h2 class：text-ui-section→text-ui-list font-ui-semibold，实际20px/600/28行高→16px/600/24行高。复用tokens，不改全局CSS/其他标题/内容/业务。
- 真实HomePage+当前CSS，复用现有fixture/内存I/O，仓库外临时加载首页，不新增测试实现或仿造UI。WebKit375/430、Chrome375/430/1280，各有内容/正常全空，共10场景：三个标题16px/600/24；标题操作区仍44、header至内容8、卡片间20、文字左x32（手机），卡片/正文/主标题尺寸坐标与前逐项一致。重要日h2包含原44px按钮，保留触摸热区，文字行高24。实际导航和三个创建入口资格通过，预览3条日程/2条任务及空结果内容保持。375/430前后及桌面截图已实际查看；长截图fixed底栏位置为截屏方式，非新增布局变化。
- `node --test tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts`115/115；双引擎真实渲染10场景、`npm run build`含tsc、检查脚本语法、diff-check通过。旧chunk提示保持；无必要重跑全域。证据 `/private/tmp/calendar-home-title-check/`。实际5175新源码HTTP200、公开后台目标与Build一致，原能力契约不变，无真实登录态/OTP/数据操作。
- 仅2生产文件+DEVLOG/PROJECT_STATE/TESTING/BACKLOG接续记录。其余既有前端/测试/CSS指纹不变，不回退用户PASS成果；无业务逻辑/数据库/后台/依赖/配置/外部项目变更，未读环境文件/输出凭据。仅待首页最终本地验收，不Commit/Push/部署、新版本或最终CLOSED/PASS。

## 2026-10-16 — 次级折叠入口统一及四模块完整横向复核（LOCAL VERIFIED / USER SAFARI PENDING）

- 接续全部未提交工作；main/origin-main仍5533b329。开工23 modified+4 untracked逐文件快照保留。用户最新确认回顾两Sheet左右/底部、空间右滑、登录PASS，UX-01至UX-09主要视觉基本满意，本轮不重改已验收部分。
- 真实before：任务透明、14px/500、高44、文字x16；清单白底1px描边、16px/600、文字x33；重要日白底1px描边、14px/400、高46、文字x29。清单虽写min-h-14，但现有非layer页面button规则使实际高度为44，不能把56px class当实测。主区至次级入口任务12px、另两页20px；主分组清单600/重要日400而任务/回顾500。
- 仅提取任务已有轻量入口为小型ui-module-disclosure样式：透明/无描边阴影、14px/500/20行高、44px热区、18px灰绿Chevron、左右无额外内缩；三页接入原summary/button，不改状态/计数/过滤/排序/数据读取/列表操作。清单和重要日主分组字重及区块间距作为完全同类差异统一500/12px；展开正文原12px间距保留。回顾不新增折叠区域。
- WebKit375/430、Chrome375，真实四组件+当前CSS，合成有内容/正常空结果，共24个页面/数据状态实例：全页收起/展开并排、返回/新建/筛选框、主分组/空结果/次级列表及实际页底均检查。三入口实际样式与坐标比对、触摸、Enter/Space、计数、展开操作、焦点和收起恢复文档高度通过；有内容时绝对y差异来自行数/内容高度，不强行对齐。375三入口x16/宽343、高44，430宽398；同等空结果入口均y253，展开正文间距12。正常空结果60px高，无白卡/图标。
- 明确剩余：清单筛选16px/600、其他16px/400；任务筛选边框比另三页浅；任务行标题500、另三页600，来源辅助信息也有12/13px差异。筛选框既有冻结和内容强调层级需要设计确认，本轮留证不擅改。430回顾筛选398与另三页384属于原宽度约束；Review历史计数/分页/刷新、重要日日期独立卡片和完成态操作保留合理业务差异。未对全部权限/资格/仅次级有数据/分页/失败组合制作完整视觉快照，不声称所有状态已审查。
- Node80/80、串行浏览器70/70（UI26+筛选26+删除18）、补充DOM数量断言3/3、npm run build含TypeScript、Node语法和diff-check通过；Build既有大chunk提示不变。先RED3/3复现视觉差异，再GREEN。源码五轴复审未见本次改动引入业务、权限或性能问题；App/Space/Review/登录/通知等已有文件与开工指纹相同。截图、DOM、完整报告与日志在 `/private/tmp/calendar-disclosure-review/`，已实际查看375/430并排及Chrome/页底截图。
- 当前增量仅4个前端文件、原有UI browser fixture/测试和5份治理记录；不增加文件/依赖、不改后端/配置/真实数据，无Commit/Push/部署/版本或最终CLOSED。未读环境文件/输出凭据/继承登录态，仓库外仅临时证据。5175真实新样式/公开目标与Build对齐，LAN200；下一步只需用户复验三折叠入口并审阅剩余设计差异，无需保存删除或重验已PASS部分。

## 2026-10-16 — 回顾新建/日期更正底部悬空定向修复（LOCAL LAYOUT VERIFIED / USER SAFARI PENDING）

- 用户最新iPhone Safari：空间管理右滑、登录配色/标语PASS，禁止再次修改；回顾左右贴边PASS、底部悬空FAIL。用户明确撤销上一轮“保持垂直位置”约束，仅修两个Review弹窗。main/origin-main5533b329，开工23 modified+4 untracked全部27文件在仓库外快照保护；App/SpaceManagementPage及其手势源码与开工指纹相同。
- 完整布局链实测：两个弹窗不是Portal，Overlay是视口fixed/inset0、flex-end、祖先transform/filter/contain/backdrop均无定位干扰；外层遗留py-4把Sheet抬高16px，内部safe-bottom并不能抵消外层padding。删除确认Overlay padding0，bottom贴视口。两端原四角圆角也与贴底Sheet不符；不是RPC/日期/焦点逻辑问题。
- 测量同时发现旧UI browser HTML缺doctype进入BackCompat，form额外默认margin-bottom16px，旧32px读数混入夹具误差；正式index.html本来是standards。仅给现有测试响应补doctype，不改正式HTML。CSS1Compat双引擎375/430修复前新建top540/bottom796、更正top552/bottom796，视口底812，外距16；删除top608/bottom812，外距0。历史32px及“原位置保持”记录仅为此前检查点，不冒充真实标准页面结果。
- 两个弹窗仅增加同一Review Sheet外层/内容类，接入现有删除确认同一几何规则组：手机外层padding0、flex-end、宽100%/max512、仅顶部24圆角、内容内部padding-bottom=max(20px,safe-area)、受视口限制且内部可滚动。桌面沿用既有居中规则并保持原max448；无新组件/Portal/定位系统、无visualViewport监听/业务改造。新建top552/bottom812/h260，更正top564/bottom812/h248（375/430双引擎相同），外距0，与删除Sheet底边相同。
- 保留既有Keyboard Hook/Tab/IME/Escape/取消/restore/busy锁及全部日期/提交函数；Review render前业务字节不变。新增直接DOM边界：开前页面滚动、内部safe-bottom算式34px替换模型、200px短视口内部滚动及恢复812、date fill/focus/Tab、Chrome背景wheel不滚动、桌面宽度居中。模型不能证明Safari原生日期选择器/软键盘/浏览器底栏或真实notch，留给用户。
- 针对Node35/35、定向浏览器8/8+边界2/2、TypeScript/Build/Node语法/diff-check通过；最终相关UI23+原删除18串行集成41/41通过，完整证据见TESTING。既有bundle提示保留。截图/完整祖先/Overlay/Sheet/visualViewport数据在 `/private/tmp/calendar-review-bottom/`，已查看375/430前后及正常删除同条件并排。
- 本次增量仅ReviewHistoryPage/ReviewDetailPage/styles、原UI browser测试和5份必要治理文档。未碰已验收App/空间手势/登录、后台/依赖/配置/私密Session或环境文件；无Commit/Push/部署/版本。实际5175标准HTML/新类/公开后台配置与Build及LAN HTTP200对齐；沿用不变后台能力契约。只待两个Review弹窗真机复验，不重验已PASS的空间和登录，不最终CLOSED/PASS。

## 2026-10-16 — 首轮iPhone Safari反馈：三项定向修正（当前未提交UX工作的延续）

- 用户首轮本地iPhone Safari整体基本满意，指出回顾短弹窗左右留白、空间管理右滑缺口、登录深色/旧标语；仅处理这三项，不重新实施UX-01至UX-09。main/origin-main仍5533b329，开工23 modified+2 untracked；仓库外逐文件快照/指纹保护25个既有工作文件，无reset/restore/清理。
- 回顾真实375/430双引擎RED：新建/日期更正x16、宽343/398，删除确认x0、宽375/430，原因是两个旧overlay的p-4。仅改为手机px0/原py4、与既有移动确认相同max512（桌面仍448）；原items-end/桌面居中、内部padding、safe-area、日期输入、圆角/高度策略保持。修复后x0、宽375/430；合成短内容新建y524/h256、日期更正y536/h244与修复前相同，bottom780不变，不把此次横向统一扩大成重新贴底。回顾render前业务与本轮开始快照逐字节相同。
- 空间管理RootApp WebKit RED：真实“我的→空间管理”后，在SpaceRow文本派发touch PointerEvent down/move/up仍停留管理页。根因是SpaceManagementPage从未接入useMobileSwipe；原v0.1.20冻结仅Calendar及四模块列表，非本轮CSS/焦点改动引入的回归。复用原hook/识别器及App共享trailing-click guard，scope按账号/详情Space重置，busy禁用，右滑调用原onBack（详情→管理→我的）；SpaceRow仅展示行显式允许手势，创建/加入/危险按钮、输入等继续排除。aria-modal阻断及原dirty确认保持，没有第二套手势或新路由。
- 登录Logo为Lucide CalendarDays SVG，不是位图。原大色块虽用UI v2 accent(67,101,82)，仍显过深；改用已在通知图标/回顾选中态使用的accent-soft(232,238,230)底+accent文字/线条。邮件/OTP两个按钮同组合，对比度5.5257:1；实际与通知图标computed颜色比较。删除旧“两个人的小日程本”，保留共享日历、44px图标行和24px到表单间距，无新宣传语/新色token。Auth state/effects/handlers与本轮开始快照逐字节相同。
- 最终相关Node123/123、UI21/21、Space手势11/11、原删除18/18及筛选独立复跑26/26 PASS，最终TypeScript/Build/语法/diff-check PASS。首次并行浏览器75/76，唯一Chrome日历tap执行超时在单独完整筛选26项全通过，未改菜单/超时，不伪称单次76/76。详细命令、触摸边界和证据见TESTING；业务后端、原SpaceFilterDropdown/日历时间/底栏和UX既有成果保持。只修改4个原前端文件、既有UX browser测试及2个新增Space浏览器fixture/测试，并接续5份治理记录；不Commit/Push/部署/版本，不最终CLOSED/PASS。外部项目无修改，不打开环境文件/打印凭据或驱动真实Session。

## 2026-10-16 — 全域UI/UX冻结修整 UX-01至UX-09 — LOCAL AUTOMATED PASS / USER ACCEPTANCE PENDING

- Repo-first：main/origin-main均5533b3299295b31d3779b58aea200965df521f6f、初始clean；读取AGENTS与既有治理/审查报告。用户冻结范围分四组本地实施；不新建版本、不Commit/Push/部署、不变更后端/依赖/配置。上一轮筛选器已Production发布、用户主要交互正常但回顾间距仍有问题，未最终治理收口。
- UX-01/02：任务/清单/回顾历史/重要日复用小型header/等宽两侧grid样式，20px/600、屏幕居中、Sticky；删除回顾52px补偿，仅历史页重排，不改详情/编辑正文。保留左右操作及safe-area；历史回顾辅助标题仍14px/500。375/430双引擎实测标题y26/h28，筛选器y76/h44，标题至筛选器22px，header133px；旧回顾筛选器y120→76。筛选器原宽度/字号/字重及菜单本身不改。
- UX-03/04/06：功能中心仅成功空回顾/重要日主值改暂无，保留0数量、实际数据、Space上下文与错误/加载语义；四入口删重复说明、64px热区，旧约88–89px。四模块等价正常空结果复用透明14px/400/20px行高纯文字、20px上下padding，375px均y181/h60；已完成/历史等分组含义保留，历史重要日空结果也统一，无资格引导/错误/加载不混同。移除该空结果的重复新建按钮，顶部新建保持。
- UX-05：复用useListModalKeyboard，三类新接入（回顾新建/日期更正、通知）仅opt-in Tab循环、背景滚动锁和明确opener恢复。真实WebKit先复现date子字段Tab直接跳BODY，后用控件级Tab循环修复，日期内部仍可方向键操作；IME、Review同步忙锁/取消/失败恢复保留，通知沿用原操作中可关闭语义；旧List/delete调用不启用新options。测试覆盖初始焦点、正反Tab、IME Escape、取消/Escape/恢复及忙态拒绝关闭。
- UX-07/08/09：只修List/Important来源/保存到/确认上下文、清单创建反馈及Space管理具体空间行的实际名称，类型/资格说明不批量替换；Calendar独立来源类型文案不扩展。Auth/OTP及通知复用UI v2暖白/灰绿、44px控件和克制阴影；只移除退出登录右侧Chevron。Auth handlers、通知inspect/enable/send/disable、signOut及Review业务handlers与HEAD字节比较相同，src/lib/数据库/依赖不变。
- TDD与最终验证：原Hub主值/副文案、真实header/empty/focus测试先失败后通过；Node全量990/990与最后局部40/40 PASS（无业务测试移除），WebKit/Chrome61/61 PASS（原删除18+筛选26+新UX17）。旧筛选几何断言更新四模块本轮冻结y76，仍校验原宽高/字体及全部菜单行为；最终npm run build含tsc、两browser脚本node --check、git diff --check PASS。原>500kB bundle提示保留，不扩展打包重构。
- 真实组件/原hooks/原CSS仅边界I/O内存化，测试禁用env文件及拦截所有网络，未伪造UI/操作私人数据。375/430完整页面与1280桌面截图、并排before/after、metrics及焦点轨迹在仓库外 `/private/tmp/calendar-ui-consistency/`；已实际查看四模块header/空结果、回顾与Hub前后、登录/OTP/通知截图。readiness只比较公开JS/Build/实际Vite配置并核验5175及LAN HTTP200，不读取环境文件/用户Session，不调用业务API。
- 最小用户真机验收见TESTING；手指滚动、软键盘/真实safe-area、原生日期控件及设备通知能力仍以用户结果为准。仅更新五份必要治理记录为本地自动PASS/用户待验收，不提前CLOSED/PASS；没有外部项目文件、环境文件、凭据或Production数据变更。

## 2026-10-16 — Space筛选器正式发布门禁 — LOCAL IPHONE SAFARI PASS / FINAL PRODUCTION PWA PENDING

- 用户确认真实账号本地iPhone Safari功能/视觉验收PASS，冻结已验收UI；明确授权一个实现Commit、正常Push origin/main及既有GitHub→Vercel自动Production前端发布，不创建第二次手动部署。发布前main/origin-main及独立远端均为afd6e35a331af2d58db4cf5c4c16e3650928103e。
- 23文件范围：7个前端组件/CSS、10个测试/fixture、package浏览器测试脚本和5份治理文档。全部属于五模块筛选器及回顾标题调整，无未识别额外改动、新依赖/lockfile、环境文件、后台或生产配置变更。CurrentSpaceApp业务尾部、TaskRows/TasksArea尾部及清单/重要日/回顾render前业务逻辑与基线逐字节相同；原资格/ownership/独立状态记忆/创建默认/异步失效与失败恢复保持。
- 992→990仅因current-modules-interaction的CalendarPicker从参数循环移除：旧Sheet的Tab/IME Escape/取消/恢复焦点及opener消失回退两例不再适用；其他参数和业务测试未删除，aggregate-calendar的Sheet例一对一替换为适配器例。新菜单的键盘/取消/日历重挂载恢复焦点、真实触摸及null-relatedTarget不吞click由双引擎真实DOM覆盖。复核全量990/990、浏览器44/44日志，后续筛选增强26/26与日历10/10增量PASS；源码未实质改变，不机械重跑全量。
- 最终npm run build（含TypeScript）、新增browser文件Node语法及diff-check PASS；原bundle大小提示非阻塞。发布前后仅对正式公开资源/配置作只读核验，不继承登录态、不发送OTP、不操作生产业务数据。实际Commit/Push、Vercel Source/状态、资源证据以本次独立发布报告为准，不以授权冒充成功。
- PROJECT_STATE/TESTING/BACKLOG/DECISIONS接续为用户本地验收PASS、正式发布已授权、最终Production PWA待用户。每次push前按现有Project State Push Gate审查及准确trailer，成功push后只读freshness review；Next Action保持用户PWA反馈，不在本次执行最终CLOSED/PASS收口。正式版本v0.1.20不变，下方本地Pending均为历史检查点。

## 2026-10-16 — 五模块Space筛选器统一 — LOCAL AUTOMATED PASS / USER ACCEPTANCE PENDING

- Repo-first：main/本地及独立远端origin-main均为afd6e35a331af2d58db4cf5c4c16e3650928103e，初始clean。用户冻结设计已授权实施；旧删除交互与分组修复CLOSED/PASS保持，本轮不改变正式版本v0.1.20。
- 新增小型SpaceFilterDropdown，仅接收候选Space/id/回调和触发样式；Portal固定定位，跟随触发框、窗口/祖先滚动、visualViewport及安全区，菜单最大384px/320px高、独立滚动。复用UI v2 tokens/下箭头；键盘方向/Home/End/Enter/Space、Tab退出、Escape/外点关闭，选中后恢复到仍存在或日历重挂载后的触发框。不通过blur/relatedTarget关闭。
- 五模块接入保留触发框实际位置、宽度、字体字号/字重；实际名称用于筛选器，其他来源文案/数据库名称未变。回顾移除可见标签但保留原控制位置和ARIA名称，历史标题改14px/500、内容前留白20px。旧Calendar Sheet被替换，没有引入菜单框架/新依赖。
- TDD：真实WebKit基线先因缺少下拉listbox失败。实际五页面及原hooks/请求守卫运行，仅后台I/O内存化；固定5175拦截全部请求、envFile=false，不操作真实账号或业务API。对旧提交真实渲染逐项比较375/430触发矩形/字体，并检查菜单实际字体、几何、遮挡命中、滚动、窄框宽菜单、安全区短视口、真实tap及null-relatedTarget失焦插入、快速切换晚响应/失败重试、资格pending关闭和创建默认目标。
- 验证：Node990/990、WebKit/Chrome44/44（既有删除18 + 新筛选26）、TypeScript/Build、node --check与diff-check PASS。原两个Calendar“模态Sheet”夹具用例随非模态设计移出，其键盘/取消/焦点行为改由真实DOM测试覆盖；所有业务测试保留，原select结构期望改为共享筛选适配器。移动WebKit运行时不支持wheel输入，菜单滚动位置/边界通过DOM验证，滚动后tap为原生输入；Chrome另有原生wheel，真机手指滚动留给用户。
- 源码比较：CurrentSpaceApp及其后整个业务尾部、TaskRows/TasksArea尾部、清单/重要日/回顾页面render前逻辑与基线逐字节相同；src/lib、数据库/RLS/RPC/Realtime/Push/Cron/Supabase配置、创建表单及lockfile均未变。Build公开后台目标与已验收Production一致，无新后台能力要求，不重复认证审计或继承用户登录态。
- 375/430五模块并排与回顾关闭态截图已生成并实际查看，保存在本Chat的space-filters/目录。既有大bundle提示非阻塞。Vite按现有命令启动固定5175/strictPort，监听局域网；用户自行真实账号/iPhone Safari最终视觉与触摸验收仍Pending。未Commit/Push/部署，没有外部项目或环境文件修改，未打开/打印环境文件或凭据。

## 2026-10-15 — UI修复Governance Closeout — CLOSED / PASS

- 用户明确确认正式Production iPhone PWA最终验收PASS，本轮清单空/非空分组改名与删除、两种非空删除范围、移动端全宽贴底确认外壳、跨模块删除确认内容层级及特殊安全规则全部通过。关闭范围仅为本轮UI修复与验收，不表示整个项目完成正式试用或所有业务E2E。
- 验收应用基线 `8d7fb252c60b75688d0a736be6f761c0506ff0b5`；对应GitHub Production deployment 7093050865 / Vercel `HSqce4foW3jffYGfjpmRi5rAdrKw` success。首个功能实现Source为 `b0487c106cc654dc72de5054191480376b9aacc8`，8d7fb25为docs-only发布记录且正式应用资源与通过Build一致。
- 自动验证证据：全量Node992/992、WebKit/Chrome18/18、TypeScript、Build、Node语法、diff-check均PASS。实现源码未变，不重复全量测试；既有bundle大小提示非阻塞。无数据库、RLS、RPC、Edge、Cron、Auth、Production业务数据或环境配置变更。
- 本次仅更新治理文档并按用户授权执行普通Commit/Push；Vercel沿用既有Git集成，若其自动部署则只核验结果，不主动触发部署。最终Commit、远端同步和Production部署状态见本次交付报告。
- 本轮没有新版本号；下一步等待用户提出需求讨论，不启动筛选器或其他功能。

## 2026-10-15 — UI修复Production发布成功 — DEPLOYED / FINAL IPHONE PWA PENDING

- 功能提交/首个Production Source `b0487c106cc654dc72de5054191480376b9aacc8`：fix(ui): restore WebKit group actions and unify delete confirmations。20文件完整纳入，无凭据/环境/调试产物；正常push origin/main成功，Project State门禁PASS，随即只读freshness review POST_PUSH_STATE_CURRENT。
- GitHub Production部署 7092894811（vercel[bot]、正确仓库/环境/精确SHA），Vercel 2jNzviS264gyfMpKzzpNkXGVMHMy / 状态success。正式域名HTML及JS index-DYnsqgws.js、CSS index-CgQs3Nqx.css、manifest、sw核验PASS；JS SHA256 6e6015f3ffb5e6004f8b1b38b87ed5510ad9910259f4ce115f303c639bcb996c，CSS SHA256 b2bcfbe738c002406d2fc7536bbb1899bf5abf09b4360d013c7466b07352a9e3，四资源与已验证本地Build逐字节相同，焦点修复/统一层级及特殊内容标识存在，公开目标/客户端/VAPID配置与验证Build匹配。固定部署域名为Vercel登录保护页，未绕过或登录；元数据由GitHub/Vercel关联记录核对，资源由正式公开域名核对，不把保护页当作应用资源。
- 全新无登录Chrome375px正式首页：验证码入口渲染PASS、零pageerror、零后台请求，实际加载正确JS/CSS。未发送验证码、未继承登录态、未调用业务API；未操作数据库/RLS/RPC/Edge/Cron/Auth/业务数据。992/992及WebKit/Chrome18/18已验证源码未变，最终Build/TS/语法/diff-check保持PASS，生产依赖audit0，原bundle警告非阻塞。
- 用户本地iPhone Safari全部五项验收PASS保持；最后Production installed PWA真实验收仍待用户，尚未CLOSED/PASS。最少重开正式PWA，用可丢弃分组复验改名/取消/两范围及普通/特殊确认外形和层级；无需删除真实Space或重测Push。
- 本次授权包含实际发布记录收口，因此本条作为后续docs-only提交/正常push接续。上方SHA明确是首个功能发布证据；docs-only最终Source/部署单独核验，不把功能SHA冒充永久最新。后续每次push继续执行预审与只读post-push freshness review，Next Action保持用户最终PWA反馈。没有新的UI/业务代码改动，不重复全量/E2E。

## 2026-10-15 — UI修复正式发布门禁 — USER IPHONE SAFARI PASS / PRODUCTION PWA PENDING

- 用户明确确认五项本地iPhone Safari功能/视觉PASS：空/非空分组改名删除、两范围、贴底外壳、清单基准内部层级、原特殊规则/安全确认，并授权本轮Commit/正常Push/origin-main及既有Vercel前端发布。正式PWA用户最终验收前不CLOSED/PASS。
- 20文件范围逐项复审，8个前端UI/CSS、6个测试/fixture、package测试脚本和5份治理文档均属授权修复；无env/凭据/调试产物或额外功能。源码/测试早于最终992/992与WebKit/Chrome18/18日志，源码未变不重跑全量；最终npm run build（含tsc）、Node语法和diff-check PASS，JS index-DYnsqgws/CSS index-CgQs3Nqx与最终验证产物一致，原bundle warning非阻塞。官方registry生产依赖audit：0/0/0/0/0；原npm镜像不支持audit，命令级切换未修改配置。
- 独立远端main=5e171949d2c83c93ee8caa151426acc900b7ffb1与本地/用户基线一致；GitHub现有Production部署通道可用。按一个功能修复提交与后续实际发布记录提交组织；每次push前审查Project State并附准确trailer，每次成功push后只读freshness review。Next Action保持稳定为用户正式PWA验收，不把即将完成的同次push写成长期业务状态。
- 全部既有删除范围/锁/权限与后台保持；不触及SQL/RLS/RPC/Edge/Cron/Auth或业务数据。若前端部署/静态核验失败则停止报告，不扩大范围；保留此前5e17194作为可识别的历史前端版本（有已知WebKit分组缺陷），任何回退另行处理，本轮不操作后台回退。实际Source/部署ID/资源证据在部署成功后记录。

## 2026-10-15 — 删除确认内部视觉统一（清单唯一基准）— LOCAL PASS / USER PENDING

- 用户已确认真实iPhone Safari分组改名/删除、贴底外壳、触摸按钮滚动安全区PASS，保持此验收事实；本轮仅按用户明确指定的清单内部设计统一，不重开Auth/环境审计或已验收外壳，也不宣称installed PWA已通过。
- 真实结构盘点：Event/Task保留编辑居中头和表单留白/48px通栏按钮；分组名称混入标题；重要日加“确认”；Review对象无标签；Space的“确认”标题/成员信息顺序不同。原因是此前只合并外壳，每模块仍有独立正文模板。新真实组件回归在旧版分组标题上RED。
- 复用清单实际18px/700/28px标题、14px/24px段落、加粗对象、12px段间距、20px按钮前留白，抽为一组ui-delete内容角色；取消/删除为16px/600、44px热区、12px圆角、8px间隔、右对齐。Event/Task删除态使用相同正文，不显示编辑保存头；常规编辑态和所有处理函数不变。普通动作统一取消/删除，双确认/范围处理保留明确命名。对象后的空间信息只展示已有上下文，不新读数据。
- 保留：整清单/Space两步及永久删除警告，非空分组两方式/项目数，重复Event两scope，Review双方永久删除/Personal/草稿提示，清单项目未保存编辑提示，以及移除/退出/转让的后果。非删除弹窗不在本轮改造范围，无大型组件框架、无模块独立CSS覆盖。
- 真实WebKit/Chrome18/18 PASS，含16内容状态×两引擎逐项比较实际字体/坐标/间距/按钮/必要文案；375px主检查及既有430px/桌面/短高/触摸取消/失败重试/锁保持PASS。生成并查看普通6列、特殊6列、成员3列375px并排真实截图；同焦点状态比较，未仅凭class判定。相关136/136、最终全量992/992、TypeScript/Build/Node语法/diff-check PASS；既有bundle警告保留。
- 范围：src/App.tsx、styles.css，以及ListSheets/ListDetailPage/TaskSheet/ImportantDateSheet/ReviewDetailPage/SpaceManagementPage；tests/list-groups.browser.mjs及4个既有Node测试仅更新新文案/删除态结构期望；5份治理文档。原package测试脚本与fixture及全部旧修复保持。预修改快照比对：已验收外壳CSS逐字节相同；所有变动组件既有mutation/权限/键盘逻辑前缀一致，scope选择回调和RPC参数不变。无src/lib/SQL/RLS/RPC/Edge/Cron/public/lockfile或外部项目修改，无新依赖/.env读取/凭据输出。
- PROJECT_STATE同步为内部视觉本地完成/待用户确认；正式版本v0.1.20及Production5e17194保持。不Commit/Push/部署，等待用户反馈；详细规范/命令和边界见TESTING。

## 2026-10-15 — 清单分组WebKit触摸修复 + 统一确认Sheet — LOCAL PASS / USER PENDING

- 用户Production反馈修正此前Pending：Review日期/删除、清单项目和其他既有确认PASS；空/非空分组改名/删除FAIL。基线main/Production5e17194，工作区初始干净。用户批准方案与WebKit缓存下载后实施；无项目新依赖、Git发布、后台/数据修改。
- 真实WebKit375/430四入口均复现：菜单自动focus首项，触摸时null-relatedTarget失焦在click前卸载菜单。原Chrome触摸未复现；永久真实DOM回归先失败后通过。缺陷代码自ea820fb存在，d514b71未修改该handler；原992套测试直接调回调/替换hooks，漏掉实际DOM事件顺序。修复仅在focus目的地已知且在菜单外时关闭，外部pointerdown/Escape/键盘离开继续保持。
- CSS合并既有List/Important/Space确认壳规则，Event/Task及重复Event仅删除态接入；手机全宽贴底、32rem最大宽度、24px顶部圆角、底部安全区至少20px，桌面居中/四角圆角/24px外边距。保留全部内容、业务函数、两范围与二步确认，不新增组件体系。用户已决定外形，无待选视觉规范。
- 浏览器测试采用真实React/DnD/useListDetail/弹窗/写入函数，仅后台I/O内存化；新增npm run test:browser且无package-lock改动。WebKit/Chrome16/16，覆盖改名/删除取消/两范围/失败重试/锁、菜单键盘/外点、项目及整清单；375px每引擎15确认状态、430px烟测、1024px居中与360px高滚动PASS。15张WebKit375截图已生成，分组/Event/Review/重要日/重复Event代表项已视觉检查。相关126/126、全量992/992、tsc -b、Build PASS；原chunk警告保留。最终docs/diff-check另见收口验证。
- 5175新菜单/浏览器公开配置与本地Build目标一致，无.env读取或凭据输出；只读匿名列探针401/42501、OPTIONS负对照同样200，不冒充认证postflight。保持既有Production后台审计证据，真正账号/真机验收前须完成认证能力Gate；本轮不驱动登录会话。详见TESTING的复现、命令、外壳盘点与最少真机验收边界。
- 五轴复审：焦点修复不改变提交路径/权限；既有ref锁/确认与错误恢复保留；所有新增CSS限于确认态和既有确认类，常规表单宽度不变；无新增生产依赖或泄密日志；没有数据库/外部项目代码变更。PROJECT_STATE同步为本地待反馈，不新建版本，不提交/推送/部署。
- 修改文件：src/components/ListDetailPage.tsx、TaskSheet.tsx、ImportantDateSheet.tsx，src/App.tsx、src/styles.css；tests/list-groups.browser.mjs、tests/fixtures/list-groups-browser.jsx；package.json（仅测试脚本）；docs/TESTING.md、DEVLOG.md、PROJECT_STATE.md、DECISIONS.md、BACKLOG.md。没有外部项目代码变更；项目外仅授权的WebKit/随附FFmpeg缓存、临时验证脚本/日志和本Chat截图。未打开.env文件；仅内存读取/比对浏览器公开客户端配置，未打印凭据。最终node --check与git diff --check PASS，git status为11 modified +2 untracked新测试文件；无commit。

## 2026-10-15 — Review + confirmation UI frontend release — DEPLOYED / FINAL IPHONE PWA PENDING

- Review实现提交8f5efd1；确认UI/验收治理提交及首个功能Production Source `d514b71d348d74dc12ebe46345b475c163d08b25`。正常push origin/main成功；GitHub Production deployment7089323536 / VercelBZbyFYcM8Erdbq19VmWA3NEFEruv success，vercel[bot]记录绑定正确仓库/Production环境/精确SHA。部署地址cross-platform-shared-calendar-ki0u199lj-ping178.vercel.app。
- 正式域名HTML、JS /assets/index-0ga2zs_T.js、CSS /assets/index-DBzd7NWS.css、manifest及sw均200；JS/CSS与已验证本地Build逐字节相同。Review日期局部样式/删除RPC/App确认、清单项目/恢复输入确认、邀请码确认和既有分组两范围均在新构建；目标ximazjhxvmktpcdbypka、原VAPID公钥匹配。未输出公钥或凭据值、未依赖上传.env.local。
- 992/992、TypeScript/Build、375/430真实组件与用户五项本地真实验收均保持PASS；本轮源码未变，复核证据不重复全测/E2E。未修改Production SQL/Edge/Cron/Auth/Storage/业务数据，Review已安装补丁只提交源码。推送后只读状态复核POST_PUSH_STATE_CURRENT。
- 本次授权的docs-only发布记录有其独立最终Source；上方SHA为首个功能发布证据，最新Source由独立部署报告核验。最后Production iPhone PWA由用户检查日期边界/确认取消与一次删除/分组范围/邀请码取消；不提前CLOSED/PASS。之后暂停常规开发、真实使用观察，无新版本。


## 2026-10-15 — Review + destructive confirmations release gate — USER LOCAL PASS / FINAL PRODUCTION DEVICE PENDING

- 用户确认五项本地真实验收全部PASS：Review App确认取消/删除、List Item取消保留/删除、空分组确认/删除、非空分组两范围、邀请码提示/取消；Review日期更正真实PASS保持。Review删除Production RPC及Postflight已完成；Event Collaboration及真实Push已验收，不重做。
- 发布前19文件完整审查，全部属于Review日期/删除、删除确认及测试/治理。正式review-delete补丁SHA25620aeff18f86e36d6e3328cc34c10421472ab315d3bfc5c17aa3b11dc49dc107d与已安装后台一致，仅提交源码记录，不执行SQL。非docs文件早于最终992/992测试日志，src也早于已通过TypeScript/Build记录，源码未改变故沿用结果，不重复完整自动/E2E；diff-check和敏感字面量扫描PASS。
- 远端main与批准基线305681e一致，无额外改动、依赖/env/调试素材。按Review与清单/邀请码确认组织提交，发布结果以独立GitHub/Vercel Source及正式资源核验记录为准。用户明确授权Commit/Push/前端自动发布，无Production后端操作；最终iPhone/PWA人工验收前不标记本轮CLOSED/PASS，不新增版本。以下LOCAL/PENDING条目为历史检查点。

## 2026-10-15 — Destructive action confirmation audit — LOCAL UI / USER ACCEPTANCE PENDING

- 全量检索window.confirm/confirm()/alert及所有可见delete/remove/clear/reset路径：普通Event与Task为现有Sheet内二元确认，重复Event保留only-this/this-and-future自定义范围选择；整清单/Space保留两步，非空分组保留“仅删分组/含内容”两种RPC参数；Important Date、移除/退出Space、转让所有者均为App确认。未发现alert；lists-detail.ts中confirm()仅重排成功回调，不是浏览器弹窗。
- 本轮仅3个UI文件：Review删除从原生confirm改为复用ui-space-confirm/现有useListModalKeyboard，保留双方/Personal/草稿提示及原RPC/身份/回执/失败/防重；List Detail项目、空分组由直接删除改为先确认，清除recovered输入由原生改App确认；InvitePanel轮换旧码立即失效，补前置确认，保持原RPC与成员权限。普通二元确认取消在左、危险按钮在右；范围型操作保留既有布局，不新建通用组件或CSS。
- 使用真实页面handler的12项新确认保护/流程测试，Review/Item/Invite取消零调用、确认重复一次、失败留在确认层可重试、空分组先确认；旧邀请码回归同步增加确认步骤，原成员/失败/防重断言保留。首次全量发现旧测试“点击即请求”假设，修正测试后最终全量992/992、TS/Build/diff-check PASS（既有chunk警告）。既有Review日期/数据/SQL测试保留，不重复数据库运行。
- 隔离真实React组件+内存API：375/430×Review/Item/空分组/分组范围/恢复输入/轮换6类共12布局；均无横向溢出，按钮>=44px，零原生弹窗/pageerror。确认取消、重复提交、失败重试；Review焦点返回/Tab/Escape；Item取消保留草稿；恢复输入取消/清除均无服务器写；分组两scope保留。截图本Chat delete-confirm/，Chrome结果不替代iPhone/PWA。
- 保留：草稿离开/放弃编辑的6处原生confirm（非本轮删除）；头像替换/恢复默认的已验收自动旧照清理（是否加额外确认属替换产品流程，非独立删除权限调整）；通知关闭/登出是可重新开启/登录的设备状态操作；表单清空日期/emoji仅未保存草稿。Space失败关闭确认后重新核验资格、失败不关闭详情的既有恢复不改；Event重复范围失败回原表单显示错误、不改变RPC语义。
- 用户已确认上轮Review日期更正、取消/确认删除真实PASS；本轮只是确认UI待验，不倒退该功能事实。原14未提交保留，既有SQL/schema/数据函数、日期CSS/测试字节不变；无Production请求/写入/真实登录态操作（只读本地模块确认目标），不Commit/Push/部署。

## 2026-10-15 — Review delete Production backend — DEPLOYED / REAL USER ACCEPTANCE PENDING

- 用户确认日期更正/删除入口视觉，并单独授权Review后端。Management API确认ximazjhxvmktpcdbypka ACTIVE_HEALTHY、delete_review_round不存在、Review前置结构/RLS/表ACL/8既有函数源码与canonical一致后，仅执行2026-10-15-review-delete.sql一次。SHA-256：20aeff18f86e36d6e3328cc34c10421472ab315d3bfc5c17aa3b11dc49dc107d；成功，NOTIFY schema reload包含在该事务中，未重跑其他补丁。
- 只读Postflight：新增RPC精确签名/函数体/search_path/SECURITY DEFINER及authenticated执行权限匹配；PUBLIC/anon/service_role无EXECUTE，既有RLS/直接表写保护/触发器/约束/8函数未变。已有Review round/entry数量和全行指纹前后不变，无孤立entry；未调用生产删除RPC或生成测试数据，不以静态检查冒充真实功能验收。
- 5175只读模块检查：真实Vite，目标ximazjhxvmktpcdbypka，新日期表单/删除调用源码已加载。无用户登录态访问。980/980及本地数据库结果沿用，业务实现无变化，不重复完整测试；本轮仅追加部署治理记录和diff-check。
- 既有Management凭据只在内存使用、未输出；未触及Event/Task/提醒/Edge/Cron/其他Production资源。未Commit/Push/发布前端，Production前端仍305681e。下一步用户自行登录5175，使用可丢弃回顾验证取消/整次删除/历史刷新/其他回顾不变及Shared对方内容消失；通过后再授权前端正式发布。以下本地阶段“SQL未上线”为历史检查点。

## 2026-10-15 — Review date correction + whole-round delete — LOCAL PASS / USER ACCEPTANCE PENDING

- 用户确认305681e Production的Event编辑/归属/删除、真实Push接收人及Review新建表单PASS；本轮不是上述路径回归。日期更正是独立弹窗，原生date未命中只限定新建表单的WebKit边界/对齐规则。新增ui-review-date-form局部约束和内部纵向滚动，旧Event/Task/Review-create声明不改；Chrome旧版不复现iPhone溢出，代码缺口和用户真机现象一致，修复后iPhone仍待验证。
- 整次删除此前缺少UI和RPC，Review表仍仅授予SELECT。新增delete_review_round(uuid)沿用当前成员+本轮参与者、模块开启及advisory→Space行锁；只删精确round，entries外键级联，直接表写/其他RPC/RLS不变。详情二次确认说明双方内容永久删除，Personal单人提示；防重复，失败保留内容可重试，返回前核对精确删除回执，卸载后迟到响应不导航。成功复用onUnavailable('review')清空App历史snapshot再回列表。
- 其他round/编号不改，删除留下编号空缺；新建仍沿用max(round_no)+1，最高编号删除后可能再用该编号，引用均依赖UUID/日期而非编号。上一份计划为动态日期查询，删除最近前一轮后引用更早一轮，不复制或改写其他entry。
- 最终Node980/980、TypeScript/Build及diff-check PASS；本地升级/全新两路径新增19+既有158数据库断言各PASS，RPC定义一致，并发delete/save、revoke/delete、delete/create各3顺序PASS。真实组件375/430px：日期保存/边界/左对齐、新建表单、删除取消/确认/重复防护/失败重试/权限拒绝/错误回执/Personal提示通过；独立Chrome，无登录、connect-src none内存数据。没有可用WebKit运行时，不将Chromium结果写成iPhone/PWA PASS。
- 准备supabase/patches/2026-10-15-review-delete.sql，尚未应用Production。真实账号删除验收前须另行授权部署该新增RPC并验证环境，再用5175新前端；本轮用户仅先验本地隔离视觉。Production/Edge/Cron/数据不动；未Commit/Push/部署，不新增版本。

## 2026-10-15 — Event Collaboration + Review frontend Production — DEPLOYED / FINAL USER DEVICE PENDING

- Review独立提交02d9973；Event Collaboration功能提交/首个Production Source `2c233e842733fe9c3a916fdbf672860fd26e023f`，正常push origin/main成功；GitHub Production deployment7087198195由vercel[bot]报告success，Vercel部署AsgVoZ7BxNZaodeG3anCQ3XHu5En，唯一部署地址cross-platform-shared-calendar-afv0jtqpi-ping178.vercel.app。项目/仓库/Production环境及精确SHA一致，不以HEAD或clean推断部署。
- 正式域名HTML、index-DGmbm8wz.js、index-ZhudcQTM.css、manifest和sw均HTTP200；JS/CSS与本地最终Build逐字节一致。Event save_event_edit/整系列归属说明/CAS删除、Review局部form/CSS及旧日历目标Space标识存在；实际Supabase目标ximazjhxvmktpcdbypka。
- 新Production构建含原VAPID公钥，与已核验服务端公钥匹配。证明远端构建注入正确，未依赖Git忽略的本地.env.local；未读取Push私钥；既有管理凭据仅进程内使用、未输出，未修改Vercel环境。既有系统代理用于只读静态核验，无网络/生产配置改动。
- 本轮最终978/978及TypeScript/Build/diff-check PASS；不重做SQL/Edge/Cron/Push E2E，已验收回顾及其他既有修改保留，无新增功能/版本。用户确认核心A/B和真实Push A→B正确送达PASS；尚待新前端Production/Safari/iPhone PWA最终反馈，整体不CLOSED。后续本次已授权docs-only发布记录不改变上述首个功能Source证据，最新治理部署Source以独立最终核验为准。

## 2026-10-15 — Event Collaboration + Review 前端发布审查 — AUTH ACCEPTED / FINAL DEVICE PENDING

- 用户确认普通Event跨成员编辑/改归属、重复系列改归属、共享删除/Personal隔离全部PASS；真实Push A→B后B收到、A未收到PASS，属于用户真实送达证据，不再沿用此前“无候选未测Push”的发布窗口状态。此前“哈”全天08:00测试未发送属已查明的配置语义，不是本轮代码缺陷；未重发历史通知。Review局部表单布局/日期已获用户本地视觉验收。最终新前端Production/Safari/iPhone PWA尚待用户确认，整体不CLOSED。
- 最终范围原28文件，业务源与已审查/已部署后台版本字节一致，无筛选器统一/其他UI/Task业务改动/依赖或配置扩展。Review三文件独立提交02d9973；其余Event前端、正式schema/patch、已部署Edge源码、自动验证及治理记录在后续逻辑提交中纳入，SQL文件只是版本记录，不重新应用。
- 本轮全量978/978、TypeScript/Build、diff-check PASS；既有>500kB包警告非阻塞。原数据库升级/全新库/双事务验证证据保持，不重复数据库测试、SQL/Edge部署、Cron或Push E2E。凭据模式扫描无发现，.env.local被Git忽略、不纳入提交；只复核正式网站实际构建VAPID公钥与现行服务端摘要一致，不输出值。Vercel控制台变量未直接读取，最终还须检查新Production构建注入。
- 本机直连解析/HTTPS异常由沿用已有系统代理解决，未改系统路由/DNS或生产设置。GitHub管理/推送权限和既有Production自动部署记录已核对，远端基线2204b30；发布实际Source/部署结果以本轮后续独立记录为准，不以授权推断成功。下一业务门禁为用户在已核验Production上完成Safari/PWA最终检查，之后暂停常规开发、进入真实使用观察；本轮不新增版本。

## 2026-10-15 — 本地5175通知公钥配置修复 / 提醒人工验收待继续

- 用户真实A/B报告：普通Event跨成员编辑/改归属、重复Event整系列改归属、删除及Personal隔离PASS；第4项提醒被本地VAPID配置阻断，不扩大为Push/Realtime/并发全部验收通过。
- 前端实际读取VITE_VAPID_PUBLIC_KEY；本地.env无该项，.env.local原不存在。只新建被Git忽略的.env.local，复用此前公开Production资源中的原公钥，当前Supabase VAPID_PUBLIC_KEY元数据摘要逐字匹配，65字节P-256格式有效；不生成/轮换密钥，不读取私钥值，不输出或持久化管理凭据。直接公网资源连接超时后使用本项目此前公开bundle缓存，服务端摘要独立核实，不凭缓存猜测。
- 现有Vite自动重载环境（无需额外停止/启动）；实际5175 NotificationSettings模块注入公钥与核实值一致，目标仍ximazjhxvmktpcdbypka。实际enablePushNotifications函数使用该公钥通过缺失校验（隔离permission=denied、禁止真实授权/RPC/订阅写入），推送基础测试6/6及diff-check PASS。无业务源码改动，不重跑全量/Build；之前978/978/TS/Build证据保持，不把本轮配置检查冒充真实账号通知验收。
- 仅本地配置和DEVLOG/PROJECT_STATE记录变化，全部既有未提交代码/回顾修复保持；Production数据库/Edge v5/Cron/订阅无写操作，不Commit/Push/部署。下一步用户刷新5175、重新授权通知并完成提醒接收人/实际送达验收；功能尚未CLOSED。

## 2026-10-15 — Event Collaboration Production backend — DEPLOYED / A/B PENDING

- 用户已执行SQL；Codex只读复核8函数体与正式patch一致、postflight/RLS/ACL全部PASS，未重执行补丁。正确项目ximazjhxvmktpcdbypka，原暂停Job1、无启用提醒源/queue/claimed，旧33846/33847 completed/零错误。
- 本轮独立授权后使用既有Keychain+官方Management API单次部署send-reminders ACTIVE v4→v5，verify_jwt=false保留。上传14资源、下载13运行时源码逐字节匹配（src/types.ts类型擦除）；部署返回与独立读取的元数据SHA为95f02fb496854b8e2c4b085545468b69b7bd06f27f8cc9df24fc75ce14dcb72f。导出ESZIP和元数据哈希属于不同对象，不宣称二者字节哈希相等。未重部署，其他Functions/Secrets/JWT配置未变。
- 两新RPC OpenAPI可见；只读角色被service-only EXECUTE拒绝符合ACL；临时service_role对不存在Event的只读负向调用返回false，无业务写入。首个带系统表FOR UPDATE的Cron恢复被权限拒绝，复核active仍false后，仅官方cron.alter_job切换原Job1 active=true，未绕过授权/改grants；ID/schedule/command指纹cd0c5b049c9c1ca9f564c2b1895c00d1不变，无新增/删除作业。
- 自然Cron/HTTP33848、33849（北京时间14:35/14:36）succeeded/200/completed，failed/finalize_failures/unexpected_task_errors/禁用失败为0，无truncation/cutoff/claimed/queue。业务表/例外/3条Push订阅指纹和空ledger保持。没有候选/claim/send，因此不是实际收件人或Push验收。
- 实际5175无认证源码核验：新Event RPC/UI已服务，目标同Production。可由用户进行A/B本地集成；前端Production仍2204b30，回顾修复未发布，用户真实协作/Realtime/Push/Safari/PWA仍待验收，整体不CLOSED。978/978等既有本地证据保持，未无理由重跑；不Commit/Push/前端部署，无业务源码/其他外部项目修改，无凭据输出/持久化。
- 更新既有状态/测试/决策/Backlog/rollout文档以记录真实后台结果；后续用户A/B通过后另行授权Git/Vercel，再做Production/PWA验收。完整门禁及故障处理见EVENT_COLLABORATION_ROLLOUT.md。

## 2026-10-15 — Shared Space Event collaboration — LOCAL PASS / BACKEND NOT DEPLOYED

- 用户明确确认Shared Space所有当前成员可查看、编辑、改归属及确认删除所有Event；Personal Space不变。归属指同Space的scope/owner_user_id，绝非space_id转移。v0.1.1的归属决定编辑/删除规则在该范围被新决策接续，历史记录保留。正式版本仍v0.1.20，无新增版本/筛选器统一/Task权限/Avatar或清理。
- 新增成员型can_manage_event保留Personal owner及成员判断；既有UPDATE/DELETE/exception RLS和全部重复RPC同步生效。validate_event_owner保留space_id/created_by不可变与合法owner、Personal形状，新增lineage不可变；save_event_edit使用SECURITY INVOKER/调用者RLS、Space锁→身份/版本重验→允许字段→原内容scope→整个logical series归属→实际返回行，失败原子回滚。普通delete限定Space/id/updated_at/select id，零行拒绝；保留普通确认和重复作用范围选择。
- 整系列归属含历史/未来拆分段；例外保持ID和内容并继承source归属，内容仍only-this/this-and-future。新增deferred关联一致性约束防直接半系列更新；既有assert_manage_recurring_event与delete_logical_series统一Space-first锁序；future-only内容/例外迁移保持。纯归属不创建override/split；编辑override或拆分时保留本次显示的完整四字段。后者新增Red→Green回归，避免部分payload丢覆盖字段。
- 提醒scope/owner变化推进单调marker，普通/重复旧候选及ABA拒绝；Event claim之后新增service-only check，核对source/例外snapshot、recipient/member/subscription/marker，失败沿用ledger finalize，不删/重放历史。DB检查后至外部Push之间仍有竞态窗口，已发送/在途Push不能撤回。Edge需与SQL/前端分别获准更新，不重构提醒调度或Task/Important Date路径。
- 真实LOCAL Docker独立临时库两条路径：各62项新增pgTAP + 314项既有Event/Task/生命周期/提醒断言PASS；各7组真实双事务等待PASS（CAS、离开、移除目标、旧claim/发送前复核、split/save两个顺序）。canonical/patch八个函数定义相同，升级保留synthetic旧Event指纹。文档preflight/postflight在本地执行通过。只访问Unix socket，本轮独立DB均清理，现有本地app库和Production未改。
- Node全量978/978 PASS；TypeScript、Build（既有chunk warning）、Deno cached-only/no-lock check、diff-check PASS。实际EventSheet注入外部读写，覆盖B管理A、最终归属、失败保草稿、同tick锁、CAS参数、零行delete及重复chooser；原创建7项、modal keyboard与Task回归保持。旧modal fixture补真实成员；旧lifecycle fixture改INSERT时建lineage，原断言保留；旧reminder fixture在既有历史marker DDL前flush新deferred约束，没有新增禁用保护的实现。
- 375/430真实组件离线视觉：他人归属Shared Event可编辑，3按钮有效、日期left/无横溢，系列归属提示与内容scope chooser明确；仅改归属模拟保存p_content={}，delete确认/取消保持。截图本Chat event-collaboration/{ordinary,series}-{375,430}.png、series-save-scope-375.png、delete-confirmation-375.png。内存client/CSP connect-src none；不是真实账号/双账号Realtime/iPhone/PWA/真实Push验收。
- 保护之前回顾修复：ReviewHistoryPage/styles/sheet-date-layout三文件字节指纹与本次前快照一致，原七文件修改保留（共享治理文件追加本次状态）。用户称回顾本地已验收，Production仍未部署；两项不能提前整体CLOSED。完整实施/风险/操作SQL见EVENT_COLLABORATION_ROLLOUT.md。
- 本轮无Commit/Push/Production SQL/Edge/Vercel部署，无账号操作/密钥输出/依赖安装/外部项目修改。临时fixture、日志、截图仓库外。下一步等用户审查并另行授权SQL→Edge→后端对齐→用户真实A/B本地验收，再授权前端Git发布及真机复验；当前Production仍2204b30，不能直接向用户宣称5175已具备新backend能力。

## 2026-10-15 — 回顾创建布局本地修复 / Event 转移只读评估

- Production基线2204b30，工作区原本clean。用户确认iPhone PWA的Event尺寸、Event/Task日期、Event滚动/键盘及创建Space/草稿/保存四项PASS；独立Safari完整验收未报告。新回顾问题尚未在Production修复，不提前整体CLOSED。
- 回顾弹层为ReviewHistoryPage内fixed inset-0/p-4，form原无max-height及overflow边界；祖先无transform/filter/contain固定包含块改变。普通桌面375/430未复现全部iPhone错位，但真实375×240复现form top=-32/bottom224、高256、overflow visible，顶部出屏且内部不可滚。回顾date未匹配上一轮局部规则，仍appearance auto，iOS内部值默认center证据沿用下方官方WebKit源码；不宣称已经精确复现用户手机的全部布局成因。
- 最小修复：ReviewHistoryPage只新增ui-review-create-form类；styles复用现有WebKit外观/尺寸/内部值左对齐规则，新增局部min-size0、max-height:calc(100dvh - 2rem)、overflow-x:hidden/y:auto、contain及anywhere。保留原16px外围间距、圆角、safe-bottom、原生date与全部创建/取消/参与者/历史/查看逻辑。无全局日期覆盖，不改Event/Task/筛选器/后端。
- CSS契约测试先3失败/1通过，修复后4/4；针对39/39、全量968/968、npx tsc -b、npm run build、git diff --check PASS；既有bundle warning非阻塞。Event创建7项、编辑mutation与回顾保存/查看/双方填写既有回归保持。
- 真实组件+正式构建CSS、临时内存数据、envFile=false/CSP connect-src none：375/430×回顾创建/Event创建编辑/Task创建编辑共10场景无横溢、日期left。375×240修复后top16/bottom224、client208/scroll256，Tab到确认按钮内部scrollTop48；375/430×320长空间名换行、无横溢、操作可达。取消保留列表；原生键盘修改日期后，模拟失败保留2026-10-16，重试以同日期/空间进入查看回调。无真实账号或Production写入，iPhone键盘/日期picker/safe-area/PWA仍需用户本轮复验。
- 视觉证据在本Chat review-layout-fix：before/after-review-{375,430}.png、forms-{375,430}.jpg、short-before-after.png及validation/short-validation/long-validation/interaction.json。短视口为布局压力检查，不是iPhone软键盘模拟器；桌面普通before也已左对齐，不能把对比图冒充iOS居中复现。
- Event转移只读结论：App editingTarget锁定原Space、编辑仅显示所属空间；buildEventUpdatePayload只允许内容字段；schema validate_event_owner禁止space_id/created_by/scope/owner_user_id改变，RLS还要求can_manage_event及目标成员约束。既有recurrence split RPC继承原空间，非转移接口。series/parent RESTRICT、exceptions、logical-series提醒去重、会员锁和已claim的Push均需单独处理；prepare_event_reminder_schedule不因单独Space变化更新marker，不能仅放开select或旧trigger。
- 后续最小候选仅无重复规则、无series/parent/children/exceptions的普通Event，明确源管理+目标成员/模块权限和共享转私有的授权语义，以受控事务RPC/前向迁移及并发/提醒审查实现；现有不可变trigger须在正式授权设计中有受控合法通道，不能禁用或假设security definer自动绕过。保留Event身份/created_by，不能把复制后删除冒充安全转移。涉及后端，非低风险前端补丁，本轮未实施、未冻结产品规则。
- 不新增依赖/版本、不改环境文件或输出密钥、无外部项目修改。临时预览与截图均仓库外；本轮不Commit/Push/部署。等待用户验收与后续独立授权。

## 2026-10-15 — 日期/表单修复正式发布审查 — MAC PASS / IPHONE MANUAL PENDING

- 用户确认Mac本地视觉正常，明确授权统一Commit/正常Push origin/main/现有Vercel Production自动部署及Source核验。基线main/origin/main/Production0fe85e8，刷新远端一致；六文件范围仅src/styles.css的19行、tests/sheet-date-layout.test.ts的3项以及PROJECT_STATE/DEVLOG/TESTING/BACKLOG。完整diff审查无只读筛选器审计/可行性评估产生的实现、依赖、临时截图、环境或无关文件。
- 发布前按用户要求重跑967/967、npx tsc -b、npm run build/diff-check PASS，包含Event创建Space回归7项与日期/边界3项；既有bundle大小警告非阻塞。业务TSX逐字保持0fe85e8，Task Sheet结构不变；CSS只匹配Event datetime-local/Task date和Event正文横向边界，其他select/筛选器完全不变。
- 保留日历自定义底部Sheet，任务/清单/回顾/重要日原生select；A/B仅独立未来决策，未实施、未冻结，不因技术推荐写成产品选择。本轮无Event创建/编辑逻辑、日期数据、提醒、后端、数据库、RLS/RPC/Edge/Cron、生产配置或用户内容变更。
- Project State Gate复核版本/状态/Next Action/Blockers/Version Index/Deployment；保持v0.1.20，不增版本条目。Next Action为用户iPhone Safari与安装PWA复验，不写正在提交等立即过期状态；采用Project-State-Review: updated trailer，Push后执行只读freshness审查。具体部署及SHA以最终实测报告为准，不能预写成功或CLOSED。
- Mac视觉、桌面375/430/短视口及宽度压力模型不能证明真实iPhone修复PASS。发布后用户自行刷新Safari、重启PWA，核验四类表单/日期选择/横纵滚动/键盘安全区域及Space草稿归属；状态保持已发布后真机验收待完成。无真实登录态继承，未读取.env或输出密钥、无外部项目修改；不安装依赖、不重放SQL。以下FAIL/本地未发布内容为历史实施记录。

## 2026-10-15 — iPhone PWA Event/Task 日期与横向溢出定向修复 — LOCAL PASS / PRODUCTION FAIL

- 用户报告Production0fe85e8在iPhone PWA：Event新建/编辑整体内容可上下左右移动、日期居中，Task日期亦居中；Production验收FAIL/修复中，不能CLOSED。main/origin/main原本clean，未修改已验收的Space创建或我的标题。
- 只读比较26777a1→0fe85e8：唯一CSS变更是ui-me-title居中→左；Event/Task容器/日期样式未改，编辑结构未改。0fe85e8增加createTarget选择控件，增加必要表单高度但不能解释编辑/Task日期变化。没有发现transform/zoom覆盖；SW仅Push/通知点击，无资产缓存handler。未以此断言iOS/PWA缓存绝不存在。
- 当前桌面IAB的375/430真实组件未复现原生横向溢出/日期居中；Event面板max92dvh且正文滚动、Task短表单自然更矮，这本身不是异常。Safari原生自动化尝试超时，未访问用户登录态。真实iPhone/系统版本/本地化与键盘未复现。
- 官方WebKit源码证据：[html.css](https://github.com/WebKit/WebKit/blob/main/Source/WebCore/css/html.css)的iOS `::-webkit-date-and-time-value`默认center；[RenderThemeIOS.mm](https://github.com/WebKit/WebKit/blob/main/Source/WebCore/rendering/ios/RenderThemeIOS.mm)的adjustInputElementButtonStyle对非固定宽度日期强制本地化最小宽度/content-box。原Event/Task未显式取消这些theme约束；Event overflow-y:auto让未声明overflow-x的计算值为auto。日期居中原因有源码证据；用户设备布局异常与该机制吻合，但尚不是精确设备根因复现。
- 最小修复src/styles.css：仅Event datetime-local/Task date的appearance:none（含webkit）、min-width0/max-width100%/border-box及外层/内部值left；保留type和picker，不改padding、字号、固定层/高度/Task布局；Event正文min-width0/overflow-x:hidden保留overflow-y:auto/contain/safe-bottom。其余模块日期、表单和全App文字不受选择器影响。
- 新tests/sheet-date-layout.test.ts三项先Red再Green：限定日期规则与原生type、内部值左对齐非全局、Event纵向滚动/横向边界。相关10/10（含Calendar创建7项）、全量967/967、npx tsc-b、npm run build/diff-check PASS；既有bundle warning保留，未安装依赖。
- 离线真实组件+正式CSS，envFile=false/CSP connect-src none：375/430×Event create/edit和Task create/edit，修复后日期left且无横溢、Task面板445/493高度保持；375×480四类表单max92dvh/内部滚动通过；长描述滚动到正文底部时panel固定、window scroll0；Task清除/原生Event日期picker打开通过。Calendar真实组件Space切换保留标题，mock保存Shared一次且all筛选保留；业务源码完全未变。
- 明确声明的宽度压力模型（非真实iPhone模拟器）：按源码机制施加380px原生最小宽度/content-box/center，375旧Event body可视345/scroll430/input414，修复body345/scroll345/input313/left；375/430四表单共8项模型检查通过。这是机制/收缩测试，不能证明iPhone具体最小宽度为380或真机修复PASS。
- 修复前后同375/430、同内容截图及模型截图：本Chat event-task-fix/{before/after}-{event-create,event-edit,task-create,task-edit}-{375,430}.png；webkit-sizing-model-before/after-375.png与validation.json。真机软键盘、iPhone datepicker、真实safe-area/dynamic viewport仍需用户验收。
- 本轮仅CSS、测试与治理，无业务/后端/Schema/RLS/提醒/Avatar或外部项目改动；临时fixture/截图在仓库外。不读取.env/打印密钥，不继承登录，不Commit/Push/部署。固定5175隔离检查后恢复真实Vite，实际served/CLI linked均ximazjhxvmktpcdbypka，Event/member limit0 HTTP200/零行；公开配置仅内部使用、未输出。用户确认后才进入后续授权发布/复验。

## 2026-10-15 — 日历创建与我的标题统一发布审查 — LOCAL USER PASS / PRODUCTION MANUAL PENDING

- 用户明确确认日历创建真实账号与我的标题视觉PASS，并授权统一Commit/正常Push origin/main/Vercel自动Production发布核验。基线main/origin/main26777a1；完整12文件范围：App、MyPage、styles，calendar-create新测试、两UI回归测试和六治理文档。没有后端/Avatar/依赖/环境/临时截图或无关文件。
- 发布前重跑全量964/964、npx tsc -b、npm run build及diff-check PASS；既有bundle警告非阻塞。代码/测试审查确认最终Space选择、草稿/取消/重复锁保护与标题两行样式无冲突，既有Event编辑分支和Task/List未扩展。
- PROJECT_STATE核对Current version/status、Next Action、Blockers、Version Index及Deployment；保持v0.1.20，无新增Index条目，暂无明确阻塞。Next Action为用户Production/PWA验收；不写正在提交或尚未提交等短期状态。Project-State-Review: updated用于本轮提交，Push后只读审查。
- 发布状态及精确SHA以本轮Git/Vercel/公开资源报告为准；部署成功不证明真实账号/PWA人工验收，未提前CLOSED。失败停止、不修改生产配置；若出现实际回归，先报告并获授权后采用前端forward revert/重新部署，保留后端和用户内容，不重置数据库或改历史。
- 无Production数据/Schema/RLS/RPC/Edge/Cron/Storage变更，不继承真实登录态。无.env或密钥读取/输出，GitHub/Vercel公开部署元数据只读核验；无外部项目改动。下面本地实施记录为历史，当前验收状态以上述用户确认与最终核验报告为准。

## 2026-10-15 — 我的一级标题一致性 — LOCAL PASS / VISUAL PENDING

- 用户确认上一轮日历创建真实账号功能验收PASS，不再调整行为；Production前端发布及验收仍未完成。
- 首页/日历使用text-ui-page-title，「我的」原text-ui-section且ui-me-title居中。本轮仅MyPage标题改为text-ui-page-title + 44px垂直居中标题行，ui-me-title改为左对齐，沿用26px/34px/700变量、16px水平/顶部safe-area与20px卡片间距。Profile/空间管理/通知/退出/底部导航及Event代码未改。
- 相关25/25（me-spaces-ui-v2、profile-card-ui、calendar-create，其中日历7/7）、npm run build含TypeScript、git diff --check PASS；既有bundle警告保留。此前全量964/964证据保持，本轮两行样式修改不重复全量。375px实际MyPage/ProfileCard/BottomNavigation组件与正式CSS隔离检查：font26px/weight700/left16px/top16px/row44px，无溢出或console warn/error；截图本Chat my-title-375.png。未驱动真实登录态；用户视觉确认待完成。
- 无后端/头像/依赖/外部项目改动、未读取.env或输出密钥；临时fixture和截图在仓库外。保留全部未提交Event改动，不Commit/Push/部署。固定5175临时离线检查后恢复真实Vite；确认后再另获统一发布授权。

## 2026-10-15 — Calendar 默认空间 + 表单内自由选择 — LOCAL PASS / MANUAL PENDING

- 用户否定前置选择流程，最终规则：日历右上角唯一44×44「+」直接打开既有完整EventSheet，不再有前置空间选择Sheet。全部空间默认当前用户Personal Space，具体筛选默认当前Space；两种模式均显示可交互的「保存到」选择控件，可改为其他合法Space。切换保留标题、日期时间、重复、提醒和描述，仅重置空间相关归属；保存使用最终选中的Space，保存前重验Auth/成员。无合法目标或读取失败禁用保存并提示/重试；取消保留日历日期、视图、筛选。已有Event编辑/转移、任务清单及后端不变。
- 保留此前有效唯一入口、权限重验、请求失效和提交锁；移除前置CalendarFilterPicker创建模式、picker状态及opening状态。新表单立即打开，成员读取期间禁用保存，失败保留草稿与重试；空间选择不重新挂载EventSheet。保存复用既有明确目标确认及最终space.id insert；没有修改已有Event编辑/跨空间转移或Task/List/Avatar/后端。
- 先用5项新行为回归复现旧实现失败，再调整；最终新增7/7、全量964/964、npx tsc -b与npm run build/diff-check PASS。测试覆盖默认Personal/具体Space均可选择、单目标、无目标、成员/账号变化、取消/晚响应/快速切换、完整草稿保留、最终归属、重复提交及失败重试。965为上一版8项测试计数，本版替换为7项，非跳过旧业务测试。Build既有>500kB警告保持。
- 375px真实React/CSS离线fixture验证默认Personal、具体Space可切换、标题/时间/提醒/描述/重复保留、模拟insert Shared一次、筛选日期不变、取消、单目标与无目标提示；无横向溢出，console error/warn为空。截图在本Chat calendar-create-final/{all-personal-375,switched-shared-375,specific-editable-375}.png。隔离结果不代表Production或真实登录验收。
- 已确认停止的是本项目Vite PID73587，暂时切到固定5175离线server后关闭并恢复真实Vite strictPort。服务目标/linked Project均ximazjhxvmktpcdbypka；公开Event/成员契约limit0查询HTTP200/零行，无新backend能力要求，无真实登录/Production写入。public配置仅内部读取使用，未打印密钥或读取.env；无外部项目文件改动（临时测试/截图除外）、依赖安装、Git提交/Push/部署。
- 更新当前规格/决策/Backlog/Project State及Testing；旧前置选择记录仅历史，已被本条替代。等待用户本地确认，再另获发布授权；Production验收完成后暂停常规开发，真实试用观察。

## 2026-10-14 — Calendar unified create entry — HISTORICAL / SUPERSEDED BY 2026-10-15

- 用户批准正式试用前最后一项明确UX需求。main26777a1、初始clean；用户报告Production测试数据清理完成，当前两个账号/各自Personal Space，此为用户报告，本轮未执行清理或独立账号盘点。既有Space Rename/Avatar CLOSED/PASS保持；不新增版本或扩大架构。
- 当前日历只有具体Space显示+。本轮始终保留唯一44×44入口；全部空间多目标复用CalendarFilterPicker Sheet/样式与focus/Escape/Tab，显式选择保存Space；只有一个目标或具体筛选直接打开既有EventSheet。create目标与Calendar filter分离，取消和保存不改变日期/视图/筛选，无新的模块、CSS或依赖。
- 入口/目标打开/实际保存重新读取当前Auth、完整membership-valid Space与成员，用既有targetMembersValid校验本人/关联owner。请求guard和同步打开锁阻止重复/过期响应；选择取消、账号/视图scope变化不会打开旧目标。空目标有明确反馈，不生成无space_id表单。EventSheet复用既有submitLock覆盖本地创建：same-tick重复保存只有一次insert，失败保留草稿释放锁、成功保持锁到关闭；不改变编辑/重复/Reminder payload或后端。
- 新8项Node+Vite fixture覆盖全部选择/取消/具体与单目标/空与读取失败重试/账号成员变化/late response/保存前撤权/实际insert空间ID/duplicate/retry，选择读取失败在Sheet内可见并允许重新选择。用初始7项fixture在HEAD基线内存加载复现旧交互不满足，最终含面板错误重试8/8 PASS（初次fixtureSSR hook注入问题修正后复验）。既有两UI套件只更新原all-space无创建断言，Home/Hub/底栏入口保持。相关120/120、全量965/965、npm run build含tsc-b PASS，既有>500kB警告非阻塞；diff-check PASS。
- 真源码React/编译CSS、envFile=false、内存client、connect-src none隔离浏览器：320/375/768/1024无横向溢出、唯一+且44×44；375多Space Sheet→选Shared→实际表单保存mock1次/正确space_id、原全部空间和周日期保留，Escape/Tab闭环/焦点恢复/表单取消/具体Space直达/单Space直达/无目标disabled+说明通过；console warn/error为空。图片位于本Chat visualizations/calendar-create/。此为隔离模拟，不是Production写入或真实设备/PWA验收。
- 5175当时空闲，临时隔离Python server完成后只停止该PID并恢复真正npm run dev/strictPort。真实served Vite目标和CLI link匹配ximazjhxvmktpcdbypka；公开客户端Event/成员列limit=0均HTTP200/零行，既有后端能力足够。public凭据仅内部使用、不输出；无主动.env读取/修改、无真实登录驱动、无Production写入。
- changed: src/App.tsx、tests/calendar-create.test.ts与aggregate-calendar-ui/global-create-ui，及PROJECT_STATE/DEVLOG/TESTING/BACKLOG/DECISIONS/v0.1.11规格中的当前补充说明。无Avatar/后端/权限/外部项目修改；未Commit/Push/部署。停在用户本地视觉/真实账号验收，完成后按明确要求暂停常规开发、真实使用观察。


## 2026-10-14 — Space Rename / Profile Card Compact + Avatar v1 最终治理收口 — CLOSED / PASS

- 用户确认Profile Card Compact + Avatar v1正式Production人工验收PASS，最终状态CLOSED / PASS；Space Rename真实Production功能及最终UI也为CLOSED / PASS。Avatar已验收功能发布Source SHA：fcd3c8ad1b91bd7ec137c331e3d721ea8fae6cac。12预设及猫F+02「陶粉与燕麦」保持冻结。该整体验收不扩大为跨设备、照片替换/默认恢复、真实失败/断网重试、退出最后共同Space的新签拒绝、5分钟签名续期及iOS/Android/PWA全部边界已通过；未完整验证项继续在观察期记录。
- 已验收功能发布为Vercel Production7063583427 / 9CJitJKsrtz1TRo9iYRfoW6491qa，独立Source SHA/正式资源核验与用户最终人工PASS共同建立关闭；不由clean/main/trailer推断验收，不重放后端SQL。功能Source与docs-only收口提交身份分开。
- 更新PROJECT_STATE、DEVLOG、TESTING、BACKLOG、DECISIONS、Profile/Avatar spec与部署历史说明共7治理文件；Version保持v0.1.20、Version Index不变。暂停常规功能开发，进入约两周真实使用观察（2026-10-14起，约至2026-10-28）；记录实际使用问题与未完整覆盖的边界，再决定是否需要后续修正。未来独立待办：整理测试数据，三个测试账号保留两个；保留账号选择与清理需另行确认，本轮不执行，也不是当前阻塞项。不创建新版本或启动新功能。
- 无业务代码/头像/SQL/Storage/RLS/RPC改动、无外部项目变更、无密钥读取或输出、不创建新版本，不重跑957测试/TypeScript/Build或主动部署功能。docs-only diff-check与范围核验通过；本轮按用户明确授权正常Commit/Push，遵守Project-State-Review Gate；Push后的状态审查只读，操作结果以最终报告为准。


## 2026-10-14 — Avatar v1 正式发布前治理与内容审查 — REAL-ACCOUNT PASS / PRODUCTION MANUAL PENDING

- 用户授权正式Commit/正常Push origin/main/Vercel核验，禁止后端变更与数据清理。基线main3512e1f，原36待提交文件全部保留；正式SVG仅12个，无候选/临时预览/日志/.env入库。12头像及猫F+02冻结，无UI/业务调整。
- 用户明确真实账号名称保存/取消、预设刷新持久化、照片上传、同Space读图、切回预设后旧图Storage删除PASS；记录证据边界不声称新Production前端人工验收完成。Space Rename真实Production功能/最终UI验收PASS已纠正陈旧治理状态。PROJECT_STATE保留v0.1.20与Version Index、无新版本；Next Action为用户正式网站最终验收，不写正在Commit/Push过程状态。
- 复用实际修正后的957/957、相关49/49、TypeScript/Build与222历史本机SQL；源码/资产未变因此不重复全量测试。清理不确定响应late commit问题已修正、回归先Red后Green；旧图确认后清理/失败保留与>24h恢复机制记录。Production项目对齐与新字段/Storage可达性通过，后端Preflight/核心Postflight为用户报告，无后端操作。
- 本轮只更新PROJECT_STATE/DEVLOG/TESTING/spec/部署说明/BACKLOG/DECISIONS，明确未覆盖跨设备/替换默认/撤销新签/续期/真实失败/真机PWA与独立延期数据整理。无外部项目修改，无新增密钥读取/输出；前轮publishable异常披露事实保留。diff-check和待提交范围检查通过。实际Push、Source SHA、正式资源及clean状态以本轮独立最终报告为准；不提前写部署成功或Production人工PASS。


## 2026-10-14 — Avatar 真实本地前端集成准备 — ENVIRONMENT ALIGNED / MANUAL AUTH ACCEPTANCE PENDING

- 用户报告正确Production项目Preflight通过、准确Avatar patch返回Success、Postflight核心2字段/3已验证约束/私有JPEG bucket/3Storage policies/RLS全部启用。保留数据，不作清理；该报告不是Codex独立目录查询。Space Rename既有Production功能/最终UI通过保持，整体Avatar未关闭。
- main HEAD3512e1f、36待提交文件、暂存为空；保留全部修改。确认PID30700对应`python -m http.server 5175 --directory /private/tmp/profile-avatar-work/site`后TERM停止；真正npm run dev启动Vite5.4.21、strictPort5175，PID58425（session33613）。未改端口/配置/依赖。http://127.0.0.1:5175/以及同网LAN http://192.168.10.14:5175/；LAN HTTP不作installed-PWA/secure-context验收依据。
- Vite实际served环境、CLI link、既有Production记录均ximazjhxvmktpcdbypka。Profile新字段与成员关联limit=0公开客户端查询均HTTP200/0行，Storage status200、匿名bucket list200/0行，无schema cache错误；虚构不存在路径的sign请求400/NoSuchKey未返回URL，仅证明可达，不推断真实照片权限。Root/@vite与新ProfileCard/AvatarPicker/MemberSheet/avatar-data/cat资源200、无mock。签名成功/上传/成员撤销/跨设备由用户登录后验收。
- 一次核验脚本JSON解析异常意外在tool输出显示公开publishable客户端凭据；已向用户说明并修正解析与错误输出，后续仅项目标识/布尔/状态。没有打印service-role或session密钥，未改.env。Node直连网络失败后使用系统curl路由完成检查，headers通过stdin非命令参数。没有读取真实Profile数据或操作真实登录态。
- 本轮仅更新DEVLOG/TESTING/spec/部署说明中的报告与环境证据；无业务代码/12头像/SQL/测试改变，复用957/957及TypeScript/Build，不重复测试。PROJECT_STATE按用户要求延后最终治理收口，后续Git发布gate必须核对其陈旧状态。无外部项目修改、Production数据/Storage变更、清理、Commit/Push/Vercel；git diff --check PASS。停止等待用户真实浏览器手动验收反馈。


## 2026-10-14 — Profile / Avatar 上线准备审核 — PREPARED / PRODUCTION PREFLIGHT PENDING

- 用户授权有边界上线准备，明确卡/Sheet及12正式预设已通过视觉验收、猫F+02；禁止Production SQL、Commit/Push/Vercel部署。核对main HEAD3512e1f89fea066a8366d54aee802ae7ed0e4a44，进入本轮35文件未提交、暂存为空。Space Rename既有Production功能及最终UI通过事实保持，不关闭本轮功能或新建版本。
- 使用shipping-and-launch/security-and-hardening/code-review-and-quality审阅规格、canonical/增量SQL、既有Profile/成员RLS/helper、前端upload/CAS/cleanup/签名续期与本地证据。补丁为单transaction、nullable追加、不改旧Profile数据/公共RLS/Lifecycle；互斥允许default；私有bucket1MiB/JPEG、本人INSERT/未引用DELETE、本人/当前同Space成员SELECT、无UPDATE。退出最后共同Space后不能新签，已有签名最多5分钟仍有效；这不是即时撤销承诺。全部Storage与Profile policies及实际前端目标仍待Production只读Preflight/环境对齐，不把本地审核当线上通过。
- 发现并修正实际清理阻塞：metadata请求丢响应时服务端可能晚提交，即时回读旧值并删除新文件会留下缺失头像。新增回归先Red，随后只改avatar-data：metadata结果不确定则不立即清理/不放入即时重试列表，保留到既有>24h未引用扫描；确认CAS冲突仍可立即清理，成功替换清理旧图不变。无新框架/RPC/SQL/UI。相关49/49、全量957/957、npm run build（含tsc-b）PASS，保留既有bundle警告；因实际代码修正才重跑。SQL未改，不重复222本机SQL检查。
- 新增docs/PROFILE_AVATAR_DEPLOYMENT.md：只读SQL Editor Preflight、准确补丁路径与SHA256、只读Postflight及逐项预期/停止条件，backend先→postflight/实际目标对齐→用户authenticated本地验收→另获Git/Vercel授权→Production验收。失败保留additive后端，暂停新前端，不删bucket/回滚数据。现有5175为mock隔离预览，后续真实联调需使用同端口Vite而非将fixture当成Production连接。
- 本轮改avatar-data、avatar regression与DEVLOG/TESTING/spec，新增部署说明；12资产/UI/canonical与增量SQL/hash保持。spec/Testing修正已通过视觉状态与最新证据，未修改PROJECT_STATE（按用户延后最终收口要求；后续发布授权前必须纠正陈旧治理状态）。无外部项目文件修改，无主动读取/输出.env或密钥，无Production查询/操作、依赖安装、Commit/Push/部署。停止等待Production变更授权及只读Preflight结果，不提前宣称线上ready/pass或关闭事项。


## 2026-10-14 — Avatar 猫最终 F + 02 / 本地最终复验 — LOCAL PASS / RELEASE AUTHORIZATION PENDING

- 用户明确选定猫F造型与02「陶粉与燕麦」配色。正式`public/avatars/cat.svg`逐字替换为已确认候选；与F的非颜色属性、全部路径/构图/比例/圆形clip/grain保持一致。其余11个预设既有视觉确认保留，12个最终预设现全部确定；正式目录恰好12个SVG，应用仍仅引用cat.svg，不接入其他候选。独立历史候选仅为Chat视觉档案，不作为正式资源。
- 本轮仓库仅改cat.svg并追加DEVLOG；开始时文件hash核对确认其他11头像、ProfileCard/AvatarPicker/成员组件、业务逻辑、SQL、测试及测试策略逐字不变。未新增依赖/版本或扩大Avatar v1范围；Space Rename真实Production功能及最终UI通过事实保持。
- 重新执行全量Node测试956/956 PASS（零失败/跳过/取消）；npm run build PASS（含tsc -b TypeScript），保留既有>500kB bundle警告。正式构建dist头像与选定源文件一致；git diff --check PASS。未重跑未改变的SQL，沿用此前隔离本机222 SQL assertions证据，不标作新的Production验证。
- 使用既有envFile=false、mock Supabase、connect-src none真实源码隔离预览，375px资料卡82px、默认无input、48px正式猫加载正常；Pencil名称trim保存并退出编辑态正常。长名称卡86px，名称右界286/Pencil左界298、44px点击区域，不重叠无横向溢出。Sheet12预设均加载；本地测试PNG选择/裁剪预览/确认、JPEG2297bytes保存与签名图片显示正常（仅内存mock）。成员列表32px猫与成员弹层猫/枝叶加载，均无头像编辑入口/横向溢出。
- 最终12资源总览全部加载，预览与375px卡/Sheet/长名称/成员截图保存在本Chat visualizations `avatar-final/`；入口http://127.0.0.1:5175/?view=overview。临时隔离fixture增加MemberSheet视图和最终已确认标注；未修改产品UI或外部项目文件。
- 本地视觉/自动验证完成，可在用户另行确认上线阶段后进入后端部署preflight。既有增量补丁仍未部署，未连接/修改Production DB或Storage；跨设备持久化、真实成员权限、真实设备上传与五分钟签名续期人工验收仍待后端授权部署/postflight/环境对齐后进行。未读取/输出密钥，未Commit/Push/部署；PROJECT_STATE按用户要求暂不进行最终治理收口，整轮功能不提前标作关闭。停止等待用户确认Avatar v1进入上线阶段。


## 2026-10-14 — Avatar 猫 F 造型通过 / 三组配色候选 — COLOR CHOICE PENDING

- 用户明确确认F造型通过，不再修改头/耳/口鼻/肩颈/身体/构图/视觉尺度；本轮解除此前指定绿/暖灰褐/奶茶的颜色限制，授权自主配色。其余11个头像视觉通过事实保持；F形态通过不等于最终猫色彩、后端/Production或整轮功能验收完成。
- 制作3种仅fill/stroke配色候选：01雾蓝与象牙（推荐，蓝灰毛色/象牙胸前/暖灰耳部）；02陶粉与燕麦（温暖柔和）；03墨灰与亚麻（安静、较强对比）。选择01的理由：为暖色狐狸/兔/熊与灰绿狗/鸟补入克制蓝灰，猫有自己的色彩身份，又保持复古纸感和冷暖协调。最终选择仍由用户决定。
- 三SVG相对已确认F各仅8处color属性变化；所有path d、坐标、stroke width、circle clip、viewBox、元素结构及grain逐一相同。已确认F原文件及12个应用SVG、此前UI/data/SQL源码hash保持；未替换正式猫或接入面板。
- 浏览器完成3组96px/实际48px，以及三排猫/狐狸/兔/熊/狗/鸟18个96px系列对照，均加载正常。窄预览以行内滚动保留原生尺寸；独立SVG、palette JSON、96/48截图及系列截图位于本Chat visualizations `avatar-cat-candidates/f-colors/`，本地入口`http://127.0.0.1:5175/cat-f-colors/`。
- 本轮仓库仅追加DEVLOG，新增独立候选/预览资源；其他11头像、F造型、头像面板/资料卡/UI/逻辑/数据/测试、PROJECT_STATE均未改。color-only/geometry/尺寸与范围检查及git diff --check通过，不重跑业务测试/build。无外部项目修改、密钥读取/输出、依赖安装、Commit/Push/部署；停止等待用户最终选择，不宣称颜色验收或治理收口完成。


## 2026-10-14 — Avatar 猫 F 同尺度家猫候选 — VISUAL CHOICE PENDING

- 用户明确拒绝E：小巧指家猫体态，不是缩小圆内主体；猫必须与狐狸/兔/熊保持占比与视觉尺度，不能比兔子小。本轮只制作F独立候选，其余11个预设审美通过事实保持；整体Avatar/Production状态不关闭。
- F恢复与同组动物相近的原生128×128圆内主体宽度与填充占比；没有transform或整体缩放。以较低肩部、短但不粗的肩颈连接、短口鼻与柔和颊部表现家猫体态，保持向右纯侧脸半身；采用中浅暖灰褐、米色胸前切面，避免深绿色造成沉重感。原版7处path d及7处color属性调整，原SVG结构/圆形clip/grain不变。
- 主体占比用浏览器SVG fill几何在圆内按1单位采样、去除背景/纹理近似核对：F32.4% / 狐狸34.1% / 兔32.1% / 熊37.2%；裁切后主体宽度F94 / 狐狸95 / 兔88 / 熊97（128坐标）。兔子长耳使高度不同，不将包围盒高度或同为48px图片误当成相同视觉占比。F主体面积和宽度均未小于兔子，属于同档占比；这只是尺寸/范围验证，不等于用户审美验收。
- 原版/D/E/F并排、F/狐狸/兔/熊并排及8个实际48×48px小图已在浏览器检查，资源加载正常且无横向溢出。独立SVG/比较页/截图与占比JSON位于本Chat visualizations `avatar-cat-candidates/f/`；本地入口`http://127.0.0.1:5175/cat-f/`。比较页测量JS仅为独立预览辅助，不是应用代码或测试文件。
- F未替换应用cat.svg或接入面板；12个应用SVG及此前UI/data/SQL源码hash逐一保持。本轮仓库仅追加DEVLOG，其他头像/头像面板/资料卡/UI/逻辑/数据/测试与PROJECT_STATE未改。SVG结构/占比/48px渲染及git diff --check通过，不重跑业务测试/build。无外部项目修改、密钥读取/输出、依赖安装、Commit/Push/部署；停止等待用户确认F，不宣称视觉验收或治理收口完成。


## 2026-10-14 — Avatar 猫 E 小巧家猫候选 — VISUAL CHOICE PENDING

- 用户指出D虽更像猫，但魁梧/厚重，不像小巧家猫；明确授权本轮猫毛色调整。其余11个预设及Mid-century Geometric Editorial Illustration风格继续保持视觉通过事实；E仍待用户审美确认，未关闭整体Avatar功能。
- 单一E继续向右纯侧脸半身，身体横向体块从原/D约97单位收至70单位，肩部降低、胸前浅色块收窄，整体高度收短；头部略小且轮廓柔和，保留短口鼻、小眼线与适中的直立猫耳，不新增大眼/胡须，不做大型猫科体态、正/斜正脸或圆脸Q版。
- 配色选择浅暖灰褐taupe `#AEA191`，搭配奶茶耳部与浅米色胸前切面；以同组兔/熊的暖灰褐为参照，减轻原深绿的视觉重量。共调整原版7处path d及8处color属性，圆形clip、grain、元素数量与结构保持。
- 原版/C/D/E并排、E/狐狸/兔/熊并排及8个实际48×48px小图已在浏览器检查，资源加载正常且无横向溢出。独立SVG/比较页/截图位于本Chat visualizations `avatar-cat-candidates/e/`；本地入口`http://127.0.0.1:5175/cat-e/`。E未替换应用cat.svg或接入面板；12个应用SVG及此前UI/data/SQL源码hash逐一保持。
- 本轮仓库只追加DEVLOG记录，新增独立候选与预览资源；头像面板、资料卡、UI/逻辑/数据/测试、另外11头像与PROJECT_STATE均未修改。SVG结构/范围、48px渲染和git diff --check通过，不重跑业务测试/build。无外部项目修改、密钥读取/输出、依赖安装、Commit/Push/部署；停止等待用户确认，不宣称视觉验收或治理收口完成。


## 2026-10-14 — Avatar 猫 D 紧凑侧脸候选 — VISUAL CHOICE PENDING

- 用户肯定C的猫辨识度，但指出轮廓瘦/长/直、脖子较长，与已接受系列的短脖子、紧凑、略圆润气质不协调。本轮仅制作单一D，不采用或发布C，不改变其余11个头像审美通过事实。
- D基于C保留向右纯侧脸、短口鼻、直立尖耳与小眼线；头部下移约5–6 viewBox单位，头后/肩部连接抬高，原直线颈部改为短弧形过渡；脸颊与下颌略加宽、肩部更饱满。调整7处path d（含相应位置同步），palette/grain/圆形裁切/元素数量结构保持，不新增大眼睛或夸张胡须，不做正/斜正脸、圆脸Q版或面具色块。
- 原版/C/D并排以及D/狐狸/兔/熊系列对比已完成；3个主对比小图和4个系列小图均在浏览器实际48×48px渲染且加载正常，无横向溢出。独立SVG/比较页/截图位于本Chat visualizations `avatar-cat-candidates/d/`，本地入口`http://127.0.0.1:5175/cat-d/`。
- D仍为待确认候选，未替换public/avatars/cat.svg；原12个应用SVG及之前UI/data/SQL源码hash逐一保持。本轮仓库仅追加DEVLOG记录，UI/逻辑/数据/测试/其他11头像与PROJECT_STATE均未修改；SVG结构/范围、48px渲染和git diff --check通过，不重跑业务测试/build。无外部项目文件修改、密钥读取/输出、依赖安装、Commit/Push/部署。停止等待用户判断D，不宣称审美通过或最终治理关闭。


## 2026-10-14 — Avatar 猫 C 侧脸候选 — VISUAL CHOICE PENDING

- 用户拒绝A（辨识度变化不足）与B（正/斜正脸破坏侧脸系列），两者不采用。其余11个头像与正式确认的Mid-century Geometric Editorial Illustration风格保持，猫继续等待视觉确认。
- 本轮单一C回到向右纯侧脸半身：缩短鼻梁/口鼻前伸，头部主体更竖向紧凑，尖耳更直立；用短鼻尖与略柔和下颌连接保留几何切面，不新增眼睛/胡须、不做圆脸或面具式脸部色块。仍只改原猫6处path d，原palette/grain/圆形裁切/元素结构一致；身体半身布局保持。
- C、原版并排，以及C/狐狸/兔/熊系列并排展示完成；浏览器确认6个小图均为实际48×48px且加载成功。独立候选SVG/比较页/截图位于本Chat的visualizations `avatar-cat-candidates/c/`，本地入口`http://127.0.0.1:5175/cat-c/`。候选没有替换应用cat.svg或接入选择器；12个应用SVG与之前UI/data/SQL源码hash逐一不变。
- 本轮只新增候选预览资源并追加此DEVLOG记录；UI/逻辑/数据/测试/其他11头像与PROJECT_STATE均未修改，不重跑业务测试/build。SVG结构与范围检查、48px渲染检查及git diff --check通过。无外部项目修改、密钥读取/输出、Commit/Push/部署。停止等待用户判断C，未作审美通过或治理关闭声明。


## 2026-10-14 — Avatar 猫头像两候选 — VISUAL CHOICE PENDING

- 用户正式确认Avatar v1视觉风格为「复古几何拼贴插画（Mid-century Geometric Editorial Illustration）」；另外11个预设头像视觉通过，猫仍待调整与选定。此为预设资源审美事实，不表示头像持久化、Production或整个功能已验收/关闭。
- 本轮只制作独立猫SVG候选：A收窄直立耳朵、缩短侧面口鼻；B使用更紧凑的斜侧面、几何颊部与贴近面部的口鼻。均只改变原版6处path d，元素数量、fill/stroke palette、grain、圆形裁切和身体结构保留，不新增大眼睛/明显胡须，不接入应用选择器。
- 原版/A/B并排放大及实际48×48px圆形浏览器预览完成，附既有狐狸/兔/熊作为系列参照；三个48px图像均加载正常，12个应用SVG SHA256与本轮开始时逐一一致。候选和截图保存在本Chat的visualizations目录`avatar-cat-candidates`，本地比较入口`http://127.0.0.1:5175/cat-candidates/`。SVG结构/范围检查及git diff --check通过；无业务代码改动，因此不重跑TypeScript/build或业务测试。
- 仓库仅追加本条DEVLOG记录；其他11个头像、原猫、UI/数据/业务、PROJECT_STATE均未改变。未读取/输出密钥、未安装依赖、未改外部项目、未Commit/Push/部署。停止等待用户选择A/B或继续调整；不作最终治理收口。


## 2026-10-14 — Profile Card Compact + Avatar v1 — LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING

- 批准基线：main / `3512e1f89fea066a8366d54aee802ae7ed0e4a44`，初始工作区 clean；基线相关36/36与TypeScript/Build通过。Space Rename已由用户完成真实Production功能及最终UI验收，本轮保留这一事实，不重开或提前治理收口，不新增正式版本。
- 紧凑资料卡：默认48px圆形头像、名称、16px Pencil（44×44点击区域）；只有点击后显示输入与保存/取消，编辑时不重复名称。沿用trim与1–20规则，新增同步提交锁、未修改no-op、IME与焦点保护，失败保留草稿。375px实际浏览器基线214px → 82px（约62%收缩）；长名称86px且不重叠。
- Avatar：12个原创SVG插画，6动物/6自然，统一低饱和纸感，共11,859 bytes；Sheet支持上传、照片裁剪预览/确认、预设与默认恢复。JPEG/PNG/WebP输入≤10 MiB，原生Canvas居中裁剪/512px/JPEG重编码，输出≤1 MiB，不保留原文件元数据。共同组件用于我的、空间详情成员行与MemberSheet；成员无头像编辑入口。
- 数据与安全：新增互斥nullable `profiles.avatar_preset/avatar_path`，私有`profile-avatars` bucket；只增加该bucket的本人上传/删除与本人/当前同空间成员读取策略，现有public RLS逐字保持。成员只能读当前引用照片，本人可清理未引用照片；没有Storage UPDATE政策。先上传immutable UUID文件，CAS更新metadata后清理旧文件；不确定失败先回读，禁止删当前引用。清理失败可独立重试，重开时最多扫描100个最旧自身文件，仅将超过24小时的未引用文件列为恢复清理候选，避免影响其他设备在途上传。没有本地持久化照片或清理数据库。
- 签名链接仅存组件内存，5分钟有效，提前1分钟、前台/focus时续期；失败/图片错误30秒重试并显示默认占位，卸载清理监听/timer。已发出的链接是短期bearer URL，成员资格撤销后不能新签，但原链接在剩余有效期内仍可能使用；这是明确的签名链接边界。
- 测试与复审：名称/头像/签名续期/Space相关48项；全量956项（包括新增22项），TypeScript/Build与diff-check通过。独立本机Docker随机临时DB使用真实Storage schema（仅schema，无用户资料/文件拷贝）；upgrade/fresh各27 Avatar + 26 Rename + 58 Lifecycle，共222 SQL assertions通过，public/Storage全schema+ACL parity、public RLS未变、未知Storage政策drift与重放拒绝通过；临时DB已回收，未写现有本机业务库或Production。focused correctness/security/structure复审通过，无新增依赖；既有bundle警告保持，增量JS约13.6kB/gzip4.2kB。
- 浏览器：真实源码React隔离预览（envFile=false、mock Supabase、connect-src none）在320/375/390/768/1024×正常/长名称/Sheet/成员20组布局通过，另375×480与320×480短屏滚动通过。实际输入/保存trim、取消/focus恢复、Tab闭环/Escape、预设/默认、真实文件选择→居中512px照片处理、坏图错误/重试入口通过；无console warning/error。375px卡片/编辑/Sheet/长名称/成员/照片截图与768px完整12头像总览保存在`/private/tmp/profile-avatar-work/screenshots/`，不进入Git。自动布局PASS不等于用户审美PASS。
- 边界：没有主动读取/输出/修改.env或密钥；正式build按现有配置加载环境，隔离预览不加载环境文件。没有修改外部项目文件；临时预览/日志/截图在private/tmp。没有Commit/Push/部署、Production数据库或Storage配置操作。PROJECT_STATE本轮按用户要求暂不收口、未改；真实账号跨设备/双账号/真机/PWA与Production上传验收尚未执行，必须另获后端部署授权并通过环境对齐Gate后再进行。当前停止等待用户视觉与交互确认。


## 2026-10-14 — Space Rename Pencil入口微调 — LOCAL PASS / VISUAL ACCEPTED

- 用户确认Space Rename已通过Production功能验收；本轮仅优化空间详情顶部卡片，最终治理收口仍待后续授权。
- 将名称与16px Pencil图标放入同一行，删除独立文字按钮行；保留原名称Typography、类型图标/文案及卡片风格。图标具有44×44触控区域、可访问名称与键盘焦点；长名称自然换行，Member只读名称。沿用行内编辑、权限、保存/失败/重复提交及IME逻辑，不改数据层、SQL或其他卡片。
- 相关前端38/38、TypeScript/Build、diff-check通过；既有bundle大小警告保持。最新React离线Chrome在320/375/768/1024宽度下Shared Owner/Personal/Member/长名称共16组布局与初始/恢复焦点、失败重试、保存锁检查通过，无console错误。375px截图生成于/private/tmp，不进入Git；离线模拟不替代真实账号验收。
- 用户已确认本地视觉效果。当前获授权执行Commit/Push及Vercel Production核验；Production视觉验收及Space Rename最终治理收口仍待完成，不提前关闭Space Rename。

## 2026-10-14 — Space Rename — DATABASE PATCH APPLIED / FRONTEND ACCEPTANCE PENDING

- 基线：main / b69251c08142b686db48a1dd817f56688252a874，与缓存origin/main一致，clean/index empty。用户批准在现有名称更新能力上增加Owner名称保护；UI v2与Calendar视觉关闭状态不撤销，不分配新版本。
- 后端：原spaces_update_member允许成员更新，因此先在本机重现Shared Member直接改名可绕过前端。只扩展validate_space_identity的OLD/NEW.name变化分支；Shared以当前membership owner、Personal以created_by本人且owner校验。ECMAScript trim字符集与1–80 Unicode code point限制仅用于改名，不改历史名称；kind/created_by/Personal invite不变量保持。函数仍security invoker，显式pg_catalog/pg_temp search_path及schema-qualified表/身份函数；没有新RPC、RLS/ACL重构。canonical schema与新forward patch一致，补丁检查原trigger/search_path基线，drift与重放拒绝。
- 前端：Space详情身份区复用UI v2现有输入/操作样式，具备资格者才显示修改名称；预填、未修改无请求、同步重复提交锁、IME Enter保护、取消与初始/恢复焦点、失败保留原名称及草稿。仅发送{name}，按Space ID和原名称定位；服务端canonical返回记录通过现有onSpaceChange更新根列表，名称改变时清除复制旧名称的页面快照，invite-only更新不影响快照。固定Personal/Shared类型标签、导航、成员、邀请码及Lifecycle保持原规则。
- 自动检查：相关Node66/66、全量TS+JS934/934、TypeScript和Build PASS；既有bundle大小警告非阻塞。独立本机Supabase容器临时DB（upgrade/canonical两路径）各26项Rename、58项多空间、58项Lifecycle断言，共284项通过；观察到4次真实PostgreSQL锁等待，验证Transfer前后旧/新Owner权限；全public schema/ACL parity及历史名称不变。临时DB已回收，未写原本机业务库或Production。
- 真React离线Chrome：320/375/768/1024 × Shared Owner/Personal Owner/Member/长名称16组布局通过，初始与关闭焦点、保存锁、失败保留、重试及canonical标题更新通过，无console错误；截图与临时fixture在/private/tmp，未进入仓库。离线与自动化证据不替代真实账号/PWA验收。
- Production数据库：用户确认在Supabase SQL Editor手动执行唯一补丁成功；Postflight返回`spaces_validate_identity / enabled=O / PATCH_APPLIED`。这是用户提供的执行结果；本轮未使用CLI或独立连接再次查询。没有为验收改写业务数据。
- 当前状态：数据库补丁已应用，前端仍未Push/部署，用户真实账号验收待前端发布后进行。此前计划中的数据库Preflight/patch步骤已完成；Git Push Gate及Production前端发布仍须另行授权。本轮未主动读取或输出真实凭证、未执行数据库操作、未登录、未Push/Deploy。

## 2026-10-14 — UI v2 与 Calendar 视觉优化最终治理收口 — PRODUCTION ACCEPTED / CLOSED

- 用户确认相关 Production 验收全部通过：UI v2 已发布并验收；Calendar UI Patch 的日/周/月统一头部、周视图改造及日期对齐已通过；Calendar Chevron Removal 在正式网站已看不到日/周日程右侧箭头，整行点击交互正常。本次关闭范围仅为 UI 改造与对应验收，不表示所有业务 E2E、危险操作、Push 或 Realtime 均已覆盖。
- UI v2 的11个 Slice、两轮 Integration 和功能中心顶部概览优化均完成。Calendar UI Patch Commit `391708f4efc2f6ae17f6f127b706f59f1a66c5e3` 已部署并由用户验收；Chevron 补丁 Commit `ecbe03d768d327e99afa347eceea3007f2078844`，随最终治理 Commit `1fc7a3bdb6e9f9e253a2f5eedf5c7fd203c49cdc` 部署，用户再次完成正式网站验收。
- 可复用的最终自动化证据：全量919/919 PASS、六个响应式宽度共180/180 PASS、`npm run build` PASS；既有 bundle 大小警告非阻塞。本次 UI 不需要新增 Supabase migration。正式版本保持v0.1.20。P2字重审美、Space Color System、多人共享空间/回顾、跨Space投影和农历继续Deferred；未来农历位置方向为周视图每日区域右上角。
- 旧版29项改动完整归档在 `design/ui-redesign` / `84f0a0873af5164863a13f64e3f8a33633965510`；原项目目录 `main` 已恢复为日常工作区。未删除归档分支或辅助 Worktree。
- 本轮只更新治理文档并创建docs-only提交；远端 `main` 经独立查询无新提交后正常Push，Gate通过，Push后本地与远端一致、工作区干净。自动部署状态和source SHA另见最终交付报告。辅助 Worktree 仅完成只读清理条件审计，未删除或搬动环境文件。

## 2026-10-14 — Calendar Chevron Removal Pre-push Gate 修复与治理状态同步 — LOCAL PASS

- 核对已安装的 `.githooks/pre-push` 与 `scripts/check-project-state-push.sh`：Gate 按本次被推分支的 tip 检查，要求恰好一个 `Project-State-Review` trailer；相对远端基线的 `docs/PROJECT_STATE.md` 有净变化时取值为 `updated`，无变化时为 `verified-current`。本地原Chevron提交缺少trailer，故按授权仅amend提交说明；新提交 `ecbe03d768d327e99afa347eceea3007f2078844` 保留原subject/body，tree仍为 `3fb86c4f9be1f375b80fb5ae6911996c1490c06e`，并带 `Project-State-Review: verified-current`。未改源码或测试内容。
- 同步修正当前治理状态：UI v2已在Production发布并由用户验收；Calendar UI Patch已Push、部署成功并通过用户验收；Calendar Chevron Removal仅为LOCAL PASS / VISUAL ACCEPTED，仍待Push及Production验收。各Slice和Round当时的Pending状态、Deferred范围与版本历史继续保留为历史记录。
- 本次仅更新 `docs/PROJECT_STATE.md` 与本日志，并创建单个docs-only本地提交；该提交需带 `Project-State-Review: updated`。没有Push、Deploy、Supabase/Vercel配置修改或worktree清理。完整Gate按远端基线的实际网络查询尚未执行；使用本地缓存 `origin/main` 做确定性脚本验证，后续Push前仍需重新独立核验远端。

## 2026-10-13 — Calendar UI Patch 最终审查与本地 Commit — LOCAL PASS / VISUAL ACCEPTED

- 用户在真实浏览器完成最终视觉验收并明确满意，确认 **Calendar UI Patch = LOCAL PASS / VISUAL ACCEPTED**，授权本次五文件最终复审及单个本地提交；本轮未再修改已认可UI。Preflight：main / 58f52f6488e8525c9358b320325df60b470d56d9，五modified、index empty；归档design/ui-redesign / 84f0a087保持，辅助design/ui-v2 worktree clean且HEAD不变。
- 最终实现：日/周/月共用头部结构与Typography；周副标题“起始年份+月日 — 结束月日”，无星期，跨月保留月份、跨年补结束年份。周正文七日左右两栏、日期/星期顶部对齐，区域随真实内容自然伸展；移除周视图空分组占位，并仅取消首条Event/重要日内容顶部padding，使左右首行协调，后续事件行距保持。此前垂直居中方案已被用户本次确认的顶部对齐替代。
- 完整diff复审PASS：仅Calendar局部展示/CSS及直接测试，原日程/重要日排序与归属、Space/权限/创建编辑删除回调、导航/手势/日期引擎不变；日/月正文markup与提交基线逐字一致。无全局Token、其他模块、Supabase/环境/依赖/数据库修改，无假数据进入产品或旧UI恢复。农历不实现，未来位置暂定每日右上角小号浅灰右对齐。
- 复用最终源码验证证据：直接121/121、全量919/919、build PASS；六宽度×三视图×十状态180/180 PASS，含普通/全天Event、重要日首条、多条和空态顶部对齐、无溢出及头部几何一致。源码SHA256与最新预览manifest匹配；375px多事件/普通/全天首条截图保持。日志/private/tmp/calendar-top-{focused,full,build}.log；本轮不重跑已通过且源码不变的测试/build，重新执行diff/cached diff检查。既有bundle大小警告非阻塞，不扩大范围处理。
- UI v2基线已完成Production发布与用户验收；Calendar Patch在本记录之后另获Push授权，已成功部署并由用户验收。本地commit仅显式暂存App、styles、aggregate-calendar-ui测试、DEVLOG、PROJECT_STATE五文件；不含预览/截图/构建产物或环境凭证，未读取环境值。该后续发布不改变本记录当时的本地验收范围。

## 2026-10-13 — Production 后日历局部视觉 Patch — LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING

- 用户确认UI v2已在Production发布并完成人工验收；本次是其后的局部Patch，不撤销此前验收、不启动最终治理收口或worktree清理。Preflight：main / 58f52f6488e8525c9358b320325df60b470d56d9，clean/index empty；归档design/ui-redesign / 84f0a0873af5164863a13f64e3f8a33633965510保持。
- 复用原有单一Calendar头部，不新增框架：标题、日期副标题、Space/日周月控件、周期导航与分隔线共用同一结构/CSS；副标题统一保留两行高度。日期使用既有格式器及startOfWeek/addDays，仅跨年周范围补充两端年份，周期导航与选择回调不变。
- 周正文为周一到周日纵向七区，左侧日期数字/星期、右侧原事件与重要日内容，轻竖线/区域分隔线，无七张大卡片或彩色背景。今天灰绿、周日暖红，原事件/重要日组件、排序/日期归属/Space标记/辅助信息与点击身份保持；空态保留完整性条件，不把未知重要日写成空。
- 新增头部真实日期/跨年回归，扩充周列表结构和点击原对象断言；相关Calendar/ImportantDate/gesture/dropdown121/121、完整TS+JS919/919 PASS；npm run build、git diff --check PASS。已有>500kB bundle警告保持。日志/private/tmp/calendar-patch-{focused,full,build}.log；新测试先验证旧头部失败再实施。测试期间发现React mock不提供命名Fragment，已采用既有JSX Fragment表达式，最终回归无该警告。
- 最新React SSR离线预览三视图×九状态×320/360/375/390/768/1024真实CSS宽度162/162 PASS；各宽度三视图标题/副标题/控件/导航几何一致、周七日/今天样式与无横向溢出通过。日/月正文markup与HEAD逐字一致。生成日/周/月375px、周长内容375px、周1024px五张截图，源码SHA256记录。预览http://127.0.0.1:5176/calendar-patch/index.html，envFile=false/connect-src none，fixtures仅视觉验证，不代表真实账号/手机验收。
- 农历本轮未实现，无依赖/查询/存储/占位。未来方向仅记录：每个日期区域右上角、小号浅灰、右对齐，不放日期数字下方、不预占整行高度。
- 本次等待用户本地视觉确认；源码仅App局部展示与局部CSS，未改Supabase/业务层/手势/PWA/环境或其他模块，未commit/push/deploy/merge；辅助worktree与归档分支未改。

## 2026-10-13 — 功能中心视觉优化最终审查与本地 Git Closeout — LOCAL PASS / VISUAL ACCEPTED

- 用户已在本地确认新版功能中心顶部四项概览视觉通过，授权最终复审、治理更新及单个本地提交。Preflight：design/ui-v2，HEAD efdb86d20537f2938c1c8214b482517313afb160，恰好4 modified、staged empty；精确范围为ModuleHub.tsx、styles.css、DEVLOG、PROJECT_STATE。本轮未继续修改已认可UI。
- 完整diff/业务复审PASS：ModuleHub相对提交基线仅三处展示类名变化；统一暖白圆角细边框、2×2十字分隔、图标/标题/数据左对齐和减少留白符合已批准布局。四项统计、Space/权限/日期、加载/失败/刷新与回调逐字保持，下方四入口及概览区域以外CSS保持；无功能、依赖、数据层或环境配置变更。
- 本次重跑直接相关36/36、全量TS+JS918/918 PASS（失败/取消/跳过0）；npm run build、git diff --check PASS。既有>500kB bundle警告保持（JS812.33kB）；日志为/private/tmp/hub-closeout-{direct,full,build}.log。复用七状态六真实CSS视口42/42及375px/1024px截图，源码SHA256核验一致，不重生成。
- 正式结论：**UI v2 Module Hub Refinement = LOCAL PASS / VISUAL ACCEPTED**。11个Slice、Round1/2及本次功能中心优化均已完成本地视觉验收，UI v2视觉开发阶段已完成。部分真实桌面检查已由用户进行，但完整业务E2E仍未完成；真机、PWA、Push、Realtime与Production验收仍Pending。整体集成、合并和发布仍Pending，Production保持v0.1.20，不标记RELEASED；Deferred不自动实施。
- 本地提交仅显式暂存四授权文件，核对cached清单、diff-check与完整staged diff；不含.env.local、截图、预览或构建产物。未主动读取/输出/修改环境值；仅核验忽略/未跟踪元数据，正常构建使用Vite既有环境加载。旧worktree原28 modified +1 untracked、29项既有变更文件SHA256及8661项项目文件/符号链接基线保持。未push/deploy/merge/amend/force，不自动启动下一阶段。

## 2026-10-13 — 功能中心顶部概览局部视觉优化 — LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING

- 用户批准统一暖白圆角细边框容器、2×2网格、十字浅色分隔与左对齐；仅调整ModuleHubContent展示类名和局部CSS，移除独立卡片边框/居中及固定空白行，改为内容自适应和7rem最小区域高度。图标沿用灰绿/暖棕，无图标底框；下方导航列表逐字保持。
- 四项真实统计、Space资格/范围、加载/失败/刷新、回顾空态、重要日名称/日期及所有回调保持；无假数据进入产品、无查询/RPC/依赖/环境配置修改。既有名称两行截断、辅助信息单行截断及完整title提示保持。
- 直接相关36/36、全量TS+JS918/918 PASS；npm run build、git diff --check PASS。保留既有>500kB bundle提示（JS812.33kB），不扩大范围处理。
- 最新React源码SSR离线fixtures七状态（normal/long/empty/loading/error/partial/eligibility-error）×320/360/375/390/768/1024真实CSS宽度42/42 PASS：左对齐、2×2、圆角细边框、十字分隔及无横向溢出；生成normal/long/empty三张375px及normal1024px截图与源码指纹。预览：http://127.0.0.1:5176/hub-overview/index.html。envFile=false、connect-src none；仅视觉证据，不代替真实账号/设备验收。
- 本次局部调整等待用户视觉确认；不覆盖已完成Round2验收、不宣称UI v2整体发布。Production仍v0.1.20；Deferred保持。未commit/push/deploy/merge，旧worktree与本机.env.local保持。

## 2026-10-13 — UI v2 Integration Round 2 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL ACCEPTED

- 用户明确确认日程、任务、重要日三个共享表单视觉满意，授权最终审查、验证、治理记录及一个本地commit。Preflight：design/ui-v2，HEAD `d6f4c04d8c8193b11896beee372b7406adae4a25`，11 modified +1 untracked，index空；精确12授权文件。已认可UI和测试本轮均未再修改，只更新DEVLOG/PROJECT_STATE验收与下一步记录。
- 最终五轴Scope/业务复审PASS：Event唯一顶栏保存、只读无保存/删除、确认与occurrence chooser状态正确；Task默认/模块共享视觉但moduleView原dirty/moduleMutation范围保持；Important Date网格仍仅模块启用、默认名称焦点保持。保存/删除函数、payload、状态/effects、App的EventSheet外部及全部调用入口逐字比对保持；Emoji JSX/DeleteDialog与所有原CSS（含Round1字体、对比度、44px热区、Focus与顶部Safe Area）不变。无新增Props/字段/业务框架、依赖或后端/权限/日期/提醒/Push/Realtime修改。
- 本次重新运行直接相关7文件 **64/64 PASS**（含shared-form新增13项、任务/重要日UI、原模态键盘、全局创建及aggregate资格断言）；完整 `node --test tests/*.test.ts tests/*.test.js` **918/918 PASS**，失败/取消/跳过0；`npm run build` PASS（1719模块，JS812.29kB，既有>500kB提示仅记录），`git diff --check` PASS。日志 `/private/tmp/round2-closeout-{direct,full,build}.log`。先前Event76/Task90/ImportantDate304定向结果保持历史证据，不冒充本次独立重跑计数。
- 复用已有六真实CSS宽度144/144、短视口30/30、29项离线交互记录及13张原生375px截图；source-manifest六项源码SHA256及新构建CSS与证据匹配PASS，不重生成截图。预览仍 `http://127.0.0.1:5176/round2/index.html`；真实React+内存fixtures、envFile=false/connect-src none，不代替真实账号、设备/PWA/Push/Realtime验收。
- 正式结论：**UI v2 Integration Round 2 = LOCAL PASS / VISUAL ACCEPTED**。三个共享表单视觉整合完成；按用户本轮最终确认，11个Slice及Round1/2均完成本地视觉验收，计划中的UI v2视觉开发阶段结束。保留此前Slice4/9的provisional历史及P2字重审美/Space Color System等Deferred，不由本轮验收解释为已实施。
- UI v2整体集成验收、合并和发布仍Pending，不标记CLOSED/RELEASED；Production仍v0.1.20。下一步仅等待用户另行授权前后端环境对齐Gate：核验实际前端backend目标、schema/RPC/Edge能力及feature-version兼容，Gate通过后再安排由用户执行真实账号/双账号E2E、原生dirty confirm、真机软键盘/IME/Safe Area、iOS/Android PWA、Push/Realtime与Production验收。本轮不启动Gate或上述验收，不push/deploy/merge。
- 本地Git收口仅显式暂存12授权文件，核对cached清单/check及完整diff；不包含预览、截图、dist或其他产物，不amend/force。旧worktree保持28 modified +1 untracked及8661项项目文件/符号链接（排除.git），29个既有变更文件内容SHA256在本轮前后核验；不reset/stash/clean，不修改其他项目文件或主动读取/打印.env与密钥值。既有同步提交、通用IME与焦点兜底缺口继续如实保留。

以下为实施时的历史验证与Pending记录，由上方最终验收结论接续。

## 2026-10-13 — UI v2 Integration Round 2 共享表单视觉整合 — LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING

- 用户批准实施前只读核对A–J及最小方案后实施。Preflight：隔离worktree `/Users/wp/Projects/跨系统共享日历-ui-v2`，design/ui-v2，HEAD `d6f4c04d8c8193b11896beee372b7406adae4a25`，clean/index空。旧worktree保留28 modified +1 untracked及8661项项目文件/符号链接（排除.git）；未修改旧worktree。已核对批准包SHA/CRC及第14、15张设计板；仅P1-2，不增加展示Props，不改变任何入口moduleView。
- 按Event → Task → Important Date三片先RED后GREEN实施。EventSheet左关闭/中标题/右唯一保存，原form新增稳定关联ID，正文独立滚动；普通底部保存移除，普通删除确认、重复occurrence范围选择、只读字段及原Space约束保留。只读无保存/删除，忙碌/确认/chooser禁用顶栏保存；原关闭、键盘和焦点处理保持，无新增dirty机制。
- TaskSheet默认入口复用已验收模块顶栏/正文/Space标签及原task-sheet-form ID，移除旧底部保存。moduleView仍仅按原条件控制dirty确认与moduleMutation同步保护；默认关闭仍直接调用onClose，模块继续编辑/放弃更改保留。原目标Space确认、负责人清空、截止日期清除/date-only、无截止提醒null、历史提醒/时区和onSaved→关闭顺序保持。
- ImportantDateSheet默认入口复用模块顶栏/正文；原form与submit复用，移除旧底部取消/保存。内部dialog hook仅增加初始化焦点选择：默认名称输入、模块关闭按钮；没有新增公共Props。Emoji JSX逐字相同，网格仍只在moduleView启用；默认手动输入、自定义Emoji、清空null、内容/长度校验、Space与年度/一次性年月日及提醒保持。ImportantDateDeleteDialog组件源码逐字相同，删除取消不恢复草稿的既有流程不变。
- 精确12文件：4展示源码/局部样式；新增shared-form-ui-v2及5个直接相关既有测试（task-reminder-ui、important-dates-ui-v2、important-dates-ui、global-create-ui、aggregate-tasks-ui）；DEVLOG/PROJECT_STATE。额外既有测试仅调整被迁移的底部文案/容器或submit的form属性顺序预期，原资格/禁用/业务断言保留。没有入口组件/hooks/数据层/模型/数据库/RLS/RPC/日期引擎/Push/Realtime/backend/依赖/其他页面修改。
- 保存/删除函数、payload、状态与业务effects逐段对照实施前源码PASS；App的EventSheet之外、全部调用入口、Important Date Emoji JSX和DeleteDialog逐字一致。既有CSS完整前缀保持，Round1字体继承、危险错误色、44px关闭/星期/重试、局部键盘保护及日历/任务顶部Safe Area规则未回退。只新增EventSheet命名空间样式，没有全局字体/下拉箭头/导航/Sheet框架改造。
- 定向Event **76/76**、Task **90/90**、Important Date **304/304** PASS；共享新测试 **13/13**，包含原生required声明/form关联、模式保护差异、Space/确认/只读/忙碌、失败草稿与重试和默认/模块初始焦点。最终完整 `node --test tests/*.test.ts tests/*.test.js` **918/918 PASS**（Round1 905 + 新13，失败/取消/跳过0）；`npm run build` PASS（1719模块，JS812.29kB，既有>500kB提示不处理）；`git diff --check` PASS。日志 `/private/tmp/round2-{event-green,task-green,important-green,shared,full,build}.log`。
- 最新真实React离线入口 `http://127.0.0.1:5176/round2/index.html`，24个入口/状态样例；业务I/O内存fixture、envFile=false、CSP connect-src none，无账号或后台连接。复用既有5176离线服务，正式开发端口5175不变。source-manifest六项源码哈希及candidate.css与本轮构建匹配，预览/截图不进入仓库。
- 浏览器六真实CSS宽度320/360/375/390/768/1024 ×24场景 **144/144 PASS**：无横向/字段溢出，按钮≥44×44，输入16px、保存14px/20px/600、原form关联。六宽度×420px短视口长Space/每周展开/Emoji展开共 **30/30 PASS**，正文可滚动而顶栏不动、操作可达。13张原生375px JPEG（12张375×844、1张375×420），已查看关键表单/只读/Emoji截图；未缩放其他宽度冒充375px。
- 浏览器29项交互记录：Event/Task空标题与Important Date缺月日的原生必填阻止提交、目标空间确认/取消保留输入、occurrence选择与Escape、Task默认直接关闭/模块dirty继续编辑、截止清除、默认重要日名称焦点/Emoji范围、模块选择/清空/局部Escape、三表单失败草稿/忙碌禁用及双向Tab/2px solid Focus通过；控制台warn/error为空。三表单暖白背景，保存文字对比度6.19:1、输入边界3.47:1。记录于预览目录layout/short/interaction/contrast/screenshot JSON；只验证离线fixture交互，不代表真实权限/设备/业务交付。
- 既有保护缺口未修复或扩大：Event及默认Task同步mutation防护不是全覆盖；三表单无完整通用IME Escape/Enter保护，模块Emoji仅有原局部防护；原dirty差异及触发器卸载后的焦点兜底局限继续保留。真实系统IME、手机软键盘/Safe Area/PWA、真实账号/双账号、Push/Realtime/Production与其他原生dirty确认完整E2E仍Pending。未来认证验收须另轮执行环境对齐gate，本轮不启动。
- 最终五轴代码/权限边界复审无新增范围内阻塞；Git精确11 modified +1 untracked、index空，branch/HEAD保持。旧worktreepostflight仍28 modified +1 untracked及8661项文件/符号链接，29个原modified/untracked文件SHA256与本轮preflight一致；未声称重新校验全部8661项内容哈希。临时预览/截图仅在/private/tmp，其他项目文件未改。未主动读取或打印.env/密钥值；测试/build使用项目既有配置。
- 正式状态仅为 **Round 2 = LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING**。等待用户视觉与交互验收；UI v2整体尚未集成验收、合并或发布，Production仍v0.1.20；P2、Space Color System、多人Shared Space/回顾、跨Space投影等Deferred保持。没有commit/push/deploy/merge，不提前Git closeout。

## 2026-10-13 — UI v2 Integration Round 1 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL ACCEPTED

- 用户明确确认Round 1视觉验收通过，并授权本轮单一本地Git closeout。Preflight：design/ui-v2，HEAD `7f25aa45b255a06ab9fc055dcc65a74d38749038`，12 modified、0 untracked、index空；授权范围精确为App/styles、ListsOverviewPage/ListDetailPage/ListSheets、TasksArea/RecurrenceControls/GlobalCreateControls、aggregate-calendar-ui/current-modules-interaction两个测试及DEVLOG/PROJECT_STATE。本轮只更新治理验收结论，未调整已认可的源码或视觉。
- 五组修正复审通过：P1-1局部font-ui（全局root/body与字体Tokens保持）；P1-3控件边界、可编辑完成项与错误提示语义色（保留完成层级和文字错误说明）；P1-4原关闭/星期/资格重试44px热区；P1-5现有模态Tab/Shift+Tab、Escape原取消、IME/忙碌保护及焦点恢复；P1-6日历/任务局部顶部inset。Slice9行内操作仍14px/20px、600/400/400。原提交/验证、草稿、快速添加、拖拽、返回、资格、导航及数据权限保持；没有P1-2结构整合、P2优化或其他Deferred实现，没有数据库/RPC/RLS、日期引擎、Push/Realtime或依赖变更。
- 本次重新运行：键盘17/17、相关109/109、完整TS+JS全量905/905 PASS，失败/取消/跳过均0；npm run build PASS（1719模块，JS813.72kB，既有>500kB警告仅记录）。git diff --check PASS；暂存仅授权12文件，并核对cached文件清单、cached diff/check，不包含dist、预览、截图或其他产物。日志 `/private/tmp/round1-closeout-{direct,related,full,build}.log`。
- 复用已有真实CSS六视口320/360/375/390/768/1024的72/72、短视口24/24及8张375×844截图；source-manifest八项源码哈希与当前完全一致。无需重复生成或重试原生dirty confirm。最新离线预览仍为 `http://127.0.0.1:5176/round1/index.html`，fixtures不等于真实账号/权限/设备验收。
- 旧worktree仍28 modified +1 untracked、8661项文件/符号链接指纹一致，SHA256 `04738b9aa82aaab184ea57eb5fea9f7d4e9e977090e9329f03ca83d15d3e9bde`；共享.git元数据排除沿用既有审计，不恢复/清理。没有reset/stash/clean，没有修改其他项目文件或输出密钥内容。
- 正式结论：`UI v2 Integration Round 1 = LOCAL PASS / VISUAL ACCEPTED`。真实账号/双账号业务验收、iOS/Android PWA、真机软键盘/Safe Area、原生dirty confirm完整E2E、Push/Realtime与Production全部仍Pending。UI v2整体尚未完成集成验收、合并或发布，不标记CLOSED；Production仍v0.1.20。
- 本地closeout仅包含上述12文件；不amend/force/push/deploy/merge。不自动启动环境对齐或Round 2。下一步等待用户另行启动已批准Round 2（P1-2共享表单视觉整合）；P2、中文字体/字重与行内排版审美、Space Color System、多人Shared Space/回顾、跨Space投影等仍Deferred。以下为Round 1实施时的历史记录。

## 2026-10-13 — UI v2 最终整合 Round 1 — LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING

- 用户明确批准 P1-1、P1-3、P1-4、P1-5、P1-6 后实施。Preflight：design/ui-v2，HEAD `7f25aa45b255a06ab9fc055dcc65a74d38749038`，clean/index 空；旧 worktree 28 modified + 1 untracked，8661 项文件/符号链接指纹保持（排除已记录的共享 .git 元数据）。本轮不 commit/push/deploy/merge，不自动进入 Round 2。
- 范围为 8 个展示源码/样式、2 个直接测试与 DEVLOG/PROJECT_STATE 共 12 文件。清单总览、详情、Sheet 与日历 Space Portal 显式接入既有 font-ui；全局 body/root 字体、字号、行高、字重 Tokens 不改。实际清单标题 20px/28px/700，正文 16px/24px/400，数字 14px/20px/400；保存/取消/删除继续 14px/20px、600/400/400，375px 三者 52×44px。未以字体继承修正宣称用户已满意中文字体或字重，P2 审美问题仍 Deferred。
- 清单控件边界采用 control（rgb124/137/128 对白底 3.65:1，原 border rgb221/220/213 为 1.38:1）；可编辑完成项采用 muted（rgb99/111/103 对白底 5.25:1，原 ink/50 合成约 3.24:1），保留删除线与较弱层级。全局错误白字/danger 背景为 5.98:1（原 coral rgb249/115/91 为 2.75:1），增加“错误：”文字与原 alert 语义；旧 Notice 错误分支采用 danger/danger-soft rgb249/235/232 为 5.15:1，成功分支不改。共享月历/Event 错误样式已审查；资格错误/重试也使用 danger，未全局替换 coral 或提升全部辅助文字。
- EventSheet 仅把原关闭热区 40×40 改为 44×44 并保留 20px 图标；重复星期按钮最小 44×44，窄屏按周一至周日原顺序换行，375px 约48.5×44；资格重试为44×44。星期选中状态/回调/表单 type=button 保持。未调整 EventSheet、TaskSheet 或 ImportantDateSheet 默认模式顶栏/保存结构；没有切换 moduleView。
- 已有清单模态 Sheet/删除确认/非空分组处理弹层增加局部键盘处理：Tab/Shift+Tab 限制在当前弹层，Escape 使用原取消，忙碌与同步保存锁禁止关闭，初始焦点为输入或安全取消，关闭回到原触发器；触发器卸载时回退到页面标题。IME 组合期间不触发 Enter 提交或 Escape 关闭。日历 Space Portal 原本已有全屏遮罩、dialog/aria-modal=true，因此按真实模态处理并显式字体/Focus/选中初始焦点；父级原 Escape 监听同步忽略 isComposing/229。非模态清单更多菜单与日历分段视图不加模态循环。未建立通用 Dialog 框架，权限/提交/删除确认和路由不改。
- 日历与任务顶栏局部使用 16px + env(safe-area-inset-top,0px)，零 inset 仍16px。临时预览 CSS 用44px变量替换 env 检查得到60px，无双重 inset；产品源码仍 env，底栏/滚动架构不改。这是布局模拟，不是 iOS/Android PWA 证据。
- 测试先 RED 后 GREEN；新增10项键盘行为，直接17/17、清单/日历/任务/重要日相关109/109 PASS；完整 `node --test tests/*.test.ts tests/*.test.js` 905/905 PASS，失败/取消/跳过0（既有895+本轮10）。初次仅TS命令886/886不是全量，已补齐JS入口；旧日历测试直接调用带Hook组件的问题通过React SSR测试宿主修正，原scope/导航回调断言保留。npm run build PASS（1719模块，813.72kB JS及既有>500kB警告不处理）；git diff --check PASS。
- 最新真实 React 离线预览 `http://127.0.0.1:5176/round1/index.html`：14场景、8张真实375×844截图、源码manifest、字体/对比度/布局/键盘JSON。所有数据/hooks IO在临时fixture边界，envFile=false、connect-src none；临时构建仅导出原私有 Notice 并提取原全局错误JSX，产品不新增导出或仿真组件。既有5176服务复用，5175不改。六真实CSS宽度320/360/375/390/768/1024×12状态72/72无横向溢出，六宽度×420px短视口24/24通过；星期点击/选中/键盘2px Focus与滚动、模态双向Tab/Escape/焦点返回、忙碌阻止关闭及分组确认浏览器通过。触发器消失与IME组合标志通过自动回归，未冒充真实系统中文输入法验收。
- 最终范围复审：业务模型、数据层/hooks、数据库/RLS/RPC、日期引擎、Push/Realtime、Space生命周期/权限、依赖、首页3/2/2、全局下拉箭头、拖拽范围、快速添加与dirty导航路径均不改；只增加上述展示与键盘保护。旧worktree postflight仍28 modified +1 untracked、8661项指纹 SHA256 `04738b9aa82aaab184ea57eb5fea9f7d4e9e977090e9329f03ca83d15d3e9bde` 一致。
- Round 1 = LOCAL TECHNICAL PASS / VISUAL ACCEPTANCE PENDING。等待用户视觉与交互验收，不宣称最终整合完成。原生dirty confirm接受/拒绝完整浏览器E2E、真实账号/双账号、系统IME/软键盘、Push、设备/PWA、Realtime与Production仍Pending；本轮未重试原生confirm。Production仍v0.1.20。Round 2 P1-2共享表单视觉整合需另轮启动，P2/Space Color System/多人Shared Space与回顾/跨Space投影等Deferred保留。

## 2026-10-13 — UI v2 Slice 11 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL ACCEPTED

- 用户批准只读审计A–I及最小实施范围后执行。Preflight：design/ui-v2，HEAD `6d9ea251f70db900f20c7d7dd8e98b54829687f3`，clean/index空；旧worktree28 modified + 1 untracked及8661项项目文件/符号链接指纹保持。参考为批准包第13张开关版，SHA/CRC一致；不加入未冻结插画、头像编辑、签名、邮箱编辑、邀请流程或空菜单。
- 实际9文件：MyPage、SpaceManagementPage、SharedSpaceForms、InvitePanel、局部styles、App展示、新增me-spaces-ui-v2测试、DEVLOG/PROJECT_STATE；既有3个Space UI测试无需修改即通过。My姓名读取/1–20校验/保存/Push清理与退出函数逐段相同，通知组件放在局部样式边界之外，内部源码不改。Space总览保留Personal/Shared原顺序、同名区分和真实ID，不增加成员数查询；Shared详情成员数仅来自成功读取的members.length。
- 创建/加入由两个入口打开局部全屏表单视图，无全局新路由/第二套Sheet；原字段、默认名称、邀请码规范化、completeSharedSpaceAction与onReady保留。新增同步锁、IME组合输入保护、局部dirty返回确认、忙碌关闭/切换限制和Focus/Tab/Escape处理。表单开启时后台创建/加入入口禁用；关闭修改草稿须明确确认，未改默认/空白可正常退出。RPC已成功而成员刷新失败时只缓存原返回ID并“重试刷新”，不再次创建/加入；不创建后端提交机制，明确已提交状态，不假装取消回滚云数据。
- 四个模块采用右绿/左灰switch，aria-checked来自原权威读取；已知忙碌状态禁用并显示更新中，未知/失败/读取中不冒充关闭；成员只读。邀请码复制/失败回退及所有当前共享成员可轮换的权限保持，局部轮换锁和卸载响应保护不改RPC规则。
- Personal危险入口全部隐藏，Shared Owner不提供退出，移除/转让的实际目标限制与删除两步确认保留。SpaceDetail读取/模块toggle块及Lifecycle open/confirm函数与HEAD逐段相同；原重读角色/RPC/清理/刷新链路保持。仅局部增强危险弹窗初始焦点、Tab/Escape及忙碌保护。App改动只为me背景、mySpaces默认false展示参数和My入口加载/失败样式；选择、refreshSpaces、changeTab、managedSpaceReady、lifecycleSettled及BottomNavigation函数均相同。
- 测试先RED后GREEN，新增12项覆盖真实提交/草稿/重复/刷新ID/IME/名称校验/权限/两步删除/键盘及复制轮换。直接12/12、Space UI26/26、相关91/91、全量895/895 PASS，失败/跳过/取消0；npm run build PASS（1719模块，保留既有>500kB警告），git diff --check PASS。日志 `/private/tmp/slice11-{direct-final,ui-final,related,full,build}.log`。核心数据层、hooks、SQL/RPC/RLS、Push、日期引擎、依赖、MemberSheet及其它已验收模块未修改；原CSS前缀完全保持。
- 最新实际React与构建CSS离线入口 `http://127.0.0.1:5176/slice11/index.html`，25场景。hooks/数据/设备IO使用内存fixture，envFile=false、CSP connect-src none；通知只验证入口，不提供内部UI验收。离线构建临时导出原私有SpaceListPending验证加载/失败组件，源文件不新增导出。原5176服务复用，5175不改。预览隐藏桌面根滚动条以对应手机CSS视口；普通截图保持375×844原尺寸，不缩放390图，不把全页拼接产生的360px图片当375证据。
- 六真实CSS宽度320/360/375/390/768/1024：页面/状态84项+局部表单/危险确认18项，102/102 PASS；六宽度×320px短视口12/12 PASS。无横向溢出，热区≥44×44、输入16px；表单固定操作区和正文滚动适配。已生成My/总览/创建/加入/Owner/Member/Personal/两步危险确认/模块异常与忙碌等375px截图。只模拟短视口，不宣称真实软键盘或非零Safe Area验收。
- 浏览器验证四个模块开关回读、Member无switch但可轮换邀请码、失败保留原状态、RPC成功后刷新重试、错误表单保留文字、两步删除与Escape/焦点恢复、Focus2px、空间读取失败重试；console warn/error为空。原生dirty window.confirm在内嵌浏览器驱动时出现Input.dispatchKeyEvent超时、getJsDialog未暴露确认，文字保留；接受/拒绝分支有自动测试，**不将该原生确认的完整浏览器交互记为PASS**，列入最终集成验收清单。
- 最终范围复审只涉及授权9文件；无数据库、RLS/RPC、Push、Realtime、依赖或其他模块业务变更。用户已确认整体视觉，记录 `Slice 11 = LOCAL PASS / VISUAL ACCEPTED`；该视觉结论不覆盖原生dirty确认完整E2E，也不覆盖真实账号/双账号、Push、手机软键盘、PWA、Realtime或Production。11个UI v2 Slice均完成本地阶段，整体仍待集成验收，未合并或发布。Production仍为v0.1.20。

## 2026-10-12 — Slice 10 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL ACCEPTED

- 用户批准低频重试后等待30秒，审批恢复，复用已有5176服务和已生成真实React预览。未改组件、CSS、测试或业务文件；source-manifest六项源码哈希与当前文件一致。原审批429记录保留，以下验证替代此前“新增视觉验证未完成”状态。
- 用户最终确认重要日模块及Emoji选择器整体视觉满意，Slice10 = LOCAL PASS / VISUAL ACCEPTED；该结论仅覆盖本地实现与离线视觉，不表示真实账号、双账号、真机、PWA、Realtime或Production验收完成。正式Production版本v0.1.20不变，UI v2整体仍未完成或发布。全局中文字体栈/字重一致性Deferred保留。
- 最终重新运行：重要日/首页/日历/模块/手势相关376/376 PASS，全量883/883 PASS，build PASS（1719模块及既有>500kB提示），`git diff --check` PASS。响应式复核既有证据：320/360/375/390/768/1024真实CSS宽度×已有自定义值收起/展开/选择/清除四状态24/24 PASS；页面及字段无横向溢出，选择/清除/12个Emoji按钮均至少44×44px。375px为六列两行，320/360为五列；输入框计算字号16px。
- 六宽度×420px短视口展开/滚动两状态：12/12 PASS，顶栏保持可见、正文overflow-y:auto可滚动，键盘Tab能滚动到末尾操作；只模拟视口压缩，没有宣称iOS/Android真实软键盘或Safe Area验收。
- 实际浏览器验证键盘Enter展开/选择，Tab进入第一Emoji，Focus outline 2px；Escape仅关闭网格并恢复选择按钮焦点，不关闭Sheet。选择/清除后尚未保存，取消后原🦋✨仍显示；首页/日历默认Sheet没有选择器且原“保存修改”存在，浏览器warn/error日志为空。
- 最新入口 `http://127.0.0.1:5176/slice10-emoji/index.html` 已加入六张真实375px截图与布局/交互JSON：默认收起、展开、已选择、清空、已有非预设值、375×420短视口。常规375×844截图保留实际正文滚动，未缩放390px图像代替375px。截图与fixture仅离线视觉证据，不代表真实账号、数据库、设备、installed PWA或Production验收。
- 浏览器补验阶段已有11/11直接UI、376/376相关、883/883全量和build PASS；该阶段只补浏览器检查，故当时未commit。当前最终closeout已重新运行完整相关/全量测试和构建，并在其通过后创建单一本地commit；无push/deploy，正式v0.1.20不变，不进入Slice11。

## 2026-10-12 — Slice 10 模块专属轻量 Emoji 选择器 — 自动验证通过（最终结论见下方Closeout）

- 用户明确授权后实施，Preflight：design/ui-v2，HEAD `ea820fb75ecd8a0c99a098c8e4f508b3eacc7b1c`，6 modified + 1 untracked，index为空。保留既有Slice10修改；本轮增量仅ImportantDateSheet、局部styles、已有新增important-dates-ui-v2测试、DEVLOG、PROJECT_STATE五文件，累计仍七文件。
- 仅moduleView模式增加“选择”按钮、默认收起的12个常用Emoji网格和“清除”。所有新增按钮type=button；选择/清除只更新现有本地emoji state并收起，焦点回到选择按钮，仍由原唯一保存按钮提交。Escape捕获先关闭网格，不关闭Sheet；组合输入Escape不关闭网格。没有独立Sheet、依赖或通用Popover系统。6列布局，≤360px局部规则为5列，控件最小44px；实际浏览器布局尚待核验。
- 原手动输入、非预设值、空字段、新建无默认Emoji、32 Unicode码点normalize校验、空白转null和CalendarHeart回退保持。submit函数、资格锁、错误/重试/关闭流程、首页/日历默认模式保持；App、hooks、数据层、日期引擎、提醒、Push、数据库和其它模块无增量改动。
- 先RED后GREEN：直接UI测试11/11、重要日/首页/日历/模块/手势相关376/376、全量883/883 PASS（原878基线增加5项）；npm run build PASS，1719模块，既有>500kB提示。未commit/push/deploy，正式版本v0.1.20保持。
- 最新真实React源码和构建CSS离线预览：`http://127.0.0.1:5176/slice10-emoji/index.html`，30个场景含新建默认收起、网格展开入口、选择/清空操作入口、已有自定义Emoji、默认Sheet隔离。展开/选择/清除场景需要点击页面真实控件；不是预先注入的保存状态。原5176 Python服务保持，未影响5175；全部fixture在内存中，无后端连接。
- 浏览器自动审批在打开该localhost地址时失败：429 Too Many Requests，超过重试上限；操作未执行，不代表被判定不安全。没有换浏览器/端口/底层接口绕过。故新增网格六真实CSS视口、Escape/Focus的浏览器实测及375px新截图未完成，不能沿用上一轮144/144和旧截图作为本轮证明。等待用户允许重试浏览器验证，再完成视觉验收；真实账号/设备/installed PWA/Production仍未验收。

## 2026-10-12 — UI v2 Slice 10 重要日模块视觉改造 — LOCAL PASS / VISUAL ACCEPTANCE PENDING

- 用户批准最小实施方案后执行。Preflight PASS：design/ui-v2，HEAD `ea820fb75ecd8a0c99a098c8e4f508b3eacc7b1c`，clean/index空；旧worktree28 modified + 1 untracked，8661项项目文件/符号链接指纹一致，共享.git快照元数据沿用历史记录，不恢复/清理。已读AGENTS、UI v2规格、治理记录、重要日canonical规格、真实组件/hooks/数据层及日期引擎；核对设计包SHA `39ade13689e54d8347b156e339f7c2ea21d47857936d46a440ca7ff07576973a` 与第12张原始设计板。
- 审计与实施规格：仅迁移重要日模块列表和原编辑Sheet，保留真实groupImportantDates排序/Space资格、一次性/年度字段、正计时/周年、下一发生日期、草稿/失败/锁/保存刷新和原返回。当前没有独立只读详情；点击记录仍打开原编辑Sheet。不增加参考图示意的备注、分类、添加到日历或月/周/日重复。实际字段完整保留：名称、可选Emoji、Space、annual/none、年/月/日与原三个提醒选项；年度开始年份仍可选，不合并成会丢失该语义的日期控件。
- 精确7文件：ImportantDatesPage、ImportantDateSheet、局部styles、important-dates-ui既有测试（历史文案预期）、新增important-dates-ui-v2测试、DEVLOG/PROJECT_STATE。App、hooks、lib数据/日期/helper、types、SQL/RLS/RPC/Edge/Push/Reminder、依赖与其它模块未改。新增moduleView默认false，仅重要日模块传true；首页/日历原Sheet模式和共享Icon保持。无Space Color System/多人回顾，也未调整全局字体栈或Slice7选择器箭头。
- 列表采用暖白、轻量圆角细边框、深色名称、灰色日期/重复/Space、克制灰绿日期信息；18px透明44×44 + 与原openCreate资格/回调保持，空状态CTA复用同一回调。历史改为“历史重要日 · N”，默认收起且沿用既有同scope导航恢复；只有原引擎past分组的一次性记录进入历史，显示“已过 elapsedDays 天”。年度开始年份的第N天/下一周年、今日周年及yearless今天/倒计时全部保留，排序/identity不变。
- 模块Sheet采用关闭/标题/唯一保存顶栏，正文独立滚动与Safe Area；原提交表单、normalize校验、锁、失败保留、资格禁止保存、不可迁移Space和命名删除确认保持。首页/日历默认Sheet仍保留原操作区。键盘Escape/Tab/焦点恢复沿用原useImportantDateDialog；原Page业务handlers/右滑块、Sheet submit函数、共享Icon与既有CSS前缀逐段对HEAD相同（scope-review.json）。
- 测试先RED（新增首批5项中4项预期失败）后GREEN，最终新增6项。`node --test tests/important-date*.test.ts tests/home-important-dates.test.ts tests/calendar-important-dates.test.ts tests/module-overview*.test.ts tests/mobile-gesture*.test.ts` **371/371 PASS**；全量 `node --test tests/*.test.ts tests/*.test.js` **878/878 PASS**，失败/取消/跳过0；`npm run build` PASS（1719模块，既有>500kB警告），`git diff --check` PASS。覆盖日期引擎跨年/月末/闰日/DST、年度anchor/Day1/周年、模块资格/刷新/晚响应、原CRUD/提醒及首页/日历/功能中心/其它模块回归。日志 `/private/tmp/calendar-slice10-{preflight-tests,red,related,full,build}.log`。
- 最新实际React组件离线预览 `http://127.0.0.1:5176/slice10/index.html`，24状态；envFile=false、hooks/数据边界内存fixture，CSP connect-src none，无真实账号/数据库/Production连接。基准today明确固定，跨年/闰日页使用其明示基准。底栏只模拟离开回调，不宣称其它模块导航验收。真实CSS320/360/375/390/768/1024×24 **144/144 PASS**：要求main及相应Sheet真实渲染，无横向溢出，按钮/输入/选择器热区≥44px、输入16px、Sheet不超视口；验证期间console warn/error为0。
- 浏览器离线交互通过：历史展开/折叠、真实编辑保存/新建与Personal默认、annual/none选择、提醒保留/切换、命名删除取消/确认、独立Space筛选、失败输入保留、Tab/Shift+Tab循环与Escape关闭，Focus2px。真实375×240缩短视口：顶栏位于16–85px，正文155px/scrollHeight636px/overflow auto，选择器单箭头16×16与右48px保留。仅证明CSS适配，非真实软键盘/非零Safe Area/设备验收。
- 提供8类375×844完整内容JPEG（正常、空、历史展开、现有详情/编辑、新建、编辑、年度正计时、一次性编辑）及原底栏普通截图、失败截图；图片宽375且DOM内容高度844已核验，不缩放390图。capture=content仅离线省略固定底栏与其预留空间；正常预览保持原导航。六项source-manifest与当前源码相符，布局/尺寸/旧工作区证据见预览JSON。截图已目视核验。
- 五轴审查PASS：仅展示与必要空状态入口，无新数据链路/查询/依赖，内容React转义、验证及权限保留。Important Dates本身的无active-view Realtime与canonical重读策略保持，未新增订阅。旧目录终查8661/8661且无新增/缺失，状态原样；未查看/打印秘密内容，指纹只读取字节不解析/输出.env，正常构建继续既有环境加载。临时测试/预览产物仅/private/tmp，无外部项目业务文件修改。
- **LOCAL PASS / VISUAL ACCEPTANCE PENDING**；用户未验收本轮视觉。正式版本仍v0.1.20，真实账号/双账号、iOS/Android/软键盘/非零Safe Area、installed PWA、真实权限/刷新与Production均未验收，认证验收前遵守AGENTS环境对齐gate。当前6 modified + 1 untracked/index空，HEAD保持；未commit/push/deploy，不进入Slice11，停止等待用户视觉验收。Slice9字体栈/字重/行内排版的全局复核仍Deferred。






## 2026-10-12 — UI v2 Slice 9 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL PROVISIONALLY ACCEPTED

- 用户接受当前清单整体布局与交互：顶部/分组管理操作收纳到···，清单项名称直接原位编辑且无额外Sheet，快速连续添加、完成勾选、拖拽和未保存保护保留；保存/取消/删除均14px。用户对当前字体美观度及字重搭配仍有保留并表示“先这样吧”，因此记录 **VISUAL PROVISIONALLY ACCEPTED**，不记录为字体完全满意。
- 最终范围严格为12个授权文件：3个清单组件、ListDetailPage相关展示/dirty状态协调、局部styles、App清单离开保护接线、lists-detail纯UI状态恢复、4个直接相关测试（含2个新增）及DEVLOG/PROJECT_STATE。未改BACKLOG、其他模块、数据模型/查询合同、数据库/RLS/RPC、权限规则或Realtime业务行为；正式版本保持v0.1.20。
- 最终复核 `node --test tests/lists-*.test.ts` **59/59 PASS**，`node --test tests/*.test.ts tests/*.test.js` **872/872 PASS**，`npm run build` PASS（既有>500kB chunk提示），`git diff --check` PASS。真实CSS视口320/360/375/390/768/1024均无横向溢出；375px三个操作同排、14px/20px、52×44px，320px删除按钮换至下一行且热区保持44px。清单/分组菜单、dirty/IME/远端目标移除、快速添加、排序/折叠及其他已完成模块的回归由上述测试覆盖。
- 多人回顾继续Deferred / Design Pending。全局视觉一致性检查阶段Deferred：统一复核中文字体栈、字重层级与行内操作按钮排版；当前字体和字重本轮未修改。真实账号/双账号、iOS/Android软键盘与Safe Area、installed PWA、Production仍未验收。
- Closeout前确认新worktree基线、12文件精确清单及空暂存区；旧worktree仍28 modified + 1 untracked，8661/8661既有项目文件与符号链接指纹匹配。未读取/打印secret内容；无外部项目文件改动。按用户授权创建一个本地commit；不amend/force/push/deploy，不自动进入Slice10。正式版本v0.1.20保持。


## 2026-10-12 — UI v2 Slice 9 行内编辑操作字号统一 — LOCAL PASS / FINAL ACCEPTANCE PENDING

- Preflight PASS：design/ui-v2，HEAD `fc3b52538a47dbb4d7f3d8a37c31f5211e96b6db`，10 modified + 2 untracked/index空；保留Slice9全部现有修改与测试。
- 实际计算差异来源：保存/取消16px、24px行高，删除text-sm为14px、20px；三者原内边距0px 12px、热区高44px一致。仅ListDetailPage ItemRow三个操作class统一text-sm/leading-5；保存ui-accent/600，取消ui-muted/400，删除ui-danger/400。没有局部或全局CSS修改，也没有任何handler、disabled条件、IME/dirty/导航/快速添加/完成/拖拽/分组行为变化。本轮增量3文件：ListDetailPage、DEVLOG、PROJECT_STATE。
- `node --test tests/lists-*.test.ts` **59/59 PASS**；`npm run build` PASS（既有>500kB警告保持）；`git diff --check` PASS。前轮全量872/872为前轮证据，本轮按纯局部视觉范围运行受影响清单完整测试，未重复全量。
- 最新真实组件预览 `http://127.0.0.1:5176/slice9-inline-font/index.html`；详情通过名称进入原位编辑。真实CSS375×844核验：三个操作font-size均14px、line-height均20px、padding均0px 12px、同一top值、尺寸均52×44px；input与按钮间隔8px，无遮挡或横向溢出，输入Focus2px solid。截图 `inline-edit-375.png` 原生宽375，未缩放；`font-checks.json`记录实际计算值，source-manifest与最新源码匹配。仅离线fixtures，无真实数据库/账号连接，复用5176，5175不变。
- 保持LOCAL PASS / FINAL VISUAL AND INTERACTION ACCEPTANCE PENDING；正式v0.1.20不变。旧worktree原28 modified + 1 untracked与8661项项目文件/符号链接指纹一致（不恢复/清理共享.git）。无其他模块/依赖/后端变更，未打印secret内容。未暂存/commit/push/deploy，不进入Slice10；停止等待用户最终确认。


## 2026-10-12 — UI v2 Slice 9 管理操作收纳与直接行内编辑 — LOCAL PASS / VISUAL AND INTERACTION ACCEPTANCE PENDING

- 延续既有Slice9，用户明确确认交互方向后实施，无需再次计划审批。Preflight PASS：design/ui-v2，HEAD `fc3b52538a47dbb4d7f3d8a37c31f5211e96b6db`，精确6 modified + 1 untracked，index为空。既有修改及测试保留；旧worktree28 modified + 1 untracked和8661项项目文件/符号链接与原基线一致，共享.git元数据不作为业务指纹声明，不恢复/清理快照。
- 清单顶部与分组管理统一局部轻量···，复用原重命名/删除回调与确认。弹出层为原生按钮组，键盘Tab可达，Escape/外部/失焦关闭；打开聚焦首项，关闭合理恢复触发器焦点，转入已有改名表单或分组行内输入后聚焦目标。资格禁用立即隐藏并关闭菜单。清单仍两步永久删除；空分组原删除、非空分组“仅删除分组”和“删除分组及其中内容”语义保持；分组名仍折叠展开。
- 项目常态仅复选框、原位置独立拖拽柄、名称按钮；没有常驻编辑/删除文字，也没有项目···。点击名称复用原editing状态，保留原内容并autoFocus原位输入；明确保存/取消/删除仅编辑态出现，无新Sheet。编辑期间该项勾选及原拖拽资格禁用；普通操作保持。显式保存，失焦不提交或丢草稿；非组合输入Enter提交，Escape按取消规则处理；项目/分组编辑和独立快速添加的IME组合输入均防误提交。
- 最小局部未保存保护：进入编辑记录原文本，仅为内存UI状态original，不是业务字段。未修改直接取消；修改后取消/切换目标/收起所在分组或已完成区需原生confirm。返回按钮与App底栏共用清单leave guard，包含编辑/快速添加/分组创建/恢复输入；保存期间同步lock阻止重复提交、错误切换或离开，局部折叠禁用。App只新增guard ref、changeTab清单分支检查及一处prop接线，没有全局导航/右滑重构。
- 普通canonical/Realtime重读保留同ID编辑草稿；远端完成或移动保持编辑行可见。目标消失时将当前输入（包括尚未修改的原文本）加入已有recovered提示供复制，清除提示需确认；不报告保存成功、不重建项目。失败保留输入可重试；保存响应检查组件存活、当前资格和编辑会话/目标，失效或卸载时不应用旧成功；卸载后不再启动旧清单刷新。权限失效继续原资格处理，不拦截强制不可用导航，不伪造访问权。并发版本检测/系统浏览器退出拦截未新增。
- 原快速添加链路完整保留：相同创建函数和section目标，确认成功后只清本次对应草稿、requestAnimationFrame聚焦原输入，连续Enter添加仍可用；失败/新文本/重复提交由原规则保持，只有IME防误提交展示交互补充。DnD refs/props/style、droppable身份/index/placeholder、handle及handleDragEnd的排序合同保持。拖拽仅指定手柄、同分组同完成状态；清单详情仍无应用右滑识别器，总览原右滑及尾随click guard源码未改，系统边缘返回不纳入本轮。
- Slice9累计12文件：App、3清单组件、lists-detail局部UI协调、styles、lists-detail-ui/lists-detail测试、既有新增lists-ui-v2及本轮新增lists-interaction-ui、DEVLOG/PROJECT_STATE。当前10 modified + 2 untracked，index为空。ListSheets/ListsOverviewPage/既有lists-ui-v2本轮没有再改；lib业务数据层、useListDetail/useListsOverview、types、SQL/RPC/RLS/Edge/Push/Reminder/Realtime、依赖与其他模块业务源码保持。无Space Color System或多人回顾。
- 新行为先RED，后真实组件handler/SSR测试GREEN。最终 `node --test tests/lists-*.test.ts` **59/59 PASS**；全量 `node --test tests/*.test.ts tests/*.test.js` **872/872 PASS**，失败/取消/跳过0；`npm run build` PASS，`git diff --check` PASS（既有Vite >500kB提示保留）。覆盖菜单行为/权限失效、原位编辑无Sheet、clean/dirty取消与切换/折叠/返回/parent guard、重复提交、失败重试、远端目标删除、晚保存/卸载/资格变化、IME、原连续快速添加和canonical排序/导航/手势/首页/任务/日历/回顾回归。既有测试仅更新常态无删除按钮及恢复已删除目标输入的预期，不删既有覆盖。日志 `/private/tmp/calendar-slice9-interaction-full.log`、`calendar-slice9-interaction-related.log`、`calendar-slice9-interaction-build.log`。
- 最新真实React离线预览 `/slice9-interaction/index.html`，20状态，复用既有5176服务器，开发5175不变；envFile=false、数据/hooks边界内存fixture、CSP connect-src none，无真实账号/数据库/Production连接。菜单与原位编辑通过真实按钮进入；截图独立展示展开状态。底栏只模拟该清单leave guard，不执行其他模块导航。真实CSS320/360/375/390/768/1024×20 **120/120 PASS**，包括菜单展开/原位编辑/dirty/失败，无溢出、按钮/checkbox label/拖拽柄≥44px、输入16px，popover不超视口；最终验证期间console warn/error为0，源码六项SHA匹配。
- 浏览器离线交互：菜单外部/Escape关闭与2px Focus、清单菜单原表单改名/两步删除确认取消、分组行内改名/空删除/两种非空删除、名称编辑无dialog/自动聚焦/Enter保存返回名称Focus、编辑态项目删除、保存失败保留输入、连续两次Enter添加并保持输入焦点、原手柄键盘排序通过。Dirty确认接受/拒绝、IME组合输入、远端删除/资格与晚响应使用真实handler自动测试；不宣称真实设备原生confirm/软键盘/IME/Realtime验收。375px六类最新截图及失败补充已提供，PNG均真实宽375；多分组完整图375×1245，仅离线capture=content省略固定底栏/预留空间，普通截图保留原导航。未缩放390图，截图目视核验。
- 五轴审查通过：无新数据链路/依赖，文本React转义，原存储验证与权限保持；UI状态保护范围清晰，后台身份/顺序/刷新合同不变。终查旧worktree8661项项目字节/符号链接无变化；未读取/打印秘密内容，指纹校验读取字节但不解析/输出.env，Vite原配置环境加载保持。仅临时预览/测试产物在/private/tmp，无外部项目业务文件改动。
- **LOCAL PASS / VISUAL AND INTERACTION ACCEPTANCE PENDING**。正式版本仍v0.1.20；用户尚未验收本次视觉与交互。真实账号/双账号、iOS/Android软键盘/IME/系统边缘返回/Safe Area、installed PWA、Production与真实Realtime仍待独立验收，认证前遵守AGENTS环境对齐gate。未暂存/commit/push/deploy，不进入Slice10，停止等待用户确认。


## 2026-10-11 — UI v2 Slice 9 清单模块 — LOCAL PASS / VISUAL ACCEPTANCE PENDING

- 用户批准最小方案后实施。Preflight PASS：`design/ui-v2`，HEAD `fc3b52538a47dbb4d7f3d8a37c31f5211e96b6db`，clean/index为空；旧worktree原28 modified + 1 untracked与8661项项目文件/符号链接指纹基线一致（不把共享.git快照元数据当作业务文件）。阅读AGENTS、实施规格、README/PROJECT_STATE/DEVLOG/DECISIONS/BACKLOG/TESTING及真实清单组件、hooks、数据与排序实现。核对已认可ZIP的 `11_清单_原始已认可五屏设计板.png`，未重新发明设计。
- 业务审计：总览独立Space筛选、真实项目计数派生进行中/已完成（空清单仍进行中）、原排序与导航恢复；新建使用原Personal/筛选Space默认与启用资格，改名不迁移Space，清单删除两步确认。项目增改删、完成/恢复、分组增改删及折叠均真实支持。项目拖拽仅同分组且同完成状态，真实身份/完整有序ID/RPC与持久化slot保持；跨分组拖拽及分组拖拽仍Deferred。非空分组删除保留“仅删除分组”与“删除分组及其中内容”两种原操作。原成员资格、request guard、失败后重读、Realtime通知与canonical刷新保持。
- 精确7文件：ListsOverviewPage/ListDetailPage/ListSheets、局部styles、新增 `tests/lists-ui-v2.test.ts`、DEVLOG/PROJECT_STATE。App、hooks、lib数据层、types、SQL/RLS/RPC/Edge/Realtime/Reminder/Push、依赖及其他已验收模块源码均未改；无Space Color System/多人回顾。后台处理块逐段与HEAD比较一致（详情仅增加展示计数，不改变业务处理）。
- 总览采用暖白、连续轻量分组、细分隔线，保留真实名称/Space/计数与独立打开、改名、删除回调；进行中/已完成原分组及默认收起保持。创建+为18px灰绿图标、透明44×44热区与可见Focus；空状态CTA复用原openCreate资格回调，加载/失败/重试/禁用保留。详情轻量圆角分组、项目紧凑网格与长内容换行、克制完成视觉；真实总项目/完成数派生进度条，0/0为0%，无存储字段或查询改变。DnD root ref、draggableProps/style、dragHandleProps、droppable身份/index/placeholder全部保留。
- 原Sheet只用名称与Space：名称在前，关闭/标题/唯一提交按钮在固定顶栏，正文内部滚动；X继续原取消回调，保存中禁关闭及同步submit ref保留。原normalize/200字符/单行验证、失败保留输入、资格禁用/重试与Personal禁用不得自动回退Shared的规则均保持；编辑Space只读。未加入参考图中的图标选择、描述或“创建后添加第一项”开关。局部CSS复用既有ui tokens、44px热区、16px输入、2px Focus和Safe Area；Slice7全局下拉箭头规则未改。
- 新UI测试先RED后GREEN。基线清单37/37，最终 `node --test tests/lists-*.test.ts` **43/43 PASS**；全量受影响回归 `node --test tests/*.test.ts tests/*.test.js` **856/856 PASS**，失败/取消/跳过均0，涵盖Home/日历/Hub/任务/回顾/导航，以及清单canonical排序、资格与请求失效、确认后刷新/失败/晚响应。新增真实Sheet handler验证名称trim、选中Space、关闭、同步重复保存、失败保留输入及资格变化重试；真实React SSR覆盖空/单/多列表、Personal、唯一顶栏submit、各分组总进度。`npm run build` PASS（tsc-b + Vite，1719模块；既有>500kB chunk提示保留）；`git diff --check` PASS。日志 `calendar-slice9-green-tests.log`、`calendar-slice9-full-tests.log`、`calendar-slice9-build.log` 位于/private/tmp。
- 最新真实3个React组件及原BottomNavigation编译为14个离线状态；envFile=false，数据/hooks边界使用明确标注的内存fixture，CSP connect-src none，无真实账号/数据库/Production连接。预览 `http://127.0.0.1:5176/slice9/index.html`；正式开发端口仍5175。真实CSS视口320/360/375/390/768/1024×14 **84/84 PASS**，强制要求main渲染可见，无横向溢出，控件及checkbox label/拖拽柄均至少44px，输入/选择器16px。初次空/Personal fixture未过滤其他List项目触发原一致性校验，布局检查遗漏了未渲染状态；仅修正离线数据、增加渲染门槛后全量重跑PASS，当前验证期间console warn/error为0，不将初次记录当验收证据。
- 浏览器离线交互验证：总览打开/返回及Personal筛选、+原创建链路与Personal默认、Shared筛选默认创建、项目添加/编辑/删除/完成/恢复、键盘Space/方向键排序、改名保存、清单两步删除确认/取消、分组创建/折叠/删除保留内容、保存失败保留名称。普通完成/编辑操作与独立拖拽柄无接线冲突。Scope/权限/后端失败/真实持久化/晚响应由原相关自动测试保护，离线交互不替代真实环境验收。选择器实测单箭头16×16/padding-right48；375×240缩短视口实测顶栏可见且正文auto滚动；键盘Focus 2px。软键盘与非零Safe Area真机仍未验收。
- 提供7类375px视口截图及完整截图：总览/总览空/详情/详情空/新建/编辑/完成与分组。全部真实CSS宽度及PNG宽度375，详情375×1005、展开完成375×1157，未缩放390图。截图工具native fullPage绘制宽度异常，改为固定375 CSS宽度、以完整内容高度捕获viewport截图；仅离线capture=content省略固定底栏及其预留空间，正常375×844截图和预览保留原导航。源码五项SHA匹配，尺寸/布局/旧worktree证据见预览目录json；截图已目视核验。
- 五轴审查：最小组件/局部CSS展示改造，未新增数据提交链路/查询/依赖；名称和内容仍由React文本转义，原验证与权限保持，进度只读派生。旧worktree终查8661/8661项项目文件和符号链接完全匹配，28 modified + 1 untracked保持；未reset/stash/clean或为共享Git快照恢复元数据。未查看、打印或修改.env/secret内容；指纹校验读取文件字节但不解析/输出秘密，正常Vite构建按原配置加载环境。验证产物仅/private/tmp，无外部项目业务文件改动。
- **LOCAL PASS / VISUAL ACCEPTANCE PENDING**。正式版本仍v0.1.20，用户尚未视觉验收Slice9；真实账号/双账号、iOS/Android、软键盘/非零Safe Area、installed PWA、Realtime与Production待独立验收，认证前遵守AGENTS环境对齐gate。HEAD保持、暂存区为空；未commit/push/deploy，不自动进入Slice10，停止等待用户视觉验收。


## 2026-10-11 — UI v2 Slice 8 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL PASS

- 用户已验收 Slice8 的历史列表、阅读详情、填写页面、草稿/已填写状态，以及回顾首页18px灰绿色透明 + 与44×44触控区：「可以了。」记录 **LOCAL PASS / VISUAL PASS**。正式版本仍为v0.1.20；真实账号、双账号、iOS/Android、installed PWA与Production仍待独立验收。
- Preflight PASS：branch `design/ui-v2`，起点HEAD `c92f55d9dd9d24f8fcaaf6b3d4c7f53940824a49`，原 Slice8 10 modified + 1 untracked，staged area为空。最终授权清单11文件与实际完全相同；仅五个组件/styles、三个直接UI测试和DEVLOG/PROJECT_STATE/BACKLOG。没有其他目标worktree文件变更。
- 业务/范围审查通过：历史默认列表与真实日期/round_no顺序和参与者状态；Personal无虚构第二人；详情完整保留focus/progress/problems/next_plan与参与者只读区分；保存草稿仍独立于mark filled，revision状态、失败重试/重复提交/迟到响应、上一轮本人next_plan、创建/编辑/日期更正、资格/权限/导航均沿用原实现。本轮 + 只改展示尺寸/色彩/热区与直接断言；没有改双人回顾业务规则、App、数据层、backend或其他模块。
- 重跑相关Review/下拉/Tasks UI测试 **47/47 PASS**；完整Node回归 `node --test tests/*.test.ts tests/*.test.js` **850/850 PASS**，fail/cancel/skip均0。`npm run build` PASS（tsc -b/Vite，1719 modules；JS795.74kB/gzip229.84kB，保留既有>500kB警告）；`git diff --check` PASS。首个沙箱内构建因Vite配置临时文件写权限EPERM失败，按授权目录权限重跑同命令后成功，不是代码构建失败。
- 最新真实React源码离线预览仍为5176 `/slice8-plus/index.html`，15个离线状态。真实CSS宽度320/360/375/390/768/1024 ×15 **90/90 PASS**：无文档/正文横向溢出，Personal列表/详情无第二参与者文案；375为实际CSS viewport。截图390×844、375×844及完整390×908均为原尺寸；仅完整离线内容图临时隐藏固定底栏。Tab的2px Focus、Enter原创建入口也通过，取消后未创建数据。Fixtures无真实账户/DB/Production连接。
- 多人回顾只读审计记录于BACKLOG **Deferred / Design Pending**：Entry可作每轮快照但当前Space容量、RPC和前端数据形状固定1/2人；非参与者隐私/草稿/进度、名单变化、历史、成员生命周期及上一轮计划选择仍未决定。本轮没有实施、迁移或冻结规则。
- 旧worktree与本轮前8725项全指纹完全一致（新增/移除/字节改变0），原28 modified + 1 untracked保持。本地index此前为空；按用户本轮明确授权仅暂存上述11文件并创建一次本地commit，无amend、force、push或deploy；Slice9不自动启动。空间/Codex历史自动快照差异保持原记录，不清理元数据。

## 2026-10-11 — Slice8 回顾 + 视觉修正与多人回顾只读审计

- 本轮 preflight PASS：design/ui-v2，HEAD `c92f55d9dd9d24f8fcaaf6b3d4c7f53940824a49`，已有9 modified + 1 untracked，暂存区空。保留前轮 Slice8 实现与所有历史验证记录。用户本轮授权透明 + 修正、必要测试及治理/只读审计，不是 Slice8 收口或多人实施授权。
- ReviewHistoryPage 仅把创建按钮展示换为已验收 Home/Tasks 的 18px 灰绿 Plus、透明背景、44×44 热区及原 ui-focus；原 disabled 条件与 onClick 完全保持。无 App/CSS/业务数据层/其他模块增量。新增现有 review-history-ui 的真实组件渲染断言先 RED（7 pass/1 fail），后相关 Review/dropdown/tasks UI **47/47 PASS**，fail/skip/cancel 为0；`npm run build` PASS（tsc-b/Vite1719模块、既有>500kB chunk提示保持）。本轮没有重跑前轮849项全量测试，不将前轮结果冒充本轮。
- 重新编译最新真实 React 四个回顾组件、原底栏与最新 build CSS，生成5176 `/slice8-plus/index.html` 15个离线状态，前轮 `/slice8` 保留。fixtures 为内存模拟、envFile=false、CSP connect-src none，无生产账号/数据库连接。320/375/390/768/1024 × 历史/空/个人/创建受限 **20/20 PASS**：无横向溢出、按钮44×44、SVG18、透明底；375 为真实 CSS 视口。键盘 Tab outline2px/offset2px，Enter 打开原创建弹窗并取消，不创建记录；受限状态原 disabled 保持。新 `history-plus-390.jpg`、`history-plus-375.jpg` 及 `history-plus-full-390.jpg` 为原尺寸截图；完整图仅离线 capture=content 省略固定底栏，与前轮方法一致。
- 完成仓库 schema、foundation/date patches、Review/Space 数据流与治理文档只读审计，详细结果写入 BACKLOG **Deferred / Design Pending**。当前 Entry 本身是可复用的每轮参与快照，没有表级两行约束；但创建 RPC、前端映射及 Space 入群/成员约束都固定1/2人。现行参与者可读其他参与者已保存草稿；can_read 同时用于日期更正，未来不能盲目扩展阅读。退出保留历史 Entry，但当前 membership 决定访问；上一份计划取 Space 紧邻上一轮，未参加则 null。每轮选人不自动批准非参与者隐私、进度分母、可变名单或新历史权限。
- 本轮只增量5文件：ReviewHistoryPage、review-history-ui.test、BACKLOG、DEVLOG、PROJECT_STATE；Slice8累计10 modified + 1 untracked（11文件），仍未暂存。未来最小调整及风险是建议，未写 DECISIONS 冻结，未改 schema/RPC/RLS/Space 业务、未连接生产；四字段/保存草稿与我已填写、当前双人权限及创建回调不变。无依赖安装或环境改动。
- 最终 `git diff --check` PASS；6项源码 manifest 全匹配，本轮增量精确5文件。旧 worktree 全量8725项（含ignored、共享.git、符号链接）与本轮前基线逐项完全一致：新增/删除/修改均0，28 modified + 1 untracked原状态一致；本轮未出现新的Git元数据差异。具体见最新预览的 plus-postflight.json/old-workspace-plus-postflight.json，前轮自动引用差异仍作为历史记录保留。仅临时预览/日志为外部产物；未查看/打印/修改 secret 内容，指纹程序读取字节、原 build 加载原环境，不将其复制进预览。Slice8 **LOCAL PASS / VISUAL ACCEPTANCE PENDING**，多人需求 **Deferred / Design Pending**；停止等用户视觉/未来规则确认。未commit/push/deploy，不收口 Slice8，不进入 Slice9；真实账号/设备/PWA/Production未验收。

## 2026-10-11 — UI v2 Slice 8 回顾模块 — LOCAL PASS / VISUAL ACCEPTANCE PENDING

- 用户已批准最小方案及补充约束：Personal无虚构对方、Shared仅实际参与者、草稿与已填写严格分开、增加真实375px CSS视口。Preflight PASS：design/ui-v2，HEAD `c92f55d9dd9d24f8fcaaf6b3d4c7f53940824a49`，clean/index为空。阅读治理/实施规格与真实Review数据流，核对正式ZIP approved/08、09、10；正式版本保持v0.1.20。
- 最终10文件：ReviewHistoryPage/ReviewDetailPage/ReviewEntryEditor/ReviewReadOnlyEntry、局部styles、两个既有UI测试、新review-ui-v2测试、DEVLOG/PROJECT_STATE。App及所有业务数据层/hooks/types未改；无数据库/RPC/RLS/Push/Reminder/Realtime/backend/依赖/环境配置修改。首页、日历、底栏、功能中心、任务、清单与重要日源码保持；不实施Space Color System。
- 历史页仍为模块默认入口，沿用review_date倒序、round_no倒序与分页/Space/成员/资格/创建规则。分组行仅真实日期、真实第N次、本人及实际对方状态，不展开内容摘要；保留空/加载/失败/不可用/刷新/加载更多。Personal不产生对方状态；共享缺成员时保留历史及原创建禁用提示。全局Slice7原生select箭头未改。
- 详情默认阅读，展示日期、真实round_no及实际填写状态；四字段完整阅读，无截断/固定高度正文框。共享两个面板持续挂载，手机切换不丢本人草稿；Personal仅本人面板。仅本人可进入四字段编辑，对方始终只读；返回dirty确认、日期更正、读取/资格变化/请求代次与原focus刷新接线保持。既有回顾没有独立active-view Realtime订阅，本轮不新增或宣称即时跨成员刷新。
- 编辑保持focus/progress/problems/next_plan真实语义、存储/验证/权限调用。仅新增本地阅读/填写切换、取消dirty确认与焦点恢复；保存失败保留输入，busy禁止取消，同步提交ref与generation保护保持。保存草稿不执行mark，不自动完成对方；未填写/编辑中/已填写/有更新仍来自canonical revisions。独立“我已填写”成功后回阅读。justCreated直接填写，原get_my_previous_review_plan及仅新建时参考本人上一轮next_plan能力保持，参考不自动复制，无新增业务机制。
- 使用现有ui tokens：暖白、深标题/灰副信息、轻圆角/细分隔线，局部ui-review CSS；触控至少44px、输入16px、可见Focus与既有ui-safe-bottom，加safe-area-inset-top。320/375行状态换至日期下方；768起实际共享双方并排。键盘进入编辑聚焦首字段、取消/标记成功回编辑入口，离线确认outline2px。
- RED后GREEN：相关回顾测试40/40 PASS；完整Node回归 `node --test tests/*.test.ts tests/*.test.js` **849/849 PASS**（失败/取消/跳过均0），覆盖Review业务/资格/排序/返回/previous plan、四字段、权限变化/重复提交/请求失效及首页/日历/Hub/任务/导航等。`npm run build` PASS（tsc-b + Vite、1719模块、JS795.73kB/gzip229.84kB；既有>500kB提示保持）；最终`git diff --check` PASS。日志 `/private/tmp/calendar-slice8-full-tests.log`、`calendar-slice8-build.log`。
- 最新真实四个React组件及原BottomNavigation编译离线fixtures；envFile=false、内存适配器、CSP connect-src none，无真实账号或Supabase写入。5176 `/slice8/index.html` 15状态：历史/空/单次/详情/填写/草稿/双方已填写/个人历史与详情/长内容/加载/失败/不可用/创建受限/保存失败。source-manifest与本轮源码匹配。真实320/375/390/768/1024 ×15 **75/75布局检查PASS**，无横向溢出、控件至少44px、输入16px、Personal无对方。375实测innerWidth与main均375，不缩放390截图。
- 补齐7个390px视口及完整截图、历史/详情/填写375px截图；390填写完整图390×1593。完整图使用仅离线capture=content移除固定底栏以避免长图中途遮字，正常预览与viewport截图保留原底栏；不修改真实导航。原生fullPage截图偶发宽度绘制异常，已改为保持真实390/375 CSS宽度、扩展视口高度的viewport截图完成长图，尺寸及main宽度见screenshot-checks.json；重拍后目视核验。浏览器交互确认历史进入/返回、Space切换Personal、四字段编辑/焦点、无dirty取消、新建后原上轮计划参考、失败保留/重试、草稿保存与独立mark；控制台warn/error为0。共享面板只读与切换保留草稿已验证。原生dirty confirm浏览器未完成（工具对原生对话框控制受限）；接受/拒绝及busy路径由真实handler自动测试覆盖，不宣称设备或真实账号验收。
- 五轴审查：本地UI状态仅围绕既有数据调用；canonical状态/身份、分页/查询/权限不变，内容使用React文本转义，无新依赖、网络请求或持久存储。测试包含失败、权限及晚响应；无新增业务字段/状态/工作流。自动技术检查通过，用户视觉验收仍待进行。
- 旧worktree终查28 modified + 1 untracked；全部工作区项目文件与基线一致，现存原文件字节SHA256无变化。包含共享.git的8723项全清单有审计例外：`.git/refs/codex/turn-diffs/`自动快照引用新增2、移除1；完整清单因此不是逐项一致。未修改/恢复/清理这些元数据，无stash/reset/clean。具体路径见离线`old-workspace-postflight.json`；不得将项目文件保持误报为全部.git清单完全匹配。
- 未查看、打印或修改.env/secret内容；全文件指纹校验读取原文件字节，Vite按原配置加载环境，不将环境内容复制进预览。预览/截图/报告仅临时验证产物，未修改外部项目业务文件。**LOCAL PASS / VISUAL ACCEPTANCE PENDING**；真实账号、双账号、iOS/Android、软键盘/非零Safe Area、installed PWA及Production未验收，未来认证前按AGENTS环境对齐gate。未暂存/commit/push/deploy，不进入Slice9；停止等待用户视觉验收。

## 2026-10-11 — UI v2 Slice 7 最终审查与本地 Git Closeout — LOCAL PASS / VISUAL PASS

- 用户已明确验收最新离线视觉：「我认为可以了，收口吧。」最终范围严格为授权12文件：6个任务/下拉展示文件、2个新增测试、2个相关测试及DEVLOG/PROJECT_STATE；新增 `tests/tasks-ui-v2.test.ts` 与 `tests/dropdown-ui.test.ts` 均已纳入提交。无其他文件、依赖或后端改动。
- 任务模块审查确认跨Space聚合、原排序/身份/资格/权限、完成/恢复/编辑回调、旧completed路由与深链兼容均保持。TaskSheet保留Home旧模式及Shared真实“分配给”；dirty/busy/重复提交/失败保留输入行为和已有测试通过。
- 选择器审计确认15处原生单选select及一个日历按钮式Space触发器。共用16px轻量chevron、右16px留白和48px文本预留；无双箭头，原生option/popup及键盘/移动端行为保留。Focus、Disabled、Error、高对比度样式检查通过；日期、导航和列表折叠箭头不在变更范围。
- 重新运行完整相关Node回归 `node --experimental-strip-types --test --test-reporter=tap tests/*.test.ts tests/*.test.js`：**841/841 PASS**，失败/取消/跳过均0。`npm run build` PASS（1719 modules；既有>500kB chunk提示保留）；`git diff --check` PASS。先前本轮84项响应式状态检查及9项离线交互仍是本次实际预览证据。
- 本地Git closeout仅暂存授权12文件，审查staged清单/diff后创建一个普通本地commit；无amend/force/push/deploy。Slice7 = **LOCAL PASS / VISUAL PASS**。真实账号、iOS/Android、installed PWA及Production未验收；正式版本仍v0.1.20，Space Color System仍Deferred。旧worktree28 modified + 1 untracked及29项SHA256指纹完全匹配；不自动进入Slice8。


## 2026-10-11 — UI v2 Slice 7 视觉增量：透明 + 与全局下拉箭头

- 延续既有Slice7，不收口。Preflight PASS：design/ui-v2，HEAD `dd4198f2f14a6dde57ac5802e85109b138784baf`，精确7 modified + 1 untracked，index为空；旧worktree28 modified + 1 untracked和29文件指纹匹配。
- TasksArea新建入口对齐已验收Home +：18px灰绿Plus、透明44×44热区、无常驻背景/边框，保留ui-focus及原disabled/onClick；首页三个+源码未改。TaskSheet源码、本轮前的完成折叠/业务保存/资格/提醒接线不改。
- 只读审计精确15处native select声明：App Event提醒1、TaskSheet负责人/提醒2、GlobalCreateControls保存Space1（多个入口复用）、TasksArea筛选1、ImportantDateSheet保存Space/重复/提醒3、ImportantDatesPage筛选1、ListSheets保存Space1、ListsOverviewPage筛选1、ReviewHistoryPage Space1、RecurrenceControls日期/月/日3。另有App CalendarFilterPicker按钮式Space选择，原弹层/回调保留。无独立Select/Combobox库；重复频率按钮、日期选择器、完成折叠/导航箭头不属于本轮下拉范围。
- 现有styles.css统一single native select与.ui-dropdown-trigger：同一个装饰性chevron-down SVG（Lucide原path、stroke2/round、16×16图标框、既有ui-muted色）、右16px/垂直居中、文本右padding48px；height/radius/业务props保持。无multiple/listbox/size>1覆盖，不重写原生菜单；forced-colors回退系统select箭头。去除TasksArea/ListsOverviewPage/ImportantDateSheet重复的独立SVG叠层；App仅日历选择按钮class/重复SVG及无用import发生视觉修改，onOpen/onClose/choose逻辑完全相同。共享规则自然覆盖其他模块，不逐页加补丁。
- 本轮增量9文件：TasksArea、styles、App（仅CalendarFilterPicker展示）、ListsOverviewPage/ImportantDateSheet（仅箭头叠层）、tasks-ui-v2测试、新dropdown-ui测试、DEVLOG/PROJECT_STATE。Slice7累计12文件：10 modified + 2 untracked，均未暂存。TaskSheet、task-reminder-ui、tasks-p0b是保留的前轮实现，无本轮增量；无数据层/模型/日期引擎/查询/权限/Push/Realtime/backend/依赖修改。
- 新增断言先RED（3项失败）后GREEN（6/6含原Slice7列表检查）。最终全量Node回归 **841/841 PASS**，含完整Slice7相关及所有受影响模块UI/导航/日期/提醒/资格测试，fail/skip/cancel均0，日志 `/private/tmp/calendar-slice7-dropdown-full.log`。`npm run build` PASS：1719模块、JS792.25kB/gzip229.14kB，既有>500kB警告保持；最终`git diff --check` PASS。
- 最新真实React组件重新编译task15状态，并增加6个跨模块样本；React gallery复用CalendarFilterPicker/CreateTargetSelector/RecurrenceControls，ImportantDateSheet/ListEditorSheet/ReviewHistoryPage另用标注的SSR静态视觉样本。envFile=false、CSP connect-src none、无生产连接。320/390/768/1024 × 21状态 **84/84 PASS**：无横向溢出、单一箭头图形、size16/right16/padding48、无额外SVG叠层。9项本地交互检查PASS：native ArrowUp/Enter、日历原弹层选择/关闭、月末日期、disabled/error/retry、任务+ Focus、负责人/提醒/无截止禁用；截图与source manifests已核验来自本輪源码。SSR样本不证明业务写入；任务fixture仍故意拒绝保存。
- 390px最新截图：normal-dropdown-390.jpg、edit-shared-dropdown-390.jpg、dropdowns-390.jpg；入口 `http://127.0.0.1:5176/slice7/index.html`，新增 `/dropdowns.html`、dropdowns-disabled/error及dropdown-important-date/list-space/review-space。只复用既有独立离线5176服务，开发5175未改。系统原生菜单内部外观仍由平台决定；iOS/Android native picker、软键盘/非零Safe Area/PWA/真实账号/Production待验收，不把响应式视口当真机。
- 状态 **LOCAL PASS / VISUAL ACCEPTANCE PENDING**，等待本轮两项视觉修正验收。正式v0.1.20及Space Color System Deferred保持；保留旧worktree与全部原记录，无secret打印/复制，无commit/push/deploy，不进入Slice8。

## 2026-10-11 — UI v2 Slice 7 任务模块 — LOCAL PASS / VISUAL ACCEPTANCE PENDING

- Preflight PASS：design/ui-v2，HEAD `dd4198f2f14a6dde57ac5802e85109b138784baf`，clean/index为空；旧worktree原28 modified + 1 untracked状态及29项SHA256与既存基线匹配。阅读治理/实施规格与真实任务组件，核对正式ZIP approved/07及15；正式版本仍v0.1.20。
- 最终范围8文件：TasksArea、TaskSheet、styles；新增tasks-ui-v2测试、调整task-reminder-ui/tasks-p0b测试；DEVLOG/PROJECT_STATE。App、任务数据层/hooks、Home、ModuleHub、日历、其他模块及backend/SQL/RLS/RPC/Reminder/Push/Realtime/依赖未改。展示迁移及必要的任务模块本地交互保护，不改变业务数据定义或读写查询。
- 列表沿用完整跨Space聚合/排序/资格/归属：暖白、轻量圆角分组、深色标题/灰副信息/细分隔线；标题最多两行，完整标题仍在可访问名称与编辑入口。原完成/恢复/editor回调保持。原生details/summary实现已完成默认收起、重复展开/收起，筛选切换按key重置；summary已在原手势排除规则中，无新手势接线。旧completed页面与tasks-completed深链/返回完全保留，不删除导航能力。
- TaskSheet新moduleView模式仅由TasksArea传入；Home沿用原模式与原创建行为。固定关闭/标题/保存顶栏，正文内部滚动，无重复底部表单submit。创建仍使用原保存Space确认与fresh资格校验；编辑Space只展示，不虚构迁移。四类真实字段及原生date/三种提醒选项保持；用户明确补充授权保留Shared专属“分配给”，负责人及提醒对象语义不变，不新增描述等字段。仅模块模式新增dirty关闭确认、同步mutation ref防重复保存/删除与busy关闭；成功仍canonical刷新后关闭，失败保留输入。
- 先RED验证旧实现不满足页内折叠/顶栏submit/dirty/同步重复防护，再实施。最终完整相关自动回归 **409/409 PASS**，fail/skip/cancel均0；含任务数据/资格/ownership/提醒/创建确认/恢复/请求失效/首页/Hub/日历/底栏/手势，日志 `/private/tmp/calendar-slice7-full.log`。TaskSheet 12/12包含module模式创建确认/双击/失败重试及Home原关闭回归；tasks-p0b可见行断言仅跳过原生关闭details中的隐藏DOM行。`npm run build` PASS（1719模块，JS792.72kB/gzip229.29kB），保留既有>500kB警告；最终`git diff --check` PASS。
- 最新真实TasksArea/TaskSheet/BottomNavigation React源码编译离线fixtures，envFile=false、supabase替换为拒绝保存的离线适配器、CSP connect-src none，无生产连接/secret复制。独立5176预览 `/slice7/index.html` 共15状态（normal/dense/one/long/empty/expanded/loading/error/unavailable/create/create-blocked/edit/edit-shared/edit-disabled/legacy-completed）；开发端口5175未改。320/390/768/1024 × 15状态 **60/60**布局检查PASS：无横向溢出，可见控件宽高至少44px、输入16px。10项真实本地Sheet交互检查PASS；另验证Enter折叠/筛选重置、320×480内部焦点滚动与固定顶栏、密集列表底部不被导航挡住。控制台error/warn为0。
- 390×844实际JPEG截图 normal/expanded/empty/create/edit/edit-shared/long 已核验尺寸并目视检查；预览只隐藏桌面滚动条以匹配手机内容宽度，不修改组件源码。fixtures只用于视觉/本地交互；完成/导航为fixture空回调，保存返回明确离线错误，不宣称真实数据库或权限成功。浏览器工具未可靠驱动native date新增日期，状态变动由真实处理器测试覆盖，原生选择器/触控/软键盘/非零Safe Area/iOS/Android/PWA仍需用户设备验收。
- **LOCAL PASS / VISUAL ACCEPTANCE PENDING**：等待用户本轮视觉验收。真实账号与Production未验收；认证前按AGENTS环境/版本gate。旧worktree状态与29指纹终查保持；未人工读取/打印/复制.env或secrets。未暂存/commit/push/deploy，不进入下一Slice；Space Color System Deferred。

## 2026-10-11 — UI v2 Slice 6 最终收口 — LOCAL PASS / LOCAL VISUAL PASS

- 预检PASS：design/ui-v2，HEAD `2c9a03032077dec9add6007e0c1a51b7078b7ec2`，Slice6精确7 modified + 4 untracked，暂存区为空；原审计/实现/视觉增量记录完整保留。用户已认可居中卡片视觉「可以，我觉得看着还可以」，记录 **LOCAL VISUAL PASS**；本轮不再调整UI。
- 收口审查发现回顾最新一条与四个重要日候选查询虽然limit1，仍通过candidates强制要求count=exact；无用总数会增加60秒刷新时的数据库计数工作。最小修复仅module-overview.ts及对应测试：候选select取消count选项，candidates先传递查询错误，再校验数组、最多一条且必须为记录对象；空数组是正常空状态，count缺失/null不影响候选读取。原记录字段/Space身份校验、排序、limit、canonical下一次重要日计算保持。
- 四模块均可用的一次概览读取：业务精确计数从7次降至2次（任务1、清单1保留；回顾1→0、重要日4→0）。成员/module flags读取前后各一次共4次有界精确计数保持，因此本函数整轮exact count请求11→6。业务查询仍7个、资格查询/账号确认次数未改；优化的是无用精确计数要求，不宣称减少查询轮次或已量测Production性能。
- 测试mock按实际select选项返回count，未请求时返回null或省略；新增测试检查真实调用选项、五个limit1、任务/清单及资格计数保留、零/单记录、数据库错误、无效结构/null记录/多记录。先RED确认旧代码仍发起无用count请求，再修复；针对性 **10/10 PASS**。完整Slice6指标/UI/资格/返回/导航/状态恢复/首页/日历/手势/重复事项相关回归 **317/317 PASS**（fail/skip/cancel均0），日志 `/private/tmp/calendar-slice6-countfix-full.log`。`npm run build` PASS（1719模块，JS789.45kB/gzip228.58kB），既有>500kB警告保持；`git diff --check` PASS。
- 本轮增量4文件：src/lib/module-overview.ts、tests/module-overview.test.ts、DEVLOG、PROJECT_STATE。App、ModuleHub、CSS、useModuleOverview与其他Slice6测试SHA与本轮前完全一致；原60秒可见页刷新/去重/卸载清理/请求代次保护不改，回归通过。已接受UI及四宽度28/28视觉检查沿用，不冒充本轮重跑浏览器；未新生成视觉样本或连接生产。首页/日历/四模块业务流程/数据库/RLS/RPC/Push/Realtime/依赖/配置未改。
- Slice6 **LOCAL PASS / LOCAL VISUAL PASS**。本地技术验证与用户离线视觉验收完成；正式版本v0.1.20保持。真实账号、真机、非零Safe Area、installed PWA与Production仍待验收，认证前遵循AGENTS gate。旧worktree原28 modified + 1 untracked和29文件指纹保持；未读取/输出secrets。按用户最终收口授权，11个Slice6授权文件以一个本地feat commit完成；未push/deploy。正式版本v0.1.20不变，不自动进入Slice7，下一步等待另行范围授权。

## 2026-10-11 — UI v2 Slice 6 顶部概览四卡片视觉增量

- Preflight PASS：design/ui-v2，HEAD `2c9a03032077dec9add6007e0c1a51b7078b7ec2`，现有Slice6精确11个未提交文件、index为空。保留上一轮实现/测试/治理记录与STOP审计历史。
- 本轮增量仅5文件：ModuleHub.tsx顶部展示、styles.css局部卡片样式、module-overview-ui.test.ts已有文案断言、DEVLOG、PROJECT_STATE。2×2四张统一白底/极浅边框/12px圆角，无阴影；136px等高，标题/核心值/副信息水平居中。顶部名称改为未完成任务/最近回顾/清单总数/下个重要日；任务与清单移除重复副文案，回顾副信息仅Space名，重要日名称最多两行与独立日期。320px核心值16px、内边距8px，其他宽度18px/12px。概览仍是非交互信息，不增加入口。
- 下方四模块入口源码片段完全一致，保持原左对齐、热区和回调。App、useModuleOverview、module-overview数据辅助及未修改测试的SHA与本轮前一致；四指标定义、统计边界、权限/资格/刷新规则不变。首页/日历/业务流程/backend/Realtime/依赖未改；无secret读取或输出。
- 相关自动测试 **57/57 PASS**（overview数据/UI、module availability/reentry、Lists、Space、navigation、Home aggregation、calendar UI）；`npm run build` PASS（1719模块；JS789.43kB/gzip228.58kB，保留既有>500kB警告）；`git diff --check` PASS。
- 最新源码重新SSR生成七状态离线页面、拷贝本轮build CSS并更新source-manifest；无生产连接，fixture不代表真实接口/业务交互验收。320/390/768/1024 × normal/empty/partial/loading/error/long/eligibility-error **28/28 PASS**：136px等高、内容居中、无阴影/横向溢出/值与副信息覆盖，卡片非按钮、原入口仍左对齐。390px正常与长名称实际视口截图 `hub-normal-cards-390.jpg`、`hub-long-cards-390.jpg`已目视核对；预览仍为 `http://127.0.0.1:5176/slice6/index.html`、normal.html、long.html。截图工具首帧曾有局部绘制，已重新取得完整位图，不交付异常帧。
- LOCAL PASS / VISUAL ACCEPTANCE PENDING；等待用户最新四卡片视觉确认。正式v0.1.20保持；真实账号/设备/非零Safe Area/PWA/Production未验收，Space Color System Deferred。旧worktree28 modified + 1 untracked/29指纹保持。未commit/push/deploy，不自动进入下一Slice。

## 2026-10-11 — UI v2 Slice 6 功能中心续作 — LOCAL PASS / VISUAL ACCEPTANCE PENDING

- 延续上次数据审计STOP记录，用户明确批准方案A和四项真实指标、必要的受控前端只读接线。续作preflight PASS：design/ui-v2，HEAD `2c9a03032077dec9add6007e0c1a51b7078b7ec2`，仅DEVLOG/PROJECT_STATE两个上次审计修改、未暂存。下方审计历史完整保留；旧worktree原28 modified + 1 untracked及29文件SHA256终查一致。
- 最终范围11文件：App仅增加ModuleHub数据props；ModuleHub、局部styles、新useModuleOverview及module-overview只读辅助；新增两个overview测试、调整两个旧Hub展示断言；DEVLOG/PROJECT_STATE。未修改首页3/2/2、日历、四模块内部流程、导航回调、数据库/RPC/RLS/Edge/Push/Reminder/Realtime、依赖或环境配置。正式版本仍v0.1.20；Space Color System Deferred。
- 任务：合资格当前Space的tasks、status=open、head/exact count，已完成排除，不用首页预览量。清单：合资格Space的lists、head/exact count，不计list_items、不用分页缓存。回顾：遵循现有selectReviewSpace的选中/回退Space，review_rounds按review_date倒序、round_no倒序、limit1，显示“最近记录”，不称已完成或下一次排期。重要日：合资格Space，复用canonical下一次发生日期/年度重复/future-anchor/Feb29 fallback；四个有序候选桶各limit1覆盖未来一次性、当年年度、年度回绕与未来年度起始日期，排除过去一次性，不全量读入年度记录。
- 每次概览最多7个业务只读请求（两个精确计数、回顾1候选、重要日4候选），并在读取前后核对auth.getUser、当前membership角色与module flags；RLS仍为服务器权限边界。结果缺失/不完整不能伪装0；资格不一致清空指标、显示失败；模块无资格显示不可用。资格验证读取有当前Space数量上限并校验exact count，避免截断冒充完整。没有持久快照或复杂聚合服务。
- hook按账号、成员/资格、选中回顾Space隔离请求代次；切换立即遮蔽旧值，过期响应不回填；返回Hub重新读取。既有资格hook负责前台/联网刷新，其pending状态协调概览刷新，避免双重接线。可见页面60秒freshness检查并处理日界变化，刷新时显示加载；隐藏页不定时读取；重试恢复、StrictMode清理已测试。外部数据/资格变化在页面持续可见时通过该轮询获知，不宣称即时Realtime更新。
- 视觉参考approved图06：暖白背景、轻量2×2概览、任务/回顾/清单/重要日统一圆角分组列表、细分隔线、深色标题/灰副信息、无彩色图标底框/装饰Banner。沿用ui tokens与既有导航资格：不可用模块不生成可用入口；资格刷新失败保留原有已知入口及重试，不把失败改成可用成功。焦点outline 2px/inset避免圆角裁切；行高约88px、按钮热区至少44×44，Safe Area沿用既有token/env。
- 最终完整overview/资格/返回/四模块/首页/日历/导航/手势/重复事项相关测试 **314/314 PASS**，fail/skip/cancel均0；测试日志 `/private/tmp/calendar-slice6-final-tests.log`。最新受影响24/24也PASS。`npm run build` PASS（tsc + Vite，1719模块，JS789.30kB/gzip228.53kB），保留既有>500kB警告；最终`git diff --check`文档更新后PASS。
- 最新真实ModuleHubContent与BottomNavigation源码SSR生成离线预览，envFile=false、无hydration、CSP connect-src none；fixture示例值不代表真实接口验收。源码manifest五项SHA匹配。独立离线5176服务预览 `/slice6/index.html`：normal/empty/partial/loading/error/eligibility-error/long；开发5175未改。320/390/768/1024 × 七状态 **28/28**检查PASS：无水平溢出、四格保持、按钮>=44×44、统一列表radius16；390×844逻辑视口截图已目视核对，本轮实际导出位图390×844。Tab首个真实入口Focus PASS，末行不被底栏挡住；静态预览按钮不承担业务交互验证，原入口回调由真实组件测试覆盖。
- **LOCAL PASS / VISUAL ACCEPTANCE PENDING**：等待用户本轮离线视觉验收；真实账号、iOS/Android、installed PWA、nonzero Safe Area及Production未验收。认证验收前遵循AGENTS环境对齐gate及用户操作真实会话。未读取/打印secrets；未commit/push/deploy，未改旧worktree或自动进入下一Slice。

## 2026-10-11 — UI v2 Slice 6 功能中心概览数据审计 — STOP / NOT IMPLEMENTED

- Preflight PASS：隔离 worktree design/ui-v2，HEAD 2c9a03032077dec9add6007e0c1a51b7078b7ec2，clean；旧 worktree 原 28 modified + 1 untracked 的状态与29文件SHA256基线一致。阅读 AGENTS、README、UI_V2_IMPLEMENTATION_SPEC、PROJECT_STATE、DECISIONS、BACKLOG、TESTING及真实组件；查看正式ZIP中的 approved/06_功能中心_无图标底框.png。
- 真实边界为 src/components/ModuleHub.tsx 的 ModuleHub/ModuleHubContent；useModuleAvailability/resolveHubEligibility只汇总四模块合资格Space ID和读取错误，不含业务记录或统计。App传入availability、refresh及原导航回调，首次直接进入功能中心没有已完成的四模块业务快照。资格数量不是任务或清单数量；其他页面可选缓存不能作为完整、持续有效的全空间统计。
- 参考顶部四项缺口：任务“今日N项”缺少功能中心业务数据及明确的今日/截止/未完成/逾期计数口径；清单“N个清单”需要清单页已有loadListsOverview完整读入，当前Hub不调用；回顾“下次回顾日期”没有独立排期或下一次规则，review_date为回顾记录日期；重要日“最近生日”没有生日类别字段，不得从name/emoji猜测。现有日期引擎可计算重要日倒计时，但不能自动替代生日语义。
- 按本轮用户明确STOP条件，在UI实施前停止；不新增读取/统计架构，不发明替代指标，不显示硬编码数字，不生成假成功UI预览。仅更新DEVLOG/PROJECT_STATE记录审计阻塞；App、组件、样式、业务、测试、依赖、后端与环境配置均未修改，无secrets读取/输出，无Production连接。
- 验证为治理文档git diff --check；本轮未实施代码，相关自动测试/build/四宽度与浏览器验收均未运行，不沿用Slice5 PASS作为Slice6证据。未生成Slice6离线视觉预览。正式版本v0.1.20与既有Slice5 LOCAL PASS / VISUAL PASS保持；Space Color System Deferred；无commit/push/deploy。
- Next Action：用户明确批准顶部四格的信息语义与数据边界后，重新定本Slice最小展示实施范围。可讨论只显示现有模块可用性状态的2×2概览；该替代方案尚未批准、未实施。若保留业务统计，需另行确认可靠口径与允许读取范围，不能在本UI-only授权下扩展。

## 2026-10-11 — UI v2 Slice 5 月网格 / 日期浮层 — LOCAL PASS / VISUAL PASS

- PRE_CHANGE_BASELINE：隔离 worktree `/Users/wp/Projects/跨系统共享日历-ui-v2`，branch `design/ui-v2`，HEAD `dc97fae3ebfb486b241796c4a8b54277d7b78ce9`，clean。旧 worktree 28 modified + 1 untracked、29 文件 SHA256 完全不变。读取 AGENTS、README、UI_V2_IMPLEMENTATION_SPEC、PROJECT_STATE、DECISIONS、BACKLOG、TESTING 和相关实现；实际查看 approved 04/05 图，ZIP CRC PASS / SHA256 `39ade13689e54d8347b156e339f7c2ea21d47857936d46a440ca7ff07576973a`。
- 精确七文件：App、styles、aggregate-calendar-ui / calendar-important-dates / mobile-gesture-ui 三个相关测试、DEVLOG、PROJECT_STATE。只变更月展示/本地浮层状态及已有卡片的 month 展示变体；未改业务计算/读写/权限、其他模块、依赖、后端/SQL/RPC/RLS/Push/Realtime。未读取真实 .env 或打印 secrets；Slice5本地commit获用户明确授权并在本次收口创建，未push/deploy；无正式版本或 Version Index 变更。
- 月网格：周一至周日，按现有 start/end/addDays helper 得到 4/5/6 周（28/35/42 格）；**只缩短展示格数，原 42 天 projection/query window 与日期引擎保持**。重要日在前，普通事项按原 sortOccurrences；每格最多两条真实短标题，剩余 Event + Important Date 总数为 `+N`，使用 span 而非创建按钮。六色 Space 圆点、标题深色、辅助灰色，无日程色块；today 数字圆圈、selected 浅中性底/边界、邻月灰色日期。长标题安全截断，真实 identity/callback 不变。
- 日期浮层：点击日期单次打开，包括邻月日期沿用原 onSelectDate 导航后恢复所点日期；同月另一日期切换内容。使用已有 CalendarEventPresentation / ImportantDateOccurrence 与 DaySection/EventCard/ImportantDateCard；显示真实时间/全天/跨日/Space/成员标签，全部事项可滚动访问，点击进入原 qualification 与 Sheet 链路。移除月历下方常驻详情板，不新增快捷新建/虚构重要标签/查看全部假按钮；原顶栏创建及权限保持。
- 交互：Escape/关闭按钮恢复选中日期焦点；外点/焦点移出关闭并保留用户目标，非 modal 不封锁导航；view/month/filter/auth/member context 变化清理本地状态。沿用 canonical context key keyed lifecycle，日期点击跨月请求只携带本地日期/context。浮层重新定位跟随 viewport/resize/scroll/自身尺寸，限制在真实 sticky header 与 bottom navigation 之间，最大416px、内层滚动；沿用 Safe Area。role=dialog / data-no-swipe 复用既有手势排除，不增加第二套手势识别。
- 六色复用 `calendarSpaceDotClasses` 和现有六个 CSS 变量，未改算法、色值或持久化；完整成员集合确保日/周/月/重要日同 Space 同色，筛选不重分配。成员增减可能调整碰撞映射的既有局限保持，Space Color System 继续 Deferred。
- 测试先 RED 证明旧版无短标题/+N，再实施与验证。新增11项（1网格、1实际详情切换、8清理边界、1邻月一击）；现有数据测试显式点击日期打开月详情后检查 canonical 卡片，键控生命周期及手势测试传入 currentTarget，不降低查询/资格/写入断言。最终 `node --experimental-strip-types --test tests/aggregate-calendar-ui.test.ts tests/aggregate-calendar.test.ts tests/calendar-important-dates.test.ts tests/calendar-refresh.test.ts tests/mobile-gesture-ui.test.ts tests/navigation.test.ts tests/navigation-persistence.test.ts tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts tests/event-edit-ui.test.ts tests/recurrence*.test.ts` **261/261 PASS**，0fail/skip/cancel。覆盖0/1/2/超过2、混合重要日、六色、4/5/6周/闰年/跨年、跨天/全天/重复/异常 projection、真实详情资格与回调、state cleanup、导航/手势/Home3/2/2及原创建保存边界。
- `npm run build` **PASS**：1717 modules，JS783.12kB / gzip226.10kB、CSS31.37kB；保留既有 >500kB 提示。`git diff --check` **PASS**。五轴本地审查（正确性/可读性/架构/安全/性能）无已知本 Slice blocker；业务 helpers、hooks、后端、首页、依赖和其他组件文件保持 HEAD 内容。只复用 existing qualification，真实生产业务未验证。
- 最新真实源码离线构建于 `/private/tmp/calendar-ui-v2-slice2-verification/slice5/`，manifest 记录 App/styles SHA256 与 base HEAD，交付前比对 PASS。React 实际组件 hydration，仅替换 I/O hooks/client；envFile=false、CSP connect-src none，无生产数据库或真实账号/业务写入。日期/筛选/导航/浮层可交互，编辑入口可见；新建/保存不可作为真实业务测试。截图与浏览器交互是离线 fixtures 验证，不是 authenticated acceptance。
- **28/28** 响应式状态检查 PASS：320/390/768/1024 × normal/dense/empty/popover/long/4周/6周，无水平溢出，title 深色、浮层不切边/不遮关键顶底操作、密集列表内部滚动。另10项浏览器交互记录：邻月一击、Escape焦点恢复、月份清理、空日期切换、视图清理、Space筛选、既有 Event Sheet、Tab 2px outline、内层scrollTop844/关闭44×44、关闭按钮。最窄含桌面15px滚动条日期格约42.42×104px（不宣称每格宽44px）；原生手机无该桌面滚动条，但触控舒适度仍待真机确认。普通长月需页面纵向滚动，末行可访问。
- 新390px实际视口截图四张 `month-normal-390.jpg` / `month-dense-390.jpg` / `month-empty-390.jpg` / `month-popover-390.jpg`；整页截图曾出现工具绘制异常，已使用稳定AX+viewport screenshot重取并逐张目视检查。浏览器逻辑viewport为390×844；native截图导出为375×812，工具按相同比例缩放，不冒充390×844原始位图；精确clip截图出现绘制异常，不作为交付证据。预览 `http://127.0.0.1:5176/slice5/index.html`，normal/dense/empty/popover 页面；popover fixture 自行点击真实日期按钮初始化展示。复用既有独立离线5176服务；开发5175及旧服务器未改变，无新增开发端口/config需求。
- 图04/05的紧凑网格/轻浮层为视觉参照，按用户冻结规则去除色块/彩色标题；图中虚构标签/功能不实现。Slice2/3历史 VISUAL PASS、Slice4 VISUAL PROVISIONALLY ACCEPTED保持，不能转移为Slice5视觉通过。**Slice5 = LOCAL PASS / VISUAL PASS**：用户已查看普通月、密集月、空月和日期浮层离线预览并明确满意，授权本地commit。该结论只覆盖本地技术验证与离线视觉验收；真实账号、iOS/Android/installed PWA、nonzero Safe Area/字体/原生触控及Production尚未验收。Space Color System继续Deferred，不自动进入其他Slice。

## 2026-10-11 — UI v2 Slice 4 用户阶段验收与本地收口

- 用户已查看六色圆点日/周离线预览并表示「你选的颜色不够鲜亮，算了，先这样吧，后面把颜色体系搞一下，让用户可以自己选择颜色。」据此记录 **Slice 4 = LOCAL PASS / VISUAL PROVISIONALLY ACCEPTED**：用户阶段性接受当前日/周整体作为版本；默认色不够鲜亮是已知待优化项，不代表对配色完全满意，不阻塞本Slice收口或后续月视图；不代表真实账号、真机、PWA、Production验收。没有臆称色板视觉满意。
- 终审确认五个实现/测试文件：App、局部样式、aggregate calendar UI测试；原顶栏分段日/周/月、Space筛选、前后/当前周期按钮与回调保持，首页及导航无回归；日/周小圆点、深色标题、灰副信息、透明条目；六色按完整成员ID集稳定映射，六个以内不重复，原色相/参数不在本轮改代码；月视图内容未改。
- 手工回归243/243相关测试、`npm run build`、`git diff --check`均PASS；五Space模拟样本、40组320/390px日周检查通过。最终只暂存本地授权五文件及DEVLOG、PROJECT_STATE和明确授权的BACKLOG，共六文件；未改正式版本或Version Index。本地commit记录于终态，不push/deploy，不进入Slice5。
- Space Color System列为Deferred：未来用户可为每个Space选色并与稳定身份持久关联；日/周/月同色，新增/删除别的Space不重分已有设置，默认色更鲜亮/易区分；沿用小圆点/深色标题/灰色副信息/透明背景。先独立设计选择器、默认色板、存储与迁移方案，再单独授权实施。当前不做颜色UI/数据库/存储。
- 原worktree29项指纹不变；正式版本v0.1.20不变；无secret读取/输出。


## 2026-10-11 — UI v2 Slice4 — Space圆点六色识别修正，未收口

- 预检PASS：`design/ui-v2`、HEAD `31d80bbc981a6e41a5e3ee3317597575d972bc50`，原Slice4精确五文件未暂存。用户反馈三种相近颜色辨识不足，授权约5–6色；继续彩色小圆点、深色标题、灰色副信息、透明底。仅App/styles/aggregate-calendar-ui测试/DEVLOG/PROJECT_STATE五文件，不修改业务、旧worktree或进入Slice5。
- 六色是局部语义CSS变量 `--ui-calendar-space-*` → `ui-calendar-space-*` class → 圆点currentColor的单一来源，仅声明于日/周内容容器，不扩充第二套主题、基础Tailwind工具类或状态色。工程候选：green #2F7252、blue #356BB1、orange #A75B20、purple #7754A3、rose #B14570、cyan #237B86；8px圆点，标题text、副信息muted保持，全部条目透明。无Space颜色字段/用户设置/新依赖。
- 共享纯展示映射 `calendarSpaceDotClasses` 使用完整成员Space ID集合（已有spacesById来自allSpaces），ID去重、固定排序、稳定hash起点和线性冲突消解；6个以内全部不重色，超过6个复用并保留真实Space名称。日/周/事件/重要日同一映射，筛选、内容日期、重复render及读入顺序不改变分配；后续月视图复用该规则，本轮不接入月内容。**无持久化限制**：成员集合新增/移除时，部分冲突颜色可能重新分配；不能同时承诺长期永久颜色与当前无冲突。不引入数据库、localStorage或复杂缓存，颜色不是永久Space身份。
- 针对性测试先RED（旧映射缺少消解），再GREEN；新增1项覆盖6个碰撞候选ID、顺序/重复/空集合、超过容量、真实组件日周一致、筛选不重分配、重要日同Space同色与Space名称保留。原日期/排序/资格/权限/创建保存取消busy/refresh/导航/手势/Home测试保留：**243/243 PASS**，0fail/skip/cancel。`npm run build` **PASS**，1717模块，JS778.54kB/gzip224.68kB，既有>500kB警告；`git diff --check` **PASS**。
- 最新源码真实组件SSR/Tailwind生成23个临时离线样本，新增 `day-spaces` / `week-spaces` 各5个不同Space；manifest SHA匹配，月内容markup与HEAD精确一致。320/390px ×20日周样本 **40/40 PASS**，无水平溢出、热区>=44px、全部标题深色/卡片透明；五个圆点颜色互异且日周逐项相同，重要日与对应旅行Space同色。六色暖白最低4.69:1、白底最低4.94:1，副文字4.99:1；Focus2px/offset2px有效。最新390/320截图带six-colors，颜色具体像素仍待用户视觉确认与真机检查。
- 离线链接 `http://127.0.0.1:5176/slice4/day-spaces.html?revision=six-colors` / `week-spaces.html?revision=six-colors`，索引同目录。复用独立静态5176服务；开发5175配置未改。固定临时fixtures，不读取env、不连接业务网络/生产数据库、不hydration；静态控件不执行业务操作，不能替代真实业务验收。
- 本轮源码对照：原顶部/controller、MonthView、旧DaySection/EventCard默认渲染及之后源码、先前CSS规则保持。原worktree28modified+1untracked/29文件指纹、Home3/2/2、依赖/锁文件/全局tokens与Version Index保持；无secrets读取/输出。状态 **LOCAL PASS / USER FINAL VISUAL CONFIRMATION PENDING**；真实账号、iOS/Android、installed PWA、Production未验收，保留AGENTS对齐gate。正式版本v0.1.20；不commit/push/deploy/进入Slice5，停在用户最后一次视觉确认。


## 2026-10-10 — UI v2 Slice 4 — 冻结日历视觉方向并收敛日/周，未收口

- 预检 `design/ui-v2` / HEAD `31d80bbc981a6e41a5e3ee3317597575d972bc50`，沿用 Slice4 五文件未暂存状态。用户明确确认「圆点有颜色就够了，文字统一黑色吧」「可以就这么定了」，冻结方向，停止风格探索。该确认是视觉方向授权，最新源码产物仍待用户复核，不宣称整个Slice4 VISUAL PASS或已收口。
- **日历后续统一视觉基线**：小圆点区分Space；事项标题统一深色，副信息灰色、简洁；不使用彩色标题、多余彩色标签或大面积色块；保持轻、干净、克制。后续月视图也必须采用同一语言，本轮只记录规则，月网格/日期详情/交互不实施。最新用户明确指令按既有UI_V2_IMPLEMENTATION_SPEC来源优先级覆盖旧图片中的色块样式；tokens精确数值仍为工程候选，不改写为逐项用户批准。
- 本轮增量只修改 `src/App.tsx`、`src/styles.css`、`docs/DEVLOG.md`、`docs/PROJECT_STATE.md`；Slice4既有 `tests/aggregate-calendar-ui.test.ts` 未再改动，总未提交范围仍精确五文件。日时间轴/起止/全天/跨日信息保持；周保持单列周一至周日，常规事项标题+灰色副信息两行，长内容允许必要换行，空日期仍一行「暂无日程」。保留重要日真实emoji、原卡片身份及打开回调，副信息同一行。
- 没有Space颜色字段；仅用Space ID的稳定哈希映射现有accent / auxiliary / control三种token给8px圆点着色，不新增数据库字段/用户设置/独立色系，不使用状态颜色。事件与重要日同Space同色，切换/排序不改颜色；有限调色板可能同色，保留真实Space名称及成员标签辅助识别，颜色不是唯一身份依据。标题text、副信息muted，无降低透明度。条目透明底、无厚重边框/阴影。
- 与本轮前Slice4源码比对：顶部及业务controller、月实现、旧DaySection/EventCard默认分支、其余后续源码与测试均保持；Home3/2/2/底栏/查询/排序/权限/日期引擎/保存取消busy/提醒/Realtime/后端未改。旧worktree29项指纹复核保持，依赖/锁文件/tokens基础保持，无secret读取/输出。
- 相关原命令（日历UI/data/重要日/refresh、gesture、navigation、Home3/2/2及创建）**242/242 PASS**，0失败/跳过/取消；本轮无行为改动，不添加镜像样式断言。最终 `npm run build`、`git diff --check` **PASS**，1717模块，既有>500kB bundle提示保留。
- 本轮最终源码重新SSR真实组件/编译Tailwind，21临时样本、manifest重新记录App/styles SHA。320/390px ×18日周状态 **36/36 PASS**：无横向溢出，44px热区，全部事项标题rgb(40,52,47)、所有条目透明底；实际文字最低4.99:1、样本圆点最低5.39:1（control/page约3.47:1）。原2px Focus/2px offset有效。月内容markup生成器与HEAD精确相同。新四张390px截图名称带 `space-dot`，避免沿用旧色块截图；长周预览可原生滚动。
- 新预览 `http://127.0.0.1:5176/slice4/index.html?revision=space-dot-final`；日/周full与empty页面同revision。临时离线fixtures、无env文件、无登录/业务网络/Production写入，无hydration，静态按钮不执行业务操作；点击身份/行为由自动测试覆盖，不能冒充真实账号验收。仅复用独立离线5176服务，固定开发5175配置未改。
- 状态：**LOCAL PASS / CALENDAR VISUAL DIRECTION FROZEN / LATEST IMPLEMENTATION VISUAL REVIEW PENDING**。真实账号、iOS/Android、installed PWA、Production本轮未验收；真实账号前须安全配置与AGENTS环境/版本gate。正式版本v0.1.20及Version Index不变；不commit/push/deploy、不进入Slice5，等待最新离线视觉复核。


## 2026-10-10 — UI v2 Slice 4 — Calendar header / day / week, local only

- Preflight PASS：隔离 worktree `design/ui-v2`、HEAD `31d80bbc981a6e41a5e3ee3317597575d972bc50`、clean。读取治理及 UI_V2_IMPLEMENTATION_SPEC，核对 approved ZIP CRC/15图/SHA，并实际查看02日视图、03周视图、04月视图（仅统一顶部参考）。旧 worktree 的 branch/HEAD、28 modified + 1 untracked 及29项文件指纹保持。
- 精确五文件：`src/App.tsx`、`src/styles.css`、`tests/aggregate-calendar-ui.test.ts`、DEVLOG、PROJECT_STATE。Header：日/周/月原模式值及切换回调接入浅灰绿分段按钮，保留独立 Space selector 和原筛选 Sheet、前后/回当前周期动作。显示真实选中日期或周一至周日范围；原单Space新建资格/回调保持。44px目标与键盘Focus，选中项边界使用既有control token。
- 日视图：左侧真实起止时间/全天，紧凑时间轴；个人用 auxiliary-soft，shared用 accent-soft，颜色仅来自真实scope；保留原描述、成员标签、来源Space、跨日期及原occurrence点击对象。长标题两行，完整内容仍在原Sheet。周视图：原单列七天与原sort/filter计算；清楚日期分组、紧凑条目，无数据日期一行「暂无日程」，重要日未完整确认时继续显示unknown文案，绝不伪装empty。
- 共享组件隔离：日/周显式variant接入；MonthView函数、旧DaySection/EventCard默认渲染、Calendar business controller、BottomNavigation及Home源码均字节一致。重要日仍用原CalendarImportantDateCard，仅日/周包装样式接入。CSS旧规则完整保留，新规则仅ui-calendar范围；body min-width兼容仅日/周shell，解决320px桌面滚动条造成的空白横向溢出。月网格/日期/详情/浮层未实施，其他页面/tokens/依赖无改动。
- 新增2个UI用例、适配分段选择用例，初始RED确认缺少新渲染。最终相关命令 `node --experimental-strip-types --test tests/aggregate-calendar-ui.test.ts tests/aggregate-calendar.test.ts tests/calendar-important-dates.test.ts tests/calendar-refresh.test.ts tests/mobile-gesture-ui.test.ts tests/mobile-gesture.test.ts tests/navigation.test.ts tests/navigation-persistence.test.ts tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts`：**242/242 PASS**，0失败/跳过。包括原日期周期、跨天/重复/全天、Space与模块资格、freshness/保存取消busy、导航恢复、手势冲突及既有Home回归。
- `npm run build` **PASS**：1717 modules，JS778.22kB/gzip224.48kB，CSS28.81kB；既有>500kB bundle warning。`git diff --check` **PASS**。五轴review未发现本地范围阻塞；没有查询/日期引擎/身份/权限/CRUD/提醒/Realtime/Push/数据库变化。
- 最新源码真实组件SSR与实际Tailwind生成21个临时离线样本；envFile关闭，canonical hook I/O为固定fixtures，无hydration/业务网络/Production写入。`source-manifest.json`记录worktree/基准HEAD/App与styles SHA256并已重核。320/390/768/1024 ×18个日周状态 **72/72几何与状态检查PASS**，无水平溢出/目标小于44px；月内容markup与HEAD一致，四宽度各182元素计算样式一致。卡片实际16组文字配色最低4.75:1；保留2px focus/2px offset。周末尾内容滚动后在底栏上方31px，Safe Area实机仍待验收。
- 离线预览 `http://127.0.0.1:5176/slice4/index.html`；日/周有数据与空态、390px真实视口截图、周视图长截图及滚动末尾截图保存在临时slice4目录。IAB整页截图API对日视图出现截屏失真，已用包含全部可见内容的正常390px截图替代；实际页面及几何检查正常。静态控件不会执行业务操作，不能替代真实账号验收；未伪造空闲时长、标题图标或其他图片虚构功能。已有首页及Slice3视觉验收保持。
- 状态 **LOCAL PASS / USER VISUAL ACCEPTANCE PENDING**。真实账号、iOS、Android、installed PWA、Production本轮NOT RUN；真实账号前仍需安全运行配置与AGENTS环境/版本gate，由用户操作登录/设备。正式版本v0.1.20及Version Index不变；本轮不commit/push/deploy，不进入Slice5。停在用户离线视觉验收。


## 2026-10-10 — UI v2 Slice 3 final local closeout

- 用户查看最终 Slice 3 离线首页预览后确认：「可以了，没那么突兀了。」记录 **LOCAL PASS / VISUAL PASS**。该结论仅覆盖本地技术验证与离线视觉；真实账号、iOS、Android、installed PWA 和 Production 尚未验收。
- 最终变更严格限定为七个文件：`src/components/HomePage.tsx`、`src/components/HomeImportantDatesSection.tsx`、三个相关测试以及本文件和 `docs/PROJECT_STATE.md`。首页预览固定为日程3/任务2/重要日2；未来三天查询、排序、Space资格和权限保持；重要日 `+` 复用现有 `ImportantDateSheet`、canonical reader、`createImportantDate`、目标默认/资格校验及保存后首页重读。三个入口为18px灰绿无底图标、44×44px触控区。没有首页展开、虚构功能或数据层/提醒/Realtime/数据库改动。
- Slice 3 完整相关回归（Home aggregation、Important Dates data/flow/UI、global create、navigation/persistence、mobile gesture）：**177/177 PASS**，0失败/跳过。`npm run build` **PASS**（1717 modules；既有大于500kB bundle warning）。`git diff --check` **PASS**。
- 320px / 390px 离线预览复核覆盖完整/长标题/loading/error/refresh共10项；按钮透明底、18px图标、44px热区，无横向溢出。用户已确认最终视觉。旧 worktree 的分支、HEAD、29项未提交文件状态及指纹均未改变。无环境密钥读取或输出。
- 正式版本仍为 `v0.1.20`，Version Index 不变。Slice 3 仅本地收口，无 push/deploy；Slice 4 尚未开始，等待另行授权。真实业务与设备/PWA/Production验收仍按环境对齐门禁由用户完成。


## 2026-10-10 — UI v2 Slice 3 — lightweight Home + visual adjustment (not closeout)

- Preflight PASS: `design/ui-v2`, HEAD `bf85e590848dad5e8320eeebc1cdb7fdaef891ff`, existing seven modified Slice 3 files. User requested replacing the conspicuous filled circles; approved implementation below is still awaiting the user's renewed visual acceptance.
- This delta changes only HomePage/HomeImportantDatesSection and DEVLOG/PROJECT_STATE. All three + icons now use **18px / text-ui-accent / transparent background**, hover accent-strong and disabled muted; retained **44×44px** buttons and ui-focus. Source normalization confirms that the only component changes are these classes and Plus size21→18. Callbacks/eligibility/busy/creation behavior, 3/2/2, header/list layout and view-all label/position unchanged. No styles/Tailwind/test/dependency changes for this delta; the previous seven modified files remain the total uncommitted scope.
- Related regression rerun: `node --experimental-strip-types --test tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts` **115/115 PASS**, zero fail/skip/cancel. `npm run build` **PASS**, 1717 modules, JS774.58 kB/gzip223.63 kB, CSS24.46 kB; existing >500 kB warning retained. `git diff --check` **PASS**.
- Regenerated Slice 3 SSR/Tailwind offline samples from the current source; source-manifest SHA256 refreshed. Browser **10 checks** (320/390px × full/long/loading/error/refresh) PASS: all three icons18×18, transparent bg, active gray-green, heat zones44×44, no horizontal/button overflow, over-limit rows3/2/2. New screenshots `home-plus-light-320.jpg` / `home-plus-light-390.jpg` under the existing temporary slice3 folder; prior images must not represent this delta.
- Updated preview: `http://127.0.0.1:5176/slice3/full.html?revision=plus-light-18px`. Static fixture data/no hydration or real business writes; callback behavior is verified by automated tests. Old worktree branch/HEAD/status and 29 fingerprints unchanged; original servers untouched. No secrets inspected/output, commit/push/deploy, formal-version change, Slice 3 closeout or next-Slice work.
- Status: **LOCAL CHECK PASS / USER VISUAL ACCEPTANCE PENDING**. Keep prior Slice 3 functional verification as its own checkpoint. True account/device/installed-PWA/Production acceptance remains pending and requires safe runtime configuration plus the AGENTS alignment gate. Stop for the user's review of the smaller transparent + controls.

## 2026-10-10 — UI v2 Slice 3 — Home 3/2/2 / direct Important Date create, local only

- Preflight PASS: `design/ui-v2`, HEAD `bf85e590848dad5e8320eeebc1cdb7fdaef891ff`, clean, isolated worktree only. Original worktree branch/HEAD, 28 modified + 1 untracked and 29 prior fingerprints preserved. Read AGENTS, UI_V2_IMPLEMENTATION_SPEC and existing governance/canonical creation contracts; Slice 2 LOCAL PASS / VISUAL PASS remains historical acceptance, not a Slice 3 or Production claim.
- Exactly seven files changed: `src/components/HomePage.tsx`, `src/components/HomeImportantDatesSection.tsx`, `tests/home-aggregation.test.ts`, `tests/home-important-dates.test.ts`, `tests/global-create-ui.test.ts`, `docs/DEVLOG.md`, `docs/PROJECT_STATE.md`. App wiring, full-module pages, existing Sheet, canonical data helpers/date engine, query windows/order/qualification, tokens, dependencies, database/RLS/RPC/Edge, Push/Reminder/Realtime and old worktree unchanged. No secrets inspection/output, Production writes, commit/push/deploy or next-Slice implementation.
- Scope A: HomeSection renders fixed **3 events / 2 tasks**, Important Date section takes the first **2** from the existing qualified projection. Removed the old Home expand states/control to enforce strict previews; no pagination/infinite loading or new state for limits. Complete event/task snapshots and Important Date projection reader are retained unchanged; the existing future-three-day range, cross-day content, sort/eligibility and full-module counts are untouched. Existing bottom navigation and Important Date title/view-all still provide complete-page navigation.
- Scope B: Home Important Date + uses the same 44px accent-circle style as Event/Task +. Loading/error/refresh or unconfirmed eligibility disables the entry; confirmed no eligible Space keeps the original module-hiding rule. Click cancels older Home openings and mounts a small Home creation controller in the existing section file; it verifies through **useImportantDates**, then renders the existing **ImportantDateSheet**, without entering the module page or introducing a second form. Full canonical reader is mounted only for creation, not every Home visit.
- Reuse: `defaultImportantDateTarget('all', ...)` keeps the existing Personal/default and explicit-choice contract; a disabled Personal default cannot silently retarget Shared. Sheet retains Space selection, date/reminder normalization, cancel/busy/focus/submit behavior. `createImportantDate` retains canonical auth/eligibility checks, existing RPC/RLS and time-zone handling via `detectBrowserTimeZone`. The controller denies noneligible targets, reads-in-progress and stale member/role/module/auth contexts; synchronous submit lock and request guard suppress duplicates and stale completion. Successful creation triggers canonical Home reread plus existing membership/module refresh; errors trigger canonical retry. The same Sheet stays mounted through invalidation/retry, preserving unsaved draft; StrictMode cleanup/setup is covered.
- Targeted RED first confirmed missing direct entry and preview requirement, then updated only UI-limit/name assumptions in historical tests. Existing date, freshness, edit/delete and full-module behavior expectations remain. New **12 tests** cover 0/1/exact/over limits and stable order, direct existing create Sheet/default/cancel/save/reread, explicit eligible choice, missing targets, loading/error/no-eligible states, membership/module/role/auth loss, duplicate/late save, failed save with retained Sheet, all three create entries and StrictMode effect replay.
- Final command: `node --experimental-strip-types --test tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts tests/important-dates-data.test.ts tests/important-dates-flow.test.ts tests/important-dates-ui.test.ts tests/navigation.test.ts tests/navigation-persistence.test.ts tests/mobile-gesture-ui.test.ts`: **177/177 PASS**, zero fail/skip/cancel. Includes original three-day/cross-date/sorting, canonical permission/RPC qualification, real Sheet busy/cancel behavior, navigation restoration and gesture protections. No logged-in or device sessions driven by Codex.
- `npm run build` (tsc + Vite, 1717 modules) **PASS**, JS774.61 kB / gzip223.63 kB; existing >500 kB warning retained. `git diff --check` **PASS**. Manifest, lockfile, shared tokens/Tailwind mappings and out-of-scope source byte-identical to HEAD; no dependency install.
- Fresh offline artifacts generated from the **current uncommitted Slice 3 source** with env files disabled, mocked read-hook boundaries and no hydration/business network. Separate `/private/tmp/calendar-ui-v2-slice2-verification/slice3/` retains Slice 2 samples; `source-manifest.json` records source worktree/base HEAD and SHA256 of both changed components. Actual component SSR + Tailwind compilation, `full.html`, nine states and new `home-320.jpg`/`home-390.jpg`; **18 checks at 320/390px PASS**, exact3/2/2 on over-limit data, no horizontal/control overflow, all visible controls >=44px, no Home expansion or added module whitespace. Native vertical scrolling remains necessary where real content exceeds viewport; no attempt to hide content. Static controls are not a live business demo.
- Local preview: `http://127.0.0.1:5176/slice3/full.html?revision=ui-v2-slice3`, samples index `/slice3/index.html`. Original 5175 old-worktree server and Slice 2 preview remain untouched. No Production data or cache-page reuse. Five-axis correctness/simplicity/architecture/security/performance review: no scoped implementation blocker.
- Status: **LOCAL AUTOMATED / OFFLINE CHECK PASS; USER SLICE 3 ACCEPTANCE PENDING**. Real-account creation/permissions/reminder delivery, real-device font/Safe Area/keyboard, installed PWA and Production acceptance are NOT RUN. New worktree lacks runtime Supabase configuration; do not copy secrets, and complete AGENTS environment/version alignment before user-driven authenticated acceptance. Formal version remains v0.1.20; Version Index unchanged. Stop for user acceptance; Git actions and next Slice require separate authorization.

## 2026-10-10 — UI v2 Slice 2 — four-tab Shell / Home C, local only

- Preflight PASS: only `/Users/wp/Projects/跨系统共享日历-ui-v2`, `design/ui-v2`, HEAD `5b6ea9fc59bff5458db712a52edc0a982a1d7468`, clean. Approved v2 ZIP readable / CRC PASS / 15 approved PNG / SHA unchanged; reviewed Home C image and baseline against UI_V2_IMPLEMENTATION_SPEC. Original worktree branch/HEAD, 28 modified + 1 untracked and all 29 Phase 0 fingerprints verified unchanged.
- Changed exactly eight files: `src/App.tsx` (Home Shell background, BottomNavigation and existing icon imports only), `src/components/HomePage.tsx`, `src/components/HomeImportantDatesSection.tsx`, `src/styles.css` (five scoped Home layout rules), `tests/global-create-ui.test.ts`, `tests/home-important-dates.test.ts`, `docs/DEVLOG.md`, `docs/PROJECT_STATE.md`. No dependency, Tailwind config, backend, database, query, permission, CRUD/complete callback, reminder, Realtime, Push, calendar-view or Sheet business changes. No secrets read/printed, old-worktree writes, push/deploy.
- Home C: warm-white canvas, real date under 今日安排; integrated white sections, compact time/date timeline without colored event slabs, real Space/source labels, lightweight task rows with original completion and direct create actions, compact Important Date rows with existing date-label helper and unchanged primary/secondary projection. No top avatar/我, filter, unified add, fake stats or production demo data. Unclassified events use the existing generic Calendar icon; Important Dates preserve real emoji / CalendarHeart fallback, without inventing categories. Actual source/assignment/date text takes priority over image samples.
- Four-tab nav: existing destinations and handlers unchanged; 20px lucide icons, 13px/18px labels, shared accent active state and aria-current/native disabled semantics. Content remains 48px plus border/Safe Area; existing 64px default content clearance and alert positioning remain. Home typography is scoped inside content, excluding existing Sheet/editor subtree; other pages retain legacy defaults. No basic Tailwind overrides, extra theme, !important or new independent palette.
- Frozen functional boundary: Home preview **5/5/3**, original expansion and three-day query range, ordering/qualification/Space ownership remain. **Slice 3 is limited to separately authorized 3/2/2 preview caps (no new Home expansion) and the real Important Date + create entry.** Current Important Date title/view-all navigation stays; no placeholder +. Task completed folding and Important Date history folding remain later separately scoped work, not this Slice.
- Final regression command: `node --experimental-strip-types --test tests/home-aggregation.test.ts tests/home-important-dates.test.ts tests/global-create-ui.test.ts tests/global-create.test.ts tests/navigation.test.ts tests/navigation-persistence.test.ts tests/space-ui.test.ts tests/mobile-gesture-ui.test.ts tests/task-navigation-regression.test.ts tests/current-modules-interaction.test.ts`: **143/143 PASS**, no failures/skips/cancellations. Covers canonical Home freshness/eligibility, retained actions, independent errors/retry, original create/complete/direct Sheet behavior, four destinations/disabled controls, restoration and gesture guards. UI assertions adapted to heading/content order; behavioral expectations preserved.
- `npm run build` (tsc + Vite, 1717 modules) **PASS**; JS 771.92 kB / gzip 222.95 kB; existing >500 kB warning retained. `git diff --check` **PASS**. Manifest/lock/Tailwind config byte-identical to HEAD; lock SHA unchanged. Final source checks rerun after local presentation fixes.
- Offline verification used real components with mocked read-hook boundaries, static SSR, env files disabled, no hydration or business network/write. **36 checks**: 320/390/768/1024px × empty/few/over-limit/long title/cross-day/loading/error/retained-refresh/unavailable/switched-Space states (cross-day included in data scenarios). No horizontal overflow; actual preview 5/5/3; all displayed Home/nav controls >=44px in both dimensions after retry-width fix. Keyboard focus 2px/offset2; default clearance64px and final row above nav after scrolling. Actual text contrast minimum **4.6898:1** including source badge; accent icon/focus boundaries >=3:1. Light separators are decorative, not sole controls/state cues. Actual title26/34, section20/28, list16/24 and metadata12–14px use Slice 1 tokens.
- Existing CSS rule comparison **301 rules equal** using the same compiled content, foundational white/rounded-lg/shadow-sm and tokens unchanged; real Hub/Calendar/TaskSheet/EventSheet static geometry/computed styles match baseline CSS at all four widths (**16 comparisons**). This is scoped CSS isolation evidence, not a claim that the intentionally changed nav/Home look like the old UI. Five-axis self-review found no scoped blocker; no architecture expansion.
- Inspectable temporary artifacts: `/private/tmp/calendar-ui-v2-slice2-verification/index.html`, `home-c-390.jpg`, `home-long-320.jpg`, `home-1024.jpg`, responsive/contrast/legacy-regression/scope JSON reports. Offline buttons are static; their real handlers are covered by tests, not demonstrated by these screenshots. Not repository runtime data or production fixtures.
- Status: **LOCAL PASS / VISUAL PASS**, based on the user’s review and approval of the offline visual preview. This does not transfer historical v0.1.20 PASS to the new UI. iOS/Android system-font appearance, nonzero Safe Area, native scrolling/keyboard, installed PWA and Production acceptance are **NOT RUN / PENDING**; real-login acceptance requires the AGENTS frontend/backend alignment gate and user-driven account/device sessions. No live backend environment or Production access was used. Next: separately authorized Slice 3 only (3/2/2 preview caps and real Important Date add entry); do not add Home expansion or demo functions.

## 2026-10-10 — UI v2 Slice 1 final review / local commit authorization

- Preflight matched `design/ui-v2`, HEAD `ab3a9a8c61515572cf92dedbad67391d4d1614d8`, exactly 4 modified + 1 untracked, empty index and five authorized paths. Old worktree branch/HEAD/status and 29 prior file fingerprints unchanged.
- Final five-axis review LOCAL PASS: CSS variables remain the single source for ui mappings; opt-in only, no foundational utility override, new dependency, business/component/navigation/backend change or secret inspection/output. Recompiled fixture verifies 299 legacy CSS rules, baseline utility values, all mapped variables and disjoint typography/color keys; prior browser/device evidence boundaries retained without claiming a fresh browser or physical-device run.
- Re-ran `node --experimental-strip-types --test tests/space-ui.test.ts tests/aggregate-calendar-ui.test.ts tests/mobile-gesture-ui.test.ts`: 18/18 PASS, no failures/skips/cancellations. `npm run build` (tsc + Vite) PASS, 1717 modules, JS 768.23 kB / gzip 222.02 kB; existing >500 kB warning remains. `git diff --check` PASS; final staged scope/whitespace checks precede commit.
- Updated only DEVLOG/PROJECT_STATE within the existing five-file scope to reflect the new local-commit authorization. One normal local commit authorized with subject `chore(ui): establish v2 design tokens and implementation spec`; no amend/force/push/deploy, old-worktree modification or Slice 2. Full-app migration, real-account/device/PWA acceptance remain pending; version/Version Index unchanged. Prior no-commit notes below describe the preceding implementation-only authorization.

## 2026-10-10 — UI v2 Slice 1 — tokens / specification, local only

- Pre-change baseline: isolated worktree `/Users/wp/Projects/跨系统共享日历-ui-v2`, branch `design/ui-v2`, HEAD `ab3a9a8c61515572cf92dedbad67391d4d1614d8`, clean. Old worktree branch/HEAD/status and Phase 0 changed-file fingerprints matched before work. Design ZIP readable, CRC PASS, 15 approved PNG; standalone v2 baseline matches archive. Identity/priority and actual-field exceptions recorded in UI_V2_IMPLEMENTATION_SPEC.
- Added opt-in `--ui-*` variables and Tailwind semantic mappings for system fonts, role typography, warm-white/gray-green/beige colors, independent status colors, spacing/radii/borders/shadows/focus/touch targets and legacy-compatible Safe Area/nav offsets. Existing global page defaults, foundational utilities and legacy palette remain unchanged; no page component uses new tokens yet. Precise values are engineering candidates, not individual immutable user approvals.
- Only five authorized source/spec/governance files changed. Lockfile/manifest matched; user-authorized `npm ci --no-audit --no-fund` installed existing locked local dependencies without package edits. npm reported pending esbuild/fsevents install-script approval; no new dependency or automatic script approval. Build and tests succeeded without approving the pending scripts; no new device/Production/authenticated PASS claimed.
- Final checks: `node --experimental-strip-types --test tests/space-ui.test.ts tests/aggregate-calendar-ui.test.ts tests/mobile-gesture-ui.test.ts` **18/18 PASS**, zero fail/skip/cancel; `npm run build` (tsc + Vite, 1717 modules) **PASS**, JS 768.23 kB / gzip 222.02 kB, existing >500 kB warning retained; `git diff --check` **PASS**. Lock SHA-256 unchanged: `f08777dcb07f9a5defa25bf4f258ff1a46c9ed605c2263411b635fc2ed081bdf`.
- Temporary verification fixture outside the repo used actual Tailwind/PostCSS config plus Vite static rendering with env files disabled and no hydration/business network calls. **299 existing CSS rules and baseline white/rounded-lg/shadow-sm/legacy palette/nav rules unchanged**; all mapped variables defined and typography/color keys disjoint. Runtime caught text-ui-page typography/color collision; renamed typography to text-ui-page-title before final verification.
- In-app browser, 320×740: **8 typography roles / all 7 spacing levels / 12-16-24 radii / 16px-24px input / 44px minimum targets PASS**; **26 contrast pairs PASS**, minimum normal text 4.6898:1, required boundary 3.0581:1; keyboard focus-visible solid 2px / offset 2px PASS. Safe-bottom 16px, content clearance 64px, nav-alert 60px with device inset=0. Tokens fixture scrollWidth=320; actual Hub/Calendar/TaskSheet/EventSheet static pages also 320 without horizontal overflow, baseline/candidate computed styles and geometry exactly equal (57/42/25/43 elements). This verifies local static compatibility, not full authenticated/data-loaded or physical-device/PWA acceptance.
- Five-axis self-review (correctness, simplicity, architecture, security, performance): no remaining scoped blocker. Spec links resolve; final scope and old-worktree branch/HEAD/status plus all 29 prior changed/untracked file fingerprints unchanged. No new font downloads, runtime queries or business writes. iOS/Android font rendering, nonzero Safe Area, keyboard, installed PWA and full-page migrated visual acceptance remain NOT RUN.
- No business/navigation/backend/database/auth/deployment config or old-worktree edits; no secrets inspected/output, commit/push/deploy or next-Slice implementation. Formal version/Version Index and historic v0.1.20 acceptance preserved. Wait for Slice 1 review, then separately authorize the next scope.

## 2026-10-09 — Product Direction Freeze — docs only

- Repo baseline: main/HEAD/local origin/main `c316b60c14694c0c2c831fd65d7130b4839d03aa`, clean, 0/0. Retain v0.1.20 CLOSED / PASS, full788/review/build evidence and user iPhone installed-PWA13/13; multi-touch/cancellation/busy manual limits unchanged. Prior authorized final closeout push was independently verified and matching docs-only Production deployment succeeded; no new Production access this round.
- Recorded user-confirmed complete/refined/reliable/practical shared-life PWA and geographically separated family use, plus formal AI-assisted product development portfolio. Commercialization remains exploratory, not a product-completion condition; lower personal usage does not retire Space/multi-member/sharing/reminder architecture.
- Freeze sequence: Figma ↔ Codex MCP + full-app design until explicit user satisfaction → staged confirmed-design implementation → Chinese/English/i18n → pre-trial security/privacy/account/access checks → family and proportionate external use → demos/design/project/resume/LinkedIn materials. Representative pages validate workflow only; entire app and major Sheets/forms remain final design scope. Preserve existing navigation/quick-add/ownership/Realtime/Push/interactions; behavior changes require separate proposals.
- External calendars, export/backup/encryption, native App/subscription/mainland deployment remain candidates without feature approval or dates/architecture promises; Review stays optional, not a presumed commercial selling point. Market Validation priority is superseded by design-first sequence, not converted into a commercialization conclusion.
- Updated only README/PROJECT_STATE/BACKLOG/DECISIONS/DEVLOG; preserved version index and completed historical states. Docs diff/scope/link/governance checks; one user-authorized local docs commit with `Project-State-Review: updated`. No business/dependency/SQL/Supabase/Vercel/external-project edits, secrets inspection/output, MCP installation/configuration, UI implementation, push or deployment. New direction documents' remote sync is not claimed; wait for separate push authorization.

## 2026-10-08 — v0.1.20 Final Closeout — CLOSED / PASS

- User confirms real iPhone installed-PWA 13/13 checks PASS: three Calendar swipe periods, five list Back routes, natural starts, accidental-click protection, vertical scroll, Sheet blocking and original taps/navigation buttons. Multi-touch/cancellation and busy states were not separately manually checked; retain automated evidence without claiming manual PASS or FAIL. No confirmed new defect/blocker.
- Prior implementation/review/full Node788, TypeScript/build/diff-check PASS reused. Authorized implementation push `2534a4085b9a5d64c488aa2b8975fa1a817460dd`, independent remote verification, matching Vercel Production success and formal-domain assets/Supabase target verification completed previously. Detailed deployment evidence and immutable-URL verification limits are in TESTING; no repeat Production access this round.
- Updated only PROJECT_STATE/TESTING/DEVLOG/BACKLOG/DECISIONS/README; version CLOSED / PASS, stale publication/manual-acceptance status superseded. Preserve historical checkpoints, technical debt and deferred scope. No business/backend/config/dependency or external-project changes; no secrets read/output.
- Docs diff/scope/link checks and Project State Gate used for closeout. User authorizes one local docs commit with `Project-State-Review: updated`, without push/deploy/Production operations. This closeout's remote sync is not established.
- Next business action: Market Validation / Commercialization Study, research first; do not presume commercialization conclusions or a native App route. Study not started by this closeout; document push needs separate authorization.

Earlier v0.1.20 entries below are historical implementation/commit checkpoints.

## 2026-10-08 — v0.1.20 focused review / local commit verification

- Focused READ-ONLY review PASS, no BLOCKER. User authorized one local feat commit only; push/deploy/Production actions remain unauthorized.
- Rechecked all 17 scoped files against main baseline `dec562d`; no unrelated changes, sensitive files, dependencies or backend/config changes. No additional business-code edits in this commit preparation.
- Reran full Node tests 788/788 PASS, `tsc -b` PASS, production build PASS and `git diff --check` PASS. Existing >500 kB bundle warning retained; no optimization scope added.
- Refreshed stale review/authorization wording in PROJECT_STATE/BACKLOG/DECISIONS. Local implementation/review PASS; Production unpublished and iPhone PWA manual acceptance NOT RUN; v0.1.20 is not CLOSED / PASS. Commit trailer is `Project-State-Review: updated` because PROJECT_STATE differs from origin/main.
- Next action: wait for separate frontend release authorization, then environment/assets alignment and user-owned iPhone PWA acceptance. No external project changes or direct secret inspection/output.

## 2026-10-08 — v0.1.20 Mobile Gesture Navigation — LOCAL AUTOMATED PASS

- Started from clean main `dec562d`, v0.1.19 CLOSED / PASS. User's frozen two-scope implementation instruction authorizes this bounded work after the read-only audit; no renewed whole-project audit. Saved frozen spec/ordered plan.
- Calendar uses button-equivalent `navigateCalendarPeriod`; main-surface right/left moves previous/next Today/Week/Month. Four module-list components use their existing Back callbacks; completed Tasks returns to Tasks. Display-card/date-cell opt-in preserves ordinary taps and existing filters/snapshots; no new navigation/history authority.
- Added typed pure swipe recognizer and ref-based Hook, touch-only/vertical-first/multi-touch/cancel/scope reset and local pan-y/pinch-zoom. CalendarApp retains click guard across page unmount; successful or clear horizontal intent suppresses matching trailing click, without swallowing next tap/keyboard. Modal/Portal containment and explicit editor/create/delete/busy states block background gestures; actual controls/drag handles hard-excluded. No Sheet/detail-close/business-action gestures or unrelated dirty/busy repairs.
- Red test before recognizer existed; final new35/full788 Node PASS, prior relevant167 PASS, TypeScript/build/diff-check PASS. Built JS 768.28 kB/gzip222.72; existing chunk warning retained. Scoped correctness/maintainability/input-safety review completed; backend/dependencies/config unchanged.
- Local built target matches accepted v0.1.19 target (boolean-only verification). No direct .env/secret inspection/output, external project edits or Production access. Existing backend capability PASS is historical baseline evidence, not a newly performed live postflight; real-login/release alignment gate and iPhone PWA acceptance remain pending.
- Updated PROJECT_STATE/BACKLOG/DECISIONS/TESTING and this log; v0.1.20 LOCAL AUTOMATED PASS / READY FOR MANUAL ACCEPTANCE, not CLOSED. No commit/push/deploy. Stop for user/ChatGPT implementation review and separately authorized publication/alignment before installed-PWA acceptance; preserved Market Validation route.

## 2026-10-08 — v0.1.19 Final Closeout — CLOSED / PASS

- Repo-first reconfirmed main/HEAD/origin/main and independent live remote at 9f30f5e48eaa34282a5b2ca00d2c254f90711be2, clean before docs edits. Previous authorized push/Vercel Production revision success and unsigned assets/target verification are now recorded instead of stale not-pushed/deployed state.
- User confirms final Production/installed-PWA acceptance PASS and 2026-10-07 evening real Task Push success, explicitly accepted as manual PASS. Minimal aggregate-only read-only backend review found 1 Task/3 subscriptions/3 sent-delivered-2xx ledger rows, zero duplicate identity groups, and 360/360 successful evening Cron runs; sender ACTIVE v4/verify_jwt=false and unique scheduler unchanged. HTTP response history for that window no longer retained, so no invented per-run HTTP, exact device/recipient coverage or visible notification counts. Full evidence and claim-versus-display latency distinction in TESTING.
- Updated only PROJECT_STATE/DEVLOG/TESTING/BACKLOG/DECISIONS to CLOSED / PASS and current deployment facts; preserved historical checkpoints, product/architecture boundaries and existing version entries. Final docs REMOTE_SYNCED must wait for an explicitly authorized final push and independent remote verification; no push this round.
- Next Action is PWA gesture-interaction experience evaluation: read user-supplied lessons learned from another project first, then decide scope, without assuming approach/version. Original Market Validation / Commercialization Study route remains, not started here.
- Docs-only diff review, diff hygiene, scope/business-tree preservation and actual Project State Push Gate; prior Node143/753, Deno54+48, SQL935+40-per-path and TypeScript/build results reused because implementation/config/dependencies remain unchanged. Independent docs commit authorized with one Project-State-Review: updated trailer. No business/external project changes, secrets inspection/output, Production/Edge/scheduler/secrets mutation or unrelated audit work.

## 2026-10-07 — v0.1.19 backend rollout / user local acceptance / Project State Push Gate

- Historical pre-deploy checkpoint, superseded by the final publication/acceptance record above.
- Recorded completed, separately authorized Production backend writes: exact Task SQL SHA-256 `84cf08fc5f6f85948dec108954296e3319f976c10c24092c9fe31c8e04ec944a` applied once unchanged, read-only postflight PASS and old v3 natural Cron compatibility PASS; only send-reminders then deployed ACTIVE v4 with verify_jwt=false. Unique minute scheduler/target, secrets, existing Event/Important Date RPC/ACL and historical ledger unchanged. No Production test business data or frontend rollout. Exact deployment and run evidence is in TESTING.
- New sender natural runs 20082–20084 succeeded / HTTP 200 / completed without timeout, scan, delivery or finalize errors; runtime Error/Warning query empty. Task candidate=0, so backend/scheduler compatibility PASS only, never real Task Push PASS.
- Local source/build/dev target alignment PASS against Production project ximazjhxvmktpcdbypka; fixed-port 5175 startup/HTTP and TypeScript/build PASS. Codex stopped at MANUAL_AUTH_ACCEPTANCE_CHECKPOINT. On 2026-10-07 the user reports all local authenticated checks PASS: historical null, new defaults/presets, canonical save/reopen, due removal/edit, complete/reopen, recipient copy, existing double-account basic Realtime and narrow layout. Final Production installed-PWA/Task Push acceptance remains NOT RUN.
- Refreshed only PROJECT_STATE/DEVLOG/TESTING/BACKLOG/DECISIONS. Current version remains v0.1.19, overall IN PROGRESS; backend deployed/local auth PASS, frontend publication/final acceptance pending; Blockers exactly 暂无明确阻塞。. Next Action describes deployed frontend verification and final user acceptance. Preserved historical implementation records and existing version-index entries; no duplicate milestone or broader scope.
- Final verification: focused Node 143/143, TypeScript/Vite build PASS (existing bundle warning only), diff hygiene; full Node753/Deno54+48/SQL935+40-per-path evidence reused because all business/source/SQL/config/dependency trees remain unchanged. Docs-only pre-deploy commit explicitly authorized with exactly one Project-State-Review: updated trailer; actual gate checked locally against origin/main without git push. No secrets inspected/output, business code or external project files changed, extra Production write or deployment. Push still needs separate authorization; v0.1.19 is not CLOSED.

## 2026-10-05 — v0.1.19 Task reminder sender / frontend — LOCAL AUTOMATED PASS

- Historical local checkpoint; rollout/user local acceptance are now recorded above.
- Existing send-reminders gains one explicit Task candidate/delivery branch and task:<id> opaque tag; all sources retain the shared minute scheduler, 100-row/1000-source keyset boundaries, 50-delivery selection, five workers/95-second cutoff, subscription filtering, Web Push, result/retirement/finalize and no retries. Event/Important Date functions/primitives/sender/SW unchanged; no Task occurrence table/hidden Event/framework.
- Recipient is Personal Space owner, Shared assignee or all current Shared members, then active installations. Task pre-send check inside the existing provider/finalize try block blocks completion/stale/transport rejection and records failed/unexpected_task_error without retry. Intercepted actual Edge entry verifies Task RPC parameters and fail-closed scans/checks without provider/network access.
- TaskSheet reuses existing labeled select/style and three all-day presets. New due Task defaults 08:00; historical null stays off on edits. No due saves off; enabling captures IANA only if canonical zone absent, failed capture blocks write/reread/close. Saved zone survives later device changes. Partial editable diff never sends status/marker; onSaved canonical reread, navigation/filter/Realtime/presentation retention unchanged.
- RED new adapter/form exports missing; focused Node **258/258**, full Node **753/753**, new Task suites **21/21**, TypeScript/Vite build and diff-check PASS. Full cached production Edge Deno check PASS; checked adapter/mixed-source suites **54/54**, existing runtime suites **48/48** (--no-check for already-recorded legacy test typing) PASS. Existing mixed-worker test now uses an explicit first-wave barrier rather than setImmediate timing; required empty Task fixtures added, no production worker change. Initial Deno resolution used wrong config flags; corrected to existing function config/global cache without install.
- Unsigned actual Sheet + final built CSS at exact CDP 320/375px: width equals scrollWidth, due/reminder controls remain inside viewport and heights 52/46px; screenshots reviewed, no overflow/overlap. Initial Chrome CLI viewport was 500px and was not counted as 320px evidence. All fixtures/profile/assets temporary; no authenticated browser operation. Python AST and disposable SQL final results remain in the previous checkpoint (935 assertions / 40 waits per path).
- Five-axis focused review PASS: approved scope/authority/marker/idempotency/compatibility, closed source branches, no new dependency or persistence/notification architecture. Existing overflow starvation and post-check→provider race documented, not broadened. No gate deviation; testing-harness-only corrections, no unrelated audit changes.
- **READY_FOR_PRODUCTION_PATCH_REVIEW**; v0.1.19 remains IN PROGRESS. SQL/RPC/Edge/UI NOT DEPLOYED; Production catalog/target alignment and user authenticated/PWA Push acceptance NOT RUN. Review rollout order exact SQL → sender → postflight before publishing/testing new authenticated frontend. Never deploy sender before required Task RPCs, because missing candidate RPC fails the whole mixed run. Local commits authorized; no push/Production write, real secret inspection/output or external project edits.

## 2026-10-05 — v0.1.19 Task reminder persistence / backend — LOCAL PASS

- Approved repo-first gate baseline `34e52dfb94bdb7b2ca355a4ad2d00a8deb32618c`; four bounded tasks, local implementation/testing only. Frozen contract in v0.1.19_TASK_REMINDERS_SPEC.md. No Task redesign or second reminder architecture.
- Three Task fields, server-owned strictly advancing marker on due/preset/timezone/status/assignee only; no due clears preset. Historical null/no guessed timezone; title/client marker writes cannot advance/forge marker. Direct Task CRUD/status ownership/RLS/Realtime preserved, FK set-null included.
- Add task_id to existing audit ledger, three-source XOR and subscription/civil due/due-at uniqueness. Service-only candidate/claim/check, pinned search_path; Space advisory → Space row → Task row → actual claimed ledger. Post-wait clock, current recipient/module/member/subscription and raw marker qualification. Tasks toggle joins existing Space lock protocol; legacy Event/Important Date function bodies/ACL unchanged.
- RED confirmed missing capability at frozen baseline. Guarded local Docker disposable fresh/upgrade paths PASS: full public catalog/ACL parity, unchanged historical Task/audit rows, old authorization/reminder functions, null compatibility, atomic drift/replay rejection; 17 SQL suites / 935 assertions per path (54 new), 40 observed lock waits per path, real candidate RPC → scanner 1000/1001 + raw microseconds. Personal fixture is removed with the disposable DB, respecting its no-delete rule. No Production/main DB connection.
- No dependencies installed, Production/Edge/Cron write, authenticated-session automation, external project edits or secret output. Sender/frontend final checkpoint follows separately; no push.

## 2026-10-05 — v0.1.18 Important Dates final closeout — CLOSED / PASS

- User confirms `FINAL_MANUAL_REGRESSION = PASS`. Slice 3 T1/T2/T3/T4, Slice 3 and v0.1.18 are CLOSED / PASS. T4 functional manual acceptance + Important Date retention UX PASS; Calendar Event P0a manual PASS; Tasks P0b automated PASS with normal behavior covered by the passed final manual regression; current implemented modules stage interaction cleanup PASS.
- Full accumulated diff review found no blocker: canonical Important Date remains independent, bounded projection is read-only/non-persistent, Home/Calendar direct Sheets keep fresh exact authority, feature-specific retention and Event Realtime/source-exception completeness remain, Tasks quick actions use fresh exact qualification/status predicates, old T2 navigation is gone while active target/editor/request guards remain. Event/Task keyboard/focus and ordinary Event delete confirmation retain their validated final behavior. No debug/trace runtime residue or unrelated backend/schema/RPC/dependency changes.
- Reverification: relevant focused **470/470**, full Node **732/732 PASS**, zero failures/cancellations/skips; TypeScript/Vite build and `git diff --check` PASS. Vite 1715 modules, JS **762.96 kB / gzip 220.60 kB**; only existing >500 kB warning. Source/test hashes preserved during closeout; only six governance documents changed in this review round.
- PROJECT_STATE/DEVLOG/TESTING/BACKLOG/DECISIONS/spec record final acceptance, closed statuses and next product work to be separately scoped. Historical implementation checkpoints below retain their dated facts and are superseded for current status. This is current-modules stage cleanup, not permanent product-wide audit completion; future major features may trigger another audit. Important Date active-view Realtime remains deferred/non-blocking.
- User authorizes one new accumulated closeout commit with `Project-State-Review: updated`, normal push, repository-local push gate and independent live remote/post-push freshness checks; Git results are reported from actual execution, not inferred here. No amend/reset/rebase, new feature, extra Production/PWA-specific test, manual deployment, Production write, external project edit or secret output is part of this closeout. Existing Slice 1/2 Production/Push evidence remains historical.

## Historical automated checkpoint (superseded by final closeout above) — 2026-10-05 Current implemented modules stage interaction cleanup — LOCAL AUTOMATED PASS

- Reference-first cleanup removes the unreachable old T2 runtime controller, App wiring, full-module pending/returnTo branches, old navigation-only tests and unused `startOfDay`. Preserve shared exact reader/target/editor, identity/request generation and authority tests, Home/Calendar direct Sheet, ordinary module CRUD/snapshot/session restore, and all T4/P0a/P0b worktree changes.
- Full Important Dates retained refresh says 更新中; cold entry still says 正在读取. Event/Task get local Escape/Tab/initial-focus/close-focus handling; ordinary Event trash asks for named confirmation. Recurring scope choice, Task/Important Date confirmation and save→close lifecycle remain. No generic modal/cache/store or backend/Realtime/dependency changes.
- Core 48/48, related 470/470, full Node 732/732, build/TypeScript and diff-check PASS. Isolated unsigned real React StrictMode keyboard/confirmation behavior and 375/320px geometry 6/6 PASS. Detailed commands/count changes/readiness evidence and final user checklist are in [TESTING](./TESTING.md). Existing bundle warning only. Served 5175/build targets match linked backend; existing backend capability contract remains applicable.
- T4 Important Date functional + retention UX and P0a user manual PASS; P0b local automated PASS, with normal behavior included in final manual regression. This is current-modules **stage** cleanup, not permanently completed product-wide audit; future major features may warrant another audit. Slice 3 IN PROGRESS, final user regression/Production/PWA acceptance pending. No commit/amend/push/deploy/Production write; no external project or credential file change/secret output.

## Historical checkpoint (superseded by stage cleanup above) — 2026-10-05 Slice 3 Tasks P0b filter failure recovery / fresh quick actions — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User confirms Calendar Event P0a manual acceptance PASS; T4 Important Date functional + retention UX PASS remain. Slice 3 remains IN PROGRESS. Only the two audited full Tasks defects were implemented; P1 cleanup remains pending, with no Git publication/deployment/Production write.
- Filter failure root cause: old-filter data survived the switch with status=loading, then failure kept that state merely because data existed. useAggregateTasks now retains ready presentation only when its filter and confirmed module scope match. Old data still supplies the picker, never wrong-filter rows. A filter without validated presentation becomes initial error + current-filter retry; safe same-filter refresh failure keeps ready rows + refresh error. Existing loader generation protects A1→B→A2; no per-filter cache or full snapshot contract change.
- Extracted the existing openTask qualification into one local readTaskContext used by both Sheet open and quick complete/reopen: existing eligibility/Auth read, exact Space/id Task, current members and final user check. Fresh canonical status must be open for complete or completed for reopen; current assignee permission is rechecked. The existing direct UPDATE uses fresh identity and an expected-status filter; backend RLS/module/member/assignee enforcement is unchanged. Missing/disabled/lost/reassigned/wrong-status/failed targets cause no quick mutation, canonical revalidation and feedback. Successful mutation still rereads; no payload-based list patch.
- Filter-change handler cancels pending actions synchronously, including batched A→B→A without an intermediate render. User/filter/confirmed member-role/module generations, auth-session loss including A→B→A, unmount cleanup and a synchronous quick-action lock reject obsolete requests and duplicate clicks. Unknown eligibility does not become confirmed loss. Shared openTask retains exact qualification and cancels obsolete publication; create/Sheet CRUD business paths, Home Task, Calendar Event/Important Date, sorting/filter semantics, Tasks Realtime and App-owned full Tasks snapshot shape remain unchanged.
- TDD: first 25 tests had 20 expected failures before the fix. Final new P0b coverage **33/33**, related **168/168**, full Node **739/739 PASS**, zero failures/cancellations/skips. Build/typecheck and diff-check PASS; 1716 modules, JS **763.26 kB / gzip 220.49 kB**, existing >500 kB warning only. Isolated unsigned actual React StrictMode PASS for new-filter error/retry, retained refresh error/retry, exact-read wait, stale status refusal and fresh complete/reopen. Actual built-CSS 375/320px **2/2 geometry PASS**, controls ≥44px and no overlap/overflow; 320px screenshot inspected. This is injected local evidence, not authenticated acceptance.
- Served fixed-5175 frontend and latest build target match linked backend. Tasks exact reads, module/member qualification and conditional UPDATE use existing columns/permissions; no new backend requirement or new live catalog postflight. Prior capability/readiness evidence remains applicable. No .env/credential inspection, secret output, authenticated-session operation, external project edit, dependency/schema/RPC/new Realtime/cache/store/framework or persistent data addition. All pre-existing T4/P0a code/test/spec hashes preserved.
- Next: user-run Tasks manual acceptance per TESTING. P0b authenticated PASS / Slice 3 CLOSED are not claimed. Earlier P0a manual-pending checkpoint below is historical and superseded by the user's current PASS.

## 历史自动检查点（后续用户 manual PASS）— 2026-10-05 Slice 3 P0a Calendar Event validated presentation retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User-confirmed T4 Important Date functional acceptance and same-range retention UX are PASS. The completed interaction audit identified an independent Calendar Event defect: warm return and mounted canonical refresh hid already validated rows. P0a fixes only that feature; Slice 3 remains IN PROGRESS. Task P0b and P1 cleanup remain pending.
- CalendarApp owns one independent session-local Calendar Event presentation slot, bound to user, membership/role, visible Spaces/filter, view, exact visible range and browser timezone. It contains display occurrences and member labels, with only source identity/audience fields; full Event sources, exceptions, recurrence authority and Sheet drafts stay in the mounted canonical reader. Same-range warm return, including pending Space refresh, restores before effects. Mounted refresh/error retains content; errors expose retry. Cold first entry still loads normally.
- Retained click waits for the current original read loop, then matches Space/source/occurrence/date identity in fresh canonical expansion. Only that source/occurrence initializes EventSheet. Missing/deleted/out-of-range/inaccessible rows do not open a stale editor. Auth/scope/range generations, cross-Sheet opening tickets and current-read checks reject late replies/actions; confirmed auth/member/Space loss clears presentation, while unknown reads preserve it. Create also requires current canonical qualification.
- Original Event channels, reconnect/cleanup/read loop, complete source/exception pagination, mutation-triggered canonical replacement, recurrence and Event Feb29 SKIP remain. Important Date projection and retention implementation are unchanged. No read parallelism/query semantics change, generic cache/store/SWR, dependency, backend/schema/RPC, Realtime addition, persistence, second authority or keep-mounted Calendar.
- TDD first reproduced missing warm snapshot, refresh clearing and unavailable retained-click handling. Final focused **228/228**, full Node **706/706 PASS**, zero failures/cancellations/skips; TypeScript/Vite build and diff-check PASS. Vite 1716 modules, JS **761.61 kB / gzip 220.03 kB**; existing >500 kB warning only. Isolated unsigned real React StrictMode commit trace PASS: every warm commit retained Event content without cold Loading, including pending Space read; click waited for fresh canonical editor; mounted failure retained content/retry. Static built-CSS geometry **8/8 PASS** at 375/320px; real-device acceptance remains manual.
- Read-only served development/build backend target matches linked backend. Query/member/exception/Sheet contracts are unchanged, so previous capability gate remains applicable; no new live catalog postflight or backend requirement. Fixed dev server is available at `127.0.0.1:5175`. No .env/credential file inspection or secret output, authenticated-session operation, external project edits, commit/amend/push/deploy or Production write. Existing T4 dirty worktree preserved.
- Next: user-run Calendar Event warm-return/refresh/action-safety re-test described in TESTING. Event authenticated UX is not yet accepted; P0b/P1 require their own later implementation. Earlier T4 UX-OPEN checkpoints below are historical and superseded by the current user-confirmed Important Date PASS.

## 2026-10-04 — Slice 3 T4 Calendar Important Date retention / safe range transition

- Status: `LOCAL AUTOMATED PASS / FUNCTIONAL MANUAL PASS / UX RE-TEST REQUIRED`. User confirmed Calendar projection, actual views/ranges/date rules, Space filters/toggles, own Sheet/CRUD, Event coexistence and basic mobile function PASS. Loading/re-entry UX is OPEN until user re-test; Slice 3 remains IN PROGRESS.
- Reused existing CalendarApp/session pattern: exactly one latest validated Calendar Important Date presentation slot, independent of Home/full-module slots. User/member-role/module/filter/view/complete civil range/browser timezone and presentation fields only. Exact warm return restores immediately while Space and projection reads reconcile in background. New range reuses date-cell lookup to show only safe intersection, with explicit incomplete state; only current complete canonical success (including empty) replaces the slot. Refresh failure retains safe presentation and retry; partial coverage never becomes a new complete snapshot.
- Month ARIA reports Important Date count only for validated current coverage; incomplete ranges use unknown wording. Initial load, confirmed auth/member/role/module/Space/filter/timezone invalidation, generation/A→B→A safety and exact fresh target/editor authority remain. Save/delete/date/annual/Reminder continue canonical mutation → bounded reread → complete slot replacement; no payload patches. Event sources/exceptions/recurrence/Realtime/read-loop and Home/full-module contracts unchanged. Unknown→known duplicate-read optimization intentionally not included; existing StrictMode suppression retained.
- Tests first reproduced warm return loss / range completeness / error reset and App gate failure. Core focused 134/134 plus App lifecycle 4/4; related regression 545/545; full Node 676/676, no failures/cancellations/skips. TypeScript/Vite build and diff-check PASS; 1714 modules, JS 757.28 kB / gzip 218.46 kB, existing >500 kB warning only. Unsigned actual Calendar/status + built CSS geometry 8/8 PASS for retained refresh, partial, error/retry and validated empty × 375/320px; 320px error screenshot visually inspected. No overlap/overflow, unchanged cell geometry.
- READ-ONLY development configured URL and built URL match linked backend (example fallback excluded). Canonical reader/projection/target/editor/CRUD/Reminder contract files unchanged, with prior capability gate and user functional acceptance retained; no new backend requirement. No .env/credential file read or key logging; no authenticated-session operation. No dependency/cache/store/schema/RPC/Realtime additions, Calendar Event retention, keep-mounted Calendar or second authority.
- No commit/amend/push/deploy/Production write. User re-test: same-range Calendar→Home→Calendar; Day→Week→Month→next month. Deferred product-wide Interaction Consistency & Cleanup Audit starts only after T4 UX acceptance and separate authorization.


## 2026-10-04 — v0.1.18 Slice 3 T4 Calendar projection — LOCAL AUTOMATED PASS / READY FOR MANUAL ACCEPTANCE

- Verified starting baseline: main HEAD/local origin/main/live origin/main `822731d123be21e27da7193f808122a398a852f9`, 0/0, clean. Implemented only local Calendar projection, tests and governance; no stage/commit/amend/push/deploy/Production write. T1/T2/T3 remain closed, overall/Slice 3 IN PROGRESS. User authenticated/device T4 acceptance is NOT RUN.
- Calendar keeps Event sources/exceptions/recurrence and Important Date occurrences separate. The new concrete Calendar hook delegates today/week/42-cell-month civil bounds to `calendarVisibleRange`, bounded candidates/complete pagination/fresh pre-post eligibility to T1, and derivation to the canonical resolver. Historical non-repeat, visible annual years/cross-year, real future anchor and Important Date Feb29→Feb28 remain; Event Feb29 SKIP is unchanged. No occurrence persistence, fake Event, full-history read, Home snapshot dependency or main Calendar retention change.
- Same-day order is date-only Important Dates first, in T1's stable Space/id order; existing Event order remains. Reuse Emoji/default icon, 我的/共同 and source Space labels. Month cells have separate dots and accessible date/Event/Important Date counts; selected date shows actual cards below. All/single filter is display-only and the reader independently intersects current eligibility. Calendar's existing remount key also includes current member roles, including when module hints are unknown.
- Independent loading/error/retry and foreground/range/filter/module/membership reconciliation cannot clear successful Event UI. Event failure does not block successful Important Date content/interaction. Event channels/read loop/subscription cleanup remain unchanged; no Important Date Realtime, polling or timer. Calendar's explicit selected date defines the visible range; passage of today alone does not advance it, and foreground rereads use that same range.
- IDs-only click reuses T3 exact target/editor and existing Sheet/delete dialog on Calendar. Only fresh canonical14 + Auth/member/role/module/Space/identity/generation qualification supplies editable content/Reminder fields. Close/save/delete keep date/view/filter; writes request bounded canonical reread and pure reprojection, never mutate occurrence positions. Pending Event-create versus Important Date and Event-row versus pending target cancel each other's opening paths. Old target/save callbacks lose authority on scope/auth/cancel/unmount; T2/full-module infrastructure preserved.
- TDD first failed missing rendering and missing exact Sheet integration, then passed. T4 **20/20**, focused **198/198**, related regression **521/521**, final full Node **652/652**, zero failures/cancellations/skips; build/typecheck and diff-check PASS. Vite 1714 modules; JS **754.49 kB / gzip 217.63 kB**; existing >500 kB warning only, no code splitting.
- Actual Calendar/Sheet SSR + final built CSS in isolated unsigned headless Chrome: today/week/month × view/Sheet × 375/320px **12/12 PASS**, mixed content/long names/source labels, no overlap/horizontal overflow/escaped controls. Initial 320px month aspect-square/min-height overlap was reproduced, then fixed using explicit full width/min-w-0. At 375px month cells ≥44.7×44.7px; 320px cells ~36.8×44px with no overlap/overflow. New cards and Sheet controls meet ≥44px height. Existing navigation controls remain 40px; no unrelated visual redesign. Real touch/keyboard/device acceptance remains manual.
- READ-ONLY readiness PASS: development and final build target match linked backend; fresh catalog request confirms transaction_read_only=on, canonical 14 columns, required Space/member/module tables with RLS/authenticated SELECT and policies, existing authenticated security-definer CRUD/module-toggle capabilities and Reminder overloads. Existing CLI credential is consumed privately; no credential or .env contents printed. No new backend contract or rollout required. Historical Reminder sender/Push acceptance remains historical; this does not establish new real-account acceptance.
- Next: user-run T4 authenticated/mobile acceptance at fixed `127.0.0.1:5175` after starting the existing dev command. Deferred product-wide Interaction Consistency & Cleanup Audit remains after T4 functional acceptance, before Slice 3 closeout; not performed now.

## 2026-10-04 — v0.1.18 Slice 3 T3 final review / closeout — CLOSED / PASS

- Pre-closeout historical Git baseline: main HEAD `9882c7857d403b382b780c0a98007542e307ee4c`, local/live origin/main `ae04f5b5f7f4d5c3998361727f1aed37367354f6`, ahead/behind 1/0, 17 modified + 4 untracked + 0 staged. Existing T3 commit and all accumulated acceptance fixes preserved; no amend/reset/rebase/history rewrite.
- User reports `T3_AUTHENTICATED_LOCAL_ACCEPTANCE = PASS`: Home Event/Task/Important Date, three-section no-Loading warm return, all single rows opening their own Sheet on Home. Important Date top3/next-occurrence order/Space source/fourth-row refill/disable-reenable/edit/Reminder/delete/close-cancel/view-all/basic mobile all PASS. This closes T3 only; Slice 3 remains IN PROGRESS, T4 NOT STARTED.
- Full accumulated code/test diff and four feature-specific hooks reviewed: snapshots are presentation only; Event waits for current occurrence/source/member reconciliation; Task exact-open and fresh qualification before open-only completion; Important Date exact canonical14 plus current Auth/member/role/module/Space and generation checks. Background errors retain safe presentation with retry; scope/auth/day/timezone and A1→B→A2/late-write cleanup remain guarded. Existing Event/Task Realtime notification→canonical reread stays, no Important Date subscription. No final-review blocker or definite new dead/debug residue found; T2 retained for existing module behavior/future T4.
- Read-performance changes are bounded independent-chain parallelism and StrictMode/superseded-work suppression; sequential page completeness, exceptions, all-or-nothing publication and canonical qualification unchanged. No generic cache/SWR/target/repository/projection framework, store/persistence/router, dependency, backend/schema/RPC, hidden Event/materialization, second authority, unrelated visual cleanup or T4 implementation.
- Reverification: focused **205/205**, relevant regression **501/501**, full Node **632/632**, no skips; TypeScript/Vite build and diff-check PASS. JS **750.17 kB / gzip 216.46 kB**, existing >500 kB warning only. Earlier static 375/320px geometry evidence remains historical; latest basic mobile acceptance comes from the user. No Codex real-login/browser session operation or new backend postflight.
- Governance records T3 CLOSED / PASS, Next Action T4 under separate authorization, and the deferred product-wide Interaction Consistency & Cleanup Audit after T4/functional completion and before final Slice 3 closeout. Audit first, delete later. Home single-row/direct-Sheet convention is clarified in spec/DECISIONS; BACKLOG current v0.1.18 status refreshed. No new version; no Production/PWA acceptance claimed for current T3. Git closeout uses one new follow-up commit and normal remote path; no manual deploy/Production write. Git operation results are live evidence reported by the closeout task, not dashboard business authority.

## 2026-10-04 — Slice 3 T3 Home Important Date direct-sheet interaction — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User confirms Home Event/Task/Important Date retained-return UX PASS, and freezes consistent single-row interaction: each opens its own Sheet directly on Home. Important Date row no longer navigates/mounts the full module; title / view-all retain module navigation. This supersedes the previous Home row navigation behavior without removing T2 or implementing T4.
- Extracted Important Date-only target scheduling/qualification into `useImportantDateTarget`, shared with full-module handoff. Home owns a single canonical interaction through `useImportantDateEditor` and renders the existing Sheet/delete dialog. IDs-only capture still uses the same exact canonical14 reader and all Auth/member/role/module/Space/identity/ticket checks. Transient global pending is not authority; presentation/full-module snapshots remain independent.
- Close/save/delete stay Home; successful existing CRUD requests canonical Home reconciliation, preserving retained rows until replacement and fourth-row refill. No mutation payload patch. Old target/error/write callbacks cannot replace a newer interaction; choosing a different Home Sheet cancels existing opening tickets. Full module ordinary CRUD/filter/Past/retention and T2 remain intact.
- Focused 135/135 (Home 80, handoff 39, adapter 16); relevant regression 501/501; full Node 632/632, no skips; build/diff-check PASS. 375/320px short/long Sheet geometry 4/4 PASS. Existing >500 kB warning only (JS 750.17 / gzip 216.46 kB). Deterministic real-reader/fake-transport diagnostic: navigation 1→0, module mount 1→0; target reads remain 6 (2 Auth + 1 source + 3 qualification), four read stages. No wall-clock threshold.
- Direct-open authenticated/device acceptance has not run; T3 stays READY FOR MANUAL RE-TEST, Slice 3 IN PROGRESS, T4 NOT STARTED. Current built frontend matches linked backend; required backend contract unchanged, earlier alignment postflight remains historical. No new Production operation, dependencies, schema/RPC, Realtime, cache/store/router/framework, commit/amend/push/deployment. All preceding worktree fixes preserved. Details and manual checklist: [Testing](./TESTING.md).

## 2026-10-04 — Important Date global-pending decoupling / StrictMode target scheduling — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User confirms Home Event/Task/Important Dates warm return no longer flashes Loading; Event opens fastest, Task improved, Important Date still feels slow. Full T3 authenticated/manual acceptance is not PASS. Read-only audit traced an extra wait: exact target startup depended on global availability completing Tasks/Review/Lists/Important Dates, and development StrictMode started the target twice.
- Only ImportantDatesPage target scheduling/action qualification changes. Unknown/pending/refreshing global hints no longer delay the exact reader, invalidate an unchanged in-flight target, or disable a previously exact-qualified Sheet. The existing confirmed-loss callback reads latest target qualification metadata, including when its list read began before target opening or confirms loss between publication and React commit; no duplicate consumption. Context retains only user/request/Space/object identity and confirmed target member/eligible roles; actual target scope change invalidates old reads, confirmed loss consumes once and preserves the existing remaining-module/zero-eligible behavior. Initial Auth, full 14-field exact identity read, post-source membership/role/module/Space, final Auth, canonical validation and mutation RPC authority are unchanged.
- One microtask plus the existing request ticket suppresses setup→cleanup→setup duplicate target starts before I/O; normal startup adds no timeout/rAF/debounce. Full list/ordinary module entry, global allSettled availability, Home snapshots, Task/Event, Reminder and Realtime remain unchanged.
- TDD reproductions failed before the fix, then passed. Handoff 39/39; focused 83/83; related regression 472/472; full Node 603/603, zero skips; build/typecheck and diff-check PASS. JS 744.19 kB / gzip 214.77 kB; existing >500 kB bundle warning only.
- Controlled actual App/reader/Sheet handler harness uses fake transport (40ms per request), real resolveHubEligibility with Review held for 400ms, and both pre-fix/current Page source. Page mount ~0.5→0.4ms, target start 404.0→1.4ms, qualification complete 568.3→165.5ms, Sheet render/action-ready 571.2→167.6ms; six target prerequisite reads unchanged. Afterward Sheet is actionable while Review remains unresolved, and global completion adds no second target read. This verifies removal of that prerequisite, not Production timing or physical browser paint.
- No backend/schema/RPC/Realtime/dependency/cache/store/navigation change, debug instrumentation, Git publication, deployment or Production write. Preserve all earlier worktree fixes. Slice 3 IN PROGRESS, T4 NOT STARTED; user Important Date real-speed re-test remains pending.

## 2026-10-04 — Home Task / Important Date object-open latency — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User real re-test confirms all three Home sections return without Loading flash, and Event/Task open the correct objects. Home overall authenticated/manual acceptance remains incomplete; T3 stays LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST, T4 NOT STARTED, Slice 3 IN PROGRESS.
- Home Task keeps two user checks and the same three bounded DB reads, but module/exact Task/current members+profiles now share one parallel stage. No partial editor publication; failed/disabled/missing/closed/reassigned/inaccessible/auth-changed/obsolete results are rejected. Quick complete and Event click are unchanged.
- Important Date adds one feature-specific exact target reader using the existing 14 canonical columns and assertImportantDate. It reads exact Space/id through RLS, then confirms current target membership/role, module enabled and Space in parallel, with user checks before/after. Post-source confirmed loss wins over source errors; unknown/transport/identity-contract failure stays retryable. Target Space reread supplies fresh labels. Six prerequisite reads, four serial stages; no other object or pagination is required to open Sheet.
- Existing IDs-only T2 handoff/navigation remains. Only the target reader supplies the existing editor object; full canonical module list loads independently, never receives a singleton as a complete snapshot, and cannot reopen or replace the draft. Its former handoff-only global post-discovery is replaced by target qualification. Ordinary entry/retained snapshot/filter/Past remains unchanged. Background confirmed loss still clears the interaction; target loss consumes once and triggers at most one recovery module read. Actual auth-session loss is distinguished from background Auth transport failure, so an independently qualified target can retry without waiting on a failing list.
- CRUD RPC/RLS, exact mutation reread, immutable/schedule-marker checks and post-mutation reread are unchanged. Target qualification metadata contains no second object copy/cache. Request/context/scope/one-time consumption guards cover A1→B→A2, late list/loss/save/delete, auth and unmount.
- TDD barriers first failed, then passed. Focused 95/95 (Home 51, handoff 28, adapter 16), relevant regression 451/451, full Node 592/592, no skips; build/typecheck and diff-check PASS. JS 743.24 kB / gzip 214.55 kB; existing >500 kB warning only.
- Injected 40ms transport with real App/handlers/Sheets: Event 3.3ms unchanged, Task 124.5ms vs 206.6ms, Important Date 164.7ms vs 501.8ms (warm 162.5ms). These are local relative diagnostics, not Production/device benchmarks. Target prerequisites are 6 reads; independent module load uses 8 more in the two-Space/one-page fixture (14 total vs old 13), so the improvement is critical-path independence, not fewer total requests.
- Current built target matches linked backend; existing read-only alignment evidence covers the 14 fields and target table/RLS capabilities. No backend contract change or new live catalog postflight. Preserve prior T3 commit and all earlier worktree fixes; no stage/commit/amend/push/deploy/Production write, no dependency/store/cache/schema/RPC/Realtime/routing framework.

## 2026-10-04 — Home Event / Task validated-view retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User real re-test confirms Home Important Dates return UX PASS (no Loading flash, edited canonical content reconciles). Home overall authenticated/manual acceptance remains incomplete. Read-only audit identified the same legacy Event/Task presentation loss at Home unmount; this bounded fix reuses v0.1.16, leaving T4 NOT STARTED and Slice 3 IN PROGRESS.
- CalendarApp owns two additional independent session-local slots. Event retains only qualified display fields, stable occurrence/source/Space identity and source label, bound to user/member-role/civil-day/browser-timezone/three-day range. No canonical Event sources/exceptions/drafts are retained in App. Task retains its complete Home-qualified result and members, bound to user/civil-day/member-role/eligible module scope; expand can still show rows beyond five. It does not reuse the full Tasks module snapshot.
- Warm re-entry restores rows before effects or unresolved Space/canonical reads. Canonical success replaces the view; background failure keeps presentation with update-failed/retry, while cold loading/error remain. Unknown eligibility preserves safe presentation, confirmed loss clears it even before source failure. Existing Space loading gate now accepts any safe Home slot and remains limited to Home; full module and main Calendar business-content contracts are unchanged.
- Retained Event click waits on the current read loop, matches Space/source/occurrence/date identity and current members, and rechecks fresh-read authority before EventSheet. Deleted/moved-out/inaccessible occurrences never initialize a stale editor, including recurring Events. Task open keeps exact module/task/member reread with auth/scope guards. Quick completion waits for current qualified rows, checks current user and permission, and writes using fresh IDs plus status=open; late scope/unmount/auth/Realtime invalidation cannot grant stale action authority. Mutation payloads do not rebuild Home ordering.
- Existing Event N-Space and Task eligible-Space channels, subscribe/read/reconnect/cleanup and notification→canonical reread remain. No second subscription system or payload patch. Both feature-specific tickets and existing read-loop generations reject A1→B→A2 late results/actions. Existing midnight timer plus focus clock catch-up handle date/range/timezone changes; no minute timer or expanded-state persistence.
- Safe parallelism: Event Space/member/starting/overlap/recurring chains run independently; exceptions stay after complete source validation with sequential batches/pages. Task setup module read stays separate from refresh business qualification; only then eligible-Space member/task reads run in parallel. Query/row semantics and counts are unchanged; sequential pagination, completeRows, duplicate/member checks and all-or-nothing publication remain. Tests cover 501 source/Task/exception rows. No real-network speedup is claimed.
- TDD first failed both warm-return/error cases and independent-read barrier cases, then passed. Final focused 106/106, related regression 394/394, full Node 574/574 (no skips), TypeScript/Vite build and diff-check PASS. Unauthenticated static Home geometry 4/4 PASS at 375/320px for normal/long content with retained rows and update-error notices; no overlap/overflow, controls ≥44px. Final JS 739.52 kB / gzip 213.59 kB; existing >500 kB bundle warning only; no code splitting.
- Correctness/security/complexity review PASS: no generic cache/query/projection/store/provider, persistence, new dependency/backend/schema/RPC/Realtime, hidden Event, occurrence materialization, second state authority or keep-mounted Home. T1/T2/Reminder and existing full module snapshots are preserved. Built frontend still matches linked backend and required API capabilities are unchanged from prior alignment. No new live catalog postflight (installed CLI help was SIGKILL); existing readiness gate still applies before resumed authenticated/manual acceptance.
- Preserved the existing local T3 commit and all prior 11-file latency/Important Dates retention work. No commit/amend/push/deploy/Production write, external project edits, direct credential/.env-secret inspection or logged-in session driving. Updated PROJECT_STATE/TESTING to the current manual re-test boundary.

## 2026-10-04 — v0.1.18 Slice 3 T3 existing validated-view retention — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- Previous authenticated Home return UX acceptance FAILED: every remount cleared rows and showed Loading. Read-only audit found v0.1.16 CalendarApp-owned validated views already used by Tasks/Review/Lists and the full Important Dates module. This fix extends that concrete pattern; no new D1/SWR/cache architecture.
- CalendarApp owns a separate Home snapshot: userId, civil today, validated member/eligible scope, and at most three existing HomeImportantDate presentation rows with canonical IDs. HomePage/section/hook receive initialData and publish only complete T1 success through onValidated. Warm return renders immediately while canonical reread runs, including while App rereads Spaces; first entry and Calendar loading contracts remain. Background failure keeps rows plus an explicit update-failed/retry notice. Full module snapshot remains separate.
- User/day/member/role/known-module checks happen before initial render; temporarily unknown eligibility permits safe presentation continuity. Fresh scope loss clears presentation even if a later source read fails; zero eligible hides. Existing local module/lifecycle/auth signals clear App retention. Civil-day mismatch rejects yesterday wording. Save/delete do not patch Home from mutation payloads: old view may remain until canonical replacement/fourth-row fill. T2 still rereads exact canonical object from IDs; request generations protect onValidated against late A1/unmount replies.
- Preserved previous worktree query parallelism and StrictMode duplicate suppression. TDD warm-return reproduction failed 0 vs 3 before App retention wiring, then passed. Added seven Home flow tests and three projection lifecycle tests; focused 49/49, related regression 299/299, full Node 548/548 (no skips), TypeScript/Vite build and diff-check PASS. JS 730.40 / gzip 210.63 kB; existing >500 kB warning, no code splitting.
- Scoped correctness/security/complexity review PASS. No generic framework/cache/store/persistence/dependency/backend/RPC/Realtime/second authority/keep-mounted Home; no changes to other module snapshot contracts or Event/Task canonical paths. No external project edits, direct secret inspection/printing, logged-in browser operation, Production write, commit/push/deploy. T3 manual re-test pending; prior alignment is historical evidence, actual target must be checked per readiness gate before resumed user acceptance. T4 NOT STARTED, Slice 3 IN PROGRESS.

## 2026-10-03 — v0.1.18 Slice 3 T3 return latency — LOCAL AUTOMATED PASS / READY FOR MANUAL RE-TEST

- User authenticated feedback: Home appears with correct three/order/Personal Shared labels, but every return waits visibly; manual acceptance is NOT PASS. Paused remaining acceptance for bounded RCA. Baseline remains local T3 `9882c785…`, ahead 1/behind 0; no commit rewrite/push/deploy or Production operation.
- Actual path: module navigation unmounts Home; return calls App membership/Space refresh, then remounts Home and independent Event/Task/Important Date readers. T1 does pre/post eligibility; per one-page/two-Space read: 4 getUser + 2 membership + 2 Space + 2 module + 4 source requests = 14. Annual pages previously delayed each Space's independent non-repeat read. Dev React.StrictMode replay could start two complete reads, even though generation prevented stale publication. Unknown/failure/empty remain distinct; return starts loading, no retained projection.
- TDD reproduced parallelism and StrictMode duplicate failures (18/20 pass), then same-turn foreground superseding mount failure (10/11 pass). Minimal B/C fix: parallel annual/non-repeat with existing page/result validation and all-or-error boundary; queue mount/context reconciliation one microtask and use existing generation to skip cleanup/replay/superseded work. No auth/eligibility check removed, no data/date/T2/Event/Task semantics changed, no cache/store/framework/backend/dependency/Realtime.
- Local installed-client/real-reader timing with injected 40ms transport: initial 539→466ms, return 502→454ms; object phase return 85→42ms, pre/post ~200ms each retained, queries 14 unchanged. Actual App navigation/handler diagnostics confirm canonical re-entry; StrictMode replay count 2→1. These are controlled diagnostics, not logged-in Production timing; user re-test decides whether perceived latency is acceptable.
- Final latency/T3 focused 33/33, relevant 299/299, full Node 538/538 (no skips), build/typecheck and diff-check PASS; existing >500k warning only, JS 728.33 / gzip 209.99 kB. Updated state/testing; next user local return-latency and remaining Home acceptance re-test. T3 READY FOR MANUAL RE-TEST, authenticated acceptance NOT PASS; T4 NOT STARTED, Slice 3 IN PROGRESS. No cross-unmount snapshot (Option D), credentials printed or external project edits; temporary diagnostics only outside repo.

## 2026-10-03 — v0.1.18 Slice 3 T3 Home top-3 final review — CLOSED / LOCAL AUTOMATED PASS / AWAITING AUTHENTICATED ACCEPTANCE

- Repo-first clean main = HEAD/local/live origin `ae04f5b5f7f4d5c3998361727f1aed37367354f6`, 0/0. T1/T2 reviewed and REMOTE SYNCED; overall/Slice 3 IN PROGRESS. Followed frozen Home, own-object and no-Realtime contract; T4 remains NOT STARTED.
- Added one feature-specific Home section and minimal Home/App props. T1 owns bounded candidates, qualification, global top-three/date presentation and request lifecycle. Section adds only civil-day input/timer and existing foreground clock catch-up, light states and identity callbacks; no eligible hides, successful empty is explicit, errors retry independently. Reused ImportantDateIcon and Personal/Shared source labels. Event/Task readers, Realtime and editors are untouched.
- Existing navigation opens the complete module without a target; item passes only IDs + home origin into T2. Actual App/Home/Page handlers tested canonical reread against a changed/colliding projection, close/save/delete then fresh Home return, missing object and fourth-item replacement. Dedicated T3 tests also prove section failure isolation, scope/auth generations, midnight/foreground and cleanup. Backend/network/bootstrap/module-availability are injected, not live acceptance.
- Focused 10/10, relevant 294/294, full Node 533/533 (no skips), build/typecheck and diff-check PASS. Static actual Home markup + built CSS in isolated headless Chrome: normal/long content at 375/320px geometry 4/4 PASS; screenshots inspected, targets >=44px, no overflow/overlap/clipping. Existing chunk warning remains; JS 728.24 kB / gzip 209.95 kB (T2 baseline 718.93 / 207.01), expected mounted projection code, no splitting. Full scoped quality/security/complexity review PASS; no framework/store/cache/second authority/backend/dependency/Realtime/Event bridge or unrelated refactor.
- Final seven-file diff correctness/complexity/security review and all verification re-runs PASS. Updated PROJECT_STATE and TESTING to durable local closure; single T3 local commit authorized with `Project-State-Review: updated`. No push/deploy, Production operation, authenticated session, debug UI, external project edit or direct secret inspection/printing. Real-account/PWA acceptance and fresh environment alignment are NOT RUN. Next: T3 frontend/backend alignment gate, then authenticated/manual Home acceptance; overall/Slice 3 IN PROGRESS, T4 NOT STARTED.

## 2026-10-03 — v0.1.18 Slice 3 T2 final review — CLOSED / LOCAL AUTOMATED PASS

- Full eight-file diff review PASS: confirmed loss consumes only the current request; true read failure retains exact identity for retry; A1→B→A2 guards reject stale loss/read/mutation replies. Recovery is one straight-line additional canonical read per current request, with fresh qualification; stable completed token and callback dependencies prevent a consumption/reload loop. Ordinary Hub entry/session restore, exact Space + object canonical Sheet authority and existing CRUD/Reminder remain intact.
- Re-run focused **24/24**, relevant T1/Important Date/Reminder/navigation/session/Home/Calendar/Event regression **255/255**, full Node **523/523**, no skips; build and diff-check **PASS**. Existing >500 kB warning only (718.93 kB JS / 207.01 kB gzip). No business/test change during this final retry; closure updates only the three governance docs within the eight-file T2 commit scope.
- Complexity/security review PASS: no generic framework, route framework, global store/cache, second authority, schema/migration/RPC/Realtime/dependency, hidden Event/Event bridge or unrelated refactor. Project State uses durable T2 CLOSED / LOCAL AUTOMATED PASS facts and the required updated trailer. Earlier READY/BLOCKED entries below are historical checkpoints, superseded by this review.
- Slice 3/overall remain IN PROGRESS; T1 CLOSED / LOCAL AUTOMATED PASS / REMOTE SYNCED; T3/T4 NOT STARTED. Next: T3 Home top-3 implementation after separate authorization; no clear blocker. No push, deployment, Production operation, authenticated-session driving or external project edit. Manual acceptance remains with T3/T4 integration after environment alignment, performed by the user; this closure claims local automated verification only.

## 2026-10-03 — v0.1.18 Slice 3 T2 final-review blocker fix — READY FOR FINAL REVIEW

- Reconfirmed main = HEAD/local/live origin/main `38b51db885d398ea4b96cbb9fecbe78ea7d152b5`, 0/0; only the existing eight T2 files are changed. Re-read the real hook/Page/identity helper/test paths. Root cause: post-source scope mismatch rejected data and blocked Page consumption behind data/canAct, even when fresh qualification had conclusively removed the target Space. The old test incorrectly expected retry retention for this known loss.
- Added only feature-specific `handoffSpaceId` / `onHandoffSpaceLost` options to the existing hook. A successful qualification publication checks current request guard before notifying Page; Page verifies the exact target token and completed-read token, consumes once and clears old interaction state. Query/qualification failures do not emit loss; scope drift that still includes the target retains retry identity. No snapshot, fallback object or Event bridge.
- If confirmed loss rejects the source scope but other Spaces remain eligible, recover the current canonical module through at most one additional existing-reader pass and fresh post-read qualification. Never publish rows from the rejected scope. Continued drift/list failure remains a module retry error with the target already consumed; no retry loop or reopen. Confirmed zero eligible Spaces consumes and invokes the existing Hub exit once, including when a later read fails. Ordinary entry is unchanged; no new state layer, adapter/backend/dependency or T1 change.
- TDD RED: 19 pass / 3 fail reproduced post-source loss, zero eligibility and known pre-source loss with later list failure. Final focused **24/24**, relevant T1/T2/Important Date/navigation/session/Reminder/Home/Calendar/Event regression **255/255**, full Node **523/523** (no skips), build and diff-check PASS. Added loss/query-failure separation, disabled/membership loss with remaining canonical list, both zero-eligible boundaries, A1-loss vs B/A2, target-still-eligible drift and bounded recovery tests. Existing identity, CRUD/Reminder, late save/delete and no-reopen tests remain PASS. Tests use injected boundaries, not Production/browser acceptance.
- Correctness/complexity/security review of the local fix PASS: captured request identity, request guard before callbacks/after awaits, Page token check and existing App consume guard prevent stale consumption. Existing >500 kB warning only (718.93 kB JS / 207.01 kB gzip). Updated three governance docs to remove the current blocker; T2 is LOCAL IMPLEMENTATION / AUTOMATED PASS / READY FOR FINAL REVIEW, not CLOSED. T3/T4 NOT STARTED, Slice 3 IN PROGRESS. No commit/push/deploy, Production operation, authenticated session, debug UI, external project edit or direct secret read/printing. Next: rerun T2 final diff review / verification.

## 2026-10-03 — v0.1.18 Slice 3 T2 final diff review — BLOCKED / NO COMMIT

- Full eight-file final diff review found one consumption mismatch: fresh post-source qualification confirms the target Space is no longer eligible while another Space remains eligible, but `useImportantDates.ts` throws scope drift and retains the target. `important-date-handoff.test.ts` currently explicitly expects this retention. Confirmed eligibility loss must instead handle/clear the target; genuine query/qualification failures must retain retry identity. This is a final-review correctness blocker, not a test-run failure.
- Re-run results: T2 focused 16/16, relevant regression 247/247, full Node 515/515 (no skips), build and diff-check PASS; existing bundle warning remains. Passing tests do not certify the incorrect loss-consumption expectation. No business code/test fix, stage, commit, push, deployment or Production operation in this review task.
- Minimal next repair, after separate authorization: deliver request-scoped confirmed eligibility to the Page so the current exact target can be handled once even when source data is rejected; distinguish confirmed target-Space loss from read failure and scope drift that preserves target eligibility. Split the corresponding tests. Keep the existing no-eligible Hub exit, no fallback, latest-generation guard and canonical Sheet authority. T2 remains FINAL REVIEW BLOCKED; T3/T4 NOT STARTED.

## 2026-10-03 - v0.1.18 Slice 3 T2 — Important Date own-object handoff — LOCAL IMPLEMENTATION / AUTOMATED PASS / READY FOR REVIEW

- Initial repo-first baseline: clean `main = origin/main = live origin/main = 38b51db885d398ea4b96cbb9fecbe78ea7d152b5`, ahead/behind 0/0. T1 is reviewed, committed and REMOTE SYNCED; Slice 1/2 CLOSED / PASS, overall and Slice 3 IN PROGRESS. Read AGENTS/current docs/frozen spec and existing navigation/session, Page/Sheet/CRUD/Reminder tests; implementation stays inside the approved T2 boundary.
- App owns a feature-specific transient handoff containing only Space ID, Important Date ID and home/calendar origin, plus an existing request-guard token. No object/occurrence/draft enters handoff or persistent navigation. User generations, tab/ordinary-Hub entry/reset and no-eligible exit clear obsolete targets; consume retains only the return origin. App's current Calendar date/view/filter state and page-only session restore are unchanged. No Home/Calendar click entry was added.
- Existing Important Dates hook denies retained display/session data as handoff authority, performs fresh current-user/Space/module eligibility and complete canonical list reads, then rechecks eligibility before publish. The Page matches both Space and Important Date ID and opens the existing Sheet with that canonical row; existing create/edit/delete, Reminder preset/validation and Space explanation remain unchanged. Confirmed missing stays on a usable list with a notice; read/eligibility failure keeps retry identity and error without snapshot fallback; inaccessible target never falls back to Personal/another object; no eligible Space follows the existing Hub exit.
- Read token survives one-time identity consumption without retaining the target or causing reread/reopen. Read and mutation guards invalidate at new-target render, including before effect cleanup; A→B and A1→B→A2 with A1 last cannot overwrite the new canonical target. Late save/delete callbacks cannot disturb the new flow, and target change clears old delete-confirmation busy/error state. Close/save/delete and ordinary rerender do not consume/open again. Auth loss and unmount discard late replies; auth loss retains explicit login-state error.
- TDD RED covered missing handoff implementation and review-added late-save, delete-busy and auth-error masking failures; all corrected locally. Final focused **16/16 PASS**, related Important Date/T1 projection/navigation/session/Reminder/Home/Calendar/Event regression **247/247 PASS**, full `node --test tests/*.test.ts tests/*.test.js` **515/515 PASS**, no skips. TypeScript/Vite build and diff-check PASS; existing >500 kB warning remains (718.32 kB JS / 206.83 kB gzip), no code splitting. Tests exercise real hook/Page/Sheet handlers with injected React/data/auth boundaries; they do not claim live backend or authenticated acceptance.
- Scoped correctness/readability/architecture/security/performance review completed. Reused request guard, canonical module reader/eligibility, sameModuleScope, existing navigation and Sheet/CRUD; no extra icon extraction, generic framework/store/cache, second authority, hidden Event/Event bridge, schema/migration/SQL/RPC/Realtime/dependency or unrelated refactor. Event and T1 production files, ImportantDateSheet and navigation remain unchanged. Three governance docs updated; no external project files, direct secret inspection/printing, Production query/write/provider calls, authenticated browser operation, commit/push or deployment.
- T2 stops at review boundary; T3/T4 NOT STARTED. No meaningful independent authenticated Home/Calendar click entry exists yet, so manual acceptance belongs with T3/T4 integration after the existing environment alignment gate, performed by the user. No debug UI was created. Next: review T2's local diff and results; Git and T3 require separate authorization.

## 2026-10-03 - v0.1.18 Slice 3 T1 — Important Date query / pure derivation foundation — CLOSED / LOCAL AUTOMATED PASS

- Repo-first baseline: clean `main = origin/main = live origin/main = 77cdbae863344da88e98ca1992ae71984d82f427`, ahead/behind 0/0. Reviewed AGENTS, current project docs, frozen v0.1.18 spec and Home/Calendar/Important Date code/tests. Slice 1/2 remain CLOSED / PASS; Slice 3 is now IN PROGRESS, with T2/T3/T4 NOT STARTED.
- Extended only the existing Important Date adapter: Home reads all eligible annual sources through exact-count stable-ID pages of 500, plus each eligible Space's civil-date `>= today` non-repeat first three ordered by year/month/day/id. Calendar intersects explicit display IDs with fresh eligible Spaces and uses one candidate stream per Space, bounded by the visible civil range; at most four OR branches cover non-repeat, partial first/last years and any full interior years. Canonical resolver supplies the non-leap Feb29 candidate fallback. No history-wide non-repeat read, global limit-three shortcut or limit-before-projection.
- New feature-specific pure projection delegates all date rules to the existing resolver and Home grouping/presentation. Occurrences carry only canonical IDs, resolved civil date, name/Emoji and (Home only) presentation text. Calendar supports actual today/week/42-cell month ranges, historical non-repeat and multi-year annual ranges; future anchors produce nothing early. Event leap-day skip remains unchanged. Stable identity is Space + Important Date + resolved occurrence date; no full source retained for editing.
- New unmounted `useImportantDateProjection` keeps explicit loading/success/error and lightweight view only. Reuses request guard; user/scope/filter/range keys plus context generation suppress old responses, including A→B→A before effect cleanup. Inputs are snapshotted before awaits. Focus/online/visible reread and auth invalidation are bounded local lifecycle; no DB Realtime. Every reader rechecks canonical eligibility after sources finish and rejects changed membership/module scope. Query/null/count drift/truncation/duplicate/wrong-Space/error results never become confirmed empty. Home's explicit today/midnight input remains a future T3 caller responsibility.
- TDD RED recorded for missing pure module, missing readers and missing hook. Final three focused suites **24/24 PASS**; relevant existing/new Node regression **127/127 PASS**; full `node --test tests/*.test.ts tests/*.test.js` **499/499 PASS**, no skips. `npm run build` (TypeScript + Vite) and `git diff --check` PASS; existing >500 kB warning only. Actual installed Supabase client requests are intercepted locally and checked as GET-only PostgREST queries; hook tests inject only React/reader/auth boundaries. No live backend claim is inferred from mocks.
- Correctness/readability/architecture/security/performance and scoped diff review completed without a required finding. Reused canonical resolver/grouping, completeRows, eligibility reader, sameModuleScope and request guard; no generic framework/store/cache/source registry, hidden Event, occurrence persistence, schema/RPC/backend/dependency changes, UI/navigation or App refactor. Existing CRUD, Reminder Slice 2 and Event production files are unchanged.
- User implementation-report review and final nine-file diff review PASS; T1 CLOSED / LOCAL AUTOMATED PASS. Added the exact A1 → B → A2 → A1-last reply test: A2 remains authoritative; production code required no correction. No push/deployment or authenticated/device acceptance. No Production queries/writes/provider calls, logged-in session operation or external project edit; no secrets directly inspected or printed. Updated PROJECT_STATE/TESTING with the current foundation-only boundary. Next: separately authorize T2 own-object handoff implementation; Home/Calendar UI acceptance and 375/320px checks belong to later consumers, after the existing backend alignment gate.

## 2026-10-02 - v0.1.18 Slice 2 — Date-level Push Reminder — CLOSED / PASS

- T1 due/occurrence adapter, T2A ledger/candidate/reminder-aware CRUD, T2B claim/pre-send revalidation, T3 integrated send-reminders and T4 Reminder UI: CLOSED / PASS. T2A/T2B exact Production patches were each applied once and independently passed read-only postflight; integrated sender remains ACTIVE v3 / verify_jwt=false with the original single once-per-minute scheduler unchanged.
- T4 local implementation/authenticated acceptance PASS. Exact frontend `5222b432528bfc60e6fd0a311382b0def94dcef0` reached Vercel Production deployment success; public root/current JS/CSS returned HTTP 200 and contained the T4 reminder-aware UI/mobile polish. User now confirms real Production / installed PWA Push E2E PASS: current Shared members received once, no duplicates, no-reminder objects did not send. This acceptance is user-reported, not inferred from catalog, automated tests or Git state.
- Slice 2 formally CLOSED / PASS; overall v0.1.18 remains IN PROGRESS. Important Date active-view Realtime remains deferred/non-blocking. Next business action is Slice 3 Home / Calendar projection READ-ONLY implementation gate, not implementation. Governance closeout only updates PROJECT_STATE/DEVLOG/TESTING; no business code, SQL, Edge, scheduler, dependencies or Production operation.

## 2026-10-02 - v0.1.18 Slice 2 T4 — bounded mobile polish / frontend rollout

- User reports authenticated local acceptance 1–4 PASS; real Push E2E remains pending Production/PWA. Only repeat/reminder native select presentation changes: reuse installed lucide ChevronDown and existing Tasks/Lists pattern (appearance-none, right-3 = 12px inset, pr-10 = 40px text padding); options, values, handlers, RPC and backend unchanged. UI/flow 22/22, full Node 475/475, build and diff-check PASS; isolated actual Sheet/built CSS 375/320px create/edit geometry PASS. No new dependency, framework, global style or unrelated module change. Frontend commit/push explicitly authorized; Project-State-Review: updated. Next business checkpoint is exact Vercel rollout evidence then user-run Production/PWA natural Push E2E, not Slice 2 closeout.

## 2026-10-02 - v0.1.18 Slice 2 T4 — Reminder UI — LOCAL READY FOR AUTH ACCEPTANCE

- Repo-first verified clean main = live origin/main = `ea4f16372f47c93478af25c1ed4dd8586329a2fa`, 0/0; reviewed AGENTS/current rollout facts/spec and existing Sheet → Page → confirmed RPC/canonical reread. Applied the approved narrow T4 scope with TDD/frontend/security/complexity/Git review.
- Existing Sheet adds one labeled, busy-disabled reminder select using `allDayReminderOptions` and the existing all-day default. New draft starts at 当天08:00; edits initialize from the saved value, including historical null → 不提醒. Shared copy clarifies the object-level setting; immutable edit Space and existing dialog/mobile layout remain. No new preference/timezone/state system.
- Draft validation admits only existing all-day options. Sheet explicitly sends reminder to deployed create/update overloads; legacy callers omitting it still use old signatures (create off, update preserve). No failure-triggered fallback. Confirmed return checks preset/content/identity/timezone; pre-mutation canonical read compares raw schedule marker, cosmetic return preserves its microseconds. No JS Date marker rebuilding or marker/timezone/Space write payload on edit. Page still detects browser IANA zone only at creation and rereads canonical rows after success/error.
- TDD RED: baseline focused UI/data/flow run 24 pass / 10 fail on missing UI/payload/marker guards; GREEN: focused regressions 151/151, full Node 475/475, build (tsc + Vite) and diff-check PASS. Existing >500 kB chunk warning remains. SSR/injected actual handlers cover defaults/null, all presets/timezone payload, Shared canonical reread, invalid/missing capability/error, old CRUD, stale marker and cosmetic preservation.
- Isolated non-network SSR fixture + built CSS checked in existing headless Chrome with explicit 375/320px viewport: create/edit geometry 4/4 PASS, no overlapping controls or document/form horizontal overflow; screenshots inspected, 320px edit buttons wrap. Initial Chrome CLI viewport/exit attempt timed out, so only explicit CDP metrics results count as geometry evidence. Temporary fixtures/profiles stay outside the repo; no dependency install or authenticated browser automation.
- Acceptance alignment gate PASS: local Vite and built frontend target the linked Production project on fixed 5175; fresh read_only=true catalog SELECT/metadata GET confirm exact reminder-aware RPC bodies/ACL, old signatures, foundation/ledger capability and ACTIVE v3 / verify_jwt=false with unchanged scheduler. Credentials were consumed only inside the existing access process, never printed/persisted; Vite loaded existing environment normally, no direct .env inspection or edit.
- `V018_SLICE2_T4_LOCAL_READY_FOR_AUTH_ACCEPTANCE`; T4 implementation local PASS, Slice 2 not CLOSED / PASS, overall IN PROGRESS. Next is user-run authenticated local acceptance and real future-due Push; frontend/publication remains unreleased. No SQL/Edge/scheduler/ledger/claim/Home/Calendar/Realtime/dependency or Production write, no push/deploy. Updated PROJECT_STATE/TESTING; local commit authorized, carrying Project-State-Review: updated.

## 2026-10-02 - v0.1.18 Slice 2 Production backend rollout — READY FOR UI

- Completed separately authorized rollout in the reviewed order: exact T2A capability patch → exact T2B claim/check patch → integrated `send-reminders`. Each SQL patch was applied verbatim once and independently verified read-only; neither patch was replayed. Patch hashes and exact catalog/ACL evidence are recorded in TESTING.
- Edge source/import graph matches implementation commit `92786b200671d4eabe082f92e70071ea121f42ba`; full cached production Deno check PASS. Existing Keychain authentication was consumed in process without printing or persisting credentials. One Management API source deployment returned HTTP 201 / version 3; immediate independent read and final artifact check confirmed ACTIVE v3, `verify_jwt=false`, correct entry/import map and unchanged other Functions. No CLI repair/install, source edit, retry or rollback.
- READ-ONLY postflight PASS: T2A/T2B catalog/RPC/ACL, old Event claim contracts, historical 12 ledger rows and business fingerprints preserved; no FK/policy/Realtime additions, stuck claims, duplicate identities, failed rows or subscription retirement. Existing single active once-per-minute scheduler and command/config/120000ms timeout remained unchanged. Two post-deployment natural Cron/HTTP runs succeeded / 200 / completed with no scan/runtime/finalize errors.
- `V018_SLICE2_BACKEND_READY_FOR_UI`; overall v0.1.18 remains IN PROGRESS. T4 UI and Slice 3 are not started; Reminder UI/publication remain closed. Observation had no due delivery tasks, so actual Important Date Push remains user acceptance after the Reminder UI gate, not a claimed live send test.
- Governance closeout synchronizes PROJECT_STATE, DEVLOG and TESTING only, using the confirmed rollout evidence. No business code, SQL, Edge, scheduler, dependency, Production operation, credential access or external project edit in this docs-only task. Next Action is T4 Reminder UI gate / implementation; no clear blocker. Earlier local implementation entries below describe their own checkpoints.

## 2026-10-02 - v0.1.18 Slice 2 T3 — Important Date sender integration — CLOSED / PASS

- Repo-first verified `main = live origin/main = 5210dc6d94f45dc5f5bae96ed6133a9346c46d7e`, 0/0, clean with live `git ls-remote`; reviewed AGENTS/current facts/canonical spec and existing scheduler, pagination, due, claim, sender/finalize and T1–T2B contracts. Followed the approved explicit source branch with TDD/incremental implementation, security, complexity and Git review.
- Important Date candidate RPC now feeds the existing 100-row keyset scanner/1001st-row probe; strict transport/field validation rejects incomplete results without rebuilding the raw marker. T1 bounded occurrence/due projection and existing precise newly-past marker check feed a distinct Important Date delivery task; current Space memberships and existing active-subscription deduplication/filtering supply recipients. No fabricated Event or source registry/framework.
- All three candidate scans and recurring exception pagination finish before any claim/send; overflow returns existing 409 diagnostics, malformed/incomplete scans fail the whole run. Corrected old Event/exception `data=null` empty-page fallback and reused the existing strict page check for exceptions, without changing successful query semantics. Existing per-source 1000 scan caps remain; all sources share one chronological selection of 50 tasks, five workers and 95-second pre-claim cutoff. Async tag completion does not guarantee provider/claim dispatch order within the five workers; selection order and shared budget are deterministic.
- Wired T2B claim and claimed-ledger pre-send check through the same service client. Check runs immediately before the provider inside the existing send/finalize try block; rejection/exception blocks Push and finalizes `failed/unexpected_task_error`. Existing sender, provider codes, 404/410 retirement, finalize failure accounting and no-retry behavior remain. Important Date opaque tag hashes `important-date:<id>`, occurrence date and canonical due; ordinary/recurring Event tag inputs stay unchanged. Push opens `/` with the existing title and source name as body.
- RED confirmed new mixed/entrypoint/candidate-boundary tests before implementation. Final mixed-source suite 18/18 and intercepted-fetch entrypoint 1/1 PASS; full Node 465/465 PASS. Deno checked suites 43/43 and existing Event runtime suites 48/48 (`--no-check` for pre-existing legacy test typing) PASS; cached full Edge entrypoint Deno check, build and diff-check PASS. Existing bundle warning remains non-blocking; no dependency installation or lock/config changes. A temporary differential import of exact baseline orchestration passes 15/15 ordinary/recurring comparisons across normal, reject/fail, retirement/finalize, eligibility/cutoff and override/delete/split cases, including exact diagnostics/claim/due/tag/payload.
- Complexity/security/diff review PASS: three production modules changed, one explicit closed task union, existing recipient/filter/selection/worker/finalize flow reused; no scheduler, SQL/schema/ledger, UI, new timezone engine, lease/retry/queue or second worker. T1 projection, due/timezone helpers, recurring projection and Web Push sender remain byte-identical. Concurrent-run orchestration uses a shared atomic ledger stub; authoritative actual PostgreSQL uniqueness/post-lock races remain the T2B disposable evidence, not a new real-provider test.
- T3 local `CLOSED / PASS`; no implementation blocker before backend rollout gate. Next is read-only rollout/capability planning, then separately authorized T2A → T2B SQL → new `send-reminders` Edge rollout/postflight. Deploying Edge before its RPCs would safely abort all sources, so that order is required. Target backend capability, automatic/device acceptance and T4 UI remain pending; Slice 2 backend NOT READY and Reminder publication closed. No Production query/write, real provider send, authenticated session, external project edit, deployment or push. PROJECT_STATE/TESTING updated; user-authorized local commit carries `Project-State-Review: updated`.

## 2026-10-02 - v0.1.18 Slice 2 T2B — Important Date claim / pre-send revalidation — CLOSED / PASS

- Repo-first verified clean `main = live origin/main = 5d5cfdcaf2636160d39c6fca23b2a8e7b1cdc79d`, 0/0 with live `git ls-remote`; reviewed AGENTS, current facts, canonical spec, T2A and existing claim/finalize contracts. New Node module absence and frozen-baseline SQL claim absence were confirmed RED before implementation.
- Added two service-role-only, pinned-search-path SECURITY DEFINER RPCs: `claim_important_date_reminder_delivery(uuid,date,uuid,uuid,timestamptz,text,timestamptz)` and `check_important_date_reminder_delivery(uuid,text,timestamptz)`. Claim uses advisory → Space → Important Date row locks; check follows that order then rereads/locks the claimed ledger row. Both fetch `clock_timestamp()` after all validation lock waits and revalidate module/current member/owned active subscription/source/preset/raw marker/occurrence/inclusive ten-minute grace. Duplicate claim keeps the existing unique conflict target and returns null.
- One private Important Date predicate shares eligibility between these two RPCs. Its civil occurrence membership validation is checked against the canonical resolver; it neither discovers/project occurrences nor computes UTC due. Canonical UTC due remains T1's trusted service-side calculation, matching the existing Event claim boundary. Cosmetic name/emoji edits retain marker and identity. Ledger, candidate RPC, old functions and deployed Slice 1 patch remain unchanged; new guarded transactional forward patch is separate.
- Added an unwired source-specific RPC adapter: marker strings round-trip without JS Date conversion; pre-send proceeds only on exact boolean true, and false/error/exception throw a controlled error before provider dispatch. Test-only injection into unchanged orchestration proves zero provider calls and existing `failed/unexpected_task_error` finalization. No production sender wiring or new failure/retry/lease semantics.
- Disposable fresh/5d5cfdc upgrade PASS: full public catalog/ACL parity, all historical ledger rows and pre-existing public function definitions/ACLs unchanged, atomic drift/replay rejection; each path passes 16 SQL files / 881 assertions (47 new + 834 existing), 144 canonical occurrence parity cases and 32 real observed lock waits. Covers both claim and pre-send disable/leave/remove/source or Space delete/schedule or preset edits/subscription disable/delete, cosmetic acceptance, expiry after advisory/Space/source/ledger waits, grace expiry, future due becoming current, duplicate concurrent claim and concurrent failed finalization.
- Focused Node 128/128, full Node 445/445, scoped Deno check, build, Python AST syntax and diff-check PASS. Five-axis complexity/security/diff review PASS: no Event regression, new table/persistence, generic framework, second timezone system, queue or dependency. Existing bundle warning is non-blocking. Local test databases were removed by the harness.
- T2B local `CLOSED / PASS`; no prerequisite blocker for T3. Next is separately authorized integration into the existing sender with shared scan/task/time budgets and the pre-send guard inside existing failed/finalize handling. Reminder UI/publication remains closed; T2A/T2B SQL patches are NOT APPLIED to Production and Slice 2 backend is not ready. No Production query/write, authenticated session, external project edit, deployment or push. Updated PROJECT_STATE/TESTING; local commit is authorized and carries `Project-State-Review: updated`.

## 2026-10-01 - v0.1.18 Slice 2 T2A — Important Date reminder DB capability — CLOSED / PASS

- Repo-first verified clean `main = live origin/main = ead7a211990f477265a3bc1a6b857a3ddec42ec0`, 0/0 using `git ls-remote`, plus AGENTS/current facts/spec and existing Reminder contracts. Applied the approved T2A scope only, using TDD/incremental implementation and security/code-quality/Git review workflows.
- Extended the existing ledger with nullable `event_id`, nullable UUID `important_date_id`, exactly-one-source and Important Date occurrence-required checks. The same named NULLS NOT DISTINCT unique key now covers `(event_id,important_date_id,occurrence_date,subscription_id,due_at)`. No FK/cascade, source registry or new ledger. Old ordinary/recurring rows and claim definitions remain unchanged.
- Added service-role-only `list_important_date_reminder_candidates(uuid,integer)` with ten explicit output columns, enabled-module/nonnull-preset filtering, UUID keyset order and required 1–100 page limit. No direct service-role Important Date table access. Added required-argument reminder-aware create/update overloads, authenticated-only, reusing Slice 1 locks/constraints/marker trigger. Old create remains off; old update retains its preset. No UI caller changes or historical reminder enablement.
- Shipped one transactional, guarded forward patch; Slice 1 deployed patch hash remains `f9f61bb50b6cb7222a6ec781fc4c6e687397e0e99a47888de6c0105f17a19de2`. Canonical bootstrap now includes the already-deployed ledger ACL correction in its revoke/grant pair, eliminating the need to supplement fresh schema with that historical correction; the T2A upgrade patch does not alter existing ACLs.
- RED confirmed against the frozen baseline before implementation. Final disposable fresh/upgrade full public catalog/ACL parity, four historical ordinary/recurring ledger rows (claimed/sent/failed and microseconds), unchanged old claims/CRUD/marker functions, and atomic incompatible-baseline/replay rejection PASS. Both paths pass 15 SQL files / 834 assertions each, including T2A 65 and existing 769. Actual RPC 1000/1001 keyset pages pass the unchanged scanner, retaining six-digit raw JSON marker precision. Node paging anomalies fail explicitly.
- Focused Node 134/134, full Node 442/442, build, Python source syntax and diff-check PASS. Existing bundle warning remains non-blocking. Five-axis complexity/diff review found no unresolved correctness/security/scope issue: no new private framework, projection storage, timezone system, Event behavior change or unused persistence field.
- T2A is local `CLOSED / PASS`; no blocker before T2B. Next is separately authorized source-specific claim/pre-send revalidation. Reminder publication remains closed. No Important Date claim/send/orchestration/UI, Production query/write, dependency installation, authenticated session, external project edit, deploy or push. Updated PROJECT_STATE current facts; user-authorized local commit carries `Project-State-Review: updated`.

## 2026-10-01 - v0.1.18 Slice 2 T1 — civil-date due / bounded occurrence adapter — CLOSED / PASS

- Started from the approved clean `main = origin/main = 3c003ca3a68458ee50565c17a131069100e924c7`, ahead/behind 0/0. Implemented T1 only: extracted `calculateAllDayReminderDue` in the existing shared due module; the ordinary/recurring Event calculator delegates its all-day branch to it. Added the small pure `send-reminders/important-dates.ts` adapter, reusing `resolveImportantDateOccurrence` and the existing timezone conversion.
- Discovery considers the local dates at both ends of the ten-minute grace window plus adjacent civil dates, resolves at most two target years per source, and filters by the exact inclusive UTC due window. This retains skipped-day/midnight and New Year occurrences, keeps independent colliding identities, respects annual start/fallback and non-repeat rules, and excludes large future years before timestamp conversion. Null presets emit nothing. No fabricated Event, database read, persistent projection or generic framework.
- TDD: froze old all-day Event outputs before extraction (10/10), then confirmed new adapter suite RED with the module absent; final adapter/helper tests 12/12 PASS. Focused date/timezone/ordinary/recurring/orchestration/schema regressions 120/120; full Node 437/437; T1 Deno check, build and diff-check PASS. Temporary differential check against the exact baseline calculator passed 1,280/1,280 inputs. Details and commands are in TESTING.
- Complexity/diff review using `code-review-and-quality` found no unresolved T1 correctness or scope issue. Raw source marker is retained unchanged; projection is not membership/module/subscription or newly-past eligibility. Those gates remain T2/T3 work. Existing Event preset/due/error outputs in the supported contract remain unchanged; no timezone engine change or new dependency.
- T1 is `CLOSED / PASS`; Slice 2 and v0.1.18 remain IN PROGRESS. T2 backend/ledger/claim is next, not started. No SQL/schema/ledger/claim/orchestration/UI, Production, external-project, authenticated-session, deploy or push operation. User authorized a local commit only; PROJECT_STATE reviewed/updated and commit carries `Project-State-Review: updated`.

## 2026-10-01 - v0.1.18 Slice 1 authenticated and Production acceptance — CLOSED / PASS

- User reports authenticated Important Dates CRUD, permissions, date rules and module toggle acceptance **PASS**; public Production alias confirmation and real-device annual layout acceptance **PASS**.
- Device layout: 375px **PASS**; at 320px only buttons wrap, with no overlap, clipping or horizontal overflow. No additional 320px scope.
- Shared edits from another member appear after re-entry canonical reread, not immediately in the continuously open view. This matches frozen Slice 1 no-Realtime behavior; active-view Realtime refresh stays deferred and is not a blocker.
- Slice 1 is **CLOSED / PASS**; v0.1.18 remains **IN PROGRESS**. Next Action: v0.1.18 Slice 2 — Date-level Push Reminder. Governance closeout only; no business code/SQL, Production write, deployment operation or authenticated UI operation by Codex.



## 2026-10-01 - v0.1.18 annual mobile layout follow-up accepted

- Recorded user layout results: **375px PASS**; at **320px**, only action buttons wrap, without overlap, clipping, or horizontal overflow. No added 320px button layout scope. Existing weighted annual row fix commit `73291a18c9683807b8d8009e1f963d509618b7a5` remains unchanged.
- User authorized normal push after Project State Push Gate. Next Action is user Production layout recheck after this commit reaches a successful Vercel Production deployment; exact public alias-to-deployment mapping remains a manual confirmation gate. No code, SQL, Production write, or authenticated UI operation in this release follow-up.


## 2026-10-01 - v0.1.18 Slice 1 acceptance bounded fix — annual mobile form

- User reported narrow-phone misalignment of “开始年份（可选） / 月 / 日”. The annual date-field grid now places the year across both mobile columns with month/day beneath, restores three equal columns from `sm`, and gives numeric inputs block layout plus `min-w-0`; non-repeat retains its three-column grid. Existing two-column/width-constrained form patterns are reused; only layout classes changed.
- Added an SSR responsive-layout regression for annual and non-repeat rendering: RED before the fix, GREEN after. Focused Important Date suites **50/50**, complete Node suite **424/424**, `npm run build`, and `git diff --check` PASS. Existing >500 kB chunk warning remains; SSR checks layout contracts, not real-device geometry. User mobile/desktop visual recheck of the correction is pending.
- Actual user feedback: another Shared member's edit does not immediately refresh the continuously open Important Dates view; re-entry canonical reread works. This matches frozen Slice 1 no-Realtime semantics (spec §12). Active-view Realtime refresh is a **deferred future enhancement**, with no subscription/polling implementation in this fix.
- Slice 1 acceptance remains **IN PROGRESS / partial feedback**; no claim of full authenticated/device acceptance or exact Production alias mapping. Backend READY evidence remains unchanged. Date rules, CRUD/RLS, Reminder and Home/Calendar are unchanged; no dependencies, Production writes or authenticated UI driven by Codex. User authorized a local commit only; frontend release needs separate authorization.


## 2026-10-01 - v0.1.18 Slice 1 frontend release gate — docs review

- Reviewed the three backend rollout records against the verified exact-patch/postflight evidence. Backend remains `V018_SLICE1_BACKEND_READY`; Tasks 1–4 PASS, Slice 1 IN PROGRESS, Slices 2–3 NOT STARTED.
- Replaced temporary push/deployment assertions in active PROJECT_STATE with durable evidence gates: exact-main Production deployment and READY backend target must be proven before user-run authenticated Slice 1 acceptance. Historical backend checkpoint records remain unchanged.
- User authorized a separate docs-only commit and normal push of local commits; Task 4 feature commit remains intact. Docs verification uses `git diff --check` and Project State Push Gate; deployment proof is read-only, without extra SQL or authenticated UI.


## 2026-10-01 - v0.1.18 Slice 1 Production backend rollout — BACKEND READY

- User explicitly authorized one Production write: exact Task 2 Important Dates foundation patch, SHA-256 `f9f61bb50b6cb7222a6ec781fc4c6e687397e0e99a47888de6c0105f17a19de2`. Fresh gate confirmed clean `main` at `6a5ec3dbad247a697d456450936d7b8748ae20b4`, ahead 1/behind 0, immutable patch bytes, actual linked/public/local target alignment and exact Production predecessor with zero module rows/no partial objects.
- Applied once through the linked Management database-query endpoint, retaining the patch's original transactional bytes; HTTP 201. Existing CLI credential stayed in process memory. No retry, schema replay, additional mutation SQL, cleanup, historical patch edit, module auto-enable or fixture creation. Immediate independent READ-ONLY postflight confirmed persistent new objects.
- Postflight PASS: table/14 columns/10 validated constraints/2 indexes/3 triggers, member SELECT-only RLS/ACL, three authenticated-only CRUD RPCs, private lock/trigger helper ACL, exact hardened function bodies, owner-only Important Dates toggle allowlist/lock extension. Date rows and Important Dates module rows remain 0; no Reminder enablement/publication or Realtime addition.
- Structural regression PASS: pre-existing 14 tables, 61 function signatures, 27 policies and their columns/defaults/ACL/constraints/indexes/triggers/publication match the pre-write catalog exactly. Existing module constraints, default ACL and role flags unchanged. Prior Task 2 disposable SQL/concurrency evidence remains applicable; no write-based Production test or authenticated acceptance was run. Full evidence in TESTING.
- `V018_SLICE1_BACKEND_READY`; Tasks 1–4 automatic verification remains PASS, Slice 1 IN PROGRESS. Next Action = Task 4 frontend push/deployment gate. Updated TESTING/DEVLOG/PROJECT_STATE and ran docs-only diff check. No frontend/code/schema-file, dependency, external-project or .env change, secret output/persistence, Git commit/push, deploy or logged-in UI operation belongs to this rollout checkpoint. Git/deployment and user-run acceptance remain separately authorized work.


## 2026-10-01 - v0.1.18 Slice 1 Task 4 — bounded entry/navigation integration — PASS

- Started from clean `main`, HEAD/origin/main `f4f9c04c312d9018cea5a383b0219e048740ae69`, 0/0; user authorized Task 4 implementation and local commit only.
- Added fourth independent session module availability/Hub card, owner-only Space toggle with canonical reread/request guard, one strict user-scoped navigation page/restore path, bounded App mounting and safe same-session Important Dates display retention. Unknown/pending/changed scope blocks actions; confirmed no eligible Space returns Hub. Module-owned foreground/retry/mutation rejection reads revalidate eligibility; ordinary entry uses a valid scope read hint to avoid duplicate Space/module discovery while rereading complete canonical Dates. No persistent business cache or router.
- Reused Task 3 page/Sheet, RPC-only CRUD and Task 1 pure-date contract; only page/hook entry boundaries and an optional read hint were extended. No CRUD/date rule/RLS change. Shared Space delete text now includes 日程、任务、回顾、清单和重要日 in both confirmations; lifecycle behavior/RPCs are unchanged.
- Focused **84/84**, full Node **423/423** (13 additional tests), build and diff-check **PASS**; focused entry tests started RED. Existing bundle warning remains. Owner/member toggle, canonical read failure/stale reply, strict session identity, re-entry view/filter/Past, unknown/lost scope, no eligible fallback and old module regressions are covered. Quality/security/scope self-review found no unresolved blocker; details and manual acceptance limits are in TESTING.
- Updated TESTING/DEVLOG/PROJECT_STATE. No SQL/backend/Edge Function, projections, Reminder UI/sender/claim/ledger, Task Reminder, Realtime, dependencies or external project file changes; no real secrets/.env were directly read or printed. No push, deployment, Production write or authenticated/device session occurred in this checkpoint.
- `V018_SLICE1_TASK4_PASS`; Tasks 1–4 PASS, Slice 1 remains IN PROGRESS. Next Action is Slice 1 integrated acceptance / rollout gate with actual backend alignment before user-run authenticated acceptance. Current version/status/Next Action/Blockers/Version Index/Deployment freshness reviewed for the local commit, `Project-State-Review: updated`; no new Version Index entry. No push means post-push review is not applicable.

## 2026-10-01 - v0.1.18 Slice 1 Task 3 — Important Dates module core — LOCAL PASS

- Baseline clean `main`, HEAD/origin/main `205175d8aed0a722ba68b1afcb8b63c21f5b744d`, 0/0. User authorized this bounded implementation and local commit, without push/deployment/Production writes.
- Added canonical Important Date type, dedicated adapter and presentation/target helpers, standalone module page, editor/confirmed hard-delete Sheet and module-owned guarded rereads. The adapter calls only frozen Task 2 CRUD RPCs and validates user, current membership/module, canonical content and immutable object/Space/audit/timezone identity. Shared creator is audit only. Complete stable pagination rejects incomplete/inconsistent data; delete verifies canonical absence.
- All-Space create preselects Personal; specific eligible Space preselects that exact Space. An open Sheet owns its target independently, requires explicit changes, blocks invalid/disabled/removed targets without fallback, and never migrates an existing object. Date display reuses Task 1 unchanged for future anchor, Feb29 fallback, Day 1, anniversaries and non-repeat Past (collapsed by default). No Reminder controls are exposed.
- Bounded entry, successful mutation, focus/reconnect/visibility, local module revision, retry and civil-midnight rereads use existing request guards. Confirmed eligibility loss clears affected data; ordinary read failure is retryable and does not invent empty success. Auth loss clears rows/drafts; stale read/mutation completions are ignored. No Realtime or polling.
- Focused **53/53**, full Node **410/410**, build and diff-check **PASS**; 21 new tests include real hook/component-handler execution with injected I/O and SSR render checks. Existing bundle warning remains non-blocking. Correctness/simplicity/architecture/security/performance self-review found no unresolved blocker; detail and limitations are in TESTING.
- Changed business frontend/types/tests and TESTING/DEVLOG/PROJECT_STATE only; no App/ModuleHub/navigation, projections, SQL/backend, Event engine, Reminder sender/claim/ledger, Task Reminder, dependencies or external project edits. No .env/real secrets were directly read or printed. No authenticated/device/manual acceptance, push, deployment or Production operation occurred.
- Task 3 = `PASS` / `V018_SLICE1_TASK3_PASS`; Slice 1 remains in progress, Next Action = Task 4. Reviewed Current version/status/Next Action/Blockers/Version Index/Deployment for the authorized local commit; `Project-State-Review: updated`. Post-push freshness review is not applicable because no push occurs.

## 2026-10-01 - v0.1.18 Slice 1 Task 2 — Canonical database foundation — LOCAL PASS

- Started from clean `main`, HEAD/origin/main `012d151ff9c1ee5ebbd703f6538bc1de40d5820c`, with explicit Task 2 implementation and local-commit authorization. Added one canonical Important Dates table, date/identity/schedule guards, member SELECT RLS, restricted ACL and three authenticated CRUD RPCs; creator is audit only. Space advisory → Space row → object row locks revalidate current membership, module enablement and immutable target after waits. Owner toggle extends only the existing allowlist/lock path.
- Updated bootstrap and added one guarded transactional forward patch; no historical patch edits, backfill, automatic module enablement, derived date persistence or Production action. Reminder fields prepare the frozen Slice 2 contract, but create always stores null and current CRUD cannot publish reminders. Space deletion retains the existing FK/lifecycle behavior.
- New assertions were first RED against the absent baseline table. Both disposable bootstrap/upgrade paths now pass 86 Important Dates SQL assertions, 1,596 date-core constraint comparisons, 19 observed lock races, all 681 existing SQL assertions and existing Review/Lists/lifecycle concurrency 4/17/9. Full public schema/ACL parity, atomic drift/replay rejection and fourteen unchanged legacy table fingerprints PASS. Fixture setup includes the previously applied Reminder ACL correction under broad defaults; the historical bootstrap omission was not changed. Details and commands: [Testing](./TESTING.md).
- Full Node 389/389, build, Python syntax and diff-check PASS; existing bundle warning remains non-blocking. Scope/security/quality self-review found no unresolved blocker. No frontend/Event engine/Reminder runtime/ledger, dependency, external project file or secret change; no real secret/.env read or printing. Only disposable local DBs were used, and all were removed after testing.
- Project State records Tasks 1–2 PASS and Slice 1 IN PROGRESS; next is Task 3 Important Dates module core. Project State freshness fields were reviewed before the authorized local commit, with `Project-State-Review: updated`. No push/deployment/Production write is authorized or performed; authenticated/manual acceptance has not begun.

## 2026-09-30 - v0.1.18 Slice 1 Task 1 — Pure-date contract — PASS

- Started from clean `main`, HEAD/local origin/main `986c9b1ca3251d19d030148c16200b0ab76caebd`, after the repo-first `SLICE1_IMPLEMENTATION_READY` gate and explicit Task 1 implementation/local-commit authorization. Task 2 and Production/Git push/deployment remain separately authorized work.
- Added one dependency-free browser/Edge-compatible date core with four pure APIs and typed display data; Gregorian ordinal arithmetic preserves civil days, anchor eligibility, Feb 29 fallback, Day 1 and real anniversary semantics. No rule duplication, Event recurrence change, database, page, navigation, Reminder delivery or projection implementation.
- Added focused tests first (RED: missing shared module), then implementation (GREEN). Important Date 15/15, focused date/Event regression 75/75, full Node 389/389, build, Deno check and diff-check PASS; detailed cases/commands are in [Testing](./TESTING.md). Existing bundle warning remains non-blocking. No authenticated/device or Production acceptance is claimed.
- Added the shared file to existing app TypeScript checking and updated dashboard state to `DESIGN FROZEN / SLICE 1 IN PROGRESS`, Task 1 PASS; next is Task 2 canonical database foundation. No dependencies, external project files, schema/patches, secrets, deploy, Production write or push changed. Local commit is authorized; no push is authorized.

## 2026-09-30 - v0.1.18 重要日 — DESIGN FROZEN / IMPLEMENTATION PLANNING

- User formally approved the completed `IMPORTANT_DATES_DESIGN_FREEZE_READY` audit and established v0.1.18. Revalidated clean `main`, HEAD/local origin/main/live remote main `5895229d7e9632ede7ec50da4d3acb0191a8679c` and the referenced module, date, projection, reminder/ledger and lifecycle source/schema; no drift from the audit. v0.1.17 remains `CLOSED / PASS`.
- Added [canonical specification](./v0.1.18_IMPORTANT_DATES_SPEC.md) and synchronized governance responsibilities. Three additional frozen boundaries: no annual occurrence before canonical start date; no Reminder UI/publication before complete Slice 2 capability/test gate; bounded Shared Space permanent-delete copy correction in Slice 1, without lifecycle/RPC semantics changes. Planned Slices: core object flow, date-level Push, Home/Calendar projections; all `NOT STARTED`.
- Task due-date Push remains a separate future backlog; Shared without assignee recipient stays unresolved. No business implementation, React/TypeScript/SQL/migration/Edge Function/dependency/external-project change, Production write, deployment, push or authenticated session belongs to this round. No .env or real secret values were read/printed.
- Docs-only verification: `git diff --check`, canonical/governance consistency and docs-only scope review all `PASS`; exactly six docs changed, one approved numeric Version Index addition, legacy entries unchanged, links valid, and referenced business/schema files unchanged. No build or feature tests are required/claimed. Next: v0.1.18 Slice 1 minimal task planning / implementation gate; business implementation and Production/Git/deployment actions need their respective explicit authorization.

## 2026-09-30 - v0.1.17 Space-aware List Create Default — CLOSED / PASS

- Implementation / automated verification, local authenticated acceptance, and user-reported Production/PWA acceptance are all `PASS`. Local acceptance confirmed the all/Personal/Shared defaults and that changing the visible form target determines the saved List Space. On the deployed Vercel build, the user confirmed the all-Space default is Personal, the Personal filter defaults to that Space, and the Shared filter defaults to that Space. Android-specific acceptance was not reported.
- Freeze: `CURRENT FILTER AS DEFAULT PRESELECTION, NOT OWNERSHIP AUTHORITY`. Tasks already conform; Review conforms through its single-Space flow; Lists was corrected in v0.1.17; Calendar behavior was intentionally unchanged. Future Space-level modules, including Important Dates, should follow the convention. The earlier Shared Space manual-selection rule was superseded after real-use consistency review and remains documented as history.
- v0.1.17 is `CLOSED / PASS`; v0.1.16 remains `CLOSED / PASS`. No business code, backend/schema/RLS/RPC, dependency, or Production data changed for this governance closeout. No Android-specific acceptance is claimed.

## 2026-09-30 - v0.1.17 Local Authenticated Acceptance — PASS / ROLLOUT PENDING (initial checkpoint)

- User-reported `LOCAL_AUTHENTICATED_ACCEPTANCE = PASS`: Lists 全部空间 → `+` preselected Personal; Personal filter → `+` preselected that Personal Space; Shared filter → `+` preselected that Shared Space. The user changed the Space inside the create Sheet and confirmed the new List belonged to the explicitly selected form target, independent of the outer filter.
- Final local review retains `CURRENT FILTER AS DEFAULT PRESELECTION, NOT OWNERSHIP AUTHORITY`. Tasks, Review, Calendar, and the Calendar 全部空间 no-create rule remain unchanged; Important Dates is out of scope. v0.1.16 remains `CLOSED / PASS`. v0.1.17 Production/PWA acceptance is pending; no push, deployment, Production write, or Codex-operated authenticated session occurred in this checkpoint.

## 2026-09-30 - v0.1.17 Space-aware Lists Create Default — LOCAL IMPLEMENTATION / MANUAL ACCEPTANCE PENDING (initial checkpoint)

- After real-use review, the frozen cross-module convention supersedes only the old Lists unconditional Personal default. Lists 全部空间 still preselects Personal; a specific eligible Space filter initializes the visible create Sheet target to that Space. The Sheet's own selection remains stable after opening, can be changed by the user, and supplies the canonical `space_id` on submit. An invalid specific filter requires re-selection; disabled Personal under 全部空间 never silently falls back to Shared.
- Focused Lists Node 20/20, full Node 374/374, `npm run build`, and `git diff --check` PASS; user-run authenticated acceptance remains pending. An already-open Sheet also keeps an ineligible Shared target visibly blocked until re-selection. Tasks, Review, Calendar, Home creation, backend/SQL, dependencies, and v0.1.16 `CLOSED / PASS` behavior remain unchanged. No Codex authenticated session, Production write, commit, push, or deployment belongs to this local checkpoint.

## 2026-09-28 - v0.1.16 Production installed-PWA acceptance — CLOSED / PASS

- Initial implementation removed duplicate current-Space and module-eligibility discovery. First authenticated Tasks re-entry FAILED because navigation unmounted the validated view; read-only RCA identified remount state loss. Narrow, user- and scope-bound CalendarApp session snapshots then restored safe Tasks/Review/Lists views without keeping hidden modules mounted or adding a generic cache/store/query framework. Second local authenticated acceptance PASSED.
- Implementation and automated verification PASS (Node 371/371, build). GitHub records a successful Vercel Production deployment of `543fa4956dbb58cdc1671b91bafb5b46da98adc0`; user reports installed-PWA Tasks, Review, and Lists re-entry immediately shows validated content after first load, with the former full-loading cycle absent. Production installed-PWA acceptance PASS; Android-specific acceptance was not reported. v0.1.16 is `CLOSED / PASS`.
- First-entry business-data loading was deliberately not redesigned: no partial publication, prefetch, persistent business-data cache, Hub business-data preload, or timing framework. Revisit only if real usage shows material first-entry latency. This closeout changes governance docs only; no business code, test, dependency, SQL/backend, or Production data change.

## 2026-09-28 - v0.1.16 Module Re-entry — LOCAL AUTHENTICATED ACCEPTANCE PASS / ROLLOUT PENDING

- User-reported `LOCAL_AUTHENTICATED_ACCEPTANCE = PASS` after the first Tasks acceptance failed and the read-only RCA identified unmount/remount loss of validated hook state. The bounded CalendarApp session-view correction now passes Tasks, Review, and Lists re-entry: each restores its last safe validated view immediately after the first canonical load; Lists stays visible during background/SUBSCRIBED convergence without a second full-loading flash.
- Final pre-commit review found no scope or correctness blocker. Business reads remain canonical and module-owned; Tasks/Lists Realtime remains visible-view scoped. First-entry latency was not redesigned: no partial publication, prefetch, business-data cache, Hub business-data loading, or timing framework. No generic module framework, new dependency, SQL, backend, Production, or authenticated browser operation by Codex. v0.1.16 remains `IN PROGRESS` until the authorized frontend rollout and Production/mobile/PWA recheck.
- Final local checks: focused Node **44/44 PASS**, full Node **371/371 PASS**, `npm run build` **PASS**, and `git diff --check` **PASS**. The existing >500 kB bundle warning is non-blocking. The previously passing read-only frontend/backend alignment gate still applies because neither target nor backend capabilities changed.

## 2026-09-28 - v0.1.16 Re-entry Retention — LOCAL AUTO PASS / MANUAL RECHECK PENDING

- First authenticated Tasks acceptance FAILED: Hub navigation unmounted `TasksArea`, destroyed its validated hook rows, and caused a full canonical-loading screen on return. The accepted read-only RCA froze `V016_REENTRY_RETENTION_DESIGN_FROZEN`; v0.1.16 remains `IN PROGRESS`.
- CalendarApp now owns three narrow in-memory validated view snapshots. Tasks and Lists remount from their last safe result, Review remounts with selected-Space history and pagination, and each runs its existing canonical reread in the background. Scope, user, module-disable, membership loss, detail unavailability, mutation rejection, and auth boundaries guard reuse. Tasks/Lists Realtime subscriptions remain attached only to the mounted view. No first-entry redesign, generic cache, persistent storage, dependency, SQL, or backend change.
- Focused re-entry/render and scope tests PASS; full Node **371/371 PASS** and build PASS. SSR remount tests prove immediate initial view rendering; live client effect/subscription timing remains for user authenticated acceptance. No authenticated browser use, Production write, commit, push, or deployment.

## 2026-09-28 - v0.1.16 Module Entry Responsiveness — LOCAL AUTO PASS / MANUAL PENDING

- CalendarApp now passes validated session entry hints to Tasks, Review, and Lists. Valid warm entry skips duplicate current-Space and module eligibility discovery; each module still reads its own canonical data. Tasks parallelizes eligible Space pages and member reads, Lists overlaps complete List/Item reads, and Review preserves rounds → entries while removing same-selection history reset. Existing completeness, stale guards, RLS authority, and Realtime notification → reread remain.
- Background rereads retain confirmed content, including Lists initial SUBSCRIBED convergence. Dirty/failed hints block mutations and trigger bounded canonical revalidation. Sign-out increments the auth key; same-user token refresh does not clear the CalendarApp session scope. Future-module convention remains a narrow entry rule in `docs/DECISIONS.md`, without a generic loader/store.
- Focused Node 33/33 plus TaskSheet eligibility-gate coverage, full Node 365/365, `npm run build`, and `git diff --check` PASS. Read-only alignment matched local frontend to the linked backend and confirmed required tables, RLS, RPCs, and Realtime publication. Existing >500 kB bundle warning remains. No SQL/backend/dependency, Production write, authenticated browser use, commit, push, or deployment. User manual acceptance remains pending; v0.1.16 is `IN PROGRESS`.

## 2026-09-28 - v0.1.16 Module Entry Responsiveness — DESIGN FROZEN / IN PROGRESS

- Accepted the read-only module-loading investigation and the shared entry-discovery simplification. CalendarApp current Spaces and valid session eligibility are entry hints; Tasks, Review, and Lists retain their own canonical reads and bounded revalidation. Complexity target is `SIMPLER`; no generic framework, persistent business-data cache, SQL, backend, or dependency change is planned.
- Implementation and automated verification follow. This design record does not establish authenticated, device, or Production acceptance.

## 2026-09-28 - v0.1.15 Shared Lists final acceptance — CLOSED / PASS

- User confirms final desktop authenticated, dual-account Realtime collaboration, mobile/PWA Item drag and long-list auto-scroll acceptance `PASS`. Slices 1–4 and v0.1.15 are `CLOSED / PASS`; existing Node 356/356 and build PASS remain the automated evidence. Stale reorder is `AUTOMATED PASS / MANUAL NOT REQUIRED`.
- Section drag remains deferred by frozen design and the existing bundle-size warning remains non-blocking. This closeout changes governance docs only and does not operate Production. Next: post-v0.1.15 backlog review / next-version selection; no next version is started.

## 2026-09-27 - v0.1.15 Shared Lists Slice 4 desktop acceptance — PASS / MOBILE PENDING

- User-run desktop authenticated acceptance passed for ungrouped, same-Section and completed Item drag; canonical position after reopen; drag handle with normal scrolling; keyboard sorting/cancel; and dual-account Realtime reorder convergence. The read-only environment alignment gate passed before this acceptance. Codex did not operate authenticated sessions.
- Stale reorder was not manually forced: Slice 1 backend stale-set and concurrency validation plus Slice 4 automated stale rejection → canonical reread → no replay cover it. Record `STALE_REORDER = AUTOMATED PASS / MANUAL NOT REQUIRED`. Full Node **356/356 PASS**, build and diff-check **PASS** remain the accepted local evidence. Section drag remains **DEFERRED**; Slices 1–3 remain `CLOSED / PASS`, v0.1.15 remains `IN PROGRESS`.
- This Git closeout updates governance status only; Slice 4 mobile/PWA acceptance remains pending. Next: verify Vercel deployment after the authorized push, then user-run mobile/PWA Item drag acceptance.

## 2026-09-27 - v0.1.15 Shared Lists Slice 4 Item ordering — LOCAL AUTO PASS / AUTHENTICATED ACCEPTANCE PENDING

- Added handle-only Item drag for active and expanded completed groups in ungrouped and same-Section regions with authorized `@hello-pangea/dnd@18.0.1`. Each group has a distinct drop boundary; Section drag is explicitly **DEFERRED** because nesting Section and Item sortables materially expands mobile gesture and testing complexity. No SQL/backend/RPC change.
- `reorder_list_items` receives the complete source completion-group ID set. The UI keeps canonical rows unchanged until RPC success, then projects only display order and triggers a guarded canonical reread. Stale/failing requests show a bounded notice, reread, and never replay. Active drag holds incoming ready renders until release; verified List/eligibility loss can still exit detail. Focused Node **17/17 PASS**, full Node **356/356 PASS**, build and diff-check **PASS**. Main JS grew from 573.86 kB (162.16 gzip) to 675.50 kB (195.39 gzip); existing >500 kB warning remains.
- Slices 1–3 remain `CLOSED / PASS`; v0.1.15 remains `IN PROGRESS`. Slice 4 is local automated PASS only. No authenticated, dual-account, iPhone/Android/PWA acceptance, Production operation, commit, push, or deployment occurred. Next: environment alignment gate, then user-run desktop/dual-account acceptance; mobile/PWA follows authorized deployment.

## 2026-09-27 - v0.1.15 Shared Lists Slice 3 final device acceptance — CLOSED / PASS

- User confirms the Section-delete correction is active on Vercel. “仅删除分组” and “删除分组及其中内容” both passed the final device responsiveness recheck. Slice 3 mobile/PWA acceptance is now `PASS` without repeating the already accepted desktop or dual-account checks.
- Final Slice 3 evidence: full Node **352/352 PASS**, `npm run build` **PASS**, desktop authenticated acceptance **PASS**, Shared dual-account detail Realtime and Item/Section filtered DELETE convergence **PASS**, draft preservation/detail restoration **PASS**, responsiveness improvements **PASS**, and mobile/PWA acceptance **PASS**. Slice 3 is `CLOSED / PASS`; v0.1.15 remains `IN PROGRESS`, Slices 1–2 stay `CLOSED / PASS`, and Slice 4 is `NOT STARTED`. This closeout changes governance docs only; next is Slice 4 planning/preflight.

## 2026-09-27 - v0.1.15 Slice 3 Section-delete responsiveness — LOCAL PASS / USER RECHECK PENDING

- User reports Slice 3 mobile/PWA acceptance otherwise `PASS`; deleting a Section remained slow because the UI awaited a complete detail reread after the RPC. Desktop authenticated, dual-account detail Realtime, and the earlier responsiveness recheck remain accepted `PASS` and need no repeat.
- After confirmed `delete_list_section` success, the local detail immediately removes the Section. Destructive delete removes its known Items; preserve delete displays known child Items at the end of ungrouped in backend order without writing `sort_order`. The dialog closes at confirmation and a guarded background canonical reread reconciles concurrent changes. Failed RPCs do not apply local success. This local implementation changed no SQL/backend/RPC, dependency, Slice 4, or Production backend state.
- Focused Node **13/13 PASS**, full Node **352/352 PASS**, `npm run build` and `git diff --check` **PASS**. The existing >500 kB chunk warning remains non-blocking. Next: verify Vercel activation after authorized push, then user-run device responsiveness recheck; Slice 3 remains open.

## 2026-09-27 - v0.1.15 Shared Lists Slice 3 desktop acceptance and Git closeout — DESKTOP PASS / MOBILE-PWA PENDING

- User-reported Slice 3 desktop authenticated acceptance `PASS`, including Personal/Shared detail, draft preservation and refresh restoration, dual-account detail Realtime, filtered Item/Section DELETE, and the responsiveness correction recheck. These accepted desktop and two-account checks do not need repeating. Slice 3 remains open for post-deployment mobile/PWA acceptance; Slice 4 remains `NOT STARTED`.
- Local automated evidence remains focused Node **25/25 PASS**, full Node **349/349 PASS**, `npm run build` and `git diff --check` PASS. Final pre-deployment scope review covers only Slice 3 frontend/navigation, tests and current-status docs; no drag/reorder UI, SQL/backend/RPC, dependency, secret or generated artifact change. Next after authorized Git push: verify Vercel deployment, then user-run mobile/PWA acceptance. Push success alone does not establish either result.

## 2026-09-27 - v0.1.15 Shared Lists Slice 3 responsiveness correction — LOCAL PASS / USER RECHECK PENDING

- User desktop testing found that successful quick-add, Section create and rename waited several seconds before the detail showed the result. The shared mutation flow awaited a complete canonical reread after each write; Section and Item reads were also sequential. The confirmed RPC/UPDATE row now updates the current detail immediately, while a background reread remains authoritative and stale in-flight reads are invalidated. Confirmed Item delete removes only that target; structural Section deletion still waits for canonical reread and backend-owned ordering/relocation. Failure retains drafts and revalidates eligibility; quick-add clears only the successful input and restores focus.
- Focused Node **25/25 PASS**, full Node **349/349 PASS**, `npm run build` and `git diff --check` PASS. The existing >500 kB chunk warning remains. Slice 1/2 stay `CLOSED / PASS`, Slice 3 stays open pending user desktop responsiveness recheck and remaining authenticated acceptance, Slice 4 `NOT STARTED`. No SQL/backend/RPC/dependency, Production, authenticated session, commit, push or deploy operation.

## 2026-09-27 - v0.1.15 Shared Lists Slice 3 — LOCAL AUTO PASS / AUTHENTICATED ACCEPTANCE PENDING

- Implemented List detail navigation and user-scoped refresh restoration, complete canonical List/Section/Item reads, ungrouped-first rendering, quick-add, inline Section operations, Item edit/completion/deletion, per-region completed folds, Section collapse, both Section deletion choices, and detail Realtime. Local drafts and fold/collapse state survive ordinary canonical rereads; unexpected zero-row reads revalidate eligibility before classifying deletion, and transient failures keep a retryable target.
- Slice 3 uses the deployed Slice 1 RPC and column-grant contract. No SQL, migration, backend, dependency, Slice 4 reorder/drag UI, Production operation, authenticated session, commit, push, or deployment changed. Focused Node **23/23 PASS**, full Node **347/347 PASS**, `npm run build` and `git diff --check` PASS; the existing >500 kB bundle warning remains.
- Slice 1 and Slice 2 remain `CLOSED / PASS`; v0.1.15 remains `IN PROGRESS`. Slice 3 is `LOCAL AUTO PASS / AWAITING AUTHENTICATED ACCEPTANCE`, Slice 4 `NOT STARTED`. Next: environment-alignment gate, then user-run desktop Personal/Shared and two-account detail acceptance against the deployed Slice 1 backend. Detail-level filtered DELETE remains unproven until that test; mobile/PWA follows a later authorized Vercel deployment.

## 2026-09-27 - v0.1.15 Slice 2 final Production/mobile acceptance and governance closeout

- User-reported Vercel Production deployment of frontend commit `3b9dfd7` and mobile/PWA acceptance are `PASS`. Slice 2 Overview / Ownership is now `CLOSED / PASS`; Slice 1 DB foundation remains `CLOSED / PASS`, v0.1.15 remains `IN PROGRESS`, and Slices 3–4 are `NOT STARTED`.
- Final Slice 2 evidence: full Node **338/338 PASS**, `npm run build` **PASS**, desktop authenticated acceptance **PASS** for Personal/Shared Lists, independent listFilter, Personal-default ownership safety, create/rename/two-step delete, module disable/re-enable, navigation refresh, session-scoped ModuleHub availability, and the unified Tasks/Review/Lists visibility rule. Real dual-account Realtime, including filtered DELETE + RLS/canonical reread, is **PASS**.
- This closeout changes governance docs only; no business code, SQL, tests, dependencies, Production operation, or authenticated browser automation. Next Action: v0.1.15 Slice 3 — List Detail / Collaboration planning / preflight. No current blocker.

## 2026-09-27 - v0.1.15 Slice 2 final desktop acceptance and pre-deployment Git closeout

- User-reported final desktop recheck is `PASS`: 功能中心 returns immediately from the session snapshot; Tasks disappears when disabled in every current member Space and returns when enabled in one Space. Personal/Shared Lists enablement, ModuleHub entry, 全部空间 default, independent listFilter, Personal-default ownership and explicit Shared choice, create, rename, two-step deletion, module hide/restore, navigation refresh, and dual-account rename/DELETE Realtime are accepted. Real filtered DELETE + RLS/canonical reread is `PASS` from the user's two-account test.
- Slice 2 local automated validation remains full Node **338/338 PASS**, TypeScript/Vite build **PASS**, `git diff --check` **PASS**; only the existing >500 kB bundle warning remains. Slice 1 Production backend is `CLOSED / PASS`; Slice 2 frontend Vercel deployment and mobile/PWA acceptance remain pending. Slice 2 is not closed; Slices 3–4 have not started. Next Action after Git push is Vercel Production deployment verification followed by user mobile/PWA acceptance. No backend/SQL, dependency, Production operation or authenticated browser automation was performed in this closeout.

## 2026-09-27 - v0.1.15 Slice 2 ModuleHub three-module visibility — LOCAL PASS / USER RECHECK PENDING

- User recheck confirmed immediate Hub return `PASS` and found Tasks remained visible with Tasks disabled in every current Space. Reused existing authenticated, paginated `loadTaskEligibility` in the session snapshot; Tasks, Review, and Lists now share the same at-least-one-enabled-current-member-Space visibility rule. All three disabled is an explicit empty state. Canonical toggle success patches the known set and revalidates; failed toggles leave it unchanged. Cold loading, background failure retention, retry, and account isolation remain.
- Focused Node **17/17 PASS**, full Node **338/338 PASS**, TypeScript/Vite build and `git diff --check` PASS. User-reported remaining desktop Slice 2 functional acceptance and dual-account filtered Realtime DELETE + RLS/canonical reread remain `PASS`; Tasks visibility awaits recheck. Mobile/PWA remains pending until Vercel deployment. Slice 2 remains open. No backend/SQL, dependency, Production operation, commit, push or deployment.

## 2026-09-27 - v0.1.15 Slice 2 ModuleHub session availability optimization — LOCAL PASS / USER RECHECK PENDING

- `CalendarApp` now owns an in-memory Review/Lists eligibility snapshot for its authenticated user lifetime. Startup reads both canonical eligibility paths once after Spaces bootstrap; ordinary Hub navigation reuses the snapshot. Foreground/online return, successful module toggles, Space lifecycle and eligibility rejection trigger background refresh. The Hub stays visible during refresh; failed reads retain last-known cards and show retry, while a true cold start shows loading. Account changes remount the user-keyed app and discard prior state. Tasks card and ordering are unchanged.
- User-reported desktop authenticated Slice 2 functional acceptance and two-account filtered Realtime DELETE + RLS/canonical reread remain `PASS`. Mobile/PWA acceptance remains pending until Vercel deployment; Slice 2 stays open. Focused Node **18/18 PASS**, full Node **337/337 PASS**, TypeScript/Vite build and `git diff --check` PASS. No backend/SQL, dependencies, Production operation, commit, push or deployment. User recheck of this navigation UX is next.

## 2026-09-27 - v0.1.15 Shared Lists Slice 2 desktop acceptance + ModuleHub loading UX — USER RECHECK PENDING

- User-reported authenticated desktop acceptance passed ModuleHub entry, Personal-default and explicit Shared creation, filter independence, rename, two-step deletion, module disable/re-enable, navigation restoration, and dual-account rename and DELETE Realtime. The real filtered DELETE + RLS/canonical reread checkpoint is `PASS`. Mobile/PWA testing is intentionally deferred until after Vercel deployment; Slice 2 remains open.
- Investigated the observed Hub layout shift: Tasks rendered synchronously while Review and Lists eligibility resolved independently, causing later card insertion. Initial entry now shows a lightweight loading state until both reads settle; focus refresh keeps the last complete card set until both fresh results can be applied together. Separate Review/Lists errors and retry buttons remain. Focused 14/14, full Node 334/334, TypeScript/Vite build, and `git diff --check` passed; existing bundle-size warning remains.
- No SQL, migration, dependency, authentication, or navigation contract changed. Codex did not operate the user's logged-in session or Production. No commit, push, or deployment occurred. Next Action: user rechecks this Hub UX fix, followed by separately authorized Git/deployment review and post-deployment mobile/PWA acceptance.

## 2026-09-27 - v0.1.15 Shared Lists Slice 2 Overview / Ownership — LOCAL AUTO PASS

- Implemented the local Lists module switch in Personal/Shared Space detail, eligibility-gated ModuleHub entry, overview with independent all-Space filter, item-derived progress and active/completed grouping, Personal-default explicit ownership Sheet, direct List create/name-only rename, two-step `delete_list` confirmation, bounded eligibility revalidation, overview List/Item Realtime notification-to-reread, and user-scoped overview navigation restoration. List rows do not open a placeholder detail page.
- Complete paginated member/module/List/Item reads, canonical single-row mutation results, request generation guards, Realtime burst coalescing/channel cleanup, and visible eligibility-read retry keep partial or stale data from being presented as current. No SQL, migration, dependency, List detail/Section/Item UI, or external project file changed.
- Focused Lists, affected navigation/module tests and the full Node suite passed **333/333**; `npm run build` and `git diff --check` passed. The existing >500 kB bundle warning remains non-blocking. No authenticated session, Production operation, frontend deployment, commit, or push occurred. Slice 2 awaits frontend/backend environment alignment and user authenticated local acceptance; filtered Realtime DELETE + RLS with real two-account subscriptions remains `NOT YET PROVEN`. Slices 3–4 are `NOT STARTED`.

## 2026-09-26 - v0.1.15 Shared Lists Slice 1 Production Closeout — CLOSED / PASS

- The intended Production Supabase project passed read-only preflight. Applied the exact `supabase/patches/2026-09-26-v0.1.15-shared-lists-slice1.sql` once with its own `BEGIN/COMMIT`; SHA-256 `6e16b311a853d6cc227006cdfb9ebcfb46ecf060b9ed28b5118e4df457da4a8b`. The SQL transaction committed and read-only postflight passed without retry, repair SQL, other Production mutation, or frontend deployment.
- Postflight verified three empty Lists tables, expected columns/constraints/indexes, six identity/timestamp triggers, seven RLS policies, narrow table/column ACLs, eight authenticated mutation RPCs plus private List lock helper, explicit-boolean completion with List → Item lock order, owner-only Lists toggle, and three new Realtime publication members with FULL replica identity. Existing Events/Tasks publication and all 10/10 pre-existing business-data counts/fingerprints matched preflight; no Lists module row was created.
- Slice 1 DB foundation is `CLOSED / PASS`; v0.1.15 remains `IN PROGRESS`. Slices 2–4 are `NOT STARTED`. Filtered Realtime DELETE delivery under RLS with real two-account subscriptions/canonical reread is `NOT YET PROVEN` and remains a later authenticated collaboration checkpoint. Next Action: Slice 2 Overview / Ownership implementation planning / preflight. This closeout changes documentation only and does not re-query Production.

## 2026-09-26 - v0.1.15 Shared Lists Slice 1 DB Foundation — LOCAL PASS / PRODUCTION NOT APPLIED

- Implemented the frozen three-table Space-owned Lists foundation in `schema.sql` and one apply-once forward patch: composite parent consistency, nullable ungrouped Section, non-cascading creator audit, immutable identity, bounded text/order checks, member-readable history, enabled-member writes, narrow structural/reorder/completion RPCs, and three-table Realtime publication with FULL replica identity. Lists remains disabled by default; the existing owner-only module toggle now accepts `lists`.
- Completion/reopen uses `set_list_item_completed(item_id, completed)` with List → Item lock order. Direct client completion and combined content/completion UPDATE are denied; content-only edits remain direct. The first local pgTAP run found that hardened RPC `search_path` required schema-qualified `SET CONSTRAINTS`; corrected the exact patch and canonical schema before final verification.
- Local verification: focused pgTAP 135/135 on the working DB and on each fresh/upgrade disposable path, full working-DB regression 13 files / 681 assertions, new dual-session Lists checks 17/17, existing Review concurrency 4/4, existing Space lifecycle concurrency 9/9, Python syntax, and `git diff --check` PASS. Fresh schema and old schema plus the exact final patch matched on 109 relevant catalog records including column ACL; synthetic existing Space/member/Event/Task row fingerprints were unchanged. No frontend build was required for this DB-only change.
- Production preflight, patch application/postflight, frontend Slices 2–4, authenticated user acceptance, and filtered Realtime DELETE delivery remain pending. No Production, deployment, user session, dependency, or external project-file change occurred; no commit or push was made.

## 2026-09-26 - v0.1.15 Shared Lists Design Freeze — DESIGN FROZEN / NOT IMPLEMENTED

- Reviewed and accepted the read-only Shared Lists implementation investigation, then recorded its final product clarifications in [the canonical specification](./v0.1.15_SHARED_LISTS_SPEC.md). The frozen contract covers Space ownership, the three-table model, item-derived completion, integer ordering, deterministic Section deletion, required within-region item drag, bounded eligibility revalidation, Realtime reread, lifecycle, tests, scope guard, and four implementation slices.
- Updated README, PROJECT_STATE, DECISIONS, BACKLOG, Shared Life Architecture, TESTING, and this DEVLOG to distinguish the v0.1.15 design milestone from implementation. v0.1.14 and v0.1.14.1 remain CLOSED / PASS. Next Action is v0.1.15 Slice 1 implementation planning / preflight; no blocker was found.
- This is documentation/governance only. No business code, SQL/schema, migration, test, dependency, deployment, or Production operation was performed. Automated tests and build were not run; documentation validation is limited to diff review and git diff --check.

## 2026-09-26 - v0.1.14.1 Navigation Persistence Final Governance Closeout — CLOSED / PASS

- 用户明确报告 Production 真实账号最小刷新复验 `PASS`：Calendar、Tasks、已有 Review 历史/相关页面与 Space Detail 刷新后停留原页面；在深页 logout 后换另一账号登录，不继承前一账号目标。Production 无 Review 数据，本轮未重建 fixture、未把 Review Detail 数据场景记为线上实测；该路径保留自动 integration 与本地验收证据。Codex 未操作真实登录会话。
- v0.1.14.1 实现、bounded integration review、本地 authenticated acceptance、Production deployment/public smoke 与线上 authenticated refresh acceptance 均 `PASS`，正式 `CLOSED / PASS`。最终能力是在既有 React memory navigation 上以 user-scoped sessionStorage 保存页面位置及稳定 ID；canonical 校验、失效回退、临时读取重试、dirty guard 和独立筛选保持。Router/URL/history、深链、草稿/筛选持久化与 PWA cold-start 永久恢复不在本版范围。自动 targeted 22/22、full Node 320/320、Project State gate 19/19、build PASS 沿用此前结果；本次仅改治理文档，未重跑业务测试或构建，也未修改代码、SQL/RPC/RLS、依赖或 Production 数据。既有 >500 kB bundle warning 非阻塞。

## 2026-09-26 - v0.1.14.1 Production Deployment + Public Smoke — PASS / Auth Recheck Pending

- 正常 `git push origin main` 将 `a534be2..8212cc8` 推至远端；`.githooks/pre-push` 的 Project State gate 随普通 push 通过。紧邻 push 的只读状态审查为 `POST_PUSH_STATE_CURRENT`。GitHub 精确提交 `8212cc820c7708e3766e9bf8cc9da84b15a5e5aa` 的 Vercel commit status 与 Production deployment 都是 `success`。
- Production 根页、当前 JS/CSS、manifest 均 HTTP 200；未登录页面显示正常，部署 JS 含导航 sessionStorage/key 与 Review 重试标记，未见缺失 Supabase 配置占位。未操作真实登录账号，也未改 SQL/RPC/RLS、Production DB 或 backend。v0.1.14.1 代码已上线，但 Production authenticated refresh acceptance 仍 `PENDING`；版本未关闭，下一步由用户线上最小复验。

## 2026-09-26 - v0.1.14.1 Local Authenticated Acceptance — PASS

- 用户明确报告本地真实浏览器验收 `PASS`：Calendar、Tasks、Review 相关页面、Space Detail 与其他已测深页刷新后停留原页面；logout 后由另一账号登录不会恢复前一账号深页。Codex 未操作真实登录会话。此结果不代表 Production 验收、browser back/forward、可分享深链或 PWA 完全关闭后重启。
- 本次只记录验收并准备已授权的正常 push；业务代码、SQL/RPC/RLS、依赖与 Production 数据未改。自动验证沿用 bounded integration review 的 targeted 22/22、full Node 320/320、Project State gate 19/19 与 build PASS。Production 仍为 v0.1.14；v0.1.14.1 待部署和用户线上最小刷新复验，未关闭。

## 2026-09-26 - v0.1.14.1 Navigation Persistence Bounded Integration Review — PASS

- 审核 committed 页面目标模型、Auth/Space 恢复顺序、按用户隔离、所有主导航写入、dirty guard、Review/Space/Tasks 回退、筛选独立性和 PWA/history 边界。发现首次恢复 Review 详情时，临时 `getUser()` 读取错误会因「登录状态已变化」文案被误判为不可访问且没有重试；仅让明确的 `ReviewUnavailableError` 进入失效状态，其余读取错误保留详情目标与重试。定向回归先红后绿。
- Targeted navigation **22/22**、full Node **320/320**、Project State gate **19/19**、`npm run build`、`git diff --check` PASS。构建仍有既有 >500 kB chunk warning。无依赖、SQL/RPC/RLS、Production、真实账号、push 或 deployment 操作；下一步用户真实浏览器关键页面刷新验收。

## 2026-09-26 - v0.1.14.1 Navigation Persistence — LOCAL PASS

- 在既有 React memory navigation 上加入 user-scoped sessionStorage 页面目标；仅保存页面和稳定 Space/Review ID。Auth session 与当前 Space 列表恢复后才解析目标；Review history/detail 复用现有 eligibility、participant/RLS 读取，Space Detail 核对当前 membership。失效目标按页面回退，网络读取失败保留目标与页面重试；新登录从首页开始，logout 清除当前用户目标。现有 selectedSpaceId localStorage、模块筛选和 Review dirty guard 不变。
- 新增定向 Node 回归，先红后绿验证 parser、storage 异常、用户隔离、页面目标、canonical fallback 与 dirty 取消。Targeted navigation **21/21**、full Node **319/319**、Project State gate **19/19**、`npm run build`、`git diff --check` PASS；构建仍有既有 >500 kB chunk warning。无新依赖、SQL/RPC/RLS、Production 数据操作、push 或 deployment。真实账号刷新验收未执行；下一步 bounded integration review，再由用户进行浏览器验收。

## 2026-09-26 - v0.1.14 回顾 Final Governance Closeout — CLOSED / PASS

- 用户明确报告 Production authenticated acceptance `PASS`。实际产品验收覆盖 Review module enablement 与 ModuleHub 入口；Personal 单人和 Shared 双账号；双方互看、本人编辑/标记、对方只读；未填写/编辑中/已填写/有更新转换且「我已填写」不锁定内容；单 Space 历史、新建、authoritative `共 N 篇回顾`、日期更正、`review_date` chronology、同 Space 同日重复拒绝、date-driven「上一份计划」且不 fallback；无用户可见 `round_no`；Shared desktop 双列、320px「我 / 对方」切换、固定高度内部滚动，以及未保存草稿导航保护。
- 上线能力为 Space-owned 回顾：Personal / Shared 与既有 module enablement，四个可选内容字段「近期专注事项 / 近期进展 / 面临问题 / 下一步计划」，历史长期可改，双方各自只能写自己的 participant entry；无 Review Realtime。Backend foundation、date chronology、frontend deployment 与 public smoke 均已通过。
- 最终验收产生的 3 个 Personal Review rounds / 3 entries 已通过 exact-ID whitelist、表锁、事务内 metadata/participant 断言和 `DELETE ... RETURNING` 精确清理；FK cascade 后 0/0，orphans 与 duplicate groups 均为 0。Shared / Personal Review modules 保持 enabled，Space/member/module/Event/Task/reminder counts 与 fingerprints 前后一致，无 unexplained change。
- v0.1.14 正式 `CLOSED / PASS`。浏览器刷新后回首页保留为后续 UX issue，应先判断既有全局 navigation 行为或特定 regression；既有 >500 kB bundle warning 继续 non-blocking，本次未做 code splitting。Next Action 是中性的 post-v0.1.14 backlog review / next-version selection；没有已批准的下一版本 scope。

## 2026-09-26 - v0.1.14 Frontend Production Push + Deployment Verification — PASS

- Pushed the reviewed nine-commit range `f10d140..189f055` to `origin/main` with the normal pre-push hook; hook and push passed, then local/remote reached 0/0 with a clean tree. GitHub commit status for exact HEAD `189f055f350daae3fe118137e23c3bb938a748ea` reported Vercel `success` / `Deployment has completed`, providing commit/deployment parity without a Vercel login.
- Public Production smoke passed at `https://cross-platform-shared-calendar.vercel.app/`: root HTML, `/assets/index-CaBYwzOG.js`, `/assets/index-BmUtdkZG.css` and `/manifest.webmanifest` returned HTTP 200; manifest name remained `共享日历`, the deployed bundle contained the final Review markers, and the login page did not show the Supabase environment-missing error.
- No business code, SQL, dependency, environment setting, Production database data or authenticated session changed during rollout verification. A minimal read-only sanity confirmed 0 Review rounds / 0 entries / 2 enabled Review modules. Post-push freshness required this docs-only closeout because the prior Next Action still said to push; next action is the user-run Production authenticated minimal date-chronology recheck. v0.1.14 remains open; refresh-to-home and the existing >500 kB bundle warning remain deferred.

## 2026-09-26 - v0.1.14 Frontend Pre-deploy / Push Gate — PASS / READY FOR AUTHORIZED PUSH

- Reviewed the complete seven-commit `origin/main...HEAD` stack as one deployable frontend state. Final behavior uses independent Review Space selection, enabled-module eligibility, Space-scoped paginated history with authoritative exact total, same-Space/date uniqueness, date-only user-visible identity, participant-snapshot detail, own edit/mark actions, counterpart read-only content, responsive Shared/Personal layouts, navigation dirty guards and a date-driven previous-plan RPC. No user-visible round number, client `round_no - 1`, Review Realtime, new dependency, debug route or environment-value change remains.
- Found one bounded integration defect: after a successful date correction in the just-created detail flow, the displayed date changed but the previous-plan context was not re-read for the new chronology. Added a regression that failed first, then refreshed `get_my_previous_review_plan` from the canonical changed round; ordinary historical detail still never shows the context.
- Production read-only metadata confirmed both Review tables with RLS, participant SELECT policies, both uniqueness constraints, and exact authenticated-only create/correct/save/mark/previous-plan RPC contracts. Review data remains 0 rounds / 0 entries with two enabled module rows; no write, cleanup, fixture, account action, push or deployment occurred.
- Review targeted Node **39/39**, full Node **313/313**, Project State gate **19/19**, `npm run build`, `git diff --check`, secret/copy/parity scans and production dependency audit (**0 vulnerabilities**) passed. Build retains the existing 521.79 kB chunk warning. Static responsive checks do not claim real-device acceptance. Next Action is explicit push authorization, Vercel Production deployment and the user-run minimal authenticated date-chronology recheck.

# 2026-09-26 - v0.1.14 回顾 Date Chronology Production Backend Rollout — PASS

- Production READ-ONLY preflight confirmed the original Slice 1 baseline, zero same-Space/date duplicate groups and four local-acceptance Review rounds / seven participant entries. After explicit exact-ID authorization, those test rows were removed in one independently audited transaction; FK cascade cleared the seven entries, two enabled Review module rows remained, and Space/member/module/Event/Task/reminder counts plus row fingerprints were unchanged.
- Reconfirmed clean `main` at `1a10d677866d4749a1ad6f313fb229bd695864fe`, exact patch SHA-256 `7adf5a8dfa34c0bfca8ab05b7b2467bcfe088d262c50213d6e24fbae939cb82f`, and Production `review_rounds=0` / `review_entries=0`. Applied only `supabase/patches/2026-09-26-v0.1.14-review-date-chronology.sql` through `supabase db query --linked --file`; its own `BEGIN/COMMIT` completed once with exit code 0 and no SQL error. No ad-hoc SQL, schema replay, cleanup or fixture creation occurred during rollout.
- Read-only postflight verified both `unique(space_id, round_no)` and `unique(space_id, review_date)`; create/correct preserve the existing auth, Space locks, membership, module and participant rules while rejecting an occupied date. `get_my_previous_review_plan(uuid)` is `STABLE SECURITY DEFINER` with fixed search path, determines the strictly earlier immediate date without fallback and returns only the caller's plan/null. All three functions have authenticated-only EXECUTE; table RLS/policies are unchanged.
- Review data remained 0/0 with no orphan or duplicate group; the two Review modules and all protected core-data fingerprints remained unchanged. The frontend commit stack remains local and unpushed, Vercel still serves v0.1.13, and no authenticated Production acceptance was run. Next Action is the frontend pre-deploy / push gate, then authorized push, Vercel deployment and a user-run minimal date-chronology recheck. Refresh-to-home remains deferred.

# 2026-09-26 - v0.1.14 回顾 Date Chronology Acceptance Fix — LOCAL PASS

- 第二轮真实账号验收反馈将 `review_date` 冻结为业务时间轴，同一 Space 同日最多一篇；`round_no` 保留为不可变内部创建序列、锁并发与游标字段，不再定位上一份计划。canonical schema 增加 `unique(space_id, review_date)`，独立 forward-only patch 在锁内为 create/correct-date 增加同日冲突拒绝；patch 只在本地测试库应用，未触碰 Production、未清理验收数据。
- participant RLS 会隐藏调用者未参加的真正上一篇，客户端按可见日期查询会产生错误 fallback；因此新增 `get_my_previous_review_plan(uuid)` 窄只读 `SECURITY DEFINER` RPC。它验证当前轮 membership + participant，先按同 Space `max(review_date) < current.review_date` 确定真正上一篇，只返回调用者自己的 plan 或 `null`。前端不再查询 `round_no - 1`；同日新建和日期更正冲突显示「这一天已经有一篇回顾」，既有 Sheet/详情状态保持。
- 新 date chronology pgTAP **41/41 PASS**；完整 DB **12 files / 546 assertions PASS**；Review 双会话并发 **4/4 PASS**，既有 lifecycle 双会话 **9/9 PASS**；targeted Node **21/21 PASS**，完整 Node **312/312 PASS**，`npm run build` PASS。下一步必须先做 Production READ-ONLY duplicate-date preflight，精确列出可能由真实验收产生的同 Space 同日测试 rows；不得在 patch 中自动清理。

# 2026-09-26 - v0.1.14 回顾 Authenticated Acceptance Feedback Fix — LOCAL PASS

- 根据用户已完成的本地真实账号验收反馈做 bounded 前端修正：历史行、详情标题、无障碍名称和日期更正弹窗不再显示「第 N 次」；日期成为可见身份。数据库 `round_no`、日期/编号游标、并发唯一性和 `round_no - 1` 上一份计划算法保持不变。
- 历史页显示当前 Space 在既有 RLS 下的 authoritative exact count「共 N 篇回顾」。精确总数仅由首次/刷新查询取得，不能使用已加载行数；加载更多不会用游标后的局部计数覆盖总数，Space 切换会先清空旧总数。上一轮参考的用户文案统一为「上一份计划」，空态为「上一份计划暂无内容」。未改 SQL、RLS、RPC、Production backend 或依赖。
- TDD 定向测试 **11/11 PASS**；完整 Node **305/305 PASS**；`npm run build` PASS，保留既有 >500 kB bundle warning。用户先前的 Shared/Personal、布局、权限、状态等广泛验收结论保持；下一步只需用户复核无序号、总数、详情标题、上一份计划文案及新建后总数刷新。刷新页面回首页记录为后续 UX 事项，本轮未修复。

# 2026-09-26 - v0.1.14 回顾 Frontend Integration / Pre-deploy Review — LOCAL PASS

- 在预期 `main` 基线（HEAD `b1bb24741e19512720fc0efdc6acc6ec40fa5d0c`，相对 `origin/main` 领先 Slice 2–4 三个本地提交、工作区原本干净）审查完整回顾链路。发现底部导航可绕过详情页返回按钮的 dirty 确认并卸载未保存草稿；增加父层脏状态通知与复用现有确认规则，取消时保持详情和草稿。没有改 entry 保存、SQL/RLS/RPC 或用户可见产品语义。
- Production 只读目录查询确认四个回顾写 RPC 与模块开关的准确参数、复合行返回类型、authenticated-only EXECUTE；两张回顾表的列、RLS、participant SELECT 策略与 authenticated 仅 SELECT 权限。当前函数体继续以 `auth.uid()`、Space 成员和当轮 participant、模块开启以及 Shared 双人条件授权。构建产物的 Supabase 目标与已关联 Production 项目一致；未直接查看 `.env` 或打印环境变量值。
- 回归测试先复现底部导航缺失确认的失败，修复后 focused Node **7/7**、完整 Node **302/302**、`npm run build`、`git diff --check` PASS；`npm audit --omit=dev --audit-level=high --registry=https://registry.npmjs.org` 为 0 漏洞。Vite 保留既有 >500 kB bundle 警告；无可信真实登录态，因此 320px、桌面和双账号交互仍待用户验收。未执行 Production 写入、SQL/后端部署、前端 push/部署或真实账号操作。

# 2026-09-26 - v0.1.14 回顾 Slice 4 Responsive Detail + Date Correction + Previous Plan — LOCAL PASS

- 历史行打开其 RLS 可见轮次；`create_review_round` 成功后用 RPC 返回的真实 id/编号进入刚创建的详情，失败仍保留 Slice 3 表单。详情按该轮固定 entries 映射本人/对方，非参与者、失去当前成员资格、Space 或模块不可用时不继续显示旧正文；过期读取不能覆盖新目标。
- 本人直接挂载 Slice 2 `ReviewEntryEditor`，仅加可选 dirty 回调供返回历史时做窄确认；没有重写 save/mark/revision 逻辑。Shared 桌面固定我左/对方右，手机按钮切换时两 panel 保持挂载以保留未保存草稿；Personal 单列。对方四字段只读、固定高度、内部滚动并保留换行。重新聚焦只刷新轮次与对方资料，不替换本人 editor 草稿；保存/标记继续使用服务端 canonical 响应。
- 日期更正仅调用已部署 `correct_review_date(p_review_id,p_review_date)`，保持编号与参与者身份；详情用 canonical 返回值更新，返回历史时重新读取日期排序。仅刚创建流程显示上一轮计划：用本轮服务端 `round_no - 1` 查询同 Space 的本人 entry；无紧邻轮、非 participant 或空白时显示「上一次暂无计划」，失败只影响参考区。没有复制、按日期搜索、回退更早轮或持久化新建标记。
- Focused Node **12/12**、完整 Node **301/301**、`npm run build`、`git diff --check` PASS。SSR/静态检查覆盖响应式类名与只读结构，不能代替真实 320px/桌面浏览器或账号验收。无 SQL/RLS/RPC、依赖、Production 数据/部署、真实登录操作或 push；下一步为前端整体 integration / pre-deploy review。

# 2026-09-26 - v0.1.14 回顾 Slice 3 Module Entry + Space-scoped History & Create — LOCAL PASS

- 空间详情延续 owner-only 模块开关模式加入「回顾」，通过既有 `set_space_module_enabled` RPC 切换并回读 canonical 状态；普通成员仅查看。功能中心仅在当前成员且模块已开启的 Space 存在时显示回顾入口，读取失败可重试。任务入口与原开关语义保留。
- 回顾页使用独立单 Space 选择（真实 Space 名称），与空间管理、日历、任务筛选分离。历史只读该 Space 的 RLS 可见轮次，按 `review_date DESC, round_no DESC` 做 20 轮游标分页；从该轮实际 participant entries 调用 Slice 2 状态 helper，列表不展示正文。Shared 单成员仍可看历史但不可新建；无历史、读取失败、载入更多失败均有窄状态与重试。
- 右上角 `+` 的轻量表单显示目标 Space、可编辑本地日期；仅调用已部署 `create_review_round(p_space_id,p_review_date)`，以服务端返回的编号确认成功，再读取 canonical 历史。重复提交受阻，失败保留日期与表单。过期的 Space/分页请求不覆盖当前选择；不增加 Realtime、SQL/RLS/RPC、依赖或详情占位页。
- Focused 与完整 Node 测试、TypeScript/Vite build、`git diff --check` 均 PASS；精确计数见 `docs/TESTING.md`。本地静态/SSR 只检查入口、开关和加载态；没有真实账号、设备或 Production 前端验收。Slice 4 接入详情、日期更正与上一轮计划；v0.1.14 整体仍在开发。

# 2026-09-26 - v0.1.14 回顾 Slice 2 Entry Save & Filled Status — LOCAL PASS

- 新增本人 `review_entries` 的定向读取、四字段草稿/持久化状态区分、填写状态纯函数与独立 `ReviewEntryEditor`。四个输入固定高度并在框内滚动；显式保存和「我已填写」互斥，空白或未保存草稿不能标记。加载/写入失败显示错误并保留未成功保存的草稿；切换 review/user 后丢弃过期读取响应。
- 前端仅复用 Production 已部署的 `save_my_review_entry`、`mark_my_review_filled`；RPC 返回完整 canonical row 后更新内容、revision 和 `updated_at`，没有直接表 UPDATE、客户端推算 revision、自动保存或后端变更。组件尚未挂载到功能中心或完整详情页。
- TDD focused Node **8/8 PASS**，完整 Node **284/284 PASS**，`npm run build` 与 `git diff --check` PASS。仓库没有 React 组件测试框架或 lint 脚本；没有安装依赖、进行真实账号/设备验收、修改 SQL、部署或 push 前端。Slice 2 本地 `PASS`，下一步 Slice 3 ModuleHub + Space-scoped history/create；v0.1.14 整体仍在开发。

# 2026-09-26 - v0.1.14 回顾 Slice 1 Production Backend Rollout — PASS

- 在干净且与 `origin/main` 一致的 `4dc096fcb644497e15b7103af1a08212da307613` 上，确认唯一 forward patch 与已推送 Git blob 一致（306 行；SHA-256 `41cb53b1e7c373e82dcf372261047fe066d5a395851d019456903b6d8d3abf34`）。紧邻 apply 的 Production 只读检查确认回顾对象仍缺席、模块与 lifecycle 前置定义未漂移，既有数据计数和身份指纹与先前 preflight 一致。
- 仅执行一次 `supabase db query --linked --file supabase/patches/2026-09-26-v0.1.14-review-foundation.sql`；补丁自带 `BEGIN/COMMIT`，命令退出码 0，未返回 SQL error。没有重放完整 schema、拆分执行、修补或其他 Production 写入。
- 只读 postflight 确认两表、8 项约束、4 个索引、3 个触发器、2 条 SELECT policy 和四个窄写 RPC 已部署；RLS 开启，`authenticated` 仅有受 RLS 约束的表 SELECT 与授权 RPC EXECUTE，`anon` 无回顾表访问。回顾函数及模块开关函数体与 committed patch 一致，四个 v0.1.13 lifecycle 函数未漂移。
- 4 Spaces、5 memberships、4 module rows、4 Events、5 Tasks、12 reminder ledger rows 的计数、身份及全行指纹在 apply 前后完全一致，邀请码指纹亦一致；review rounds、entries、module rows 均为 0。未部署回顾前端、创建 Review 测试数据或进行真实账号/设备验收。Slice 1 Production backend `PASS`；v0.1.14 整体仍在开发。下一步 Slice 2 直接复用已部署的 save/mark RPC。

# 2026-09-26 - v0.1.14 回顾 Slice 1 Backend Foundation — LOCAL PASS / PRODUCTION PREFLIGHT PASS

- 在已冻结 [回顾规格](./v0.1.14_STRUCTURED_CHECKIN_SPEC.md)下，更新 canonical `supabase/schema.sql` 并准备单份 additive forward patch：Space-owned `review_rounds`、固定 participant snapshot `review_entries`、唯一编号与身份约束、双条件读 RLS、表级只读 ACL、四个以 `auth.uid()` 授权的窄 RPC，以及 owner-only `review` 模块开关。创建、成员生命周期和模块关闭复用现有 Space advisory + row lock 顺序；未修改 v0.1.13 lifecycle RPC。
- 本地测试先验证新表/RPC 不存在的红灯，再将 patch 仅应用到本机 Supabase 测试数据库。最终 `supabase test db --local`：11 文件、505/505 PASS（新增回顾 117 项）；回顾双会话 3/3、既有 lifecycle 双会话 9/9 PASS。更新一条旧模块测试的错误文案预期，仍断言 `lists` 被拒绝。canonical schema 与 patch 的 review foundation、模块 RPC 和 ACL SQL 块逐字一致。
- Production READ-ONLY preflight `PASS`：v0.1.13 schema 与 patch assumptions 兼容；review objects / functions / policies / triggers / index 均不存在，review module rows 为 0；4 个 Space、5 条成员关系无成员 invariant blocker；lifecycle definitions 与 repo canonical 一致。RLS/ACL/RPC security surface、编号锁前置条件、existing-data safety 及 schema/patch parity 均通过，blockers 为 `None`。
- Production 仍为 v0.1.13；preflight 只执行只读查询，未应用 patch 或改变数据。前端和 authenticated manual acceptance 尚未开始。下一步为 Production forward patch + read-only postflight，须在 Slice 1 commits 推送后按独立 rollout 授权执行。

# 2026-09-25 - v0.1.14 回顾 Design Freeze — DESIGN FROZEN

- 基线为 `main = origin/main = 731028b06eeabad688cec8be197d690f174284a5`，开始前工作区干净。复核现有 `spaces / space_members / space_modules`、Tasks-only 模块开关、v0.1.13 Shared 两人上限及 leave/remove/delete 生命周期后，建立 [v0.1.14 canonical 规格](./v0.1.14_STRUCTURED_CHECKIN_SPEC.md)。
- 冻结创建时 participant snapshot、当前成员与当轮 participant 双条件访问、历史保留及重入、Shared 双人创建、Space 内并发编号、日期更正、四字段 revision 状态、模块关闭和响应式 UI；列出五个 bounded slices 与验收条件。无剩余阻止实施的产品或架构决定。
- 本轮仅文档变更；未更改业务代码、SQL、依赖或 Production，未执行真实账号/设备验收，未 commit/push。docs-only `git diff --check` PASS；新增规格的尾随空白与相对链接检查 PASS。

# 2026-09-25 - v0.1.13 Final Regression + Closeout — CLOSED / PASS

- Baseline was `main = origin/main = c08e9f1bd2d583a65fb42d68588b531ca6e0216c`, with a clean working tree before closeout. Focused lifecycle/Space Management Node tests passed **46/46**, full Node passed **276/276**, `npm run build` passed, and `git diff --check` passed.
- Read-only Production verification: Vercel Production deployment `6662531970` for source `c08e9f1bd2d583a65fb42d68588b531ca6e0216c` is `success`; public entry and active JS/CSS assets returned HTTP 200. Supabase returned all four expected lifecycle RPC signatures with hardened `search_path`, `SECURITY DEFINER`, authenticated EXECUTE, and no anon/public/service_role EXECUTE.
- **Authenticated / mobile / installed-PWA acceptance: user-reported PASS.** Codex did not operate user accounts, OTP/Magic Link, browser sessions, or PWA. No authenticated acceptance was repeated by Codex.
- v0.1.13, Slice 1 and Slice 2 are recorded `CLOSED / PASS`. This closeout changes governance documentation only; no business code, UI, backend, SQL, or Production data changed.
- Next Action is next-version product planning and candidate reprioritization (including Structured Review / Check-in and Shared Lists), not implementation. Personal Event projection/share remains a future direction with one canonical owner Space; it is outside v0.1.13.

# 2026-09-25 - v0.1.13 Slice 2 Final Implementation / Review PASS

- At this implementation/review checkpoint, Slice 2 was locally `PASS` and authenticated Production acceptance was still pending. The four deployed lifecycle RPC signatures/grants were rechecked read-only against Production; the user later completed acceptance, recorded in the final closeout above. Full Node 276/276, `npm run build`, and `git diff --check` passed at this checkpoint.
- The approved changes are ready for normal commit and push through the Vercel Git integration. Production database/backend were not changed. User account, Magic Link/OTP, session, browser login and PWA acceptance remain for the user.

# 2026-09-25 - v0.1.13 Slice 2 State Review Correction — PASS

- Leave/delete RPC success now clears in-memory and stored `selectedSpaceId` and exits Space Detail before refreshing the Space list. A failed refresh leaves the management recovery view with a readable error; remove/transfer success keeps the valid current selection and reloads detail. RPC rejection still refreshes canonical state without assuming a deletion succeeded.
- Lifecycle code does not set `calendarFilter` or `taskFilter`. Their existing eligibility checks may return `all` when a selected Space is no longer valid; Calendar applies its canonical correction on Calendar entry. This is the accepted filter contract.
- Focused 46/46 and full Node 276/276 regressions, TypeScript/Vite build, and diff check pass. No backend/SQL, Production write, real-login, dependency, commit, push, or deploy action occurred. Status: `V013_SLICE2_REVIEW_PASS`; manual acceptance pending.

# 2026-09-25 - v0.1.13 Slice 2 Local Space Detail Lifecycle Controls — Review Checkpoint

- Added Shared Space Detail danger controls for ordinary-member leave and owner-only remove/transfer/delete, with target restricted to the other ordinary member. Personal Space retains module settings and has no lifecycle controls. All actions require confirmation; hard delete requires a second confirmation. A submission guard prevents repeated RPC calls.
- Before the single canonical lifecycle RPC, the client rereads the Space list and members; backend authorization remains authoritative. Success and stale/error paths refresh the canonical list and remount detail membership state. Lost or deleted Space detail returns to management. Calendar/Task filter selection is not set by lifecycle; Calendar's existing invalid-filter normalization now waits until Calendar is opened.
- Focused lifecycle/management tests 8/8 and the full Node regression 271/271 passed; `npm run build` and `git diff --check` passed. No backend, Production, real-login, PWA, dependency, commit, push, or deploy action occurred. Status: `V013_SLICE2_READY_FOR_REVIEW`; manual acceptance remains pending.

# 2026-09-25 - v0.1.13 Slice 1 — CLOSED / PASS

- Final diff review found only the approved Slice 1 backend patch, canonical schema, DB/concurrency tests, the compatibility adjustment to an existing reminder test, and project documentation. No unrelated file or test-generated artifact remains.
- Recorded verification is complete: local DB 388/388, two-session concurrency 9/9, Node 266/266, `npm run build` PASS, and `git diff --check` PASS. Production preflight, the single forward patch, and postflight are `PASS`; data fingerprints and five sent historical orphan reminder rows were unchanged.
- Slice 1 closes as `CLOSED / PASS`. Next Action: Slice 2 Space Detail lifecycle controls. No new Production mutation, frontend deployment, or Slice 2 implementation belongs to this closeout.

# 2026-09-25 - v0.1.13 Slice 1B — Production Backend Rollout / Postflight PASS

- Repeated Production read-only preflight: 4 Spaces (2 Personal, 2 Shared), 5 memberships, no owner/capacity or Event reference anomaly, expected dual member FKs, existing trigger/function/RLS/ACL alignment, four lifecycle RPCs absent, and 5 sent historical orphan reminder rows. The existing claim function bodies matched the repository baseline exactly.
- Applied only `supabase/patches/2026-09-25-v0.1.13-space-lifecycle-slice1a.sql` to Production. No reset, historical migration rewrite, extra Production SQL mutation, frontend deployment, commit, or push.
- Postflight: four authenticated-only lifecycle RPCs and restricted internal helper, valid owner index, five enabled lifecycle triggers, 18 application-role TRUNCATE denials, unchanged 15 FKs/RLS/policies, and exact preflight/postflight business-data fingerprints. All 12 reminder ledger rows, including the 5 sent historical orphans, remain unchanged. Reminder schedule trigger/function and both claim bodies are healthy; one active Cron job had 60 successes and zero failures in the preceding 60 minutes.
- At the Slice 1B closeout checkpoint, status was `SLICE_1_BACKEND_PRODUCTION_PASS`; Slice 2 UI had not started, and the accepted Production frontend was v0.1.12. Current Slice 2 status is recorded in the later entries above.

# 2026-09-25 - v0.1.13 Slice 1A — Local Backend + ACL Recovery

- Slice 1A local SQL implements bounded Shared Space leave, member removal, ownership transfer and hard delete with database owner/capacity guards, scoped Event deletion, membership/Event/claim serialization, and preserved reminder history. The extra `space_members.user_id → auth.users` cascade is represented in canonical schema. No UI or Production change occurred.
- Read-only Production ACL audit found effective `TRUNCATE` for `anon`, `authenticated`, and `service_role` on `profiles`, `spaces`, `space_members`, `events`, `event_occurrence_exceptions`, and `tasks`. Repo-wide search found no runtime or Edge Function dependency; an old test truncates only its own temporary table. The local forward patch and canonical schema revoke only `TRUNCATE` on those six tables for those three app roles. DB owner/migration roles are outside the runtime invariant boundary.
- Local verification: six-table/three-role privilege check and role-specific `TRUNCATE ... CASCADE` rejections; full pgTAP regression 388/388; two-session concurrency 9/9; Node tests 266/266; `npm run build`; `git diff --check`. Generated Python cache was removed. The old reminder pgTAP fixture was adjusted to respect the new two-member/owner constraints; no production dependency or secret changed.
- Status: `SLICE_1A_READY_FOR_PRODUCTION_REVIEW`. Production patch remains unapplied. Repeat read-only Production preflight before a separately authorized backend rollout; do not commit or push as part of this checkpoint.

# 2026-09-25 - v0.1.12 Module Hub + Space Management Navigation — CLOSED / PASS

- User reported final authenticated Production and installed-PWA acceptance `PASS`. Slice 4 Final Regression + Production/PWA Acceptance and v0.1.12 are `CLOSED / PASS`; Slices 1–3 remain `CLOSED / PASS`. Production deployment of accepted frontend commit `9847a0761e117234e10e219ec9c8d4bae25a850e` was verified in the release gate; the full Node suite passed 266/266, build passed, and public shell/assets loaded.
- The accepted product uses 首页 / 日历 / 功能中心 / 我的, with Tasks as the only Hub module and Space management under 我的. UI visual refinement, unused `MemberSheet.tsx`, `space_modules` Realtime, and Calendar all-Space create remain deferred and are not closeout blockers. This closeout changes governance only; v0.1.13 Space Lifecycle & Membership Safety is `PLANNED` next, with no implementation started.

# 2026-09-25 - v0.1.12 Slice 3 Final Review and Local Acceptance — CLOSED / PASS

- User reported authenticated manual acceptance `PASS` for the one-time navigation switch and Aggregate Tasks UI. Final review confirmed four primary tabs, Tasks-only Module Hub, canonical aggregate reads and actions, independent all/single eligible-Space filter, scoped Task Realtime cleanup, and My → Space Management. Unused `MemberSheet.tsx` remains in the repository pending a separate deletion decision.
- Final verification passed: focused `node --test` 19/19, full Node suite 266/266, `npm run build`, and `git diff --check`. Slice 3 closes locally while v0.1.12 remains `IN PROGRESS`. Slice 4 final regression and Production/PWA acceptance is next; no Production or device acceptance is inferred from this local result. No backend, SQL, dependency, or external project change.

# 2026-09-25 - v0.1.12 Slice 3 One-time Navigation Switch + Aggregate Tasks UI — Local Implementation

- Replaced the primary 空间 destination with 功能中心 and moved daily Tasks to a Tasks-only Module Hub. Aggregate Tasks reads the complete member-visible set in Tasks-enabled Spaces, uses an independent all/single eligible-Space filter across Open and Completed, shows source Space labels, and reuses canonical Task Sheet actions and ordering. Old Space Hub daily navigation and temporary legacy Space state were retired; My Space Management, Home and Calendar remain separate.
- Create defaults to the selected eligible Space or Personal under all. A disabled Personal default remains visible and unsavable until the user actively chooses an enabled target. Pre-insert membership, module and assignee checks, confirmation, target-switch assignment reset, canonical `space_id` mutations, fail-closed reads and per-filter Task Realtime subscriptions remain in place. `space_modules` Realtime and polling were not added.
- Read-only backend gate found all required linked Task/module RLS, trigger and Realtime capabilities; the frontend target matches the linked project. Pre-closeout Slice 3 focused Node tests `24/24`, full Node suite `266/266`, form/UI retest `7/7`, post-review create tests `5/5`, `npm run build`, `git diff --check`, and unauthenticated local port `5175` HTTP `200` passed. Static 320px/390px preview checked the four tabs, Hub, Task filter/cards, and Task Sheet; a long-name save button was made height-flexible. No backend, SQL, dependency, external project, commit, push or deployment change occurred during local implementation; final acceptance is recorded above.

# 2026-09-25 - v0.1.13 Roadmap Decision — Space Lifecycle & Membership Safety

- After v0.1.12 closes, prioritize Space Lifecycle & Membership Safety before adding further Space-owned modules. Candidate capabilities are leaving Shared Space, removing a member, ownership transfer, and deleting Shared Space.
- Personal Space cannot be deleted or left; owner exit must not create an ownerless Shared Space; lifecycle and destructive operations need explicit permission/data-integrity design and atomic backend-owned behavior. Detailed schema, RPC, permission, and UI design remains open. Structured Review / Check-in and Shared Lists remain candidates after v0.1.13.

# 2026-09-25 - v0.1.12 Slice 2 Space Management — CLOSED / PASS

- Approved Slice 2 moves management into 我的 → 空间管理 → Space Detail while keeping 首页 / 日历 / 空间 / 我的 and the old Hub for Slice 3. Personal detail shows identity and Tasks module controls only; Shared detail shows members/roles, invitation code actions, and Tasks module controls. The Space list distinguishes duplicate Shared names visually.
- The old Hub and new management page share the existing create/join RPC flow, member reader, invite-code RPC, and Tasks module state/toggle semantics. `selectedSpaceId` is now management/detail selection; the temporary old Hub uses `legacySpaceId`, while Calendar's filter and create target remain independent. No backend/schema/RPC, dependency, Task persistence, or module Realtime change.
- Read-only alignment: local frontend target matches the linked Supabase project; linked catalog reports the required Space/module/Task tables and Personal/create/join/rotate/toggle RPCs present. Linked RLS, module SELECT and RPC EXECUTE grants, owner-only toggle guard, and Personal invite-code guard passed. Existing SQL test covers Task data preservation on disable/re-enable. Focused Node regressions `61/61`, full Node suite `261/261`, `npm run build`, and `git diff --check` passed; the existing local server on port `5175` returned unauthenticated HTTP 200.
- The user reports authenticated manual acceptance `PASS` for the frozen functional scope: My → Space Management, Personal/Shared lists and details, member/role and invite behavior, Tasks module toggle, create/join reuse, selectedSpaceId responsibility, and the temporary old Hub. Functional behavior is accepted. UI visual refinement is intentionally deferred to a later unified UI/design pass and is not a Slice 2 blocker. No backend, commit, push, or deployment occurred during acceptance.

# 2026-09-25 - v0.1.12 Slice 1 Aggregate Tasks Foundation — Accepted Closeout

- The user accepted Slice 1 as `CLOSED / PASS` after the narrow pre-commit corrections and review. v0.1.12 remains `IN PROGRESS`; Slice 2 My → Space Management → Space Detail is next, followed by the one-time Slice 3 navigation switch and Slice 4 acceptance. This closeout does not change product behavior or Production.
- The accepted working tree passed focused Aggregate Tasks tests `11/11`, full applicable Node suite `257/257`, `npm run build`, and `git diff --check` before its single normal commit. No backend, SQL, dependency, or deployment change.

# 2026-09-25 - v0.1.12 Slice 1 Pre-Commit Review Corrections

- A focused regression first reproduced that a successful Tasks-module page with `data=null`, `count=0`, and no error silently became an empty eligible set. The Tasks aggregate reader now rejects that malformed page; a valid empty array still means no enabled module rows. No Calendar pagination semantics changed.
- Corrected the current v0.1.12 handoff order: Slice 2 My → Space Management → Space Detail; Slice 3 one-time 功能中心 + Aggregate Tasks UI navigation switch and old Space-first daily-content retirement; Slice 4 regression, authenticated and Production acceptance. v0.1.12 remains `IN PROGRESS`, Slice 1 under review, and Production unchanged.
- Focused Aggregate Tasks tests `11/11`, full applicable Node suite `257/257`, `npm run build`, and `git diff --check` passed. No UI, backend, dependency, commit, push or deployment change.

# 2026-09-25 - v0.1.12 Slice 1 Aggregate Tasks Foundation — Local Automated Pass

- Baseline matched the approved review: `main` and `origin/main` at `554430c994040785e1d2db9a045405b925d1191d`, clean tree and 0/0 ahead/behind before edits. The approved architecture keeps Tasks owned by one Space and Aggregate Tasks as a complete member-visible view.
- Added a bounded read helper and Supabase adapter: membership-derived Spaces with explicit Tasks `enabled=true`, independent `all`/single-Space filter correction, complete 500-row Task pagination, canonical `groupTasks` ordering, current Space ID/name source mapping, and request-generation protection. Module-read errors stay explicit; Task reads include both statuses, other assignees and all due dates. Existing `space_modules` and `tasks` member SELECT policies cover the read path; no backend change was identified.
- Added focused tests for eligibility, filter correction, pagination, completeness, ordering, source identity, error containment and stale responses. Full applicable Node suite `256/256`, `npm run build`, and `git diff --check` passed. Current `首页 / 日历 / 空间 / 我的` navigation, Space Hub, Tasks UI, backend, dependencies and Production are unchanged. Slice 1 is locally implemented and ready for code review; v0.1.12 remains in progress. No commit, push or deployment was performed.

# 2026-09-25 - v0.1.12 Module Hub + Space Management Navigation Roadmap Re-freeze

- v0.1.11 remains `CLOSED / PASS`. The frozen v0.1.12 product direction is a module-first navigation migration to the semantic target `首页 / 日历 / 功能中心 / 我的`; the exact Chinese tab label may be confirmed in the next READ-ONLY repo / product / architecture design review. v0.1.12 implementation has not started.
- Tasks is the only currently implemented optional module and the only one to migrate first. Module enablement stays per-Space in `space_modules`; each module's Space view filter is independent and includes only Spaces where it is enabled. Calendar's `calendarFilter`, canonical Space ownership (`ownership ≠ view`), the Space persistence model, and both v0.1.11 Home quick-create actions remain unchanged. Unimplemented modules get no placeholder or generic module/plugin framework.
- “我的” is directed toward profile, Space management, and general settings; Space details may contain member, invite, setting, and module-switch controls. v0.1.13 remains a scope decision between Structured Review / Check-in and Shared Lists. Review priority has risen, but neither candidate is selected; later module priority/order remains open.
- This is a docs/governance-only roadmap change: no implementation, SQL, backend, dependency, or deployment work.

# 2026-09-25 - v0.1.11 Slice 4 Production Installed PWA Acceptance + Final Closeout

- 用户报告 Production installed PWA 人工验收 `PASS`：最终首页入口直达正确表单；日程/任务 Personal 默认与 Shared 切换、确认目标和实际归属正确；保存后首页立即刷新；布局、safe-area/keyboard/overflow、一级导航以及日历单 Space 和空间任务原入口回归均正常，无白屏、卡死或明显交互问题。验收时 Production URL 对应包含 Slice 4 的前端提交 `f916dc0f0a1962facca44f4174241031b4f44bf2`。
- 专门的 iPhone Safari 最终验收为 `NOT RUN`，未推断为 PASS；这不是 blocker。结合既有 Desktop 人工验收 PASS，Slice 4 与 v0.1.11 更新为 `CLOSED / PASS`。Slice 3 独立错误/重试模拟仍 `NOT RUN / DIFFICULT TO SIMULATE SAFELY`，不是本版本 blocker。
- 只更新治理文档，不改业务代码、backend/schema/RPC、依赖或认证会话。未来 IA 和 Calendar 创建入口讨论仅记录为 future direction / consideration，不实施，也不自动纳入 v0.1.12。

# 2026-09-25 - v0.1.11 Slice 4 Desktop Authenticated Acceptance

- 用户报告已在本地新前端完成真实账号 Desktop 验收并通过：首页两个区块入口直达正确创建表单；日程与任务默认 Personal，主动切 Shared 后目标显示与实际保存归属正确，首页和对应 Space 内数据立即可见。
- 用户还验证了关闭 Personal Tasks 时没有 Shared fallback、须主动选启用目标；取消二次确认后草稿保留且无写入；确认阶段关闭重开会清除旧状态；快速连续确认只生成一条记录；日历单 Space 日程和空间任务的本地直达创建均通过回归。
- Slice 4 当前状态为 `LOCAL IMPLEMENTATION + DESKTOP AUTH ACCEPTANCE COMPLETE / PRODUCTION IPHONE/PWA ACCEPTANCE PENDING`。iPhone Safari 与已安装 PWA 最终验收必须等正常提交推送并完成 Vercel Production 部署后执行。Codex 未操作真实登录、手机或 PWA。没有改后端。

# 2026-09-25 - v0.1.11 Slice 4 首页区块快捷创建 UX 调整

- 根据人工验收开始时的最终决定，移除首页标题创建按钮及旧类型选择面板；“近期日程 +”和“需要处理的任务 +”分别直接进入对应创建流程。个人空间缺失时明确选择保存空间；任务无已启用目标或模块读取失败时在对应区块显示原因和重试，不打开不可保存的任务表单。
- 保留现有目标空间安全、表单内第二次确认、请求竞态保护、同步防重复提交、草稿保留与主动刷新；日历单空间日程和空间任务本地入口未改变。旧入口组件、状态、处理函数和测试断言已清理。
- 聚焦测试 10/10、完整适用 Node 测试集 246/246、`npm run build`、`git diff --check` 和本地 5175 无登录态 HTTP 200 均通过；最终入口的真实账号与设备验收仍待用户完成，状态为 `LOCAL IMPLEMENTATION COMPLETE / MANUAL AUTH ACCEPTANCE PENDING`。未改后端、依赖或外部项目文件；未 commit、push、deploy。

# 2026-09-25 - v0.1.11 Slice 4 首页快捷创建本地实现与验收前检查

- 第一版本地入口随后由上方同日 UX 调整替代；日历单空间日程和空间任务本地创建保持原直接保存路径。首页创建独立默认 Personal Space，绝不取 `selectedSpaceId` 或静默改投 Shared。
- 复用现有 EventSheet/TaskSheet；新增目标选择与同一 Sheet 内的第二次目标确认。切目标清除旧日程 audience / 任务 assignee，保留普通草稿；保存前重读当前 Auth 用户、Space 成员、目标成员以及任务模块，未知状态阻止写入。同步提交锁防重复确认，成功后主动刷新首页。首页后台成员刷新保持打开的创建草稿。
- 聚焦测试通过；完整适用 Node 测试集 245/245 PASS，`npm run build`、`git diff --check` 和本地 5175 无登录态 HTTP 200 通过。只读前后端环境核对确认配置目标与已关联项目一致，现有表、行级权限、插入规则、日程归属触发器、任务分配外键及模块读取权限齐备。没有读取或打印密钥值、操作真实登录态或修改 Production 业务数据。
- Slice 4 为 `LOCAL IMPLEMENTATION COMPLETE / MANUAL AUTH ACCEPTANCE PENDING`；用户在桌面、320px、iPhone Safari、installed PWA 和 A/B 会话的实际验收尚未运行。Production 继续包含 Slices 1–3。未改 SQL/RPC/Edge Function、依赖或其他项目文件；未 commit、push、deploy，也未关闭 v0.1.11。

# 2026-09-25 - v0.1.11 Slice 3 Production Acceptance + Final Governance Closeout

- User confirmed Vercel Production includes Slice 3 and reported final manual acceptance `PASS` on desktop, Vercel Production, iPhone Safari, and installed PWA. The accepted scope includes Home default and all four tabs; Personal/Shared Event aggregation, labels, date window, ordering, canonical Event Sheet, editing and recurrence; eligible cross-Space Task aggregation, ordering/exclusions, canonical Task Sheet, edit/complete; module disable/re-enable; Home leave/return; A/B Event and Task Realtime; narrow viewport; and the Space → Tasks navigation fix.
- Slice 3 Home Aggregation is `CLOSED / PASS`. Independent Event/Task section error/retry remains `NOT RUN / DIFFICULT TO SIMULATE SAFELY`; second Shared Space is `N/A / NOT RUN`. Neither is a blocker or a PASS claim. Overall v0.1.11 remains `IN PROGRESS`; Slices 1–3 are `CLOSED / PASS`, and Slice 4 Global Create Safety is `NOT STARTED`.
- At that time, the next phase was Slice 4 repo/design review and planning. Its entry design was later refined to Home section actions. This governance closeout changed documentation only; no business code, backend/schema/RPC, dependency, or authenticated browser operation changed.

# 2026-09-25 - v0.1.11 Slice 3 Local Closeout / Pre-Commit Review

- User-reported desktop manual acceptance passed the four tabs and default Home; Personal + Shared Event aggregation, source labels, three-day range, all-day ordering, five-row expand/collapse, canonical Event Sheet, ordinary edit and existing recurrence flow; cross-Space eligible Task aggregation, due ordering/exclusions, five-row expand/collapse, canonical Task Sheet, edit and completion; module disable/re-enable; Home leave/return; A/B Event and Task Realtime; narrow viewport; and the Space → Tasks navigation regression retest.
- Independent Event/Task section error/retry simulation remains `NOT RUN / DIFFICULT TO SIMULATE SAFELY`; no backend or network failure was induced. Second Shared Space is `N/A / NOT RUN`; no Space was created for acceptance. iPhone Safari and installed PWA remain pending because Production still serves Slice 1–2.
- Final local automated verification: full applicable Node suite 236/236, `npm run build`, and `git diff --check` passed. Pre-commit review found only the Slice 3 frontend, regression tests and relevant status documentation; no backend/schema/RPC, dependency, Slice 4, future-module or generated artifact change. Slice 3 remains `LOCAL IMPLEMENTATION + DESKTOP MANUAL ACCEPTANCE PASS / PRODUCTION DEVICE ACCEPTANCE PENDING`, not `CLOSED / PASS`. No push, deploy, or authenticated browser operation by Codex.

# 2026-09-25 - v0.1.11 Slice 3 Space Tasks Navigation Acceptance Fix

- User-run authenticated Slice 3 acceptance passed the four top-level tabs, default Home, cross-Personal/Shared Home Event aggregation and source Space labels, then found a blocker at Space Hub → Tasks: the Task page flashed and returned to Hub. Acceptance paused for this local frontend correction.
- Limited the Space Tasks/Completed redirect and TasksArea Hub fallback to an authoritatively `disabled` module. During module `loading` or `error`, the current Tasks screen remains visible with a loading indicator or error/retry; cached Task rows, creation and mutations remain unavailable until `enabled` is confirmed. Retry rereads only the current Space module state; a confirmed disable still returns to Hub.
- The new regression test failed before the fix and passed afterward for loading → enabled, loading → error, error → retry → enabled and loading → disabled state/render transitions. Focused navigation/Space/Tasks/Home checks, the full Node suite, build and diff check passed. No backend, dependency, authenticated session operation, commit, push or deployment occurred. Slice 3 remains `MANUAL AUTH ACCEPTANCE PENDING`; only Space → Hub → Tasks requires immediate user retest before the paused acceptance continues.

# 2026-09-24 - v0.1.11 Slice 3 Home Aggregation — Local Implementation / Manual Acceptance Pending

- Implemented the approved four-tab Home as an all-membership-Spaces view independent of `selectedSpaceId` and `calendarFilter`. Event candidates cover today plus two local days, include complete recurring sources and exceptions, and sort all-day before timed within a day. Task candidates include eligible open shared/self-assigned Tasks due through seven future days or undated, only from Tasks-enabled Spaces. Both sections collapse to five with inline expand/collapse and show direct source `space.name` labels.
- Reused canonical Event/Task Sheets with explicit source Space/member context. Each section has independent loading, empty, error and retry states; a failed required read clears only its own section. Home-only per-Space Event/Task channels subscribe while active, coalesce changes, re-read on reconnect and tear down on exit. Module state is reread on re-entry/focus/reconnect; `space_modules` remains outside Realtime.
- Focused Home/navigation/Space tests, full applicable Node suite, `npm run build` and `git diff --check` passed. A read-only target/catalog check matched local dev/build frontend URLs to the linked Supabase project and confirmed required tables, RLS, Event/Task publication and RPCs. No backend, dependency, secret output, commit, push, deployment or Codex-operated authenticated session. User-run real-account and device acceptance is pending; Slice 3 is not `CLOSED / PASS`.

# 2026-09-24 - v0.1.11 Slice 2 Aggregate Calendar — Production Closeout

- User-run bounded Production smoke passed on `https://cross-platform-shared-calendar.vercel.app/`: the deployed frontend includes Slice 2; all/one aggregation and create behavior, Event Space context, Today/Week/Month navigation and current-period actions, Hub → Calendar filter, rapid-filter stale-data isolation, and A/B Realtime create/update/delete passed.
- Slice 2 is `CLOSED / PASS` after local implementation, automated verification, local authenticated acceptance, Production frontend rollout and bounded Production smoke. This frontend-only Slice made no backend rollout.
- Dedicated iPhone Safari, installed PWA and final 320px device checks remain `DEFERRED / NOT RUN`; second Shared Space coverage is `N/A / NOT RUN`. These are recorded coverage limits, not blockers. Overall v0.1.11 remains `IN PROGRESS`; Slices 3–4 are `NOT STARTED`.

# 2026-09-24 - v0.1.11 Slice 2 Final Local Closeout Review

- User-run authenticated functional checks 1–10 and Today/Week/Month navigation revalidation passed. Calendar Header UI is frozen. Slice 2 device checks 11–13 remain `DEFERRED / NOT RUN`; second Shared Space check 14 is `N/A / NOT RUN`.
- Final code, scope and Git-hygiene review found no blocker or out-of-scope implementation. Focused Node tests 16/16, full Node tests 228/228, `npm run build` and `git diff --check` passed. No backend, dependency, secret, build-artifact, or unrelated file is in the change set.
- Slice 2 local implementation and acceptance are ready for commit; Production rollout and bounded smoke remain pending. Overall v0.1.11 remains `IN PROGRESS`, and Slice 2 is not `CLOSED / PASS`.

# 2026-09-24 - v0.1.11 Slice 2 Calendar-Month Navigation Acceptance Fix

- User manually revalidated Today previous/next day, repeated navigation and `回到今天`: `PASS`; Week previous/next week: `PASS`.
- Month arrows now move exactly one calendar month rather than a fixed 30 days. A small local-date helper preserves the day when possible and clamps to the destination month's last day, including leap years and year boundaries. Header UI, Today/Week navigation and current-period actions are unchanged.
- Focused Node tests, full Node tests, build and diff check passed. Month navigation awaits final user revalidation. Checks 1–10 remain `PASS`; 11 iPhone Safari, 12 installed PWA and 13 final 320px device check are `DEFERRED / NOT RUN`; 14 second Shared Space is `N/A / NOT RUN`. Slice 2 remains `IN PROGRESS / MANUAL_AUTH_ACCEPTANCE`; no commit, push or deployment occurred.

# 2026-09-24 - v0.1.11 Slice 2 Today Navigation Functional Acceptance Fix

- User-run functional checks 1–10: `PASS`, with a Today arrow defect found during acceptance. `CalendarDateNavigation` used the Week `±7` fallback for Today; the arrows now use `±1` day for Today while Week `±7` and Month `±30` remain unchanged. The always-visible current-period action and Header layout are unchanged.
- Focused tests cover single and repeated Today arrows, Week arrows, existing Month month-end behavior, and all three current-period actions. Full Node suite, build and diff check passed.
- Manual functional revalidation remains pending. Checks 11 iPhone Safari, 12 installed PWA and 13 final 320px device check are `DEFERRED / NOT RUN`; check 14 second Shared Space is `N/A / NOT RUN`. Slice 2 remains `IN PROGRESS / MANUAL_AUTH_ACCEPTANCE`. No commit, push or deployment occurred.

# 2026-09-24 - v0.1.11 Slice 2 Calendar Header Final Acceptance Fix

- Kept the accepted bounded, equal-width Space/View selector row and moved the current-period action between the unchanged date arrows.
- `回到今天` / `回到本周` / `回到本月` now always appears for its view and returns to today, including when the selected date is already in the current period. Removed the period-comparison logic used only to hide this button.
- Focused Node tests, full Node tests, build and diff check passed. Manual functional acceptance remains pending; Calendar Header styling is frozen unless acceptance finds a functional bug. No backend, dependency, commit, push or deployment change was made.

# 2026-09-24 - v0.1.11 Slice 2 Calendar Header Compact-Row Acceptance Fix

- User-run acceptance requested removal of the visible `空间` / `视图` captions and placement of the conditional current-period action beside both selectors.
- The two accessible selectors now show only their current values and chevrons. A bounded, shrinkable two-column selector group shares the header row with the optional right-aligned current-period action; the unchanged previous/next arrows occupy the row below. At narrow widths, long Space names truncate while each control retains its touch height.
- Focused Node tests 17/17, full Node tests 228/228, `npm run build` and `git diff --check` passed. Structural tests cover the shared bounded row, accessible selector names, hidden/visible current-period action, and separate date arrows; user-run device revalidation remains pending.
- Slice 2 remains `IN PROGRESS / MANUAL AUTH ACCEPTANCE`; the changed header awaits user revalidation. No backend, dependency, commit, push or deployment change was made.

# 2026-09-24 - v0.1.11 Slice 2 Calendar Header Period-Action Acceptance Fix

- User-run acceptance requested equal-width, left-aligned Space/View selectors and a current-period return action only when Calendar displays a different day, week or month.
- The header now uses a bounded two-column grid; both selectors share the same width and long Space names remain truncated. A small date-navigation component reuses the existing selected date, view mode, Monday week start and arrow offsets; it conditionally shows `回到今天` / `回到本周` / `回到本月` and keeps both arrows available.
- Focused Node tests 17/17, full Node tests 228/228, `npm run build` and `git diff --check` passed. Structural layout coverage checks the bounded equal-width grid and truncated Space name; user-run 320px/device acceptance remains pending.
- Slice 2 remains `IN PROGRESS / MANUAL AUTH ACCEPTANCE`; this local UI change awaits user revalidation. No backend, dependency, commit, push or deployment change was made.

# 2026-09-24 - v0.1.11 Slice 2 Calendar View and Create-Label Acceptance Fix

- The user confirmed the prior Space-filter Sheet on desktop, then identified a remaining Shared Space type prefix in the new Event Sheet and the always-visible three-button Today/Week/Month switcher.
- New Event Sheet `保存到` now displays `space.name` directly. Calendar Space and view controls share one compact header row; the new view Sheet selects the existing `today | week | month` state. Both selectors use one open-Sheet state, so they cannot stack; Escape, backdrop, close button and option selection close the active Sheet. Date, filter, selected Space, Event mutation, recurrence and Realtime contracts remain unchanged.
- Focused Node tests 16/16, full Node tests 227/227, `npm run build` and `git diff --check` passed. The selector row uses a shrinkable Space label and fixed-width view control for narrow screens; real-device confirmation remains user-owned.
- Slice 2 remains `IN PROGRESS / MANUAL AUTH ACCEPTANCE`; the changed UI awaits user revalidation. No backend, dependency, commit, push or deployment change was made.

# 2026-09-24 - v0.1.11 Slice 2 Calendar Filter Manual-Acceptance Fix

- User-run acceptance confirmed `all` has no Event create action and single Personal/Shared filters retain create. Feedback identified repeated Space-type prefixes and an unscalable horizontal pill row.
- Replaced that row with one current-filter control and a mobile bottom Sheet. Filter choices show each Space's own name, select only `all | {spaceId}`, close after selection, and leave `selectedSpaceId` and Event create rules unchanged. The Sheet reuses existing safe-area, bounded scrolling and desktop-width patterns.
- Focused Node tests 15/15, full Node tests 226/226, `npm run build`, and `git diff --check` passed. Static width review covered the 320px, iPhone-width and desktop layout rules; real-device re-acceptance remains with the user.
- Slice 2 remains `IN PROGRESS / MANUAL AUTH ACCEPTANCE`; the user must recheck the changed UI in real browsers/devices. No backend, dependency, commit, push or deployment change was made.

# 2026-09-24 - v0.1.11 Slice 2 Aggregate Calendar — Local Implementation / Manual Acceptance Pending

- Implemented the independent session-only `all | {spaceId}` Calendar filter. `all` has no Event create action; a single-Space filter uses the existing Event Sheet with an explicit `保存到` target and membership checks at open/submit. Hub → 查看日历 selects its Space without changing `selectedSpaceId`.
- Added complete per-Space Event reads with 500-row exact-count pages and stable ID order, bounded recurring Event-ID exception batches with complete pagination, source-Space member context, canonical recurrence projection, source labels, and whole-Calendar error/retry instead of partial results. Existing Event/recurrence/Reminder mutation semantics remain; successful mutation closes the Sheet before starting an authoritative refresh.
- Calendar-only Realtime keeps one existing `space_id=eq.<id>` channel per visible Space, waits for subscriptions before initial read, coalesces bursts, invalidates dirty/stale reads, and tears down on filter, membership, account or tab change. No backend/schema/RPC/RLS/publication or dependency change was made.
- Focused Node tests and full Node suite passed; `npm run build` and `git diff --check` passed. Read-only environment alignment matched the frontend Supabase URL to the linked project and confirmed the existing Event/exception tables, RLS, four recurrence RPCs, Event publication and FULL replica identity. No credentials, authenticated sessions, Production business data, commit, push or deployment were used.
- Slice 2 is not `CLOSED / PASS`. Next: user-run authenticated Calendar acceptance at the manual checkpoint; address any findings before separate Git/deployment authorization.

# 2026-09-24 - v0.1.11 Slice 1 Navigation Foundation — Production Acceptance Closeout — CLOSED / PASS

- Automated verification and final code review passed: Node tests 213/213 and `npm run build`.
- User-run desktop authenticated acceptance passed: default Calendar and only `日历 / 空间 / 我的`; Personal/Shared list, selected Space, bidirectional switching and list→Hub→Calendar navigation; remembered selection without cross-Space leakage; Open/Completed Tasks and disable/re-enable with data preserved; My display-name persistence/restoration and device notification settings; logout, refresh while logged out, and relogin without stale navigation/Space state.
- The user confirmed the Production URL displays the Slice 1 navigation after pushes of implementation commit `3bc8d89642c687998acef17b3f1ef064baea2358` and Project State freshness commit `885fe901a9304f1a36c290324e845aa1031612f9`. This was a frontend-only rollout with no backend/schema/RPC or dependency changes.
- Post-deploy iPhone Safari and installed PWA acceptance passed: three-item navigation, Personal ↔ Shared, Event Sheet, Task Sheet, safe area and bottom-navigation clearance.
- Only Slice 1 is closed. Overall v0.1.11 remains `IN PROGRESS`; Slices 2–4 have not started. Next: Slice 2 — Aggregate Calendar planning / review. The user performed authenticated checks; Codex did not operate real login sessions.

# 2026-09-24 - v0.1.11 Slice 1 Final Review and Local Desktop Acceptance — PASS

- User-run local authenticated desktop acceptance passed: default Calendar; only `日历 / 空间 / 我的` visible and no Home; Personal and existing Shared Space list/current marker/create/join entries; Shared ↔ Personal list→Hub→Calendar flows; members, invite and Tasks module; remembered selection without cross-Space data leakage; Open/Completed Tasks and disable/re-enable with original data intact; My display-name edit/refresh persistence (original name restored), this-device notifications, logout, refresh-still-logged-out and relogin without old navigation/Space state leakage. Codex did not operate authenticated sessions.
- Full Slice 1 diff review found a single navigation owner in `CalendarApp`, concrete `selectedSpaceId`, one mounted current-Space business subtree, existing request guards and Realtime teardown, and no Task/Event query, recurrence, Reminder or module-permission rewrite. No Home, aggregation, Calendar filter, global create, backend/schema/RPC, dependency or unrelated cleanup was added. Full Node tests 213/213, `npm run build`, `git diff --check` and Project State structure/scope checks passed.
- At this pre-rollout review checkpoint, iPhone Safari and installed PWA checks had not yet been run. They subsequently passed after Production rollout, as recorded in the closeout above. No commit, push or deployment was performed during this earlier review; Slice 1 is now closed.

# 2026-09-24 - v0.1.11 Slice 1 Navigation Foundation — Local Automated Pass

- Implemented the approved three-entry `日历 / 空间 / 我的` shell. `CalendarApp` is the sole owner of top-level and Space-domain navigation, concrete `selectedSpaceId`, and the minimal Calendar date/view state. Calendar remains single-Space; the old SpaceSelector Sheet and duplicate Calendar/Hub switch entries were replaced by a Space page. Space list/create/join validates membership and enters Hub; Hub Calendar action preserves the selected Space. Tasks/Completed and Event/Task business queries, request guards, Realtime and Sheets retain their existing contracts.
- My now contains current-user display-name editing, this-device notification settings, and existing Push cleanup plus logout. The member Sheet remains a member list. Mobile nav uses 48px touch targets, safe-area bottom spacing, content padding and a lower z-index than business Sheets. No Home, aggregation, filter, global create, Task Calendar projection, backend/schema/RPC, dependency or unrelated product module was added.
- Full Node tests 213/213 and `npm run build` passed. Frontend target matches the linked Production Supabase project; linked read-only checks confirmed required tables, all 11 frontend RPC names, RLS and Event/Task Realtime publication. Static layout review passed. The subsequent desktop, Production rollout, iPhone Safari and installed PWA acceptance results are recorded in the closeout above. At this earlier local checkpoint no commit, push or deployment had occurred; its next stop was `MANUAL_AUTH_ACCEPTANCE_CHECKPOINT`.

# 2026-09-24 - v0.1.11 Navigation + Aggregation Design Freeze

- The user accepted the read-only `V011_SCOPE_READY` audit and froze the four-slice navigation/aggregation scope in `docs/v0.1.11_NAVIGATION_AGGREGATION_SPEC.md`. Five final corrections cover no temporary Home in Slice 1, Personal + existing Shared acceptance without making a test Space, zero-valid-Task-target handling, active-view-only aggregate Realtime, and canonical Event/Task detail navigation.
- Governance only: no business code, SQL/schema, dependency, Production, authenticated session, commit or push action. v0.1.10 remains `CLOSED / PASS`; v0.1.11 is `DESIGN FROZEN / IMPLEMENTATION NOT STARTED`. Next action: Slice 1 implementation planning/review.

# 2026-09-24 - v0.1.10 Final Closeout — CLOSED / PASS

- User-run Slice 3 authenticated Production acceptance passed. Personal Space owner disabled Tasks after preparing Open and Completed rows; the business entry and count disappeared while module controls remained, and re-enable restored both rows with their contents/status. Edit, complete, reopen, and delete worked after re-enable. Shared owner disable/re-enable preserved Tasks; Shared member had no toggle and saw the updated state after refresh/re-entry. Personal and Shared module state remained isolated, and iPhone/PWA controls behaved as expected.
- Known characteristic / future consideration: `space_modules` has no Realtime publication. An already-open Shared member page may temporarily retain the old Tasks entry after an owner disables Tasks. Refresh/re-entry updates the UI; database policy rejects writes immediately. This did not fail acceptance and does not reopen v0.1.10. No module Realtime backend change was made.
- v0.1.10 is `CLOSED / PASS`: Slice 1 `PRODUCTION BACKEND ROLLOUT PASS`, Slice 2 `CLOSED / PASS`, Slice 3 `CLOSED / PASS`. Delivery includes Personal Space and multi-space membership foundations, explicit selected/current Space switching, Personal Event/Task behavior, Shared create/join continuation, Tasks enable/disable with data preservation and owner-only toggle, Chinese Task UI copy, Production backend/frontend rollout, authenticated A/B acceptance, and iPhone/PWA acceptance. Shared remains capped at two members; cross-Space aggregation, final four-destination navigation, global `+`, Lists / Important Dates / Review, and module-state Realtime remain out of scope. v0.1.11 is `NOT STARTED`; next action is its Navigation + Aggregation scope / architecture audit.
- User performed all authenticated acceptance. Codex did not operate Magic Link / OTP or user sessions. No business code, backend/schema/RLS/RPC, dependency, or Production data/configuration was changed for this documentation closeout.

# 2026-09-24 - v0.1.10 Slice 3 Controlled Frontend Rollout — Unauthenticated Verified

- Final scope and Project State pre-push review passed. Focused Node 20/20, full Node 212/212, `npm run build`, and `git diff --check` passed. Implementation commit `d14b73f898b3015564960a91c4e17035ee0f8272` was normally pushed to `origin/main` with the required Project-State-Review trailer; no backend/schema/RLS/RPC, dependency, or module Realtime change was included.
- GitHub/Vercel Production deployment `6630561119` completed successfully from that exact commit. The public Production URL returned HTTP 200, its unauthenticated login entry rendered, and the active JS/CSS assets returned HTTP 200. The active JS contained Tasks module state/toggle, disabled-state, and Chinese Task UI markers, confirming the Slice 2 bundle is no longer the active entry point. No authenticated browser or PWA session was used.
- A linked Production read-only aggregate found 4 Spaces: 4 `tasks=true`, 0 `tasks=false`, and 0 missing Tasks rows. No unexpectedly disabled Space was found. The frontend deploy performed no module toggle; authenticated Production module-toggle acceptance is `NOT STARTED`, and v0.1.10 remains open. Users must close/refresh old tabs and fully restart PWA runtimes before manual acceptance because old Slice 2 JS still exposes the Tasks business entry when a module is disabled.

# 2026-09-24 - v0.1.10 Slice 3 Bounded Review Corrections — Final Review Pending

- Added a component-active gate to `TasksArea`: cleanup deactivates it before request invalidation, new Task reads and each pagination step check it, and delayed mutation completion skips reload and parent Task state updates after unmount. Existing active-component reload and request-generation behavior remain.
- Mapped Task-domain backend messages, including lowercase `task` / `tasks`, module-disabled and permission failures, to Chinese UI copy. Unknown non-Task messages retain the existing fallback behavior. Focused delayed-completion and error-copy coverage was added.
- Focused Node 20/20 and full Node 212/212 PASS; `npm run build` PASS. `git diff --check` PASS. These are local/static checks; Slice 3 remains `LOCAL VERIFIED / REVIEW PENDING`, with Production rollout and authenticated acceptance `NOT STARTED`. No backend/schema/RLS/RPC, dependency, Production session/toggle, deploy, commit, or push changed.

# 2026-09-24 - v0.1.10 Slice 3 Local Frontend Implementation — Review Checkpoint

- Added a current-Space Tasks module read with `loading / enabled / disabled / error` states. Only `tasks=true` opens the business UI; absent/false rows are disabled, and read failures remain unknown with a retry. The selected Space component and request guard prevent late module responses from crossing a switch.
- The Space Hub now shows one module-management row after members/invite controls. Personal and Shared owners can use the existing owner-authorized `set_space_module_enabled` RPC; Shared members see read-only state. The Tasks business entry and count appear only when enabled. Closing or losing known state exits Tasks/Completed, unmounts Task Sheet and clears local Task state without deleting database rows. Toggle RPC failure retains known state; successful RPC followed by read failure enters unknown. Re-enabling reloads historical Tasks.
- Changed user-facing Task/Tasks labels, accessibility labels, loading text, and Task-specific errors to Chinese. Internal types, identifiers, table names, and filenames remain unchanged. No module Realtime publication, backend/schema/RLS/RPC, dependency, future-module UI, or navigation redesign changed.
- Focused Node tests 19/19 PASS; full Node suite 211/211 PASS; `npm run build` and `git diff --check` PASS. Tests are pure/static and do not constitute real authenticated acceptance. Slice 3 Production frontend rollout and authenticated Production acceptance are `NOT STARTED`; the full v0.1.10 foundation remains open. Other members' already-open pages refresh/re-enter to see a toggle; the database still rejects disabled Task writes. No Production toggle, login/session operation, commit, push, or deploy occurred.

# 2026-09-24 - v0.1.10 Slice 2 Authenticated Production Acceptance — CLOSED / PASS

- The user completed real A/B authenticated acceptance in Production browsers and on iPhone/PWA. A and B each received their Personal Space at first authenticated bootstrap and initially remained in their original Shared Space. Personal Spaces were mutually invisible; A/B Shared ↔ Personal switching, refresh restoration of valid selected Space, and user-isolated remembered selections passed.
- Personal Events passed create, edit, delete, and Shared Space isolation with no “我的 / 对方 / 共同” selector. Personal Tasks passed create, edit, complete, Completed Tasks list, reopen, delete, and Shared Space isolation with no assignment selector. B's Personal Event and Task behavior passed. Shared Event and Task regression passed.
- A/B Realtime, rapid Shared ↔ Personal switching, Calendar/Tasks/members Space isolation, Shared create/join entry points, 320px layout, and iPhone/PWA smoke passed. No random Space selection, stale response repopulation, cross-Space Realtime, white screen, or endless loading was observed.
- Two cases were N/A, not failures: `N/A — current modal/sheet UI prevents Space switching while the sheet is open`; and `N/A — no current acceptance account has two Shared Spaces`. Existing selectedSpaceId-to-sheet reset/close behavior remains defensive protection. Local automated selection logic remains the available evidence for multiple Shared Spaces; no extra real Shared Space was created.
- The manual acceptance was user-performed. Codex did not handle Magic Link/OTP, enter credentials, or control an authenticated user session. Slice 2 is `CLOSED / PASS`; authenticated Production acceptance and frontend rollout are `PASS`; Slice 3 remains `NOT STARTED`. This does not close the entire v0.1.10 foundation.

# 2026-09-24 - v0.1.10 Slice 2 Controlled Frontend Rollout — Unauthenticated Verified

- Final pre-commit review found only the 19 expected Slice 2 implementation, test, and process-documentation files; no backend/schema/RLS/RPC, dependency, Slice 3, navigation, aggregation, or unrelated change. Focused Node 19/19, full Node 204/204, `npm run build`, and `git diff --check` passed. Implementation commit `d7e13e1d81472bfee956920e232c443f15f042e5` with `Project-State-Review: updated` was normally pushed to `origin/main`.
- GitHub/Vercel Production deployment `6619734326` completed successfully for that exact implementation SHA. The Production URL `https://cross-platform-shared-calendar.vercel.app/` returned HTTP 200 and its unauthenticated page showed the email login entry. Its JS and CSS assets returned HTTP 200; the active JS contained the Slice 2 space-switch and Personal bootstrap identifiers, confirming the v0.1.9 bundle is no longer the active entry point. The individual deployment URL requires Vercel authentication, so source attribution uses the successful GitHub deployment record plus public alias/asset evidence.
- The linked Production database read-only post-deployment query returned 2 Spaces, 3 memberships, and 0 Personal Spaces, unchanged from the earlier count baseline. No Production authenticated session, `ensure_personal_space()` invocation, Personal Space creation, or bulk backfill occurred. Authenticated A/B, Realtime, mobile, and PWA acceptance remain `NOT STARTED`; the user must close old tabs/PWA runtimes and reopen Production before testing. Once a Personal Space is created, v0.1.9 is not a safe rollback target for that account. Slice 2 remains open at `MANUAL_AUTH_ACCEPTANCE_CHECKPOINT`.

# 2026-09-24 - v0.1.10 Slice 2 Bootstrap Degradation Correction — Review Checkpoint

- Corrected authenticated bootstrap so a temporary `ensure_personal_space()` failure still leads to a read-only membership-visible Space list. A valid existing Shared Space stays usable under the unchanged remembered-selection → Shared → Personal priority, with a non-blocking Personal initialization warning and explicit retry. A list failure or no valid Space still blocks with retry. The retry calls only the controlled idempotent RPC, refreshes Spaces, and preserves a valid current Shared selection even when device storage is unavailable; an already-readable Personal Space resolves an ambiguous RPC response. No frontend Space/member insert or automatic retry was added.
- Added a narrow rollout exception to `AGENTS.md` and `docs/TESTING.md`: this Slice must deploy the compatible frontend before real-account bootstrap can create a second membership incompatible with v0.1.9's one-Space lookup. Local/static checks, environment alignment, code review, explicit Git/deployment authorization, unauthenticated asset verification, and old tab/PWA refresh precede user-run authenticated acceptance. The ordinary backend-first/local-frontend acceptance rule remains the default.
- Focused frontend Node tests 19/19, full Node suite 204/204, `npm run build`, and `git diff --check` PASS. Verification used mocks/static rendering only; authenticated Production acceptance and Production frontend rollout remain `NOT STARTED`. This correction did not use a Production authenticated session, call Production ensure, create/backfill a Personal Space, change backend/schema/RLS/RPC, install dependencies, commit, push, or deploy.

# 2026-09-23 - v0.1.10 Slice 2 Local Frontend Implementation — Review Checkpoint

- Replaced the one-Space loader with a membership-validated `spaces[] + selectedSpaceId` session contract. Authenticated bootstrap calls the idempotent `ensure_personal_space()` RPC once per successful frontend session before listing Spaces; a failed RPC shows an explicit retry state. Device selection is keyed by user ID and revalidated against current membership. Existing Shared users default to their oldest Shared Space; Personal-only users default to Personal Space. Opening the selector refreshes membership without invoking ensure again.
- A bounded selector lists Personal and Shared Spaces and exposes the existing Shared create/join RPCs. Their returned Space ID is selected only after it appears in a refreshed membership-visible list. Current-space content is keyed by `selectedSpaceId`: switching unmounts the old sheets and Space-local state, releases Event/Task Realtime channels, and invalidates pending member/Event/Task requests. Personal Event creation fixes personal scope and current owner; Personal Task creation uses null assignment, and both forms hide the Shared-only selectors. Personal Hub/Calendar omit invite controls. Shared Event/Task and two-member behavior remain unchanged.
- Focused Node tests cover bootstrap/selection/user isolation, ensure failure and retry, Shared create/join, request invalidation across Shared A → Personal → Shared B, Personal/Shared payload semantics, and static server-rendered UI. Focused 14/14, full Node 199/199, `npm run build`, and `git diff --check` PASS. This is local/static verification only. Authenticated Production acceptance = `NOT STARTED`; Production frontend rollout = `NOT STARTED`. No Production session/RPC call, Personal Space creation/backfill, backend/schema/RLS/Edge change, dependency, commit, push, or deployment occurred.

# 2026-09-23 - v0.1.10 Slice 1 Production Backend Rollout — PASS

- Reconfirmed the linked Production project `ximazjhxvmktpcdbypka` (`cross-platform-shared-calendar`, ACTIVE_HEALTHY), clean `main` at `f5adb32610c88b927e787284302080a92ca7cfc9`, and the absence of partial v0.1.10 objects. The final guarded forward patch ran once as its own `BEGIN` / `COMMIT` transaction, without repair or a second execution.
- Just-in-time and immediate postflight counts matched: 2 Spaces, 3 memberships, 13 Events, 0 Tasks. Aggregate MD5 fingerprints for Space identity, membership identity, Event identity, Task identity, and invite data were unchanged. Existing data invariants remained clear. Both old Spaces are `shared` with `tasks=true`; Personal Space count is 0 and no backfill occurred.
- Production catalog verified removal of `one_space_per_user_idx`, valid partial Personal unique index, `space_modules` PK/FK/check/RLS, member SELECT without direct client writes, owner-only module RPC, Personal membership/Event guards, compatible Shared create/join/rotate signatures and two-member cap, Task mutation RLS with historical SELECT, and unchanged Event/Task Realtime publication. Anonymous PostgREST probes recognized both new RPCs and returned `401 / 42501` (execute denied), confirming schema visibility without creating data. The existing Vercel page returned HTTP 200.
- The deployed v0.1.9 frontend remains the user-visible capability; its single-Space loader is safe while each current user has one Shared membership and no Personal Space exists. Production had no Task rows, so historical Task disable/re-enable behavior was not exercised there; local regression covers it. No frontend, Vercel, Edge Function, Reminder, recurrence, Personal creation/backfill, or secret change was made. Slice 2 is next.

# 2026-09-23 - v0.1.10 Slice 1 Local Backend Foundation — Complete

- Implemented the frozen multi-Space data and permission foundation in `supabase/schema.sql` and one guarded forward patch. Existing Spaces remain Shared; the one-user-one-Space index is removed; Personal Space uses a partial creator unique index, sole-owner membership guard, immutable kind/creator/invite code, and an authenticated, idempotent `ensure_personal_space()` RPC. Shared create/join RPCs permit membership in other Spaces while preserving the target's two-member cap and join lock.
- Added Space-level module rows with Tasks enabled for existing and new Spaces, absent future modules disabled, member SELECT, and an owner-only Tasks toggle RPC. Task SELECT remains available when disabled; RLS blocks insert/update/delete, including status and assignment changes. Personal Space Events are restricted to personal scope and the Space owner; Shared Event meaning and Task identity/authorization remain intact.
- The initial local test database run caught a membership-trigger DELETE return bug; corrected it so Shared membership deletion works while Personal owner deletion remains blocked. Security review also closed the direct Personal invite-code update path. Final focused migration replay used two disposable PostgreSQL databases: the exact v0.1.9 schema from commit `08bec32f` plus representative old Spaces/Events/Tasks, and the current fresh-install schema. The final forward patch ran exactly once on the old baseline with no repair. Full-row snapshots proved existing Space/member/Event/Task data unchanged, the old Space became Shared with Tasks enabled, and no Personal row appeared. Transactional behavior checks passed; 210 relevant schema/RPC/RLS/trigger/privilege catalog records matched fresh install. Real concurrent ensure calls were not executed; the transaction advisory lock and partial unique index remain the concurrency guard. Focused pgTAP 58/58, full DB 330/330, Node 185/185, build, and diff hygiene passed. Slice 1 is `COMPLETE / LOCAL VERIFIED`; Production preflight/rollout and Slices 2–3 have not started.

# 2026-09-23 - v0.1.10 Scope / Architecture Freeze

- Closed the repository-first Personal Space, Multi-space, and Module Enablement scope review as `CLOSED / READY FOR IMPLEMENTATION`. v0.1.10 implementation remains `NOT STARTED`; v0.1.9 remains `CLOSED / PASS` and the latest accepted Production capability.
- Froze partial Personal Space uniqueness (`UNIQUE(created_by) WHERE kind = 'personal'`), sole-owner membership enforcement, Personal Event/Task semantics, the existing Shared two-member limit, explicit selected-Space isolation, and Space-level Tasks enablement with preserved historical SELECT and blocked mutations while disabled. The detailed contract and three implementation slices are in `docs/SHARED_LIFE_ARCHITECTURE.md`.
- Froze staged rollout: backend capability may go first, but no automatic Personal Space creation or bulk backfill precedes compatible frontend readiness. The new frontend later calls idempotent `ensure_personal_space()` per user; older-account bulk backfill is considered only after real authenticated acceptance. This repository audit did not verify Production schema/index/RPC/RLS; preflight and rollout have not started.
- Updated governance/architecture docs only. No business code, SQL/schema, dependencies, Production, or external project files changed. Docs-only verification: `git diff --check`; no build or runtime test was needed.

# 2026-09-23 - v0.1.9 Shared Tasks MVP Final Closeout

- User-reported Production acceptance passed after the Vercel frontend deployment: Production page and existing Calendar worked; `👥 共享空间 · {space.name} ›` opened Space Hub → Tasks. Desktop A/B sessions saw Shared Task creation and title/assignment/due-date edits without refresh. Shared status transitions worked for either member; assigned transitions worked only for the assignee, with disabled controls for the other member. A member could reassign to self and then complete. Complete, Reopen, and confirmed Delete synchronized; Completed page worked.
- User-reported iPhone Production smoke passed for Tasks, Create/Edit Sheet, assignment and due date. No material horizontal overflow or control obstruction was observed. Slice 1/2/3 are `CLOSED / PASS`; v0.1.9 is the latest accepted user-visible Production capability. This closeout changes governance docs only; no application, database, Reminder, Event, or Production configuration change.
- v0.1.10 scope/design is next; implementation has not started. User-visible `Task / Tasks` copy is deferred for a Chinese “任务” pass at the start of v0.1.10, without renaming internal identifiers or adding full i18n.
- Closeout verification: focused existing Task Node/schema-contract tests 16/16 PASS; full existing Node suite 185/185 PASS; `npm run build` PASS; `git diff --check` PASS. No new test harness or database check was needed for documentation-only changes.

# 2026-09-23 - v0.1.9 Slice 3 Rollout Authorization

- User explicitly authorized the reviewed Slice 2 frontend rollout on `main`. Slice 3 is `ROLLOUT AUTHORIZED / IN PROGRESS`; Vercel deployment readiness and user-run Production acceptance are pending. v0.1.8 remains the latest accepted user-visible Production capability.
- Pre-push plan: create this minimal docs-only state update, push `main` normally, verify remote alignment, and stop at `PRODUCTION_MANUAL_ACCEPTANCE_CHECKPOINT`. No schema/RLS, business code, dependency, or authenticated browser change is part of this update.

# 2026-09-23 - v0.1.9 Slice 2 Manual Acceptance and Local Closeout

- User-run real A/B browser acceptance passed after the status-ownership correction and clearer Space entry. The `👥 共享空间 · {space.name} ›` control led Calendar → Space Hub → Tasks and returning preserved the date and Today/Week/Month view. A-created Shared Tasks and A edits to title, assignee, and due date reached B without refresh; Complete, Reopen, and Delete also synchronized. Delete required confirmation, and a non-creator current member could edit and delete.
- Shared Tasks allowed either member to Complete/Reopen. For Tasks assigned to B, A could neither Complete nor Reopen, while B could; A could take over via reassignment and then Complete in a second action. The same-UPDATE bypass is covered by the focused DB test. At 320px, Hub, Tasks, and Create/Edit Sheets passed; extreme-width Space-name ellipsis is accepted.
- Slice 2 is `IMPLEMENTED / MANUAL AUTH ACCEPTANCE PASS`; Slice 3 remains `NOT STARTED`. Production has the Task foundation and corrective backend patch, while Vercel/frontend Production remains at the accepted v0.1.8 capability. This closeout only records evidence and performs final verification/commit; no frontend deployment or push occurs.
- Final verification re-ran the actual repository checks: focused Task Node/schema-contract 16/16, focused Task foundation pgTAP 58/58, focused status-ownership pgTAP 15/15, full Node 185/185, full local DB regressions 272/272, `npm run build` PASS, and `git diff --check` PASS. Scope review found only the approved Slice 2, corrective SQL/tests, and related governance files.

# 2026-09-23 - v0.1.9 Slice 2 Shared Space Entry Discoverability Fix

- Real manual acceptance found the Calendar header Space name could be mistaken for a Calendar title. Changed only that existing button to a compact `Users` icon + `共享空间 · {space.name}` + chevron pill, preserving the real Space name and the existing Space Hub click handler.
- The button retains its 44px minimum touch height and truncates only the dynamic name at narrow widths. Calendar selected date and Today/Week/Month view state remain in the mounted Calendar component across Hub navigation. No Task CRUD/Realtime/status ownership, schema/RLS, Production backend, Vercel deployment, dependency, commit, or push change was made in this fix.
- Verification: existing Node suite 185/185 passed, `npm run build` passed, and `git diff --check` passed. Source review confirmed the original Hub click handler and parent-owned Calendar date/view state; 320px width is bounded by flex shrink and name truncation. User-run authenticated browser re-acceptance remains pending.

# 2026-09-23 - v0.1.9 Slice 2 Task Status Ownership Correction

- Real A/B acceptance exposed the former frozen rule: A could complete a Task explicitly assigned to B. Revised the product rule so Shared Tasks allow any current member to complete/reopen, while Assigned Tasks allow only the current assignee. Ordinary title/due-date/assignment edits and delete remain collaborative; takeover requires a separate assignment UPDATE before status change.
- Added one BEFORE UPDATE Task trigger/function to fresh-install `supabase/schema.sql` and a small guarded corrective patch. The trigger checks `OLD.assigned_to_user_id` only when status changes, preventing a same-UPDATE reassignment plus completion bypass. Existing RLS, Task rows, Event, Reminder, recurrence, and RPCs were not changed. Frontend hides active Complete/Reopen controls for another member's assigned Task while retaining edit access; the DB trigger is authoritative.
- TDD: focused pgTAP reproduced 3 failing assertions before the correction, then passed 15/15. Full local DB regression 272/272, focused Task Node/source-contract 16/16, full Node 185/185, `npm run build`, and `git diff --check` passed. Production preflight confirmed the original Task foundation and absence of corrective objects; applied only the new patch. Postflight confirmed enabled trigger, expected function, unchanged existing schema fingerprint, and zero Task rows before/after. The 5175 frontend and linked Production backend remain aligned.
- Updated canonical scope, decision, testing, backlog, and project-state records. User-run authenticated re-acceptance remains pending; no Codex logged-in browser testing, frontend deploy, Vercel deploy, commit, push, reset, truncate, or Slice 3 work occurred. The separate Space entry discoverability defect remains for review after manual acceptance.

# 2026-09-23 - v0.1.9 Slice 1 Production Backend Alignment and Acceptance Gate

- The local 5175 Vite frontend was confirmed to target the same remote Production Supabase project as the linked CLI. The reviewed Slice 1 patch was unchanged from HEAD. Read-only Production preflight found PostgreSQL 17.6, all required Space/member prerequisites, no `public.tasks` or partial Task objects, and captured a non-Task public-schema fingerprint.
- Applied only `supabase/patches/2026-09-22-v0.1.9-shared-tasks-slice1.sql` to Production. Read-only postflight verified the nine-column Task table, six constraints including column-specific assignment FK, four member RLS policies, immutable identity and timestamp triggers, authenticated CRUD grant, list index, Realtime publication, `REPLICA IDENTITY FULL`, zero Task rows, and unchanged non-Task public-schema fingerprint. A zero-row unauthenticated PostgREST probe returned HTTP 200, confirming schema-cache readiness.
- Added the Authenticated Integration Readiness Gate, backend-first additive rollout rule, and user-owned real-account/browser/device acceptance to AGENTS, Testing, and Decisions. Slice 2 frontend is implemented locally with 8/8 focused Node tests, 182/182 full Node tests, build, and diff check previously passing; its authenticated manual acceptance remains pending. Record the Calendar header Space entry's weak discoverability as a UI defect to assess after this manual acceptance, without changing the UI now.
- No Slice 2 frontend code, reviewed SQL patch, Event/Reminder/recurrence foundation, Vercel deployment, secret, dependency, commit, or push changed in this step. v0.1.8 remains the latest accepted user-facing Production capability; Slice 3 has not started.

# 2026-09-23 - v0.1.9 Slice 2 UI Freeze (Docs Only)

- Inspected the existing Calendar shell: the current Space name is already in the header, while Member Sheet, InvitePanel, and mobile bottom Sheet patterns already exist. Froze that Space-name control as the only new Calendar entry into a minimal current Space Hub, with local-screen back navigation preserving the Calendar date/view and no routing or shell redesign.
- Froze the Hub's actual Space name, existing member/invite abilities, and one live Tasks count row; the Open Tasks page with due-date/null/stable ordering and a collapsed Completed count entry; and a separate all-Completed list with view/edit/reopen/delete. Defined create/edit Sheet fields, completion and reopen actions, confirmed deletion, member-name fallbacks, one-member behavior, 320px mobile layout, and two authenticated sessions' no-refresh Realtime acceptance sequence. The user reviewed and approved the UI Freeze. `profiles.display_name` takes priority; `我 / 对方` are contextual fallbacks for this two-member stage only, not a long-term identity model. Future Multi-space / multi-member UI uses generic member display logic.
- Updated `docs/v0.1.9_SHARED_TASKS_SPEC.md`, `docs/TESTING.md`, and `docs/PROJECT_STATE.md`. Final state is `V019_SLICE2_UI_FROZEN` / `V019_SLICE2_IMPLEMENTATION_NOT_STARTED`. No business code, SQL/schema/RLS, dependency, Production resource, deployment, or secret was changed or inspected. Docs-only verification: `git diff --check` passed.

# 2026-09-23 - Shared Life Architecture Docs-Only Freeze

- Froze the long-term `首页 / 日历 / 空间 / 我的` navigation, Personal and multiple Shared Spaces with single canonical ownership per object, per-Space Calendar core and optional module enablement, Space-backed and global/external Calendar Sources, and the privacy-confirmed future global create flow in `docs/SHARED_LIFE_ARCHITECTURE.md`. Review / Check-in is distinct structured content; voice technology and Task Archive remain deferred.
- Revised the directional roadmap to v0.1.10 Personal Space/Multi-space/module enablement, v0.1.11 navigation/aggregation, v0.1.12 Lists, v0.1.13 Important Dates, v0.1.14 Review, and v0.1.15 Calendar Sources. Native has a decision gate rather than an implementation version.
- Amended v0.1.9 Slice 2 to reach Tasks through the existing current Space and a bounded reusable Space Hub entry. The former top-level `Calendar / Tasks` switch is superseded. Slice 1 remains locally verified; Slice 2 remains not started and requires explicit approval of this amended UI scope.
- This change updates governance/design documentation only. Business code, SQL/schema/RLS, dependencies, Production, deployment, and the accepted v0.1.8 Reminder capability remain unchanged. `git diff --check` passed; runtime tests and build were not required for a docs-only freeze.

# 2026-09-22 - v0.1.9 Slice 1 Task Persistence and Authorization

- Implemented the local-only `public.tasks` foundation in both `supabase/schema.sql` and the additive `2026-09-22-v0.1.9-shared-tasks-slice1.sql` patch. The table contains exactly the nine frozen fields, deterministic title/status constraints, date-only `due_on`, shared timestamp handling, immutable `space_id` / `created_by`, direct authenticated CRUD grants, four member-scoped RLS policies, `REPLICA IDENTITY FULL`, and existing-publication Realtime membership. No Task CRUD RPC was added.
- Verified the actual local Supabase target is PostgreSQL 17.6 and selected the FK-native member-leave solution: `(space_id, assigned_to_user_id)` references `space_members(space_id, user_id)` with column-specific `ON DELETE SET NULL (assigned_to_user_id)`. Tests prove the Task and `space_id` survive while assignment becomes shared. The one list index is `(space_id, status, due_on, created_at, id)` to match the frozen stable order.
- Added focused pgTAP coverage for schema, constraints, owner/non-owner member creation, member/shared/cross-Space assignment, member removal, collaborative CRUD, former/non-member isolation, creator forgery, immutable identity, grants, and Realtime metadata, plus a bootstrap/patch source-contract test. TDD RED failed on the absent table/patch; GREEN passed 58/58 focused pgTAP, 257/257 full database regression, 14/14 schema-contract tests, and `git diff --check`.
- No frontend, `App.tsx`, Event, Reminder, recurrence, Multi-space, dependency, Production, Vercel, deployment, commit, or push change was made. Slice 2 remains not started and requires explicit approval after evidence review.

# 2026-09-22 - v0.1.9 Shared Tasks MVP Docs-Only Scope Freeze

- Froze `v0.1.9 — Shared Tasks MVP` as `SCOPE FROZEN / IMPLEMENTATION NOT STARTED`. Added the canonical specification covering Task/Event semantics, the one-table data contract, collaborative permission model, Realtime reuse, Calendar/Reminder boundaries, complexity budget, minimal UI, risks, deferred scope, acceptance criteria, and three bounded implementation slices.
- Froze creator attribution without creator-only permission; same-Space member or shared assignment as responsibility rather than access control; `open` / `completed`; optional date-only `due_on`; no completion audit; and assigned-member departure converting the Task to shared. The departure behavior is fixed while the smallest target-compatible FK action or narrowly scoped trigger remains a Slice 1 implementation decision.
- Recorded `MULTISPACE_NOT_REQUIRED_FOR_V019`. Tasks must persist explicit `space_id` and introduce no new one-space-only assumption, while Multi-space lifecycle, onboarding, selector, and broad RLS work remain separate future scope.
- Preserved the Calendar/Task boundary and left `v0.1.8 — Mobile Push Reminder` `CLOSED / PASS`. No Task Reminder, Event generation, Reminder persistence/sender/ledger/Cron/Web Push change, recurrence integration, or dual persistence was authorized.
- Updated README, Decisions, Backlog, Testing, and Project State to point to the canonical spec and make Slice 1 the next action only after explicit implementation approval. No application source, schema, SQL patch, RLS, dependency, configuration, Production resource, deployment, secret, or Slice 1 implementation changed; no push was performed.

# 2026-09-22 - v0.1.8 Final Cross-Platform Acceptance + Release Closeout

- Closed `v0.1.8 — Mobile Push Reminder` as `CLOSED / PASS`. Mac and iPhone Production Push / automatic Reminder acceptance were already PASS; Android final functional acceptance completed on Android Studio Emulator.
- Android emulator evidence passed for notification permission/subscription, `send-test-push`, ordinary automatic Event Reminder, audible notification, and presence in the Android notification shade. A heads-up/top-screen banner was not observed. This evidence is emulator-based, not physical Android hardware evidence; physical-device heads-up presentation remains an optional future revalidation and does not reopen v0.1.8. Notification-click PASS is not asserted because it was not independently confirmed in the supplied completion evidence.
- Final read-only health review found the Supabase Production project Healthy, 100% request success over the displayed recent window, and zero displayed Postgres or Edge Function warnings/errors. The already accepted `send-reminders` v2, `send-test-push` v4, one active scheduler, healthy recent Cron/HTTP results, zero stuck claims, zero duplicate delivery identities, and zero unexpected subscription disablement remain the canonical closeout state. No Production mutation, Function invocation, scheduler/Vault/secret change, business-code change, or new acceptance harness was performed.
- Retained the Web/PWA delivery-precision future consideration without changing semantic due, adding early dispatch, or redesigning the scheduler. Next action is to define / confirm v0.1.9 scope before implementation; this closeout does not define or implement v0.1.9.

# 2026-09-22 - v0.1.8 Slice 3 Production Acceptance + Governance Closeout

- Completed the bounded Slice 3 Production rollout. Applied only `supabase/patches/2026-09-22-v0.1.8-slice3-recurrence-reminders.sql` once; postflight confirmed nullable `occurrence_date`, `NULLS NOT DISTINCT` recurring identity, preserved ordinary ledger rows, RLS/ACL boundaries, the service-role-only hardened recurring claim, canonical Event timezone constraint, and split-marker inheritance. Deployed only `send-reminders` v2 with `verify_jwt=false`; the existing single once-per-minute scheduler, Vault secret, and `send-test-push` v4 remained unchanged.
- Production acceptance passed for the deployed frontend and automatic scheduler: normal recurring Reminder delivered to iPhone and Mac; only-this override inherited the Reminder and delivered automatically with effective title/schedule; only-this delete was excluded by the canonical recurrence and Reminder projections with zero ledger/claim/send; this-and-future split created exactly one child with inherited Reminder/timezone/rule, a fresh marker, exclusive parent cutoff, one logical identity, preserved prior override/delete semantics, and no catch-up delivery.
- Final health checks found `send-reminders` ACTIVE v2, exactly one active scheduler, 10/10 recent Cron runs and HTTP 200 responses, zero stuck claims, zero duplicate delivery identities, zero unexpected subscription disablement, and zero ledger rows created by the split. Focused all-day/timezone verification passed 26/26, including recurring same-day 08:00, previous-day 20:00, canonical timezone, DST gap/overlap, a non-1-hour transition, and a full date-line/day transition. A real next-day all-day Push wait was not required.
- Future consideration — Web/PWA Push delivery precision: semantic due calculation remains exact, while once-per-minute `pg_cron` + async `pg_net` + Web Push may occasionally add sub-minute to approximately one-minute visible delivery latency. The observed recurring example had semantic due 11:45 and claim/finalize around 11:46; this is not a due-calculation defect. v0.1.8 adds no `-60s` early-dispatch allowance and keeps ordinary/recurring timing under the same semantic rule. Revisit only if real-use feedback shows material UX impact or a future native iOS/Android app adopts OS-level local notification scheduling.
- Slice 3 is `CLOSED / PASS`. Overall v0.1.8 remains OPEN only for separately authorized final cross-platform / Android acceptance. No Android acceptance, v0.1.9 scope, runtime timing change, scheduler change, secret rotation, ledger deletion, or new feature was performed.

# 2026-09-22 - v0.1.8 Slice 3 Final Human/Code Review PASS

- Completed the final bounded read-only re-review after the long-duration projection correction. No BLOCKER / MAJOR / MINOR findings remain; Slice 3 local implementation, automated verification, and human/code review are PASS and the source is ready for the authorized commit/push closeout.
- Confirmed the correction remains isolated to the Reminder projection adapter: a non-mutating `ends_at = null` source view enters the one canonical recurrence engine, while original source identity/revisions/marker, exception revalidation, ordinary Reminder behavior, the 500-candidate guard, and calendar duration-overlap semantics remain unchanged. No second recurrence engine, dependency, queue/retry framework, product table, materialized occurrence table, Edge Function, or Cron job was added.
- Slice 3 remains not deployed. Production ordinary Reminder delivery/scheduler, Vault/Cron/secrets, deployed Functions, and Production data are unchanged; overall v0.1.8 remains OPEN and Android final cross-platform acceptance remains deferred. The next business action after source closeout is a separately authorized bounded Slice 3 Production rollout.

# 2026-09-22 - v0.1.8 Slice 3 Long-Duration Projection Correction

- Human/code review found one blocker: Reminder projection passed the source Event duration into canonical calendar expansion, so a valid daily Event lasting more than 500 intervals could exhaust the unchanged candidate guard before the current due occurrence.
- Added the bounded Reminder-only correction in `send-reminders/recurring.ts`: a non-mutating source view with `ends_at = null` is used only for recurrence projection. The original source still supplies scheduled identity, snapshots, marker, recipient/audit context, and split lineage; canonical calendar expansion, the 500-candidate cap, due calculation, ordinary delivery, RPC/DB behavior, and scheduler remain unchanged.
- TDD reproduced the exact pre-fix error, then verified the same case returns two bounded candidates with one currently due occurrence and no projection error. Focused recurrence/Reminder passed 46/46; bounded recurring/recurrence/send-reminders/timezone/due checks passed 76/76; full Node passed 169/169; strict Deno checks for recurring projection, Reminder logic, and canonical recurrence passed; `npm run build` and `git diff --check` passed. The prior unchanged pgTAP result remains 199/199 and was not rerun because no DB file changed. Production, external project files, dependencies, commit, push, and deployment were untouched. Slice 3 remains OPEN pending final human/code re-review.

# 2026-09-22 - v0.1.8 Slice 3 Recurrence Reminder Local Implementation

- Completed the bounded local Slice 3 implementation after all four hard prechecks passed. Browser/Node/Deno share the canonical recurrence engine; no second recurrence/DST implementation, occurrence materialization, queue, retry framework, new Edge Function, Cron job, or dependency was added.
- Enabled event-level Reminder persistence/UI for recurring source Events while keeping only-this Reminder inherited/read-only. `send-reminders` now projects normal and effective override occurrences in a timezone/calendar-bounded window, omits deleted/cutoff occurrences, preserves current recipients/subscriptions, aborts source/exception overflow before claims/sends, and retains the existing 50-task/five-worker shared-sender pipeline.
- Added nullable ledger `occurrence_date` with `NULLS NOT DISTINCT` identity, preserving ordinary rows and distinguishing colliding recurring occurrences by logical series plus scheduled date. Added a service-role-only hardened recurring claim that atomically revalidates exact source/exception snapshots, membership/subscription, effective schedule marker, due/grace, and idempotency without SQL recurrence expansion. Split children now inherit Reminder/timezone and receive a fresh schedule marker.
- Automated verification passed: focused recurrence/Reminder 45/45; full Node 168/168; all six local pgTAP files 199/199; strict Deno checks; `npm run build`; and `git diff --check`. No Production, deployment, Vault/Cron/secret, external project file, commit, or push change occurred. Slice 3 is ready for human/code review but not closed; Android final acceptance remains deferred and overall v0.1.8 remains OPEN.

# 2026-09-22 - v0.1.8.2 P3C Automatic Scheduler E2E + Governance Closeout

- Enabled only `pg_cron` and `pg_net` in their canonical Production schemas after confirming exactly one Vault `REMINDER_CRON_SECRET` by name, zero existing Reminder jobs, `send-reminders` ACTIVE v1 / `verify_jwt=false`, and C1 PASS with zero claimed rows. Created exactly one active `send-reminders-every-minute` job on `* * * * *`; its exact stored command targets Production `send-reminders`, resolves the bearer from Vault only at execution time, uses a 120000 ms timeout, and contains neither plaintext secret nor service-role bearer. Unschedule-first remains the canonical containment rule.
- Automatic no-due scheduler verification passed with zero enabled ordinary Reminder candidates, zero delivery work, unchanged ledger/subscriptions, successful Cron execution, and HTTP 200 pg_net responses. No manual `send-reminders` invocation was used for the final automatic test.
- One disposable personal timed `Automatic Reminder E2E Test` Event was discovered by the scheduler and automatically delivered to both active subscriptions. iPhone and Mac both displayed the real Reminder. Ledger postflight confirmed exactly two rows across two distinct subscriptions and one due, all `sent`, with zero remaining `claimed`, zero `failed`, zero duplicate identities, and zero unexpected subscription disablement.
- Repeated scheduled invocations within the same due/grace window produced eight aggregate claim rejections across four idempotent responses, while total claimed/sent remained two and no extra row or Push was created. A bounded 120-minute postflight recorded 120/120 successful Cron runs and HTTP 200 responses, at most one run per minute, zero timeouts/errors, zero persistent claimed rows, and zero sensitive diagnostic markers.
- P3C is `CLOSED / PASS`; `v0.1.8.2` Slice A/B/C are now `CLOSED / PASS`. Overall v0.1.8 remains open for the already-frozen Slice 3 Recurrence Reminder Integration and later final cross-platform/Android acceptance. No code, SQL source, config, dependency, Function deployment, C1 change, secret rotation/value access, ledger deletion, subscription mutation, or Production test-data deletion occurred during this postflight/governance closeout.

# 2026-09-22 - v0.1.8.2 P3B send-reminders Production Manual E2E Closeout

- Completed the authorized P3B Production rollout on canonical project `ximazjhxvmktpcdbypka` with `send-reminders` ACTIVE and source-controlled `verify_jwt = false`; `send-test-push` remained ACTIVE v4 and reviewed-equivalent. The Edge `REMINDER_CRON_SECRET` was confirmed by name only; its value was never read or logged.
- Missing and invalid Bearer checks returned HTTP 401 before database work. The authorized no-due invocation returned HTTP 200 with zero eligible, claimed, sent, and failed work and no side effects.
- One disposable ordinary personal timed Event using `timed_10m_before` produced one recipient, two active subscriptions, two delivery tasks, two claims, and two sent results with zero failures or finalize errors. The iPhone received the real system notification with correct title/body/click behavior.
- Mac backend delivery also succeeded; visible presentation was initially suppressed while macOS Sleep/Focus was active. After that state was cleared, the existing `send-test-push` regression passed. This does not indicate a `send-reminders` delivery regression.
- A repeat invocation in the same due/grace window returned two claim rejections, zero new claims, zero sends, and no duplicate notification. Ledger postflight confirmed two finalized `sent` rows, zero remaining `claimed`, zero `failed`, zero duplicate identities, zero unexpected subscription disablement, and zero unexpected ledger rows.
- P3B is `CLOSED / PASS`. No disposable Event cleanup was performed through SQL and no ledger rows were deleted. Cron remains OFF; Vault, pg_cron, and pg_net remain untouched; P3C scheduler activation requires separate authorization.

# 2026-09-21 - v0.1.8.2 P3A C1 Production Foundation Final Closeout

- Applied exactly the reviewed `supabase/patches/2026-09-21-v0.1.8.2-reminder-delivery-acl-correction.sql` once to canonical Production project `ximazjhxvmktpcdbypka`; neither the original C1 patch nor any broad migration command was rerun. The transaction completed successfully and changed only the existing `public.reminder_deliveries` table ACL.
- Final effective privileges are the frozen contract: `service_role` SELECT / UPDATE allowed and INSERT / DELETE / TRUNCATE / REFERENCES / TRIGGER / MAINTAIN denied; anon/authenticated have no direct table privileges. The ledger remains at zero rows; 10 columns, five constraints, UUID primary key, unique idempotency key, zero foreign keys, enabled updated-at trigger, RLS, zero policies, and no Realtime publication all pass.
- The atomic claim function remains exactly one UUID-returning SECURITY DEFINER function with hardened `pg_catalog, pg_temp` search path, unchanged definition hash/body contract, service-role execute, and anon/authenticated execute denial. Events, Push subscriptions, and Space members column/constraint/index/policy/trigger/publication fingerprints were unchanged; all five Reminder persistence constraints and the schedule-marker trigger remain present.
- Phase 3 isolation remained intact: `send-test-push` is ACTIVE v3; `send-reminders`, `REMINDER_CRON_SECRET`, Vault Reminder secret, pg_cron, and pg_net remain absent; no Cron, claim invocation, Push, Event/test data, or subscription mutation occurred. `C1_PRODUCTION_FOUNDATION = PASS`; P3A is closed, Slice C remains open, and P3B requires separate authorization.

# 2026-09-21 - v0.1.8.2 P3A C1 ACL Corrective RCA

- Completed a read-only Production catalog RCA for `public.reminder_deliveries`. The table is owned by `postgres`; `service_role` is not owner or superuser, inherits no other role, and has no PUBLIC/other-role grant path. The `postgres` default table ACL for schema `public` grants all eight table privileges to `service_role`, which were materialized as direct ACL entries when C1 created the table. The original `GRANT SELECT, UPDATE` was additive and did not remove those existing privileges.
- Prepared the additive, table-local `supabase/patches/2026-09-21-v0.1.8.2-reminder-delivery-acl-correction.sql`. It revokes all table privileges from `service_role` and grants back only SELECT / UPDATE; it does not change rows, ownership, default/global privileges, RLS, function ACL, or any other object. The original deployed C1 patch remains unchanged at SHA-256 `81c40c715d6cd52cecc5f4f19835b6612ddafc7daaecdd1aa82d85b6bb6de629`.
- Expanded the existing C1 pgTAP contract from 63 to 67 assertions for denied TRUNCATE / REFERENCES / TRIGGER / MAINTAIN. Local RED reproduced exactly those four failures; applying the new patch to the local database only produced 67/67 PASS. Bounded human/code review passed with no findings: the transactionally ordered table-local revoke/re-grant is sufficient and default ACLs will not reapply to the existing table. Production was not modified; no deployment, function, secret, Vault, pg_cron, pg_net, Cron, Push, or business-data operation occurred.

# 2026-09-21 - v0.1.8.2 P3A Production C1 Foundation Stopped at ACL Gate

- Verified the canonical clean repository baseline and exact C1 patch SHA-256, then repeated Production catalog preflight against project `ximazjhxvmktpcdbypka`: C1 objects were absent, all required Slice B/Event/member/subscription prerequisites were present, Reminder extensions/secrets were absent, and structural fingerprints were captured without reading business rows.
- Applied only `supabase/patches/2026-09-21-v0.1.8.2-reminder-delivery.sql` once through `supabase db query --linked --file`. The ledger and atomic claim function were committed; the ledger remained empty; table columns/constraints/trigger/RLS/no-policy/no-Realtime checks passed; the function signature, hardened search path, SECURITY DEFINER, body contract, and service-role-only execute boundary passed; existing Event/push/member fingerprints remained unchanged.
- P3A stopped because Production granted `service_role` direct INSERT / DELETE / TRUNCATE and additional broad table privileges despite the reviewed SELECT / UPDATE-only contract. No privilege correction, patch rerun, cleanup, function deployment, secret, Vault, pg_cron, pg_net, Cron, Push invocation, test Event, or business-data mutation followed. `send-test-push` remains ACTIVE v3, `send-reminders` remains absent, and `C1_PRODUCTION_FOUNDATION = STOPPED / INVESTIGATION_REQUIRED` pending separate authorization.

# 2026-09-21 - v0.1.8.2 Phase 3 Repository Auth Configuration Preparation

- Added the minimal source-controlled `[functions.send-reminders] verify_jwt = false` configuration while preserving `[functions.send-test-push] verify_jwt = true`. This allows the future scheduler's custom bearer to reach the existing `send-reminders` application-auth boundary without relying on a one-off deployment flag.
- Reconfirmed that the exact `Authorization: Bearer <REMINDER_CRON_SECRET>` check runs before the authorized `run` callback creates the Supabase admin client or performs database work. No real secret was generated, read, printed, committed, or added to a frontend/VITE variable; the service-role key remains server-side database authorization rather than the scheduler bearer.
- Focused verification passed: `node --test tests/send-reminders.test.ts` (26/26), Deno checks for `send-reminders/logic.ts` and `send-reminders/index.ts`, and `npm run build`. Bounded human review passed with no findings. No function code, C1 SQL, schema/migration, shared sender, `send-test-push`, frontend, Service Worker, dependency, Production resource/data, deployment, secret, Vault, pg_cron, pg_net, Cron job, or push changed. C1 and `send-reminders` remain undeployed; Slice C remains open and the push authorization remains separate.

# 2026-09-21 - v0.1.8.2 C2 Phase 2 send-reminders Local Implementation

- Implemented the bounded `send-reminders` Edge orchestration with exact bearer authentication before database work, fixed-run context, stable `id` keyset scanning in pages of 100, an explicit 1001st-row abort, canonical Reminder due calculation, current-recipient resolution, and active-installation filtering. Candidate overflow returns a safe HTTP 409 aggregate response before membership, claim, or Push work.
- Added deterministic due/Event/recipient/subscription ordering and a hard 50-task cap, C1 atomic claim integration with the exact raw schedule marker, the existing shared Web Push sender, closed result-to-ledger mapping, 404/410 subscription retirement, exact-one-row finalize verification, five-worker concurrency, and a 95-second new-claim cutoff. Already-claimed work completes; there is no retry, queue, lease, recurring delivery, or compensation path.
- Used TDD throughout, including a review-found RED case proving that the runtime budget must be rechecked immediately before claim acquisition after asynchronous tag generation. Focused `send-reminders` coverage passed 26/26; the full Node suite passed 153/153; Deno checks passed for the orchestration logic, Edge entry, and shared sender; `npm run build` and `git diff --check` passed.
- Bounded human/code review passed with no BLOCKER / MAJOR / MINOR findings. The implementation is ready for local commit/push closeout, but remains not deployed; C1 Production objects remain undeployed, reminder Cron/Vault/`REMINDER_CRON_SECRET` remain unconfigured, and Slice C remains open.

# 2026-09-21 - v0.1.8.2 Due Calculator DST-Gap Performance Correction

- C2 Phase 2 pre-implementation review found that the frozen `zonedDateTimeToInstant()` gap fallback could perform 2161 minute probes per calculation. A 1000-call valid New York DST-gap benchmark exceeded the hosted Edge CPU budget, so `send-reminders` implementation remained stopped.
- Added focused characterization for ordinary local time, New York gap/overlap, the legal two-hour `Antarctica/Troll` gap, and the existing non-zero-millisecond fallback output. Existing Reminder previous-day/all-day and recurrence DST tests continue to lock their established outputs.
- Replaced only the proven forward-gap hot path with a bracketed binary search over the existing minute probe grid. Reminder kinds, due/recurrence/timezone contracts, gap first-valid-minute behavior, overlap earlier-instant behavior, and the legacy non-gap fallback remain unchanged; no cache, dependency, second timezone engine, SQL calculation, or broader refactor was added.
- The same-machine 1000-call benchmark improved from Deno `7099.71 ms` / Node `9950.7 ms` before the change to Deno `144.06 ms` / Node `142.47 ms` after it. A separate oracle comparison across 33 New York, Troll, Lord Howe, Chatham, and Apia cases, including non-zero milliseconds and gap sizes from 30 minutes to a full day, found zero output differences.
- Verification passed: focused timezone/Reminder/recurrence 38/38, full Node 127/127, Deno checks for timezone, due, benchmark, shared Web Push, and `send-test-push`, plus `npm run build` and final diff hygiene. C2 Phase 2 and `send-reminders` remain not started pending human review of this corrective patch.

# 2026-09-21 - v0.1.8.2 C2 Phase 1 Acceptance + Real-Device Closeout

- Human review passed after deploying only the refactored `send-test-push` Edge Function. Desktop Chrome/macOS returned `status = 201`, `delivered = true`, `provider = fcm.googleapis.com`, `gone = false`; the notification title/body and click behavior passed.
- iPhone installed PWA test push, actual notification delivery, title/body, click-to-open/focus behavior, and Desktop subscription isolation all passed.
- The repeated Desktop banner observation was read-only RCA-classified as pre-existing/non-blocking: the fixed `shared-calendar-test` tag and unchanged Service Worker behavior predate C2 Phase 1. No tag or `renotify` behavior changed.
- C2 Phase 1 is now `CLOSED / PASS`. `send-reminders`, candidate scanning, Cron, secrets, database changes, and C2 overall closeout remain unstarted/open. The next approved action is C2 Phase 2 `send-reminders` implementation planning after the Phase 1 commit is pushed.

# 2026-09-21 - v0.1.8.2 Slice C2 Phase 1 Shared Web Push Sender Extraction

- Confirmed TDD RED before production changes: the new shared sender and its source contract were absent. Added a focused `tests/web-push.test.ts` suite plus `send-test-push` regression/source assertions for the shared integration, CORS, auth/user scoping, installation targeting, fixed payload, 404/410 retirement, response shape, package pin, server-only boundary, and non-sensitive diagnostics.
- Added server-only `supabase/functions/_shared/web-push.ts` with the exact `@mmmike/web-push@1.3.0` transport, VAPID loading, existing HTTPS endpoint allowlist, hostname-only provider extraction, TTL 60, timeout 10000 ms, normal urgency, safe status capture, and the closed `delivered` / `subscription_gone` / `provider_rejected` / `network_timeout` / `network_error` / `invalid_sender_result` union. The explicit transport injection seam exists only for Node tests; no root/browser dependency or generic provider framework was added.
- Migrated `send-test-push` to the shared sender while retaining its CORS, OPTIONS/POST boundary, 4096-byte/JSON validation, JWT authentication, installation UUID validation, user-scoped lookup/disable, fixed test payload, and external `status` / `delivered` / `provider` / `gone` response contract. Logs/results contain no endpoint, subscription keys, VAPID values, payload body, raw provider body, or raw transport error.
- Automated verification passed: focused sender + test-push tests 29/29; full `node --test tests/*.test.ts tests/*.test.js` 123/123; Deno checks for the shared module and function entry; `npm run build`; and `git diff --check`. Real Desktop Chrome/macOS and iPhone installed-PWA test-push regression remains pending and requires a separately authorized deployment.
- Scope remained Phase 1 only: no `send-reminders`, candidate scan, delivery claim/ledger change, Cron, secret, Vault, database, Service Worker, Production deployment, commit, or push. Slice C2 and Slice C remain open.

# 2026-09-21 - v0.1.8.2 Slice C1 Minimal Delivery Ledger + Atomic Claim

- Implemented the approved local-only C1 boundary: one durable `reminder_deliveries` table, minimum `claimed` / `sent` / `failed` constraints, unique `(event_id, subscription_id, due_at)`, no Event/user/subscription foreign keys, and no Realtime publication. RLS is enabled; anon/authenticated have no table access; `service_role` receives only select/update table privileges and must use the atomic function for inserts.
- Added exactly one `SECURITY DEFINER` `claim_reminder_delivery(...)` function with a fixed `pg_catalog, pg_temp` search path and service-role-only execute. It captures `claim_now` once and uses one atomic `INSERT ... SELECT ... ON CONFLICT DO NOTHING RETURNING` to revalidate ordinary Reminder state, exact schedule marker, current shared/personal membership, active recipient-owned subscription, due bounds, and the ten-minute grace window.
- Established the precision contract that `reminder_schedule_changed_at` must round-trip at full PostgreSQL `timestamptz` precision. C1 does not calculate due time, mutate Events/subscriptions, send Push, create retries, or add an Edge Function/Cron/secret/provider integration.
- Confirmed TDD RED before implementation because the table/function were absent. Final C1 pgTAP passed 63/63; the complete local database suite passed 161/161 including Slice B 28/28. Four concurrent identical claims produced one UUID and one ledger row; sequential duplicate, rejection matrix, permissions, constraints, and audit survival all passed.
- Final code verification passed: Node 114/114, Slice A due 9/9, recurrence 25/25, both existing Deno checks, `npm run build`, and `git diff --check`. Docker Desktop exited once during regression startup; the existing local database container was restarted without reset, rebuild, or volume deletion.
- No dependency, frontend/business UI, sender, Edge Function, Cron, Vault, Production database, deployment, commit, or push changed. Slice C1 is implementation complete / under review; Slice C overall remains open.

# 2026-09-20 - v0.1.8.2 Slice B Production Human Acceptance + Governance Closeout

- Completed the user-owned Production browser acceptance for the deployed Slice B frontend — PASS. New timed reminders defaulted to 10 minutes before; new all-day reminders defaulted to 08:00; timed/all-day conversions, null preservation, timed 1-hour and all-day previous-day 20:00 presets, persistence, schedule edits, and disablement behaved as specified.
- Confirmed recurring reminders remain unavailable, title-only and description-only edits do not rewrite the schedule, ordinary schedule edits reopen without Reminder anomalies, A-created-B-owned personal Events remain read-only to A while B can edit, shared and own personal CRUD pass, and ordinary Event plus shared Reminder Realtime propagation pass.
- Historical ordinary Event browser coverage was N/A because Production had no pre-Slice-B ordinary fixture. The frozen historical `reminder_kind = null`, ordinary `time_zone = null`, no-auto-enable, recurring-timezone, constraint, trigger, RLS, ownership, and Realtime semantics were already covered by the disposable ordered-upgrade, Slice B pgTAP 28/28, and the complete database regression suite 98/98. Timezone detection failure and seconds/milliseconds preservation remain automated checks; the browser acceptance only verified visible schedule preservation for title/description edits.
- v0.1.8.2 Slice B is now `CLOSED / PASS`. No business code, SQL, database, Production data, Slice C implementation, or unrelated files changed during this governance closeout; only canonical project documentation was updated.

# 2026-09-20 - v0.1.8.2 Slice B Persistence + Event Mutation/UI

- Implemented the approved additive Event persistence contract: nullable `reminder_kind`, nullable canonical `time_zone`, DB-owned non-null `reminder_schedule_changed_at`, five minimum CHECK constraints, and one validation/schedule-marker trigger function + trigger. Added a guarded incremental patch and kept the canonical bootstrap schema aligned.
- Historical ordinary Events remain reminder/timezone null; historical recurring rows backfill timezone only from `recurrence_rule.time_zone`. The existing split RPC now copies source `events.time_zone` to its child without changing projection, cutoff, exception, or DST semantics.
- Added the small existing-sheet Reminder selector, timed/all-day defaults and visible conversion, recurring Reminder disablement, read-only presentation, canonical timezone preservation, and controlled capture failure. Timezone detection never falls back to UTC and failed capture performs no mutation.
- Ordinary Event updates now use a field-level payload builder. Title/description-only edits no longer resubmit schedule fields, unchanged `datetime-local` values preserve stored seconds/milliseconds, protected identity fields remain absent, and empty payloads skip the UPDATE.
- Recovered the local Docker/Supabase stack without reset or volume deletion. Disposable ordered-upgrade passed; Slice B pgTAP passed 28/28 and the complete database regression suite passed 98/98 after restoring the existing local v0.1.8.1 prerequisite.
- Production read-only preflight passed with no schema drift. Applied only `supabase/patches/2026-09-20-v0.1.8.2-reminder-persistence.sql`; postflight confirmed three columns, five constraints, marker function/trigger, historical-null policy, recurring timezone backfill, RLS/owner validation/Realtime preservation, and intact v0.1.8.1 Push infrastructure.
- Final verification passed: full Node suite 114/114, both Deno checks, `npm run build`, and `git diff --check`. The new static schema/migration contract passed 4/4. Slice B then passed the deployed-frontend Production human acceptance recorded above. Slice C did not start.

# 2026-09-20 - v0.1.8.2 Slice A Timezone Primitives + Reminder Due Calculator

- Extracted the existing recurrence timezone conversion and DST gap/overlap policy into runtime-neutral pure TypeScript under `supabase/functions/_shared/`; recurrence now imports the same implementation without changing its public behavior.
- Added the frozen `ReminderKind` type and one deterministic due calculator for all five timed and both all-day reminder kinds. The calculator rejects missing/invalid timezones and timed/all-day mismatches, treats null as disabled, uses Event-local calendar arithmetic for previous-day reminders, and has no `ends_at` input.
- Added DST characterization coverage for recurrence plus focused Reminder due tests. Targeted recurrence/Reminder verification passed 34/34 tests; the full repository Node suite passed 101/101; `npm run build` passed.
- Installed Deno 2.9.7 as a system verification tool through Homebrew; no project dependency or lockfile changed. `deno check` passed for both shared modules. The explicit `tsconfig.app.json` include now names only `time-zone.ts` and `reminder-due.ts`, preventing future server-only `_shared` modules from entering the frontend app typecheck.
- Final verification passed: targeted recurrence/Reminder tests 34/34, full Node suite 101/101, both Deno checks, `npm run build`, and `git diff --check`. Slice A implementation and cross-runtime verification are complete and awaiting final human review plus commit/push governance closeout; Slice B and Slice C have not started.
- No database schema, migration, Event UI, sender, Cron, Service Worker, Push Subscription, Supabase/Vercel configuration, dependency, deployment, commit, or push changed.

## 2026-09-19 - v0.1.8.2 Reminder Persistence + Ordinary Event Delivery Architecture Freeze

- Completed a docs-only architecture / semantics freeze for v0.1.8.2; business code, SQL, migration, Cron, sender, delivery ledger, commit, and push remain untouched. Implementation planning is the next action.
- Superseded the earlier nullable `events.reminder_offset_minutes` proposal with one nullable event-level `events.reminder_kind`: timed at-start/10m/30m/1h/previous-local-day presets and all-day same-day 08:00 / previous-day 20:00 presets. No JSON reminder config, multiple-reminder table, custom minutes, or per-user reminder preference was approved.
- Froze new UI-created Event defaults as `timed_10m_before` for timed events and `all_day_same_day_08` for all-day events. The database default and all historical Events remain `reminder_kind = null`; rollout does not silently enable notifications.
- Froze nullable canonical IANA `events.time_zone`, automatically detected from the creating browser/PWA without a manual selector. Existing Events are never silently rewritten when a device timezone changes, and historical ordinary Event timezone remains null rather than guessed; historical recurring sources may initialize it from their already-authoritative recurrence-rule timezone. Recurring Event timezone must agree with `recurrence_rule.time_zone`.
- Froze timed previous-day semantics as the prior Event-local calendar day at the same wall-clock time, reusing canonical recurrence DST behavior rather than subtracting 1440 minutes. All-day due time uses effective date plus Event timezone; multi-day reminders use only the range start.
- Froze visible timed/all-day reminder conversion, stale pending cancellation, due-aware idempotency, no re-send for title/description edits, legitimate new delivery after a moved future due, past-due skip without immediate Push, and a roughly ten-minute grace used only for infrastructure delay.
- Kept Slice 2 limited to ordinary non-recurring delivery and kept recurrence projection/override/delete/split/cutoff/all-day/DST delivery for Slice 3. The current all-day representation is accepted without date-only or exclusive-end redesign; implementation must stop and report if it cannot safely derive canonical 08:00.
- Android installed PWA Push lifecycle acceptance remains deferred to final v0.1.8 cross-platform acceptance and is not a blocker. `git diff --check` is the only required verification for this docs-only change.

## 2026-09-19 - v0.1.8.1 Push Infrastructure Validation Closeout

- Closed Slice 1 as `CLOSED / PASS — Android final acceptance deferred`. iPhone installed PWA passed notification permission, subscription, test push, home-screen/background delivery, and lock-screen delivery. Desktop Chrome/macOS passed permission, local `Notification`, Service Worker `showNotification`, FCM acceptance, and final test-push delivery.
- Desktop initially had an abnormal/stale Push Subscription: FCM returned `201` with `delivered = true`, hostname-only provider `fcm.googleapis.com`, and `gone = false`, but Chrome displayed no Push notification. 「关闭通知 → 重新开启通知 → 重新订阅」restored delivery, with no evidence of a Push architecture, VAPID, Edge Function, or Service Worker blocker.
- Established first-line recovery for similar Push symptoms: retry, unsubscribe/resubscribe, then restart the browser/PWA before deeper RCA. Retained the safe sender diagnostic fields `status`, `delivered`, hostname-only `provider`, and `gone` because they distinguish provider acceptance from downstream browser delivery without exposing subscription or secret material.
- By product decision, Android installed PWA permission, subscription, foreground/background/closed-app delivery, notification click, and logout lifecycle are deferred together to final v0.1.8 cross-platform acceptance. This is a validation strategy, not a blocker, and Slice 2 may proceed only after its timed/all-day/multi-day reminder semantics are frozen. No Slice 2 implementation, commit, or push was performed.

## 2026-09-19 - v0.1.8.1 Sender Diagnostic Enhancement

- Added a minimal, non-sensitive `send-test-push` diagnostic contract without changing Push architecture, subscription persistence, VAPID configuration, payload, or client behavior. Accepted sends now return the actual upstream HTTP status, `delivered: true`, the provider hostname only, and `gone: false`; 404/410 retains current-installation disable behavior and returns `gone: true`.
- Other upstream non-2xx responses retain Edge HTTP 502 and return only status, provider hostname, delivery flags, and the stable `push_service_rejected` code. Network, crypto, and runtime failures retain the existing generic 500 response. The library logger callback extracts only a validated numeric status and never logs or returns its raw endpoint/body data.
- Added coverage for accepted 2xx, 404, 410, 401, 403, 429, 503, network/runtime failure, hostname-only providers, non-empty success JSON, and response secrecy. The full 90-test Node suite, production build, diff check, and Edge static/type check against the exact `@mmmike/web-push@1.3.0` declarations passed. No deploy, commit, push, cloud configuration, or Slice 2 work was performed.

## 2026-09-18 - v0.1.8.1 Push Infrastructure Foundation

- Implemented Slice 1 locally with status `IMPLEMENTED / VALIDATION PENDING`: a root-scope Push-only Service Worker, non-fatal registration, explicit notification-permission UI, stable random installation UUID, standard PushManager subscription lifecycle, current-installation test push, disable, and logout cleanup. No offline cache, reminder field, scheduler, Cron, recurrence delivery, or visual redesign was added.
- Added canonical `push_subscriptions` bootstrap SQL plus the additive `2026-09-18-v0.1.8.1-push-infrastructure.sql` patch. The table is unique by endpoint and by `(user_id, installation_id)`; authenticated clients have no direct table privileges and use `SECURITY DEFINER` register/disable RPCs bound to `auth.uid()`.
- Added `send-test-push`, with `@mmmike/web-push@1.3.0` pinned exactly as a function-only dependency. The function verifies the caller, accepts only `installation_id`, performs user-scoped lookup, sends a fixed non-sensitive payload using server-only VAPID secrets, allowlists known push-service hosts, and disables only a 404/410-gone subscription.
- Added deterministic client, Service Worker, SQL contract, and Edge logic/source tests. Twenty-one new Node tests and the production build passed. The 22-assertion pgTAP suite was added but could not run because the local Supabase database was not reachable; no Production database or business data was accessed.
- Pending manual work: apply the Supabase patch, configure VAPID secrets, deploy the Edge Function, configure `VITE_VAPID_PUBLIC_KEY` in Vercel and redeploy, then complete Desktop, iPhone installed-PWA, and Android installed-PWA notification smoke. No commit or push was created.

## 2026-09-18 - v0.1.8 Mobile Push Reminder Architecture Freeze

- Completed the docs-only Product Re-entry, Architecture Freeze, and canonical-state correction. Calendar Core and Recurring Events remain completed and Production validated; the current completed product version remains v0.1.7.3.3.2.
- Froze `v0.1.8 — Mobile Push Reminder` as the next approved product slice without implementing it. Delivery uses standards-based Web Push through a Push-only Service Worker; Email reminder delivery is not part of v0.1.8, while existing Email OTP authentication remains unchanged.
- Selected Option A: one nullable event-level `events.reminder_offset_minutes` with allowed values `0`, `10`, `30`, `60`, and `1440`; `null` means no reminder. Multiple reminders, arbitrary custom minutes, and per-user reminder preferences remain out of scope.
- Froze `push_subscriptions` as a `user + installation` model that supports multiple devices and does not bind subscriptions to a Space. This preserves compatibility with a future multi-space model without implementing multi-space now.
- Froze recipients as current active Space members for shared events and only the current `owner_user_id` for personal events, resolved dynamically at send time.
- Froze one-minute Supabase Cron + Edge Function sending, canonical dynamic recurrence projection, `reminder_deliveries`, roughly ten-minute late-delivery grace, and best-effort Web Push semantics.
- Corrected delivery idempotency to include canonical `due_at`: recurring `(logical_series_id, occurrence_key, subscription_id, due_at)` and one-off `(event_id, "once", subscription_id, due_at)`. Moving an event or changing its offset may produce a new legitimate delivery; unchanged due time cannot duplicate, including across a future split.
- Split implementation into Push Infrastructure Foundation, Reminder Persistence + Ordinary Event Delivery, Recurrence Integration, and Production Validation + Canonical Closeout. v0.1.9–v0.1.12 remain directional roadmap entries rather than frozen architecture.
- Corrected the canonical recurrence split semantics: future exceptions migrate to the child, a split-day override is consumed, and a split-day deletion is rejected.
- No business code, SQL, migration, patch, dependency, Vercel/Supabase configuration, secret, commit, or push changed.

## 2026-08-08 - Local Filesystem Data Governance Audit

- Completed the repo-local filesystem persistence audit for stable projectId `cross-system-shared-calendar`; the conclusion is `A. no persistent filesystem-local project data`.
- No migration is required, and `/Users/wp/Projects/_project-data/cross-system-shared-calendar/` was not created. Supabase remains the canonical cloud business persistence.
- Added the long-term governance rule to `AGENTS.md` and the filesystem test boundary to `docs/TESTING.md`; no business code, SQL, dependencies, or product state changed.
- No public internet, Supabase, or secrets were accessed during this audit.

## 2026-08-01

- 跨系统共享日历正在接入 Project State Push Gate；实现与测试已开始。
- 当前尚未安装、提交或推送，且未修改项目业务状态。

## 2026-07-19 - v0.1.7.3.3.2 Frontend Scope Integration

- Replaced the persistent occurrence scope control and expanded delete confirmation with a compact, mobile-first action chooser. Save offers 「仅修改当前事件 / 修改当前及未来事件 / 取消」; delete offers 「仅删除当前事件 / 删除当前及未来事件 / 取消」. The chooser does not discard the draft and does not expose any entire-series action.
- Diagnosed the local future-delete browser error without reading secrets: the database already contained `delete_occurrence_and_future(uuid, date, timestamptz)` from the existing correctness patch, but local PostgREST had a stale schema cache. Sent a local `NOTIFY pgrst, 'reload schema'`; logs confirmed a fresh cache with 15 functions. The reviewed v0.1.7.3.3.1 patch was subsequently applied once to Production and its PostgREST cache was reloaded; no SQL file changed.
- Added EventSheet-local occurrence scope selection with exactly 「仅此事件」and「此次及未来事件」. Ordinary event CRUD has no scope selector; recurrence-rule and all-day controls remain unavailable for occurrence edits.
- Only-this keeps `upsert_occurrence_override` / `delete_occurrence`. This-and-future now calls `split_recurring_event` / `delete_occurrence_and_future` using the final SQL parameter names, hydrated draft content, and source `all_day`, `recurrence_rule`, and `updated_at` values. The client does not compose split transactions locally.
- Recurring occurrence deletion now opens an in-sheet scope confirmation; busy controls prevent repeat submissions, and RPC or refresh errors retain the sheet and confirmation. `loadEvents()` now rejects after setting the page error; initial-load and Realtime callers explicitly handle that rejection, while successful mutations await the events-plus-exceptions refresh before closing.
- Added scope, payload, route, and split-projection Node regression coverage. Passed authenticated local UI smoke for only-this / this-and-future edit and delete, plus the action chooser. Final Production recurrence smoke passed on Desktop and iPhone Standalone PWA for all four supported actions: only-this and this-and-future edit/delete. iOS Standalone PWA cannot actively refresh itself due to an iOS system limitation; this is not an application defect. `delete_logical_series` remains a backend RPC with no frontend entry point, deliberately deferred pending a separately approved high-impact deletion UX slice.

## 2026-07-18 - v0.1.7.3.3.1 Split RPC Correctness Patch

- Added a targeted local-only database patch for Scheme A split correctness: exclusive scheduled-instant cutoff, finite `recurrence_until` inheritance, source recurrence-rule/all-day preservation, future exception migration, split-day override consumption, split-day deleted rejection, and selected-segment future deletion.
- Recurrence exception mutations now advance the source event revision for optimistic concurrency. Local bootstrap plus ordered-patch validation, 48 pgTAP assertions, 34 Node tests, and the production build passed. No Production patch, frontend scope UI, commit, or push was performed.

## 2026-07-18 - v0.1.7.3.2 Frontend RPC Integration

- Added an explicit `EventEditTarget` boundary so `CalendarOccurrence → EventEditTarget → EventSheet` preserves recurring occurrence identity, scheduled `occurrence_date`, and display metadata without making the sheet depend on the rendering projection.
- Occurrence drafts now hydrate title, description, `occurrence_starts_at`, `occurrence_ends_at`, and all-day state from the selected projection. The source event remains responsible for ID, ownership/permissions, recurrence rule, and series metadata. The hydration regression that showed the source event's original date/time for a future occurrence is covered by a 2026-07-18 → 2026-07-25 test; RPC keys, `p_occurrence_date`, and mutation semantics did not change.
- Only-this save calls `upsert_occurrence_override`; only-this delete calls `delete_occurrence`. Override data is limited to `title`, `description`, `starts_at`, and `ends_at`. Occurrence mode explains its scope and disables all-day and recurrence-rule edits; ordinary events retain their existing `events.update/delete` paths.
- Production preflight confirmed the v0.1.7.1 prerequisites, then applied `2026-07-18-v0.1.7.3-series-editing.sql` to project `ximazjhxvmktpcdbypka`. PostgREST schema cache was reloaded and `upsert_occurrence_override`, `delete_occurrence`, `split_recurring_event`, and `delete_logical_series` were verified. No Auth, SMTP, Realtime, Vercel, or unrelated database configuration changed.
- Authenticated localhost:5175 + Production Supabase smoke passed: occurrence hydration, only-this update, only-this delete, ordinary event edit/delete regression, and refreshed exception projection consistency. Local pure-function verification passed 34 tests; the existing 15-assertion v0.1.7.3.1 pgTAP suite passed; production build and diff hygiene passed.

## 2026-07-18 - v0.1.7.3.1 Database RPC Foundation

- Added the additive `2026-07-18-v0.1.7.3-series-editing.sql` patch. It provides permission-checked `SECURITY DEFINER` RPCs with fixed `search_path` for only-this override/delete, atomic split, and logical-series deletion. The RPCs validate scheduled occurrence dates in the source rule timezone, whitelist override fields, lock source rows, support optional `updated_at` optimistic concurrency, and retain exceptions on the original segment during a split.
- RPCs: `upsert_occurrence_override`, `delete_occurrence`, `split_recurring_event`, and `delete_logical_series`. Frontend scope selection and frontend RPC integration are not included.
- Added a 15-assertion pgTAP suite covering RPC availability, override/delete behavior, candidate and permission rejection, split lineage/cutoff/no-migration behavior, stale concurrency rejection, and root/child/exception logical-series deletion. Local verification passed this suite and the existing 18-assertion v0.1.7.1 foundation suite.
- The additive patch was applied only to the local Supabase test database for verification. No React/UI/frontend/Auth configuration, RLS policy, Production database, commit, or push changed.

## 2026-07-18 - v0.1.7.3 Recurrence Editing Semantics Design

- Added a design-only contract for recurring occurrence edit/delete scopes: only this event, this and following, current-segment editing, and logical-lineage deletion. It defines occurrence-context handoff, segment-local exception ownership, atomic split/end-from-here operations, RLS/RPC/Realtime requirements, and later test slices.
- Added deployment guidance: apply one reviewed incremental patch, verify database behavior, deploy a compatible frontend, then perform authenticated production smoke testing. `supabase/schema.sql` is explicitly documented as bootstrap/reference only, never as an existing-production migration.
- No application code, database schema, RLS, Auth, dependency, production service, commit, or push changed.

## 2026-07-18 - Local Supabase Email OTP Recovery

- Confirmed local Auth and Mailpit are healthy at the local API and Mailpit endpoints. The local stack reports only `imgproxy` and `pooler` as stopped; neither is required for Email OTP, Postgres, or the Vite calendar flow.
- Repaired local-only OTP alignment in `supabase/config.toml`: set the local Vite site/redirect URL to port 5175, configured an 8-digit OTP to match the existing Auth UI, and added a local Mailpit magic-link template that renders `{{ .Token }}` as the numeric code. Restarted the local Supabase stack without resetting the database.
- Service verification passed with a fake address only: `signInWithOtp` request, Mailpit receipt, 8-digit token extraction, `verifyOtp`, and an authenticated session response. Browser verification then passed at `http://127.0.0.1:5175`: entered the Mailpit code and reached the existing local Calendar space. A fake local test user was added to the existing isolated test space solely to make the Calendar route observable.
- No recurrence/business code, database schema, RLS, Production configuration, secrets, dependency, commit, or push changed. The earlier UI `{}` symptom was not reproduced after the local OTP template/length mismatch was corrected.

## 2026-07-18 - v0.1.7.2 Local Supabase Integration Verification

- Confirmed the local Supabase database/API stack is reachable. The local schema already contains the v0.1.7.1 exception foundation: all expected exception-table columns, uniqueness/FK/shape constraints, RLS enabled, and four inherited event-access policies.
- Passed `supabase test db --local supabase/tests/2026-07-18-v0.1.7.1-database-foundation.test.sql` (18 pgTAP tests). Created an isolated local weekly source with one deleted and one starts-at override exception; direct database reads returned both expected records.
- Started Vite with temporary local Supabase process configuration only; no `.env` file changed. The browser reached the login page, but local Email OTP returned an empty error object, so authenticated Calendar projection was not browser-verified. The Vite test process was stopped after verification.
- No schema, RLS, Auth configuration, business code, dependency, commit, push, or Production service was changed.

## 2026-07-18 - Local Supabase Authenticated Table Grants

- Added only the baseline table privileges required for `authenticated` requests to reach existing RLS policies: `profiles` (`SELECT, UPDATE`), `spaces` (`SELECT, UPDATE`), `space_members` (`SELECT`), and `events` (`SELECT, INSERT, UPDATE, DELETE`). The grants match the operations already covered by policies; no policy, business logic, public privilege, patch, or schema-design change was made.
- This fixes the local pgTAP prerequisite that previously failed with `permission denied for table events`. RLS and the existing owner/membership checks remain the final authorization boundary. Local verification remains pending Docker Desktop installation/startup.

## 2026-07-18 - Local Supabase CLI Configuration Repair

- Diagnosed the `Missing required field in config: project_id` failure: `supabase/config.toml` did not exist. Ran the local CLI initializer and set the generated project's stable local identifier to `cross-platform-shared-calendar`; the generated `supabase/.gitignore` ignores only Supabase transient files and local dotenv variants.
- `supabase start` no longer fails configuration parsing. It now stops at the environment prerequisite: Docker Desktop and the Docker CLI are not installed/running on this machine, so no local containers, patch, or database test were started. No `.env`, secret, access token, service key, linked project, or Production service was accessed.

## 2026-07-18 - v0.1.7.2 Exception Expansion Engine

- Added pure, exception-aware projection: recurring occurrences now use stable `${event_id}:${occurrence_date}` IDs, where `occurrence_date` is the scheduled local date in the recurrence rule timezone.
- `deleted` exceptions suppress their scheduled occurrence. `override` exceptions safely merge only `starts_at`, `ends_at`, `title`, and `description`; a starts-only override preserves the source duration and moved overrides can enter or leave the active range.
- `CalendarApp` now reads `event_occurrence_exceptions` for the loaded source event IDs and passes them into Today, Week, and Month projection. No mutation UI, Realtime subscription, SQL/RLS/Auth change, dependency, commit, or push was added.
- Passed: `node --test tests/recurrence.test.ts` (22 tests), `npm run build`, and `git diff --check`.

## 2026-07-18 - v0.1.7.1 Recurrence Exceptions Database Foundation

- Added the additive, un-applied `supabase/patches/2026-07-18-v0.1.7.1-database-foundation.sql`. It adds nullable `events.series_id`, `parent_event_id`, and `recurrence_until`; backfills only existing recurring roots; creates `event_occurrence_exceptions`; validates recurring-source/immutable event ownership; and grants inherited event RLS access without a new permission model.
- Added `supabase/tests/2026-07-18-v0.1.7.1-database-foundation.test.sql` for schema, exception insert/update/delete, shape constraint, and member/non-member RLS coverage. `supabase test db --local` could not connect because no local Postgres was available, so the patch was not applied to a local or Production environment.
- Passed: `node --test tests/recurrence.test.ts` (17 tests), `npm run build`, and `git diff --check`. No recurrence expansion, frontend/UI, Realtime, dependency, environment, legacy migration, commit, or push change was made.

## 2026-07-18 - v0.1.7 Recurrence Exceptions & Series Editing Design Started

- Added `docs/RECURRENCE_EXCEPTIONS_DESIGN.md` as the implementation-ready design for sparse occurrence overrides/deletions and source-series splitting. It defines all six edit/delete scopes, stable local-date occurrence keys, the proposed `event_occurrence_exceptions` table, lineage/cutoff additions, RLS/Realtime implications, atomic split semantics, exception-aware projection, mobile-first dialogs, migration sequencing, and future test/acceptance coverage.
- Key safety decisions are documented for human review: a split preserves historical source projection, exceptions remain segment-local, and deleting all recurring events removes the complete logical lineage.
- Human-review revision: the lineage fields are `series_id + parent_event_id`; exceptions always remain with their creating event segment and are never migrated to a split child. Editing/deleting this-and-following count-confirms and atomically clears only exceptions made unreachable by the old segment cutoff.
- This was a documentation-only design task. No `src/`, tests, SQL migration, Supabase configuration, frontend behavior, dependency, environment, commit, or push was changed.

## 2026-07-17 - v0.1.6.3 Recurrence UI Implementation

- Extended the existing source-event sheet with simple user-facing recurrence controls: 不重复, daily, weekly, monthly, and yearly; every recurring option has an interval, weekly selects weekdays, monthly selects a numeric day or month-end, and yearly selects month/day. No RRULE or JSON is exposed.
- The form derives a v1 `recurrence_rule` with the browser `Intl` timezone, validates it through the existing recurrence parser before a source-row insert/update, and writes `null` for a non-recurring event. No timezone dependency was added.
- Opening an occurrence already passes its source event to the sheet. Recurring edits now say “编辑整个重复日程”; save and delete explicitly apply to the whole series, while the delete operation continues to filter only by the source event ID. No exception or occurrence write path exists.
- Added recurrence-form conversion, validation, source-identity, and user-facing summary tests. `node --test tests/recurrence.test.ts` passed 17 tests, `npm run build` passed, and `git diff --check` passed.

## 2026-07-17 - v0.1.6.2 Calendar Integration

- Connected the existing read-only recurrence projection to calendar rendering. `CalendarViews` retains `events` as source-row state, derives the active Today/Week/42-cell Month range, then projects only that range into non-persisted occurrences before filtering and rendering.
- Event cards now use an occurrence ID for React keys and occurrence start/end values for displayed time. Card labels, permissions, and edit entry points retain the source event; a generated occurrence ID is never passed to an `events` write.
- Existing source-event Realtime reload behavior is unchanged. A source INSERT/UPDATE/DELETE replaces `events` state as before and automatically recomputes the visible occurrence projection; no subscription, RLS, schema, migration, or dependency change was made.
- Added projection/range tests. `node --test tests/recurrence.test.ts` passed 12 tests, `npm run build` passed, and `git diff --check` passed.

## 2026-07-17 - v0.1.6.1 Realtime Acceptance Attempt

- Started an end-to-end Realtime transport acceptance using two isolated temporary email/password accounts, a temporary shared space, and a shared event. The intended flow was: account B subscribes to `public.events` UPDATEs, account A updates `recurrence_rule`, then the received payload is checked for the event ID and rule value.
- The linked Production project requires email confirmation for password sign-up. Neither new account received an authenticated session, so no shared space, event, channel subscription, or UPDATE payload was created. This is an Auth-session prerequisite, not a migration, RLS, publication, or recurrence-rule validation failure.
- Deleted the two temporary unconfirmed Auth accounts and verified that zero temporary users and zero temporary spaces remain. No application source, database schema, RLS, Realtime configuration, or Auth configuration was changed.
- The live two-client Realtime acceptance remains pending. Complete it using two existing, independently authenticated sessions (for example, two Email OTP browser sessions) without changing the current Auth settings.

## 2026-07-17 - v0.1.6.1 Database Acceptance

- Linked the local Supabase CLI to the existing `cross-platform-shared-calendar` project and completed the documented preflight. Before migration, `events.recurrence_rule` was absent; the two original event triggers, four event RLS policies, `supabase_realtime` publication, and `FULL` replica identity were recorded as the baseline.
- Applied `2026-07-17-v0.1.6.1-recurring-events-foundation.sql` successfully through the Supabase Management API. Post-apply verification confirmed nullable `events.recurrence_rule jsonb`, the original two triggers plus only `events_validate_recurrence_rule`, unchanged event RLS policy definitions, and unchanged Realtime publication/identity.
- All four existing events remain legacy one-off rows with `recurrence_rule = null`; the temporary two-account acceptance transaction was rolled back and the final event count remained four.
- Two-account RLS simulation passed in a rollback-only transaction: both members could read/update a shared recurring event; the owner could update a personal recurring event; the non-owner update affected zero rows. No test events persisted.
- Functional Realtime delivery to a second subscribed authenticated client is still pending. Publication metadata is correct, but no claim is made until a real two-client subscription observes a `recurrence_rule` update.

## 2026-07-17 - v0.1.6.1 Recurring Events Foundation

- Added the additive `2026-07-17-v0.1.6.1-recurring-events-foundation.sql` patch and matching fresh-install schema support for nullable `events.recurrence_rule jsonb`. `null` preserves existing events as one-off events; no existing data backfill is required.
- Added a separate database trigger that validates the supported v1 daily, weekly, monthly, and yearly JSON shapes, including IANA timezone, bounded interval, strict weekly weekday ordering, monthly `last_day`, and valid yearly month/day combinations. Existing owner trigger, event identity fields, RLS policies, Realtime publication, and replica identity are unchanged.
- Added recurrence rule and display-occurrence TypeScript types plus a pure, read-only frontend expansion engine. It never writes Supabase rows, bounds each source event to 500 candidates, and returns an explicit error instead of partial occurrences.
- Added ten Node built-in unit tests for non-recurring events, all supported frequencies, monthly/yearly edge cases, invalid input, and the candidate limit. `node --test tests/recurrence.test.ts`, `npm run build`, and `git diff --check` passed locally.
- No dependency, environment variable, Auth, UI, event-form, reminder, notification, RLS, or Realtime change was made. The Supabase patch has not been executed; database/RLS/Realtime verification against an environment remains pending before UI integration.

## 2026-07-14 - v0.1.5 Email OTP Auth UX Improvement

- Replaced the AuthPage Magic Link UX with a two-step Email OTP UX: send code, enter an 8-digit numeric code, verify, change email, and resend after a 60-second cooldown.
- The existing `getSession()` and `onAuthStateChange()` flow remains the sole session state mechanism; successful OTP verification does not manually set session state.
- No dependencies, environment variables, database schema, SQL patches, RLS policies, event/space/member behavior, Realtime subscriptions, or secrets changed.
- Supabase SMTP and passwordless email template are configured to send `{{ .Token }}` as an OTP. Local acceptance passed for existing-user and new-user login, new-user space creation, member display-name update, and existing-session regression.
- Production acceptance completed on 2026-07-15: Resend SMTP + Supabase Auth Email OTP passed on Desktop, iPhone Safari, iPhone standalone PWA, Android Chrome, and Android PWA. Existing/new-user login, new-space creation, and profiles/display_name behavior passed.
- The iOS standalone PWA Magic Link return limitation is resolved for login UX: users authenticate by entering the code directly in the standalone PWA. Safari and standalone storage remain separate by platform design.
- Future work is observation only: monitor email delivery, resend/cooldown/error UX, and session restoration before considering further Auth UX changes.

## 2026-07-11 - v0.1.4 Member Identity & Space Members

- Added a standalone `2026-07-11-v0.1.4-member-display-name.sql` patch. It transactionally locks profile writes during migration, converts blank names to `null`, trims legacy names, deterministically truncates legacy non-empty names to 20 characters, adds the nullable trimmed 1–20-character constraint, and changes `handle_new_user()` to create a null display name.
- Synced the initial schema with the same profile constraint and privacy-safe new-user behavior. Existing RLS policies, RPCs, indexes, event fields, and Realtime publication were not changed.
- Added a compact member entry and bottom sheet. It lists the current member with 「（我）」, uses `joined_at` then `user_id` for deterministic member ordering, shows no invented second member in a one-member space, and only permits the current user to edit their own `profiles` row.
- Personal event cards, owner choices, and read-only details now show the member display name; shared events show 「共同」. Missing, blank, or invalid loaded names safely display 「成员」.
- A successful name save reloads members on the saving device. No `profiles` or `space_members` Realtime subscription was introduced; another device updates on refresh, re-entry, or session restoration.
- Initial local implementation verification: `npm run build` and `git diff --check` passed before Supabase SQL or browser smoke was performed.
- Follow-up verification: the v0.1.4 patch was executed successfully in the current Production Supabase project after a clean preflight. Constraint, normalization, new-user trigger, and unchanged RLS policy checks passed.
- Local two-account desktop smoke passed: member list and self-only editing, cross-session name refresh, personal/shared labels, same-name owner regression, owner-only personal permissions, shared permissions, and existing events Realtime create/update/delete. Temporary smoke events were removed after verification.
- Production acceptance follow-up on 2026-07-14: deployed two-account desktop smoke passed, including member sheet, self-only name editing, concrete owner labels, shared/personal CRUD, owner-only personal access, same-name owner regression, and events Realtime.
- Production iPhone Safari browser smoke passed. The standalone PWA requires its own session; Magic Links normally return to Safari rather than the standalone app because their storage is isolated. This known Auth/PWA UX limitation is out of v0.1.4 scope.
- Production Android Chrome and home-screen PWA smoke passed: existing session, browser-Gmail Magic Link completion, narrow layout, keyboard, member UI, shared/personal ownership flow, and events Realtime. A Magic Link opened from the Gmail native App does not return to the PWA; this is recorded as a cross-app handoff limitation rather than an application bug.
- No business code, Auth configuration, Supabase schema/RLS, Vercel configuration, dependencies, or secrets were changed during Production acceptance. The single-member path and a newly created-account first login remain untested.

## 2026-07-09

- Completed the first Production verification of the Supabase Free keep-alive.
- Confirmed the Vercel Cron Job is registered for `/api/supabase-keepalive` on the daily `0 3 * * *` schedule.
- Confirmed an unauthenticated browser request returns `401 unauthorized`.
- Confirmed the first scheduled Production Cron invocation returned HTTP 200, indicating that all three read-only Supabase checks completed successfully under the current Function contract.
- Supabase remains Active. Continued Cron success and long-term inactivity-pause prevention still require observation.
- This was a docs-only verification closure; no business code, Function or Cron configuration, environment variables, database schema, RLS, deployment configuration, or secrets were changed or exposed.

## 2026-07-08

- Recorded the Supabase Free Tier inactivity pause operational risk.
- Confirmed the current Supabase project status is Active.
- Documented that a future pause may affect Auth, Database, RLS, and Realtime until the project is restored.
- Implemented a minimal keep-alive path using daily Vercel Cron at `/api/supabase-keepalive`.
- Added a CRON_SECRET-protected Vercel Function that uses the existing Supabase anon key environment variables and performs three sequential head-only read checks against `spaces`.
- The Function does not use service role, does not write heartbeat data, does not modify business tables, and does not return query data.
- Current decision remains to continue using Supabase Cloud without upgrading to Pro or migrating the backend.
- Local checks covered build, type checking for the Function, unauthorized/error-path endpoint behavior, `vercel.json` JSON parsing, and diff hygiene; the first Production Cron verification was completed on 2026-07-09.
- No calendar business logic, database schema, RLS, Supabase/Vercel dashboard configuration, dependencies, or secrets were changed in the repository.

## 2026-07-06

- Completed Android compatibility smoke testing on Xiaomi 14 / Android 16 / Chrome over a mobile network.
- Verified the Production URL opens, Android Chrome Magic Link login works, and the session restores after login.
- Verified today, week, and month views plus mobile layout on Android Chrome.
- Verified v0.1.3 event form behavior on Android: shared/personal default end time, start-time follow behavior, manual end-time preservation, and existing shared/personal event end-time preservation.
- Verified shared Realtime create/update/delete, personal read-only permissions, and User A creating a personal event for User B with ownership transfer.
- Verified Android Chrome add-to-home-screen, home-screen PWA launch, and PWA event create/delete syncing to desktop.
- Found no project bugs. A temporary Chrome add-to-home-screen state message cleared after restarting Chrome and was treated as a browser state issue.
- Closed the previously pending Android authenticated CRUD, Realtime, and PWA compatibility verification scope.
- No business code, Supabase schema, RLS, Vercel configuration, package configuration, dependencies, or secrets were changed.

## 2026-06-26

- Completed a docs-only cleanup for project documentation boundaries.
- Simplified `README.md` testing content so detailed smoke checklists and production validation records live in `docs/TESTING.md`.
- Reorganized `docs/BACKLOG.md` into P0/P1/P2/P3 priority sections while preserving completed and deferred version history.
- Updated `docs/PROJECT_STATE.md` with the documentation cleanup as the latest completed handoff-relevant work.
- No business code, configuration, dependencies, database schema, RLS, deployment settings, or secrets were changed.

## 2026-06-24 - v0.1.3

- Started the event form UX defaults phase.
- New event drafts now prefill the end time as the start time plus 1 hour, using the same start `Date` as the calculation base.
- Changing the start time for a new event keeps the end time at start plus 1 hour until the user manually edits the end time.
- Existing event drafts still load `starts_at` and `ends_at` from the database and do not reset the end time to a new default.
- Editing existing events continues to update only content fields and does not change the v0.1.1 protected identity fields: `space_id`, `created_by`, `scope`, or `owner_user_id`.
- All-day compatibility: new all-day events whose end time was not manually edited save `ends_at` as `null`; if a user manually edits the end time, the existing form behavior of saving that value is preserved.
- Verified v0.1.3 in a real browser: shared and personal default end times, start/end follow behavior, manual end preservation, existing event end preservation, read-only personal events, Realtime create/update/delete, and all-day functional regression passed.
- No Supabase schema, RLS, Vercel, Supabase configuration, secret, Android pending, member display, anniversary, Todo, or service worker changes were made.

## 2026-06-23 - v0.1.2

- Deployed the current Vite app to Vercel at https://cross-platform-shared-calendar.vercel.app/.
- Configured the Supabase Auth Site URL and Redirect URLs for the Production URL while retaining local test redirects.
- Diagnosed the first Production Magic Link failure, `Invalid path specified in request URL`: the Vercel environment variable value was empty, and the Supabase URL had also previously been copied from the REST endpoint.
- Corrected `VITE_SUPABASE_URL` to the project base URL ending in `.supabase.co`, without `/rest/v1/`, and redeployed successfully.
- Verified the Production page loads without a Supabase configuration error.
- Verified desktop User A Magic Link login, logout and repeat login, Production-domain redirect, and session restoration. An empty `/#` after login is accepted.
- Verified User A shared and personal event create, update, and delete flows, including persistence after refresh.
- Verified Realtime create, update, and delete propagation between two windows for User A.
- Verified the manifest and both SVG icons are accessible.
- Verified iPhone Safari can open the Production URL, add the app to the home screen, and launch it from the home screen.
- Verified the logged-out iPhone layout and email login entry point.
- Follow-up smoke test: verified User B Production Magic Link login in an incognito window, with both A and B reaching the calendar page and seeing the same invite code for the shared space.
- Verified two-account Production Realtime for shared events: A created `ab realtime create test`, B received it without refresh, B edited it to `ab realtime edit test`, A received the update without refresh, and B deleted it with A seeing it disappear without refresh.
- Verified personal-event permissions and Realtime in Production: A-owned personal events are visible to B as read-only, owner edits/deletes propagate without refresh, and A-created B-owned personal events transfer management to B while A remains read-only.
- Verified iPhone authenticated Production flow with User B: Magic Link login, Production-domain redirect, calendar entry, mobile layout, shared event creation, desktop A Realtime receipt, and deletion propagation.
- Pending: Android authenticated CRUD.
- Pending Android testing is deferred because the Android device is temporarily unavailable.
- No application business logic changed for this deployment.

## 2026-06-20 - v0.1.1

- Implemented owner-only update/delete policies for personal events while keeping them visible to both members.
- Kept shared events editable and deletable by both space members.
- Added read-only personal-event details for the non-owner.
- Adjusted the event sheet so read-only details stay within the viewport and scroll correctly on desktop and mobile.
- Locked existing event identity fields: `space_id`, `created_by`, `scope`, and `owner_user_id`.
- Added a non-destructive v0.1.1 patch SQL for existing Supabase projects with smoke-test data.
- Added a preflight query that must return zero invalid scope/owner rows before applying the patch.
- Applied the patch after the preflight returned zero invalid rows.
- Verified desktop two-account read-only and owner-management behavior for personal events.
- Verified both members can still edit and delete shared events.
- Verified non-owner direct API updates/deletes affect zero personal-event rows.
- Verified the trigger rejects changes to all four event identity fields.
- Verified allowed personal/shared updates and deletes continue to propagate through Realtime; one stale browser subscription required a single refresh before the regression test.
- Android authenticated testing remains pending and is not part of this change.

## 2026-06-20

- Completed the available v0.1 Supabase smoke-test scope.
- Verified two-user space creation/join, the two-member capacity limit, invite-code rotation, and invalidation of old invite codes.
- Verified RLS blocks non-members from reading or writing space data.
- Verified Realtime create, update, and delete propagation between two authenticated sessions.
- Verified iOS Safari layout and add-to-home-screen behavior.
- Verified Android Chrome layout and creation of a home-screen shortcut.
- Pending: Android Magic Link login.
- Pending: viewing, creating, editing, and deleting events after login on Android.
- Android authenticated testing is deferred because the Android device is temporarily unavailable. Testing was also interrupted by Supabase's default email rate limit and an earlier incorrect Site URL configuration that pointed to `localhost:3000`.
- Next step after this stabilization commit: begin v0.1.1 personal-event permission corrections, then resume Android authenticated testing when the device is available.

## 2026-06-18

- Started real Supabase smoke testing.
- Executed `supabase/schema.sql` successfully in a new Supabase project.
- Fixed invite-code generation to call `extensions.gen_random_bytes` explicitly.
- Added a direct `space_members.user_id -> profiles.id` foreign key so PostgREST can resolve the member profile relationship.
- Added `events` to the `supabase_realtime` publication after confirming it was not enabled by default.
- Verified that User B receives a newly created shared event from User A without refreshing.
- Enabled `replica identity full` for `events` so filtered Realtime subscriptions receive enough data to process deletions.
- Verified cross-user event editing and deletion with live updates in the other user's session.
- Verified the two-member capacity limit and non-member RLS read/write isolation.

## 2026-06-17

- Project initialization completed.
- Technical stack: React + Vite + TypeScript + Tailwind + Supabase.
- v0.1 goal: a two-person shared calendar Web/PWA that works on iOS Safari and Android Chrome.
- First commit completed: `bbdde4f feat: initialize shared calendar MVP`.
- Production build passed with `npm run build`.
- Remote repository: `git@github.com:ping177/cross-platform-shared-calendar.git`.
- Next step: real Supabase integration and acceptance testing.
