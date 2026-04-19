# 部署指南

## 前置条件

- Node.js 18+ (推荐 22+)
- Python 3.8+ (部分 Skills 需要)
- 至少 4GB RAM
- 500MB 可用磁盘空间

## 第一步：安装 OpenClaw

### macOS / Linux

```bash
curl -fsSL https://openclaw.ai/install.sh | bash
```

### Windows (PowerShell 管理员)

```powershell
iwr -useb https://openclaw.ai/install.ps1 | iex
```

验证安装：

```bash
openclaw --version
```

## 第二步：配置项目

### 1. 复制配置文件

```bash
# 进入项目目录
cd /path/to/openclaw-office-assistant

# 复制配置文件到 OpenClaw 配置目录
mkdir -p ~/.openclaw/skills
cp configs/openclaw.json ~/.openclaw/

# 复制 Skills
cp -r skills/* ~/.openclaw/skills/
```

### 2. 配置 API Key

编辑 `~/.openclaw/openclaw.json`，填入您的 API Key：

```json
{
  "model": {
    "apiKey": "your-qwen-api-key-here"
  }
}
```

或者使用环境变量：

```bash
export QWEN_API_KEY="your-api-key"
```

## 第三步：初始化 OpenClaw

```bash
# 运行初始化向导
openclaw onboard
```

按照提示完成配置。

## 第四步：启动服务

### 启动网关服务

```bash
# 前台启动
openclaw gateway start

# 或后台启动
openclaw gateway start --daemon
```

### 启动 Web 控制台

```bash
openclaw dashboard
```

然后在浏览器中打开：`http://127.0.0.1:18789`

## 配置企业微信/飞书（可选）

如果需要通过企业微信或飞书与智能体交互，请参考以下步骤：

### 企业微信

1. 在企业微信管理后台创建应用
2. 获取 corpid、corpsecret 和 agentid
3. 填入 `openclaw.json` 配置文件

### 飞书

1. 在飞书开放平台创建应用
2. 获取 appId 和 appSecret
3. 填入 `openclaw.json` 配置文件

## 验证安装

1. 访问 Web 控制台
2. 测试发送消息给智能体
3. 尝试使用一个 Skill（如"检查邮件"）

## 常见问题

### OpenClaw 命令找不到

确保 Node.js 全局 bin 目录在 PATH 中：

```bash
echo $PATH
# 确保包含类似 /usr/local/bin 或 ~/.npm-global/bin
```

### API Key 无效

检查 API Key 是否正确，确保有足够的额度。

### Skill 无法加载

检查 Skill 路径是否正确，权限是否足够。
