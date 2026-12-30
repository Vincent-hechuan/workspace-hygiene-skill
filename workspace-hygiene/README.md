# Workspace Hygiene（工作区洁癖与文件治理 Skill）

一套让 AI 帮你**自动管好项目文件、写好状态文档、删改前先报账、干完活自动复盘清理**的通用技能包。

---

## 3 秒傻瓜导入（任选 1 种，推荐方式 1）

### 方式 1：直接发给你的 AI，让它自己装（最省事）
直接把 `workspace-hygiene.zip`（或解压后的文件夹）拖给你的 AI Agent（Antigravity / Claude Code / Codex / OpenClaw 等），复制发送下面这句话：

> 帮我把这个 `workspace-hygiene` 技能安装到你的全局 skills 目录，装完后确认是否已生效。

### 方式 2：客户端支持直接导入 ZIP
在 AI 客户端的「Skills / 技能管理」页面点击「导入」，直接选中 **`workspace-hygiene.zip`** 即可。

### 方式 3：本机一键安装脚本
解压 `workspace-hygiene.zip` 后进入 `workspace-hygiene` 文件夹：
- **Windows**：双击运行 **`install-windows.bat`**
- **macOS / Linux**：终端运行 `bash install-mac-linux.sh`

脚本会自动把技能安装到 `~/.agents/skills/workspace-hygiene/`（如果本机装有 Claude Code，也会自动同步到 `~/.claude/skills/workspace-hygiene/`），不会改动你的其他文件。

---

## 装好后，直接说这 3 个词就行（不用背长提示词）

| 你想干什么 | 直接对 AI 说 | AI 会自动完成 |
| :--- | :--- | :--- |
| 整理 / 初始化当前项目 | **`整理下这个目录`** | 盘点文件并给出 `AGENTS.md` + `STATUS.md` 整理方案，等你确认再动手 |
| 干完活收尾清理 | **`收个尾`** | 自动更新 `STATUS.md` + 列出「建议删除 / 建议保留」双栏清理清单等你拍板 |
| 管多个子项目建总控 | **`建个总控`** | 扫描各子项目，草拟根目录 `AGENTS.md` 与全局仪表盘 `STATUS.md` |

> 同义口语（如「初始化工作区」「做个收尾」「搭个总控仪表盘」）同样会自动触发。

---

## 这套规则的核心（5 条铁律）

1. **文档为真源（SSOT）**：稳定规则放 `AGENTS.md`，动态进度放 `STATUS.md`，旧日志轮转进 `archive.md`，换对话、换工具永不失忆。
2. **动手前先对齐**：开工先读现行文档，攒够疑问一次问清，先确认边界再动文件，不擅自加戏。
3. **删改前必报账**：凡涉及删除、覆盖、移动既有文件，必须先列「完整路径 + 理由」确认后再动手。
4. **阶段结束双栏复盘**：每次干完活自动列出「建议删除 / 建议保留」清单，由你决定去留。
5. **降噪与收容**：盘点默认跳过 `Temp/` 和只读归档；一次性零散活进 `00-inbox/`，用完即清只留极简踩坑记录。
