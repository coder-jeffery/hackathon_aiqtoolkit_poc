REM 创建启动脚本
echo 📝 创建启动脚本...

(
echo @echo off
echo chcp 65001 ^>nul
echo.
echo echo 🚀 启动 NVIDIA NeMo Agent Toolkit AI对话机器人
echo echo ==============================================
echo.
echo REM 设置环境变量
echo set TAVILY_API_KEY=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
echo.
echo REM 激活Python虚拟环境
echo call .venv\Scripts\activate.bat
echo.
echo REM 启动后端服务
echo echo 📡 启动后端服务...
echo start /b aiq serve --config_file configs\hackathon_config.yml --host 0.0.0.0 --port 8001
echo.
echo REM 等待后端启动
echo echo ⏳ 等待后端服务启动...
echo timeout /t 10 /nobreak ^>nul
echo.
echo REM 启动前端服务
echo echo 🎨 启动前端服务...
echo cd external\aiqtoolkit-opensource-ui
echo start /b npm run dev
echo cd ..\..
echo.
echo echo.
echo echo ✅ 系统启动完成！
echo echo.
echo echo 🌐 访问地址:
echo echo    前端界面: http://localhost:3000
echo echo    API文档:  http://localhost:8001/docs
echo echo.
echo echo 📝 测试建议:
echo echo    1. 天气查询: '北京今天的天气怎么样，气温是多少？'
echo echo    2. 公司信息: '帮我介绍一下NVIDIA Agent Intelligence Toolkit'
echo echo    3. 时间查询: '现在几点了？'
echo echo.
echo echo 🛑 停止服务: 按 Ctrl+C 或运行 stop.bat
echo echo.
echo pause
) > start.bat

(
echo @echo off
echo chcp 65001 ^>nul
echo.
echo echo 🛑 停止 NVIDIA NeMo Agent Toolkit AI对话机器人
echo echo ==============================================
echo.
echo REM 停止相关进程
echo taskkill /f /im python.exe 2^>nul
echo taskkill /f /im node.exe 2^>nul
echo.
echo echo ✅ 所有服务已停止
echo pause
) > stop.bat

echo ✅ 启动脚本创建完成

echo.
echo 🎉 安装完成！
echo ==============
echo.
echo 📁 项目目录: %CD%
echo.
echo 🚀 快速启动:
echo    start.bat
echo.
echo 🛑 停止服务:
echo    stop.bat
echo.
echo ⚙️ 自定义配置:
echo    编辑 configs\hackathon_config.yml 文件
echo    可修改 API密钥、模型名称、base_url 等
echo.
echo 📚 更多信息:
echo    https://github.com/NVIDIA/NeMo-Agent-Toolkit
echo.
pause

