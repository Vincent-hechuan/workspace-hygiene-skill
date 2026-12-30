# Workspace Hygiene Skill（工作区洁癖与文件治理技能）

一套面向 AI Agent（Antigravity / Claude Code / Codex / Cursor / OpenClaw 等）的可复用工作区整理与协作规范 Skill。专门解决用 AI 干活久了以后**「文件夹越堆越乱、换个对话就失忆、自动模式下误删定稿」**三大痛点。

---

## 3 秒傻瓜导入（任选 1 种，零折腾）

### 方式 1：把本仓库链接丢给你的 AI，让它自己装（最省事）
直接对你的 AI Agent 发送下面这句话：

> 帮我把 https://github.com/Vincent-hechuan/workspace-hygiene-skill 里的 `workspace-hygiene` 技能安装到你当前的全局 skills 目录，装完后确认已生效。

### 方式 2：直接下载 ZIP 安装包（适合拖拽导入或双击安装）
前往右侧 **[Releases（v1.0.0）](https://github.com/Vincent-hechuan/workspace-hygiene-skill/releases/latest)** 下载 **`workspace-hygiene.zip`**：
- **支持 ZIP 导入的 AI 客户端**：在「Skills / 技能管理」页面直接上传 `workspace-hygiene.zip` 即可。
- **不想碰命令行（本机一键装）**：解压 `workspace-hygiene.zip` 后进入 `workspace-hygiene` 文件夹：
  - **Windows**：双击运行 **`install-windows.bat`**
  - **macOS / Linux**：终端运行 `bash install-mac-linux.sh`

脚本会自动将核心技能文件安装到 `~/.agents/skills/workspace-hygiene/`（若本机已安装 Claude Code，也会自动同步到 `~/.claude/skills/workspace-hygiene/`），不会改动任何其他文件。

---

## 装好后，直接说这 3 个词就行（不用背长提示词）

| 你想干什么 | 直接对 AI 说 | AI 会自动完成 |
| :--- | :--- | :--- |
| 整理 / 初始化当前项目 | **`整理下这个目录`** | 盘点文件并给出 `AGENTS.md` + `STATUS.md` 整理方案，等你确认再动手 |
| 干完活收尾清理 | **`收个尾`** | 自动更新 `STATUS.md` + 列出「建议删除 / 建议保留」双栏清理清单等你拍板 |
| 管多个子项目建总控 | **`建个总控`** | 扫描各子项目，草拟根目录 `AGENTS.md` 与全局仪表盘 `STATUS.md` |

> 同义口语（如「初始化工作区」「做个收尾」「搭个总控仪表盘」）同样会自动触发。

---

## 核心方法论（5 条铁律 + 三层架构）

1. **文档为唯一真源（SSOT）**：拆分 `AGENTS.md`（稳定规则）+ `STATUS.md`（动态进度）+ `REFERENCE.md` / `archive.md`（低频参考与历史日志轮转），进度强制落盘，跨会话与跨工具永不断档。
2. **开工先读，动手前先问清**：只读现行核心文档，自动跳过 `Temp/`、只读归档与原始数据；先对齐目标、受众、尺度边界与完成标准，攒够疑问一次问清，克制过度设计。
3. **文件洁癖与防误删门禁**：任何删除、覆盖或移动既有文件（尤其是定稿区）前，必须先按表格列出「完整路径 + 操作理由」向人报账确认。
4. **阶段结束双栏复盘**：每完成一个阶段节点，主动按「建议删除 / 建议保留」两栏列出本次新增的过程文件，由人拍板后再清理。
5. **总控路由 + 临时事务收容区**：多项目总控只保留唯一 P0 主线与各子目录一句话摘要；一次性零散活统一进 `00-inbox/`，用完即清只留极简踩坑记录。

---

## 仓库结构

```text
workspace-hygiene-skill/
├── LICENSE                                # MIT 开源协议
├── README.md                              # 本说明文档
└── workspace-hygiene/                     # 标准 Skill 目录（可直接整文件夹拷贝安装）
    ├── SKILL.md                           # 核心指令与五步自检（精简高频加载）
    ├── README.md                          # 包内快速安装说明
    ├── install-windows.bat                # Windows 双击一键安装脚本
    ├── install-mac-linux.sh               # macOS / Linux 一键安装脚本
    └── references/
        └── templates.md                   # 6 套可直接套用的空白模板（按需加载）
```
