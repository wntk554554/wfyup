@echo off
cd /d "%~dp0"
setlocal EnableDelayedExpansion
echo 准备检查-正在删除上次更新的旧文件-注意并非游戏文件(1/12)
set er=1
del /q "%cd%\wfy"
del /q "%cd%\wfyup"
del /q "%cd%\up.zip"
del /q "%cd%\mc.txt"
del /q "%cd%\mcc.txt"
del /q "%cd%\wfytxup.txt"
del /q "%cd%\wfytxup2.txt"
del /s /q "%CD:~0,3%up"
rd /s /q "%CD:~0,3%up"
cls
set er=2
echo -----------------------------------
echo 准备检查-生成临时更新存放文件夹(2/12)
echo -----------------------------------
md "%CD:~0,3%up"
cls
set er=3
echo ----------------------
echo 准备检查-获取路径中(3/12)
echo ----------------------
echo %cd%>mc.txt
powershell -Command "(Get-Content 'mc.txt') -replace '\\config','' | Set-Content 'mcc.txt'"
set /p mc=<"mcc.txt"
for /f "delims=" %%a in ("!mc!") do set "mc=%%a"
echo !mc!>mcc.txt
cls
echo 准备检查-游戏主目录检测完成
set mc
echo 准备检查-获取版本号中(4/12)
set er=4
curl --speed-limit 10 --speed-time 30 -f --connect-timeout 15 -# --retry 2 --retry-delay 3 -k -O https://raw.githubusercontent.com/wntk554554/wfyup/refs/heads/main/wfy
set /p lup=<wfy
if not defined lup (
    cls
    set er=urer
    echo 版本号文件获取失败了
    echo 一个问题让我们没有获取到最新的版本
    echo 已经重复两次获取了还是出了点问题
    echo 请检查网络
    echo 然后重新启动该脚本
    pause
    exit
)
cls
echo ---------------------------
echo 准备检查-将游戏目录路径字符存放到临时更新文件mc.txt(5/12)
set er=5
echo !mc!>"%CD:~0,3%up\mc.txt"
set upp=8
set er=6
echo 当前版本!upp!
echo 最新版本!lup!
echo 准备检查-完成(6/12)
echo ----------------------------------------------------
echo 检查更新前温馨提示--
echo 本更新过程会把你游戏进行备份以防出问题
echo 更新过程基本是全自动的除了一些必要信息需要你确认
echo 更新时会终结游戏进程方便替换文件
echo 如果你的启动器说游戏异常退出但安装脚本提示解除占用
echo 基本就是误报了
echo 即将进行最终的检查版本
echo ----------------------------------------------------
echo 请按任意键继续即将下载游戏文件如果当前游戏版本不是最新版的话
echo ----------------------------------------------------
pause > nul
if "!lup!"=="404: Not Found" (
cls
set er=404
echo 远程服务器说没有这个文件找不到
echo 检查一下你的网络404
echo -------------------------------
pause
exit
)
if !lup!==!upp! (
cls
set er=7
echo 由于已是最新版所以说不会更新
echo --------------------------------
echo !upp!-!upp!
pause
exit
)
if !upp! GTR !lup! (
cls
set er=8
echo 发生了配置错误
echo ---------------------------------------
echo 脚本记录的版本远大于最新版的版本号
echo 请报告开发者配置问题
echo 详细信息--
set upp
set lup
echo 当然假如连版本号文件都没下载呢？
echo 也会报错
echo ---------------------------------------
echo 请随便按一个键来退出脚本
echo ---------------------------------------
pause > nul
exit
)
cls
if !upp! LSS !lup! (
set er=9
echo 获取更新内容
curl --speed-limit 10 --speed-time 30 -f --connect-timeout 15 -k --retry 2 --retry-delay 3 --crlf --compressed -# -O https://raw.githubusercontent.com/wntk554554/wfyup/refs/heads/main/wfytxup.txt
echo 初始化中
powershell -Command "Get-Content 'wfytxup.txt' -Encoding UTF8 | Out-File 'wfytxup2.txt' -Encoding Default"
cls
echo --------------------(7/12)
for /f "delims=" %%i in ('type "wfytxup2.txt" ^| findstr /n "^"') do (
set "line=%%i"
set "line=!line:*:=!"
echo(!line!
)
echo --------------------
echo 有新版本 wfy!lup!
echo 你要安装这个更新吗？
echo 如果存档丢失可以从备份文件恢复
echo 如果不想更新直接把脚本窗口关掉就行
echo 更新过程可能需要些时间
echo 如果想更新的话那就随便按个键
pause > nul
echo --------------------(8/12)
echo 下载-获取游戏更新包下载链接
echo ---------------------
set er=10
curl --speed-limit 10 --speed-time 30 -f --connect-timeout 15 --retry 2 --retry-delay 3 -k -# -O https://raw.githubusercontent.com/wntk554554/wfyup/refs/heads/main/wfyup
echo ---------------------
set /p ur=<wfyup
cls
echo --------------------------------
echo 下载-下载更新包(9/12)
echo 这可能需要些时间耐心等待一下
set er=11
set ur
curl --speed-limit 10 --speed-time 30 -f --connect-timeout 15 --retry 2 --retry-delay 3 -# -O !ur!
echo 下载-完成(10/12)
echo --------------------------------
echo 请按任意键继续即将解压更新包
pause > nul
cls
set er=12
echo ------------------(11/12)
echo 安装准备-正在解压更新包中
echo 解压基本要不了很多时间
echo 除非你的盘是个超慢机械硬盘
echo 耐心等待一下好了
echo ------------------
tar -xf up.zip -C %CD:~0,3%up\
if exist "%CD:~0,3%up\up2.bat" (
    set "erbat=存在"
) else (
    set "erbat=丢失"
)
echo 核心安装脚本状态:!erbat!
echo ------------------
echo 安装准备-即将进行最后安装操作请按任意键继续(12/12)
pause > nul
cls
set er=13
call "%CD:~0,3%up\up2.bat"
)
cls
color 17
echo ------------------------------
echo 哎呀出错了"发生了一点问题"
echo 看来我们遇到了一些问题
echo 这可能是以下问题导致的
echo 1:更新包没有下载
echo 2:没有启动安装脚本
echo 3:没有任何项触发
echo 4:网络问题
echo 5:更新包下载了但没解压
echo 6:记录的版本比网络上的版本大
echo 而且没有触发错误检查
echo 提示-你的游戏没事只是更新脚本遇到了一些问题
echo 这可能是一项错误请您报告开发者
echo 你可以重新尝试启动这个脚本
echo 详细信息============
echo 当前版本!upp!
echo 最新版!lup!
echo MC路径"!mc!"
echo 更新包链接"!ur!"
echo 所在盘符"%cd:~0,1%"
echo 目前停在!er!步
echo 脚本所在路径"%cd%"
echo 更新安装器!erbat!(安装新版本的脚本)
echo ====================
echo 请随便按一个键来退出这个脚本
pause > nul
exit
