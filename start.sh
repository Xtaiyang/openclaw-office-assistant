#!/bin/bash

# 【OpenClaw挑战赛】企业办公自动化智能体 - 启动脚本
# 适用于 Linux / macOS

set -e

echo "=============================================="
echo "  OpenClaw 企业办公自动化智能体"
echo "  基于 QwenPaw 框架"
echo "=============================================="
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "❌ 错误: 未找到 Python3，请先安装 Python 3.10+"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | awk '{print $2}')
echo "✅ Python 版本: $PYTHON_VERSION"

# 检查是否在虚拟环境中
if [[ "$VIRTUAL_ENV" == "" ]]; then
    echo ""
    echo "📦 创建虚拟环境..."
    if [ ! -d "venv" ]; then
        python3 -m venv venv
    fi
    
    echo "🔧 激活虚拟环境..."
    source venv/bin/activate
fi

# 安装依赖
echo ""
echo "📦 安装依赖..."
pip install -q -r requirements.txt

# 加载环境变量
if [ -f ".env" ]; then
    echo "📄 加载环境变量..."
    export $(grep -v '^#' .env | xargs)
else
    echo "⚠️  未找到 .env 文件，复制 .env.example 为 .env 并配置..."
    cp .env.example .env
    echo "✅ 已创建 .env，请编辑并填入配置后重新运行"
    exit 1
fi

# 初始化 QwenPaw
echo ""
echo "🚀 初始化 QwenPaw..."
if ! command -v qwenpaw &> /dev/null; then
    echo "❌ 错误: qwenpaw 命令未找到，请确认安装成功"
    exit 1
fi

# 检查是否已初始化
QWENPAW_DIR="$HOME/.qwenpaw"
if [ ! -d "$QWENPAW_DIR" ]; then
    echo "📁 初始化 QwenPaw 工作目录..."
    qwenpaw init --defaults
fi

# 安装自定义 Skills
echo ""
echo "🔧 安装自定义 Skills..."
SKILLS_DIR="$HOME/.qwenpaw/skills"
mkdir -p "$SKILLS_DIR"

for skill_dir in skills/*/; do
    skill_name=$(basename "$skill_dir")
    if [ -d "$skill_dir" ]; then
        echo "   - 安装 $skill_name..."
        cp -r "$skill_dir" "$SKILLS_DIR/"
    fi
done

echo ""
echo "✅ Skills 安装完成"

# 启动应用
echo ""
echo "=============================================="
echo "  🎉 启动 OpenClaw 企业办公助手"
echo "=============================================="
echo ""
echo "📱 访问地址: http://127.0.0.1:8088"
echo ""
echo "按 Ctrl+C 停止服务"
echo ""

qwenpaw app
