@echo off
chcp 65001 >/dev/null
echo ============================================
echo   南京教育与医疗资源可达性分析系统
echo ============================================
echo.

where node >/dev/null 2>/dev/null
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js，请先安装。
    echo.
    echo 请打开浏览器访问以下网址下载安装：
    echo https://nodejs.org
    echo.
    echo 安装时一路点"下一步"即可，装完后重新双击本文件。
    echo.
    pause
    exit /b
)

echo Node.js 已检测到，正在启动本地服务器...
echo.
echo 服务器启动后，请打开浏览器访问：
echo http://localhost:3000
echo.
echo 按 Ctrl+C 可停止服务器。
echo ============================================
echo.

npx serve . -l 3000 -s
