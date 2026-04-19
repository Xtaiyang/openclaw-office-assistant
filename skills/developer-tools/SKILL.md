---
name: developer-tools
description: "使用此技能辅助开发者工作，包括 GitHub 操作、代码助手和终端管理。当用户需要执行 Git 操作、代码分析、终端命令或开发相关任务时触发。支持自动化开发工作流、代码生成和版本控制。"
license: Apache 2.0
metadata:
  version: "1.0"
  author: "OpenClaw Challenge Team"
  tags: [developer, github, code, terminal, git, automation]
---

# 开发者工具助手

## 支持的工具

- **GitHub**: 版本控制、PR 管理、Issues 跟踪
- **代码助手**: 代码生成、分析、重构
- **终端管理**: 命令执行、脚本运行、系统管理

## 核心功能

### GitHub 操作
```python
# 示例代码：GitHub API 集成
import requests

# 获取 GitHub 仓库信息
github_token = "your_github_token"
owner = "username"
repo = "repository"

headers = {
    "Authorization": f"token {github_token}",
    "Accept": "application/vnd.github.v3+json"
}

# 获取仓库信息
response = requests.get(
    f"https://api.github.com/repos/{owner}/{repo}",
    headers=headers
)

print(response.json())

# 创建 Issue
issue_data = {
    "title": "Bug report",
    "body": "Something isn't working properly"
}

response = requests.post(
    f"https://api.github.com/repos/{owner}/{repo}/issues",
    headers=headers,
    json=issue_data
)
```

### 代码助手
```python
# 示例代码：代码生成和分析
import subprocess

# 使用代码 LLM 生成代码
def generate_code(prompt):
    # 这里可以集成代码生成模型
    # 示例：使用本地模型或 API
    return f"# Generated code based on: {prompt}\nprint('Hello World')"

# 代码质量检查
def check_code_quality(file_path):
    # 示例：使用 pylint 检查代码
    result = subprocess.run(
        ['pylint', file_path],
        capture_output=True,
        text=True
    )
    return result.stdout

# 代码重构建议
def suggest_refactoring(code):
    # 分析代码并提供重构建议
    # 这里可以集成代码分析工具
    return "建议：提取重复代码到函数，优化变量命名"
```

### 终端管理
```python
# 示例代码：终端命令执行
import subprocess
import os

def run_terminal_command(command, cwd=None):
    """运行终端命令并返回结果"""
    try:
        result = subprocess.run(
            command,
            shell=True,
            cwd=cwd,
            capture_output=True,
            text=True,
            timeout=30
        )
        return {
            "stdout": result.stdout,
            "stderr": result.stderr,
            "returncode": result.returncode
        }
    except Exception as e:
        return {
            "stdout": "",
            "stderr": str(e),
            "returncode": 1
        }

# 示例：运行 Git 命令
def run_git_command(command, repo_path):
    return run_terminal_command(f"git {command}", cwd=repo_path)

# 示例：运行 Python 脚本
def run_python_script(script_path, args=None):
    args_str = " " + " ".join(args) if args else ""
    return run_terminal_command(f"python {script_path}{args_str}")
```

## 使用场景

### 1. 版本控制管理
- 自动提交代码变更
- 管理 GitHub Issues 和 PRs
- 分支管理和合并操作

### 2. 代码开发辅助
- 基于需求生成代码
- 代码质量分析和优化
- 自动化测试运行

### 3. 开发环境管理
- 依赖安装和更新
- 环境配置和管理
- 构建和部署流程

## 配置要求

- **GitHub API**: 需要 GitHub 个人访问令牌
- **代码助手**: 可能需要配置代码模型 API
- **终端管理**: 需要适当的系统权限

## 安全注意事项
- 避免执行危险的终端命令
- 保护 API 令牌和凭证
- 限制命令执行的范围和权限
- 避免在生产环境中执行未经测试的命令
