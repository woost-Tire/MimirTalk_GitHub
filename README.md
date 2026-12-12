# MimirTalk WebUI · AI 角色聊天改造版

一个**开箱即用**的本地「聊天编辑器 + 角色扮演聊天」WebUI：

- 像做聊天截图一样编辑联系人气泡对话，导出聊天长图；
- 接入任何 **OpenAI 兼容**大模型（默认 DeepSeek），配好人设 + 长期记忆就能开聊；
- **内置 Python 运行时，不用安装任何环境，双击即用**。

---

## 🚀 快速开始

**先把 Key 填上**（不然 AI 不回话）：打开 `mimirtalk_webui/data/ai_config.json`，按下一节填好 `api_key`。

然后二选一启动：

- **方式 A（推荐，点图标即开）**：双击 **`CreateDesktopShortcut.cmd`** → 桌面出现 `MimirTalk` 图标 → 以后双击它，弹出**独立窗口**（无浏览器地址栏、无标签页）。
- **方式 B（直接跑）**：双击 **`启动WebUI.cmd`** → 浏览器打开 `http://127.0.0.1:18768/`。

> 换端口：`启动WebUI.cmd 18766`

---

## 🔑 填 API Key（重要，第一次必做）

### 位置

```
mimirtalk_webui\data\ai_config.json
```

### 怎么填

用记事本 / VS Code 打开它，把这一行的引号里换成你自己的 Key：

```json
{
  "enabled": true,
  "provider": "OpenAI-compatible",
  "base_url": "https://api.deepseek.com/v1",
  "api_key": "在这里填写你的 API Key",     ← 只改这里
  "model": "deepseek-chat",
  "temperature": 0.8,
  "max_tokens": 700,
  "timeout_seconds": 90
}
```

改完保存。例如：

```json
  "api_key": "sk-你的真实Key",
```

### 去哪拿 Key

- DeepSeek 官方：<https://platform.deepseek.com/> → 创建 API Key。
- 用别家（OpenAI、Kimi、通义等）：把 `base_url` 改成对方的 OpenAI 兼容地址，`model` 改成对方模型名，`api_key` 填对方的 Key 即可。

### 注意

- 只填 `api_key` 就够跑起来了；`base_url` / `model` 按需改。
- **填了真实 Key 之后，不要把 `ai_config.json` 提交到公开仓库**（`.gitignore` 里有说明，提交前确认一下）。
- 也可以用 `ai_config.example.json` 作模板复制成 `ai_config.json`。

---

## 🎭 配置角色

编辑 `mimirtalk_webui/data/ai_characters.json`，用 `contact_id` 作键：

```json
{
  "version": 1,
  "characters": {
    "10170": {
      "system_prompt": "你正在扮演《深空之眼》中的某角色……"
    }
  }
}
```

角色 ID 可在 `mimirtalk_webui/data/chat_contacts.json` 里查。不配置的角色会用通用提示词。

---

## 功能

- 🗂 **聊天项目编辑器**：联系人、头像、背景、气泡主题，逐条编辑，导出长图。
- 🤖 **AI 角色聊天**：OpenAI 兼容接口，`system_prompt` 人设。
- 🧠 **长期记忆**：按「项目 + 角色」本地保存，跨重启保留；每次只带最近 40 条，控制消耗。
- ⏰ **时间感知**：请求时注入当前时间，角色会自然提到「几点了」「该睡了」。
- 🖥 **开箱即用**：内置 Python 3.12 + Pillow，无需装环境。

## 目录结构

```
.
├─ python-runtime/         # 内置 Python（双击即用靠它）
├─ mimirtalk_webui/
│  ├─ backend/             # 本地服务 + AI 请求
│  ├─ frontend/            # 网页界面
│  ├─ schema/              # 项目 JSON 结构
│  └─ data/
│     ├─ ai_config.json    # ← 填 API Key 的地方
│     ├─ ai_characters.json# ← 填角色人设的地方
│     ├─ chat_contacts.json
│     ├─ asset_index.json  # 素材索引
│     └─ projects/         # 你的聊天项目（自动生成）
├─ assets_source/          # 聊天素材
├─ 启动WebUI.cmd           # 双击启动
└─ README.md
```

## 常见问题

- **启动报 `WinError 10013` / 端口被拒**：
  Windows 可能把该端口划进了「保留端口段」（Hyper-V / WSL / Docker 常见）。
  查看：`netsh int ipv4 show excludedportrange protocol=tcp`，换段外端口即可，如 `启动WebUI.cmd 18765`。
- **双击没反应**：确认 `python-runtime\python.exe` 和 `启动WebUI.cmd` 在同一目录。
- **AI 不回话 / 报 401**：Key 没填对或没额度，检查 `ai_config.json`。
- **联系人名字字体不一样**：包内没带那个 25MB 的衬线字体（`noto-serif-sc-vf.ttf`，超过网页上传上限已移除），名字会自动回退到系统字体。如需还原，把该字体放回 `mimirtalk_webui/frontend/assets/fonts/` 即可。

## 项目历程

- **2026-09**：基于 [**DaydDream/mimirtalk-webui**](https://github.com/DaydDream/mimirtalk-webui)（MIT）做 **AI 改造**——在聊天编辑器的基础上接入 OpenAI 兼容大模型，加入角色人设（`ai_characters.json`）、跨重启记忆（`ai_memory/`）、聊天输入与角色回复。改造部分由 **ChatGPT** 辅助完成，打包为 `v1.0.1`。
- **2026-12**：进一步迭代——**时间感知**（请求时注入当前时间）、**聊天专用精简版**（隐藏编辑器与通讯录）、**手机版**、**GitHub 发布版**与一键启动器；并修复了 Windows 脚本换行（CRLF）导致下载后无法运行的问题。

## 致谢

- [**DaydDream**](https://github.com/DaydDream) —— 底座 [`mimirtalk-webui`](https://github.com/DaydDream/mimirtalk-webui) 的作者（MIT 协议）。
- **ChatGPT** —— AI 改造部分的辅助工具。
- **DeepSeek** —— 提供 `deepseek-chat` 模型 API（`api.deepseek.com`）。

本仓库沿用 MIT 协议。

## 免责声明

- 本项目为学习与个人使用目的的同人工具。
- `assets_source/` 头像、背景、气泡等素材版权归原游戏/原权利方所有，仅作演示；发布或商用前请自行确认授权。
- 请勿把 API Key、他人隐私或未授权内容提交到公开仓库。
