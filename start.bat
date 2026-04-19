@echo off
REM 【OpenClaw挑战赛】企业办公自动化智能体 - 启动脚本
REM 适用于 Windows

title OpenClaw 企业办公自动化智能体

echo ==============================================
echo   OpenClaw 企业办公自动化智能体
echo   基于 QwenPaw 框架
echo ==============================================
echo.

REM 检查 Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误: 未找到 Python，请先安装 Python 3.10+
    pause
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo ✅ Python 版本: %PYTHON_VERSION%

REM 创建/激活虚拟环境
if not exist "venv" (
    echo.
    echo 📦 创建虚拟环境...
    python -m venv venv
)

echo 🔧 激活虚拟环境...
call venv\Scripts\activate.bat

REM 安装依赖
echo.
echo 📦 安装依赖...
pip install -q -r requirements.txt

REM 检查 .env 文件
if not exist ".env" (
    echo.
    echo ⚠️  未找到 .env 文件，复制 .env.example 为 .env...
    copy .env.example .env
    echo ✅ 已创建 .env，请编辑并填入配置后重新运行
    pause
    exit /b 1
)

REM 加载环境变量（简单处理）
echo.
echo 📄 加载环境变量...

REM 初始化 QwenPaw
echo.
echo 🚀 初始化 QwenPaw...
where qwenpaw >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误: qwenpaw 命令未找到，请确认安装成功
    pause
    exit /b 1
)

REM 检查是否已初始化
if not exist "%USERPROFILE%\.qwenpaw" (
    echo 📁 初始化 QwenPaw 工作目录...
    qwenpaw init --defaults
)

REM 安装自定义 Skills
echo.
echo 🔧 安装自定义 Skills...
if not exist "%USERPROFILE%\.qwenpaw\skills" mkdir "%USERPROFILE%\.qwenpaw\skills"

for /d %%d in (skills\*) do (
    echo    - 安装 %%~nxd...
    xcopy /E /I /Y "%%d" "%USERPROFILE%\.qwenpaw\skills\%%~nxd" >nul
)

echo.
echo ✅ Skills 安装完成

REM 启动应用
echo.
echo ==============================================
echo   🎉 启动 OpenClaw 企业办公助手
echo ==============================================
echo.
echo 📱 访问地址: http://127.0.0.1:8088
echo.
echo 按 Ctrl+C 停止服务
echo.

qwenpaw app

pause
