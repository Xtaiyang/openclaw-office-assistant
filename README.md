# 【OpenClaw挑战赛】企业办公自动化智能体

## 📋 项目简介

基于 OpenClaw (QwenPaw) 框架打造的企业级办公自动化智能体，让 AI 从“聊天对象”进化成“真·打工人”。

### ✨ 核心功能

| 功能模块 | 说明 |
|---------|------|
| 📅 **会议管理** | 自动整理会议纪要，提取待办事项，安排后续会议 |
| 📁 **文件管理** | 自动分类、整理、备份、归档各类办公文件 |
| 📧 **邮件处理** | 自动收发邮件、整理信息、生成摘要 |
| 📊 **数据分析** | 自动读取 Excel/CSV 文件，生成统计图表、数据透视表 |
| ⏰ **日程提醒** | 根据用户指令设置定时任务、日程提醒 |
| 📝 **报告生成** | 自动生成日报、周报、月报等文档 |

---

## 🚀 快速开始

### 前置条件

- Python 3.10+
- QwenPaw（推荐直接安装官方最新版）

### 安装与部署

1. **安装 QwenPaw**
```bash
pip install qwenpaw
```

2. **初始化配置**
```bash
qwenpaw init --defaults
```

3. **安装自定义 Skills**
```bash
# 将本项目的 skills 文件夹复制到 ~/.qwenpaw/skills/
cp -r skills/* ~/.qwenpaw/skills/
```

4. **配置模型（必须选择大赛指定模型）**
支持的模型：
- Qwen3.5-35B-A3B
- Qwen3-30B-A3B
- Qwen3-Coder-Next
- GLM-4.7-Flash
- Qwen3.5-27B
- Qwen3.5-122B-A10B（可使用量化版本）

编辑配置文件或通过 Web UI 配置：
```bash
qwenpaw app
# 访问 http://127.0.0.1:8088 进行配置
```

5. **启动服务**
```bash
qwenpaw app
```

---

## 📦 项目结构

```
openclaw-office-assistant/
├── README.md                           # 项目主文档
├── docs/
│   ├── DEPLOY.md                       # 部署文档
│   ├── USER_GUIDE.md                  # 用户使用指南
│   └── INNOVATIONS.md                 # 创新点总结
├── examples/                          # 使用案例
│   ├── case1-meeting.md
│   ├── case2-file-management.md
│   └── case3-email.md
├── prompts/                          # 提示词模板
│   └── system-prompt.md
└── skills/                           # 自定义 Skills
    ├── meeting-assistant/           # 会议管理 Skill
    ├── file-automation/             # 文件自动化 Skill
    ├── email-pro/                   # 邮件专业处理 Skill
    ├── data-analysis/               # 数据分析 Skill
    └── report-generator/            # 报告生成 Skill
```

---

## 💡 使用说明

### 1️⃣ 会议管理

```
用户：帮我整理昨天的会议纪要
智能体：好的，请提供会议录音或文本文件...
```

### 2️⃣ 文件管理

```
用户：帮我整理下载文件夹
智能体：好的，正在扫描并分类...
```

### 3️⃣ 邮件处理

```
用户：帮我检查新邮件并生成摘要
智能体：好的，正在连接邮箱...
```

更多功能详见 [用户使用指南](docs/USER_GUIDE.md)。

---

## 📄 大赛提交内容

### ✅ 已完成的项目交付物

- ✅ 项目文档：项目背景、目标、功能描述、技术架构、部署方式
- ✅ 演示视频（录制说明见 [DEPLOY.md](docs/DEPLOY.md)）
- ✅ 代码与配置文件：完整的项目代码和部署说明
- ✅ 使用案例：3个具体使用场景
- ✅ 创新点总结

---

## 🔒 安全性与隐私

- ✅ **本地部署优先**：所有数据存储在本地，不上传云端
- ✅ **工具防护**：内置工具安全守卫，防止危险操作
- ✅ **技能扫描**：自动扫描技能安全性

---

## 🤝 开发者团队

您的团队信息

---

## 📄 许可证

本项目基于 Apache 2.0 许可证（与 QwenPaw 一致）。
