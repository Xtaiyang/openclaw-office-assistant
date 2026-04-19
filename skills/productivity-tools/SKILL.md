---
name: productivity-tools
description: "使用此技能管理知识和任务，包括 Notion、Obsidian、Trello、Apple 备忘录和提醒事项。当用户需要组织知识、管理任务、创建待办事项或使用这些生产力工具时触发。支持自动化工作流、任务同步和知识管理。"
license: Apache 2.0
metadata:
  version: "1.0"
  author: "OpenClaw Challenge Team"
  tags: [productivity, knowledge, task, management, notion, obsidian, trello, apple]
---

# 效率办公工具管理

## 支持的工具

- **Notion**: 知识管理、任务管理、数据库
- **Obsidian**: 笔记、知识图谱、个人知识库
- **Trello**: 看板管理、任务跟踪、项目管理
- **Apple 备忘录/提醒事项**: 苹果生态系统的笔记和提醒

## 核心功能

### Notion 集成
```python
# 示例代码：Notion API 集成
import requests

# 获取 Notion 数据库
notion_token = "your_notion_token"
database_id = "your_database_id"

headers = {
    "Authorization": f"Bearer {notion_token}",
    "Content-Type": "application/json",
    "Notion-Version": "2022-06-28"
}

# 获取数据库内容
response = requests.get(
    f"https://api.notion.com/v1/databases/{database_id}/query",
    headers=headers
)

print(response.json())
```

### Obsidian 管理
```python
# 示例代码：Obsidian 笔记管理
import os
import yaml

# 读取 Obsidian 笔记
def read_obsidian_note(vault_path, note_name):
    note_path = os.path.join(vault_path, f"{note_name}.md")
    if os.path.exists(note_path):
        with open(note_path, 'r', encoding='utf-8') as f:
            return f.read()
    return None

# 写入 Obsidian 笔记
def write_obsidian_note(vault_path, note_name, content):
    note_path = os.path.join(vault_path, f"{note_name}.md")
    with open(note_path, 'w', encoding='utf-8') as f:
        f.write(content)
```

### Trello 看板管理
```python
# 示例代码：Trello API 集成
import requests

# 获取 Trello 看板
trello_key = "your_trello_key"
trello_token = "your_trello_token"
board_id = "your_board_id"

url = f"https://api.trello.com/1/boards/{board_id}/lists"
params = {
    "key": trello_key,
    "token": trello_token
}

response = requests.get(url, params=params)
print(response.json())
```

### Apple 备忘录/提醒事项
```python
# 示例代码：Apple 备忘录集成（macOS）
import subprocess

# 读取 Apple 备忘录
def read_apple_notes():
    script = '''
    tell application "Notes"
        set noteList to {}
        repeat with aNote in notes
            set end of noteList to name of aNote & "\n" & body of aNote
        end repeat
        return noteList
    end tell
    '''
    result = subprocess.run(['osascript', '-e', script], capture_output=True, text=True)
    return result.stdout

# 读取 Apple 提醒事项
def read_apple_reminders():
    script = '''
    tell application "Reminders"
        set reminderList to {}
        repeat with aReminder in reminders
            set end of reminderList to name of aReminder & " - " & due date of aReminder
        end repeat
        return reminderList
    end tell
    '''
    result = subprocess.run(['osascript', '-e', script], capture_output=True, text=True)
    return result.stdout
```

## 使用场景

### 1. 知识管理
- 从 Notion 或 Obsidian 中检索信息
- 自动同步不同平台的知识内容
- 生成知识图谱和关联分析

### 2. 任务管理
- 从 Trello 看板获取任务状态
- 同步 Apple 提醒事项到其他平台
- 自动创建和更新任务

### 3. 工作流自动化
- 基于时间或事件触发任务
- 跨平台任务同步
- 智能任务优先级排序

## 配置要求

- **Notion API**: 需要 Notion 集成令牌
- **Obsidian**: 需要指定 Obsidian 库路径
- **Trello API**: 需要 Trello API 密钥和令牌
- **Apple 工具**: 需要在 macOS 或 iOS 环境

## 安全注意事项
- 所有 API 令牌和凭证必须安全存储
- 遵循各平台的 API 使用限制
- 避免过度请求导致 API 限流
