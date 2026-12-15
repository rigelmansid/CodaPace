# 决策记录

做出决策时当场追加，编号递增，旧条目不改编号。推翻旧决策时在旧条目标题后加
“（已被 D-n 替代）”。格式与记录范围见 `~/agent-system/RULE.md` 第 2 节。
文中 §n 指 [project-notes.md](project-notes.md) 的章节，坑 n 见 [pitfalls.md](pitfalls.md)。

<!-- 模板（复制后去掉行首 4 个空格）：
    ### D-1 标题（YYYY-MM-DD，用户决定 | agent 选择）

    - 背景：
    - 选项：A …… / B ……
    - 选择：
    - 理由：
    - 影响：
-->

### D-1 采用 agent-system 的 code profile 文档结构（2026-10-03，用户决定）

- 背景：项目笔记原是单个 `docs/project-notes.zh-CN.md`（515 行），规则、现状、交接、历史和
  踩过的坑混在一起；没有 `AGENTS.md`，agent-system 的 SessionStart hook 不把本项目当作
  agent 项目处理。另有两份 backlog 逐条记录 OPT / EXT 的缘由，代码注释按 OPT / EXT 编号和
  「不变量 n」引用它们。
- 选项：A 保持现状 / B 用 `~/agent-system/bin/new-project .` 补成标准结构，拆分原笔记
- 选择：B，并且：
  - 原笔记 `git mv` 为 `docs/project-notes.md` 后再运行 new-project，使其保留该文件。
  - `AGENTS.md` 用中文（用户决定），与代码注释、backlog 同语言；不变量 1–6 移入
    `AGENTS.md`，保留原编号，代码注释无需改动；来由留在 project-notes §1。
  - 两份 backlog 不动，继续作为逐条修复记录，OPT / EXT 编号照常递增。新的跨条目决策和用户
    拍板的事记为 D-n；之前的决策不回填，仍在 backlog 的修复记录里。
  - 不变量 5 的文档部分改为「一件事只记一处」，decisions / pitfalls / log 是规定的分工，
    不算平行文件。
  - 容器文件夹里的 `codapace bak/`（2026-09-29 外部审查报告等）移到
    `../materials/refs/codapace-bak/`（用户决定）。
- 理由：用户要求（agent-system 待办，其 D-15）。按读取频率分文件，新会话能直接接上。
- 影响：新增 `AGENTS.md`、`CLAUDE.md`（符号链接）、`docs/decisions.md`、`docs/pitfalls.md`
  （坑 1–11 整理自原笔记）、`docs/log.md`（回填 2026-09 的阶段与验证记录）、
  `private-notes.md`（不入库）；`.gitignore` 加 `private-notes.md`；装上 pre-commit hook；
  `Sources/App/UpdateChecker.swift` 一行注释里的「项目须知」改为 project-notes。

### D-2 删除没有代码读取的能力声明（2026-10-05，用户决定）

- 背景：`ProviderCapabilities` 八项里只有两项有代码读：`cumulativeTokens`（token 空态文案）、
  `usageHistory`（连接报告的 `historyIsLocalOnly`）。`dailyResetTime` 的最后一个读者在 EXT-011
  （2026-09-28）改为看实际数据后消失；`costAmounts`、`cumulativeRequests`、`windowResetTimes`、
  `weeklyResetSchedule`、`monthlyAggregate` 只剩适配器里的声明和测试。
- 选项：A 保留 / B 删除
- 选择：B，删除这六项；保留的两项位值不变。
- 理由：没人读的声明会和代码脱节（tu-zi 的测试注释还写着「界面按 costAmounts 决定要不要加
  币种」，实际看的是额度的 `unit`）；不变量 5 不留没人用的路径。这些事实另有出处：单位在
  `unit`，周期是否推算在 `isInferred` / `provenance`，日重置要不要观测在 `learnableDailyBucketID`。
- 影响：`Provider.swift` 和四个适配器的声明与注释；相关测试改写，tu-zi 删 2 例。以后新增能力
  声明，要和读取它的代码一起加。

### D-3 保留 `cumulativeTokens` 与 `usageHistory` 两项能力声明（2026-10-06，用户决定）

- 背景：/simplify 的高度审查提出：没有适配器把 `usageHistory` 设为真，连接报告的「历史只能本地
  积累」提示实际对每家都出现；`cumulativeTokens` 可以改看快照里的 token 数是否为空。两条都做，
  `ProviderCapabilities` 可以整个删掉。
- 选项：A 两项都删，提示无条件给出、空态改看快照 / B 都保留
- 选择：B
- 理由：`cumulativeTokens` 说的是「这家报不报 token」，单次快照为空可能只是这次缺（sub2api 缺
  `usage.total` 时），改看快照会把「这次缺」说成「这家不报」（不变量 3）。`usageHistory` 删了
  行为不变，收益小，先不动。
- 影响：无代码改动。

### D-4 删除 `HistoryGaps.segments`（2026-10-06，用户决定）

- 背景：`segments` 从第一个提交起就没有正式代码调用；图上的空档一直由 `QuotaSeriesBuilder`
  （`breakReasons` 断线、`gaps` 给阴影区间）处理，只剩 `HistoryGapTests` 3 例在调它。
- 选项：A 删掉 `segments` 和只为它服务的 `split`，保留 `threshold` / B 保留
- 选择：A
- 理由：不变量 5 不留平行实现；3 例测试守的规则在 `QuotaSeriesTests` 里都有对应用例。
- 影响：`HistoryModels.swift` 的 `HistoryGaps` 只剩 `threshold`；删 3 例测试。

### D-5 内部清理不单独发版（2026-10-06，agent 选择）

- 背景：v2.3 之后 main 上只有内部清理（D-2、D-4 等），app 行为不变；用户问要不要发新版。
- 选项：A 现在发一个小版本 / B 不发，跟下一个用户看得见的变化一起发
- 选择：B
- 理由：用户拿到的东西不变，发版却要让用户收更新提醒、按「先退出、删旧版、再装」升级，
  新构建的 ad-hoc 签名还会让钥匙串授权框对每个账户再弹一次（坑 2）。
- 影响：无代码改动；这些改动随下一个版本发出。

### D-6 去掉 code profile 声明，接入后的文件全部保留（2026-10-09，用户决定）

- 背景：agent-system 收敛为 RULE.md 和 /adopt、/pickup、/wrap、/private 四个命令，删除了 profile
  （agent-system D-62）；有 `docs/project-notes.md` 就算接入，AGENTS.md 第一行的 profile 声明不再起作用。
- 选项：A 保留这行声明 / B 删掉声明，接入后的文件全部保留
- 选择：B
- 理由：用户决定；不起作用的声明留着，会让人以为还在按 code profile 工作。
- 影响：AGENTS.md 第一行。code profile 的规则不再自动加载，测试、提交、验证、发版等规则 AGENTS.md 里已有；`log.md` 照
  AGENTS.md「文档」一节继续更新；新记的坑按 agent-system RULE.md 第 2 节的格式，旧条目不改；pre-commit 钩子不变。

### D-7 AGENTS.md 去掉和 agent-system 重复的会话流程（2026-10-09，用户决定）

- 背景：「接手」第 1 条（开场读「进行中」和待办、先向用户报告）和「文档」里“工作单元结束时覆盖「进行中」……更新待办和当前状态”，与 agent-system 的 RULE.md、/pickup、/wrap 重复（agent-system D-38）；开场先读状态
  还和 RULE.md 1.1 冲突，而本文件的优先级更高。
- 选项：A 保留 / B 删掉重复的部分，只留本项目特有的
- 选择：B。开场不再自动读状态，要看现状时用户输入 /pickup，另外报告 GitHub 状态；收尾用 /wrap，另外在 `docs/log.md` 追加记录。
- 理由：用户决定。
- 影响：AGENTS.md「接手」第 1 条、「文档」一条，开头对 project-notes 的说明把「进行中」改为 Handoff。

### D-8 参考资料和临时产出改放项目里的 temp/（2026-11-03，用户决定）

- 背景：AGENTS.md「隐私」写的是仓库外的 `../materials/`，但这个目录已不存在，`refs/`、`inbox/`、`scratch/` 实际在项目里的 `temp/`（agent-system D-75，整个文件夹不入库）。
- 选项：A 保留 `../materials/` 的写法 / B 改为 `temp/`
- 选择：B。参考资料、待整理笔记、临时产出放 `temp/`，临时文件和生成物写到 `temp/scratch/`。
- 理由：用户决定；与实际位置和 agent-system 的约定一致。
- 影响：AGENTS.md「隐私」一条。project-notes 的目录表和外部审查材料路径同步改为 `temp/`；D-1 等旧条目里的路径是历史记录，不改。

### D-9 不建 .git/privacy-patterns（2026-11-03，用户决定）

- 背景：§5 待执行里有一条「建 `.git/privacy-patterns`」，从 `private-notes.md` 取真实用户名、主机名写成正则，让 pre-commit 钩子拦项目特有的敏感词；/adopt 检查时问到这一步。
- 选项：A 建 / B 不建，只靠钩子的通用规则
- 选择：B。
- 理由：用户决定。
- 影响：删掉 §5 的这条待办和 Handoff 里的对应项；pre-commit 钩子仍按通用规则（个人路径、内网 IP 等）检查。以后要建，在项目里重新运行 /adopt。

### D-10 不变量 2 扩到会话写入，提交与收尾一律认票（2026-11-10，agent 选择，2026-12-06 用户确认）

- 背景：第三轮审查发现跨 `await` 的两处漏洞：claude-code-hub 登录换来的会话在 `await` 中途就写进钥匙串，不经过提交前的身份校验（OPT-033）；设置页的测试连接拿输入文字当身份，A → B → A 后旧结果仍能提交（OPT-034）。不变量 2 原文只列了「不显示、不入库、不通知」，也没说比对的是什么。
- 选项：A 两处各修各的用法，不变量原文不动 / B 修法收进通用机制，并把不变量 2 写完整
- 选择：B。会话改动先暂存（`StagedSessionTokenStore`），身份校验通过才提交；票（对象 + 序号）收进 `InFlightGate`，刷新和测试连接共用，`RefreshGate` 改回委托它。AGENTS.md 不变量 2 改为「不显示、不入库、不通知、不写会话」，并写明提交和收尾认票、不认对象。
- 理由：两处都是同一条规则漏了一角。只修用法，下一个副作用、下一个用这道门的地方还会再漏（不变量 5）。
- 影响：AGENTS.md 不变量 2、project-notes §1.1 第 2 条。以后在刷新流程里加任何落盘的副作用，都要等提交前的校验通过。

### D-11 系统文件从 docs/ 迁到 sys/（2026-11-24，用户决定）

- 背景：agent-system D-81 把 project-notes、decisions、pitfalls 的位置改为 `sys/`；本项目是在那之前接入的，三份还在 `docs/`。
- 选项：A 留在 `docs/`，照旧可用 / B 迁到 `sys/`，与其他项目一致
- 选择：B。三份用 `git mv` 移到 `sys/`；`log.md`、两份 backlog、`images/` 留在 `docs/`。
- 理由：用户同意 `/adopt` 的迁移方案；位置统一后，各命令不必再兼容旧位置。
- 影响：AGENTS.md 开头的文档索引、`docs/log.md` 开头、project-notes 的文件表改指 `sys/`。源码注释和 AGENTS.md 正文引用这三份时只写文件名或「project-notes §n」，不带目录，以后再搬不用改代码（2026-12-06 /simplify 时补，agent 选择，同日用户确认）。本文件 D-1、D-6 里写的 `docs/...` 是当时的历史记录，不改。

### D-12 面板底部显示版本和构建所在的提交（2026-12-14，用户决定）（已被 D-13 替代）

- 背景：界面上没有任何地方显示当前版本。本机常同时有正式版和 `build/` 的开发版，跑错了实例（坑 10）也看不出来。
- 选项：位置 A 面板底部 / B 标题旁 / C 设置窗口；格式 A 只显示 `v2.4` / B `v2.4 (28943ab)`，有未提交改动时加 `-dirty`
- 选择：位置 A、格式 B。提交号由 `build.sh` 写进 `build/` 那份 Info.plist 的 `CodaPaceBuildRevision`，仓库的 Info.plist 不动；读不到 git 就不写，只显示版本号。
- 理由：用户按建议拍板。底部每次打开都看得到，不另占一行；提交号能分清开发版和正式版。不用 `git describe`（发版时 tag 晚于构建），不写进 `CFBundleVersion`（要求点分整数）。
- 影响：AGENTS.md 发版第 1 步改为版本键先提交、工作区干净再构建。版本号仍只以 Info.plist 为准，`BuildIdentity` 是唯一的读取处（OPT-039）。

### D-13 面板底部只显示版本号，不带提交号（2026-12-15，用户决定）

- 背景：D-12 让面板底部显示 `v2.4 (28943ab)`，有未提交改动时加 `-dirty`。装上之后，用户觉得括号里的提交号不需要。
- 选项：A 保持 D-12 / B 只显示 `v2.4`
- 选择：B，替代 D-12。`build.sh` 不再写提交号，删掉 `BuildIdentity`，本机版本由 `UpdateChecker.installed` 读；AGENTS.md 发版第 1 步恢复原样。
- 理由：用户决定。提交号不显示，写入和解析它的代码就都没用了，留着是死代码（不变量 5）。
- 影响：界面上不再区分开发版和正式版，跑的是哪一份仍按坑 10 确认。
