@echo off
chcp 65001 >nul
title 小鱼电脑清理 v0.10
set "XIAOYU_BAT=%~f0"
rem v0.04: 不再 start /min 重开第二个 cmd。旧写法第二个 cmd 一直挂着等 PowerShell 退出,
rem 它的控制台窗(Win11 多半是 Windows Terminal 托管)留在任务栏和界面抢按钮/分组,
rem 界面里 ShowWindow 隐藏+FreeConsole 只脱离 PowerShell, 赶不走那个 cmd, 点任务栏点到的是它。
rem 新写法直接最小化拉起隐藏 PowerShell, 本 cmd 立刻退出; PowerShell 脱离控制台后黑窗无人挂载自动消失,
rem 任务栏只剩界面一个按钮。打开失败仍写桌面 XiaoyuCleaner-error.txt。
if defined XIAOYU_HIDDEN goto run_ps
set "XIAOYU_HIDDEN=1"
start "" /min powershell.exe -WindowStyle Hidden -NoProfile -NonInteractive -ExecutionPolicy Bypass -STA -Command "try { $code=[IO.File]::ReadAllText($env:XIAOYU_BAT,[Text.Encoding]::UTF8); $code=$code.Substring($code.IndexOf('#__PS_'+'START__')); Invoke-Expression $code } catch { $msg=$_.Exception.Message + [Environment]::NewLine + $_.ScriptStackTrace; Set-Content -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'XiaoyuCleaner-error.txt') -Value $msg -Encoding UTF8; exit 1 }"
exit /b
:run_ps
echo 正在打开小鱼电脑清理，请稍等一下...
powershell.exe -WindowStyle Hidden -NoProfile -NonInteractive -ExecutionPolicy Bypass -STA -Command "try { $code=[IO.File]::ReadAllText($env:XIAOYU_BAT,[Text.Encoding]::UTF8); $code=$code.Substring($code.IndexOf('#__PS_'+'START__')); Invoke-Expression $code } catch { $msg=$_.Exception.Message + [Environment]::NewLine + $_.ScriptStackTrace; Set-Content -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'XiaoyuCleaner-error.txt') -Value $msg -Encoding UTF8; Write-Host $msg -ForegroundColor Red; exit 1 }"
if not errorlevel 1 goto done
echo.
echo 打开失败了，错误已经存到桌面 XiaoyuCleaner-error.txt，把它发给小鱼就行。
pause
:done
exit /b
#__PS_START__
# 小鱼电脑清理 v0.08（内部100: 尽量全部程序内自动更新——主人定能自动的都在程序里自动更新。首页/系统修复页新增「全部自动更新」按钮, 工具箱「软件更新」改「软件自动更新」同入口: 一次确认(默认否, 讲清会下载数GB/软件可能关闭重启/不自动重启电脑/先保存插电源)后程序内自动顺序跑:建还原点→Defender病毒库→winget全部软件升级(官方源, 尊重固定版本, 未知版本不强升)→已装运行库逐个核对升级(VC++2010-2022/.NET6-9运行时与桌面运行时/DirectX/OpenAL/XNA/PhysX/GameInput/WebView2, 没装的不乱装)→Microsoft Store应用升级→Windows系统更新(WUA官方接口搜/下/装, 含可选更新, 跳过预览版与需人工交互的)→Windows官方驱动更新(WUA Type=Driver, 含可选驱动); 全程状态栏百分比/已用时间/当前步骤, 每步失败隔离不中断整批, 汇总弹窗逐项报成功/部分/失败/需重启, 需重启只问不自动重启(默认否)。非管理员点它带确认管理员重启并自动续跑(环境标记), 不用再点第二次。漏洞清单/驱动新旧清单文案同步指向本按钮, 不再只列不装。不能自动的如实说明: 联想BIOS/EC固件与Legion Zone专有更新、NVIDIA/Realtek原厂完整包(WUA驱动之外的)、不在winget/商店里的软件与便携版/自带更新器/付费授权、预览版更新、需人工交互的更新、微软就地修复重装的最后一下(仍走一键系统修复更新亲手点)、火绒自家病毒库。本程序自身更新仍是后台预下载+点一键升级, 不强制静默装。取消随时可点: 停止按钮改红边常驻顶栏最前, 扫描/检测/清理/修复/全部自动更新/自更新下载期间都可点, 扫描排水限批不堵界面, 点停止后3秒没停自动强制停(异步不冻窗), 长进程(winget/DISM/SFC/下载)查取消标记立刻停自有进程树, Windows系统/驱动更新不强杀只停后续步骤。并行扫描不互锁: 多个不同扫描可同时跑(各自后台runspace, 状态带扫描名), 同一扫描重复点才拦, 扫描中清理/修复/更新按钮锁住防撞车但其它扫描按钮照常可点。删用不了的摆设入口: 风扇除尘(只能打开Legion Zone)/默认应用(只打开设置)/预下载状态(只报状态)/桌面整理(只统计不整理)/还原点管理(只列不能管)/刷新率(只看不能改)/文件恢复(只列不能恢复)共7个按钮及处理代码全删, 工具箱重排不留空洞列表变高; 定时清理改名定时打开(只打开不自动删, 名实相符)。其余功能防线同v0.07不降级。发布version.txt第一行写100第二行SHA256）
# 小鱼电脑清理 v0.07（内部99: 一键系统修复更新——MMCSS的mmcss.dll等系统文件SFC/DISM修不回时,主人问能不能用本程序直接更新。系统修复页新增「一键系统修复更新」按钮(七按钮等宽重排小屏不截断):带确认弹窗(默认否)讲清保留文件/应用/设置、要联网下载数GB、会重启几次、先保存工作插电源、不是格式化、本程序不能替点微软的重新安装也不能静默装;确认后程序内一键打开Windows设置「系统-恢复」(ms-settings:recovery),主人点「使用Windows更新修复问题/立即重新安装」走微软就地修复升级,打开失败自动退到Windows更新页(ms-settings:windowsupdate)再失败如实报手动路径;修复批里MMCSS/摄像头/系统文件修不了时,结果弹窗后主动问要不要现在打开(默认否),失败文案同步指向该按钮,不再只丢终端命令让主人自己找。其余功能防线同v0.06不降级。发布version.txt第一行写99第二行SHA256）
# 小鱼电脑清理 v0.06（内部98: DISM卡63%根治——主人真机每次修复DISM RestoreHealth卡63.2%不动,旧版无超时无停滞检测且SFC+DISM无条件全跑。改智能分流:先DISM CheckHealth快速检查组件状态,组件可修复才先RestoreHealth再SFC;组件未报损坏先只跑SFC,SFC干净/修好就跳过RestoreHealth,SFC明确修不了才按需RestoreHealth并在DISM后复查SFC,CheckHealth超时也不直接上长跑。进度停滞检测:真实百分比4分钟没涨/无输出到阈值判定卡死,状态栏提前报已停多久与自动跳过时限,只停自己启动的进程树并跳过这一步记失败不冒充成功,整批其它修复继续;SFC/RestoreHealth另有15分钟硬上限,CheckHealth 3分钟。同一修复批内FixSfc结果缓存,MMCSS/摄像头/完整性多行不再重复全跑。组件清理/启用功能DISM同样加停滞与硬超时。其余功能防线同v0.05不降级。发布version.txt第一行写98第二行SHA256）
# 小鱼电脑清理 v0.05（内部97: 最小化无法点开终极根治——主人真机v0.04托盘方案仍不行, 托盘图标多半藏进右下角溢出区找不到入口, 换最稳思路彻底禁用最小化: MinimizeBox=false最小化按钮变灰点不了; WndProc继续吞SC_MINIMIZE(点任务栏/Win+M/Alt+Space N全无效不藏窗); 删除隐藏到托盘逻辑Hide-ToTray改成只还原绝不Hide/绝不关ShowInTaskbar, 任务栏按钮永远在; Win+D等绕过拦截真最小化时Resize立刻还原+500ms看门狗定时器兜底查到Minimized/不可见立刻拉回Normal并置前; 托盘图标保留只作打开/退出入口不再承担藏窗。窗口要么在桌面要么在任务栏, 不存在点不开状态。其余功能防线同v0.04不降级。发布version.txt第一行写97第二行SHA256）
# 小鱼电脑清理 v0.04（内部96: 根治最小化打不开——真机v0.03仍复现, 深查三处: ①bat头旧写法start /min重开第二个cmd挂着等PowerShell, 其控制台窗留在任务栏抢按钮, ShowWindow隐藏+FreeConsole只脱离PowerShell赶不走cmd, 改直接拉起隐藏PowerShell本cmd立刻退出, 黑窗无人挂载自动消失; ②不再让窗口真进最小化状态: 自定义窗体WndProc拦截SC_MINIMIZE(最小化按钮/点任务栏/Win+M/Alt+Space N都走它)改隐藏到系统托盘, 点托盘图标/双击/右键打开必还原并置前, 托盘常驻带打开/退出菜单; ③兜底Resize发现已最小化(Win+D等绕过SC_MINIMIZE的路)立刻还原状态并转托盘, 弹窗前Restore-MainWindow同时取消托盘隐藏恢复任务栏按钮。自定义窗体建不出来时退回普通窗体+Resize兜底转托盘, 仍不进死最小化。其余功能防线同v0.03不降级。发布version.txt第一行写96第二行SHA256）
# 小鱼电脑清理 v0.03（内部95: 修v0.02打不开语法错——18处void转换后直接跟Show-MsgBox命令名是非法写法,全部改成void转换包住括号调用; 全文件同类转换后跟命令名写法扫净只此18处,其余26处赋值调用合法未动; 其余功能防线同v0.02不降级。发布version.txt第一行写95第二行SHA256）
# 小鱼电脑清理 v0.02（内部94: 最小化还原卡死根治+全审——弹窗全部带owner且弹前先还原主窗(修复/清理在最小化时完成弹无主弹窗会把主窗禁用又看不见,点任务栏回不来); 控制台窗先ShowWindow隐藏再FreeConsole任务栏只剩界面一个按钮; 主循环ShowDialog改Application.Run标准消息泵; Resize布局防抖100ms+同尺寸跳过+SuspendLayout,还原不再连环全量重排MeasureText; 还原 bounds 跑到屏幕外自动回中; Pump-UI节流120->60ms; 长阻塞移出界面线程: 还原点/Defender病毒库/漏洞COM查询走后台runspace+Pump等待, 测速改curl子进程带进度, 全局搜索枚举中定期Pump; 其余功能防线同v0.01不降级。发布version.txt第一行写94第二行SHA256）
# 小鱼电脑清理 v0.01（版本号改0.01开始: 标题/窗口/按钮/状态只显示0.01, 以后0.02/0.03递增; 内部更新比较仍用单调整数93, 旧v92读version.txt第一行93能认新版、校验本文件内部版本号后升级, 发布version.txt第一行必须写93不能写0.01; 新版同时兼容解析0.02式与整数式version.txt; 其余功能防线同v92不降级）
# 小鱼电脑清理 v92（复核挖空补漏: 对照LegionZone/联想管家/火绒14工具/360功能大全/腾讯管家/微软管家逐项核, v91漏6项可安全补——ARP/DHCP检测(火绒)/漏洞更新清单(火绒360腾讯)/文件恢复入口(360)/驱动新旧清单(联想360驱动大师只读版)/服务项清单(360火绒启动项含服务只读版)/全局文件搜索(腾讯全局搜); 工具箱七行压缩行距44按钮高36列表顶边不变小屏不挤; 其余防线同v91不降级）
# 小鱼电脑清理 v91（挖空为止全网穷尽: LegionZone/联想管家/Vantage/火绒/360/腾讯/微软管家/CCleaner/Wise/Dism++/BleachBit/Geek全功能清单对照,能挖全挖: 工具箱第五行软件更新清单winget/还原点管理/定时清理/开机记录/权限清单/网络诊断,第六行刷新率/U盘弹出/密码生成/活动时间线/磁盘修复/系统开关; 不能挖固件EC/杀毒引擎/云端会员/整盘擦除等报告逐项说明; 其余防线同v90不降级）
# 小鱼电脑清理 v90（继续深挖Legion Zone/联想电脑管家/火绒/微软管家/360/腾讯管家: 工具箱第四行加DNS优选(360断网急救同类,测速选最快确认后才改并记旧值)/流量监控(火绒同类,网卡流量+联网进程排行只看不动)/无效快捷方式(火绒垃圾清理同类,目标不存在才列,删前备份隔离区)/桌面整理(腾讯管家同类,只统计分类不开删)/文件粉碎(火绒/360同类,主人选文件二次确认默认否,覆写后删,系统路径硬拦)/硬件报告(联想硬件体检/鲁大师同类,CPU显卡内存硬盘电池BIOS一页看全只读); 列表顶边随第四行下移; 其余功能防线同v89，不降级）
# 小鱼电脑清理 v89（学联想/火绒/微软管家更新: 国内镜像排最前并行竞速直连垫底, 启动静默发现新版后台预下载到本地缓存并校验好, 按钮变「一键升级(已预下载)」点一下秒替换重启不再等下载; 预下载跨次启动保留, 校验不过自动删缓存重下; version.txt可带第二行SHA256有则强校验; 不学联想强制静默安装, 只预下载不自动装, 点按钮才装; 工具箱深挖加任务栏修复/默认应用/桌面悬浮球/风扇除尘入口/预下载状态/弹窗拦截清单; 其余功能防线同v88，不降级）
# 小鱼电脑清理 v88（修最小化后点任务栏打不开: 启动后FreeConsole脱离隐藏控制台, 窗体独占任务栏按钮不再被隐藏黑窗抢走还原; 窗体显式ShowInTaskbar/MinimizeBox/WindowState; 最小化时响应式布局直接跳过不按小尺寸重排按钮卡片, 还原时重排+重绘+激活; 布局加防重入锁防DoEvents嵌套Resize; 其余功能防线同v87，不降级）
# 小鱼电脑清理 v87（P0: 一键勾选只勾异常+注意不勾正常且跳过只打开页面的引导项; 清理/修复后导航与列表必恢复; 彻底删除隔离区走专用放行不再被受保护路径自拦; 结束进程补启动时间尾巴; 四个后台扫描补Sort-Rows空桩由界面收尾排序; .NET4.8 fwlink补.exe扩展名; 磁盘瘦身推荐清理安全项真勾; System32日志/打印/系统账户临时缓存窄放行并写明需管理员。P1: 进度条/状态栏底部显式布局不遮首页按钮不裁切; 卡片Region随缩放重建; 小屏按钮量宽缩字; 静默检查9源并行竞速; 下载大小上限+截断校验; 更新重入锁+期间禁扫描清理修复; 残留/大文件搬家祖先链接拦截; 注册表等备份文件名唯一不覆盖; 组件清理取消/失败不再假成功、打开页面单列引导不算修复成功、DNS/Winsock查退出码; 其余功能防线同v86，不降级）
# 小鱼电脑清理 v86（更新提速: 9个更新源并行竞速3秒选最高版本最快源, 不再直连6秒+镜像逐个8秒串行等; 上次成功源缓存优先; 更新包下载单源20秒上限+5秒无数据判卡死立刻换源+最快源自动重试一次; 进度百分比/速度/预计剩余; 校验备份替换不变; 其余功能防线同v85）
# 小鱼电脑清理 v85（全网学最新版优化: 火绒克制分类/谨慎清理+忽略记住(已有)/高分屏, 微软电脑管家首页总览+智能加速入口+启动项建议开启/可禁用+进程管理, Wise大文件按类型筛选+AI客户端缓存规则+注册表不默认清(已有), CCleaner健康总览, Dism++已装更新只读清单+WinSxS官方清理(已有), LegionZone分类修复(已有); 新增首页总览卡(C盘可用/内存占用/已运行/待重启)+快捷入口(智能加速/已装更新/大文件筛选/断网修复), 工具箱已装更新/断网修复(DNS刷新+Winsock重置默认不勾需重启), 大文件按视频/安装包/压缩包/图片筛选, 启动项给建议, 软件列表标安装日期久未更新提示, 缓存规则补AI客户端等; 其余功能防线同v84, 不降级）
# 小鱼电脑清理 v84（真修 Argument types do not match/PSEnumerableBinder: 日志证实 v82 前修复在读取勾选项整批抛错, v82 只改了 entries.ToArray 一处, 同类 @() 数组子表达式包混类型集合还剩十余处——@($list.CheckedItems|Where/ForEach) 元素是 ListViewItem 且 Tag 是哈希表、@($list.Items|...)、@($checked|Where/ForEach) 元素是含 Item 的哈希表、Sort-Rows 的 @($list.Items|...)/SubItems 文本颜色字体/@($rows|Sort-Object)、清理/一键清理/忽略按钮同款, PowerShell 5.1 把这类集合转 object[] 时在 PSToObjectArrayBinder 抛错; 本版全路径改 System.Collections.ArrayList + 索引循环逐项 Add, 禁止 @(...|Where/ForEach) 包 ListViewItem/Tag/修复条目混类型集合, entries 直接用 ArrayList 不再 ToArray, Sort-Rows 恢复原行改逐项建 List[ListViewItem] 不再强转数组; 其余功能防线同v83）
# 小鱼电脑清理 v83（百分比进度: SFC/DISM/winget/安装器/搬家/TRIM/Defender等长任务进度条加粗并在右侧显示百分比数字; 输出有真实百分比就显示真实值, SFC/DISM两步还显示两步合计百分比; 系统没报真实百分比时按已用时间估算并明确标注「约/估算」, 最高估到95%不假装完成, 跑完才100%; 修复显示总进度(已完成项数/总项数+总百分比, 当前项内部进度折算进总进度); 下载改流式下载实时显示已下载/总大小/速度/真实百分比(服务器不给总大小时标注估算), 更新包与微软官方包都走它; 其余功能防线同v82）
# 小鱼电脑清理 v82（修读取勾选项 Argument types do not match: 根因是 @() 数组子表达式直接包 New-Object 建的 Generic.List[object](元素含 ListViewItem/含它的哈希表时 PowerShell 转换抛错), v80/v81 修复都在 $checked=@($checkedList/$entries) 处整批中断; 全路径类型规范化——所有泛型 List 转数组一律 .ToArray()(共享缓存/预取脚本/计划任务 Execute/修复 entries), CheckedItems 直接 @() 改管道逐项物化, Prefetch-Data 出口把泛型 List 统一转 object[] 再给调用方; 新增系统修复页「导出日志」按钮: 日志复制到桌面 XiaoyuCleaner-log-时间.txt(含轮转 .old)并打开记事本, 修复页六按钮等宽重排响应式不截断; 其余功能防线同v81）
# 小鱼电脑清理 v81（修一键勾选修复整批中断: Invoke-SysRepair 先把勾选项快照成纯数据(名称/代码/类型)再修, 不再依赖修复过程中可能被扫描重建的列表行; 逐项隔离——单项描述/状态/修复/汇总/取消勾选/写日志任一出错只记这一项失败, 不中断整批; 并行轻修复整池出错自动退回串行逐项修, 并行池内单项启动失败只记该项; 汇总弹窗与自动复检各自兜底, 复检启动失败只提示手动全面检测不再误报修复小错误; 外层异常状态栏带阶段与真实错误信息方便定位; 响应式布局: 窗口缩小/小屏时各页按钮按可用宽度等比收窄重排(一键勾选修复不再被截断), 页签字号随宽度收, 首页健康卡与工具箱分组标签同步缩放, 列表五列按列表宽度等比分配说明列不再挤出, 最小窗口降到920x620; 其余功能防线同v80）
# 小鱼电脑清理 v80（更新不用VPN: 更新源直连失败自动依次切国内镜像加速 gh-proxy/tvv/ghproxy.imciel/fastgit/github.ednovas/xsadwsd + jsDelivr CDN 兜底, 版本检查与bat下载都走同一套源顺序, 某个源读到旧版本号不误报最新、继续找更高版本, 找到新版即停; 校验不变: 大小/启动标记/版本号/语法解析/CRLF 全过才替换, 镜像给错文件校验不过自动换下一个源; 其余功能防线同v79）
# 小鱼电脑清理 v79（修全面检测完成/点修复后弹 Unhandled exception Argument types do not match: Sort-Rows 排序键预先规范化为 int/long、Tag 类型写回、Texts 空值兜底、ForeColor/Font 类型校验后才赋值、列表重建失败恢复原行; Update-StatCards 颜色改显式分支赋值并守卫 Tag/SubItems; 字体字号显式 float; MessageBox 按钮/图标/默认按钮改显式枚举不再靠字符串转换; ScanTimer Tick 与 Invoke-SysRepair 外层 try/catch 记录日志+状态栏提示; 全局 ThreadException/UnhandledException 兜底不弹窗; 新增系统修复页一键勾选修复按钮: 一键勾选全部可修复的系统检测异常/注意项并走原确认弹窗+还原点流程; 其余功能防线同v78）
# 小鱼电脑清理 v78（界面重建,去AI味: 删页标题下解释文字/删彩色左边框与徽章装饰/删紫色渐变与三等宽统计卡/删问候语与趋势文案, 文案平实; 参考火绒/微软电脑管家: 白底灰边框/单一蓝色主按钮/左导航灰底选中/工具栏式按钮行/首页一行数据汇总; 列表整行可点(FullRowSelect), 建议列只真异常标红其余灰字; 功能与防线同v77, 界面层重写）
# 小鱼电脑清理 v77（界面仔细审: 导航单字圆圈换自绘线条真图标(房子/垃圾桶/硬盘/显示器/残留盒/盾牌/电源/锁/文件夹/应用格/工具箱, 不靠图标字体防缺字), 选中改浅靛底+左 accent 条+深字不再整条蓝紫渐变; 全界面去廉价: 按钮全胶囊糖果形改圆角矩形(内容12/导航页签10/顶栏8), 主按钮蓝紫渐变改纯靛蓝, 卡片顶条按各自状态色不再全同色, 首页统计 !?✓ 实心圆改浅色圆角方+自绘符号, 首页左边距与各页统一28, 顶栏渐变粗线改细边框, 列表卡方角改圆角, 隔行色去紫改浅灰, 工具箱分组标题降字号; 功能防线同v76）
# 小鱼电脑清理 v76（所有界面按键重新做: 统一按键体系——主/修复按钮蓝紫渐变胶囊白字、次按钮白底灰边框、危险浅粉底粉边深红字、幽灵按钮透明无边框、页签胶囊选中渐变、导航选中渐变未选中透明、更新提醒琥珀色、禁用统一浅灰、键盘焦点内描边; 高度分档统一: 首页主按钮56/内容按钮52/导航48/页签44/顶栏40, 字号内容13粗细分级/页签导航顶栏12, 圆角全胶囊=高/2; 所有页左边距28、网格三列336宽间距20、单行248宽间距16、工具箱160宽间距16(修应用已勾选与彻底删除隔离区重叠24px)、顶栏右距20; 按钮文字自动量宽缩字号防截断; 列表顶边随新按钮区底边重算; 功能防线同v75）
# 小鱼电脑清理 v75（界面bug修复: 列表卡是窗体坐标、页面按钮是页面坐标(差标题栏64px), 旧Layout-ListCard顶边少算一截, 系统修复/垃圾清理/大文件/磁盘瘦身/硬件监控页按钮行被列表压住只露边; 改逐页按按钮区底边+12间距算列表顶边, 底部预留改104给进度条+状态栏留位不浪费; 切页状态栏随页更新(扫描/清理中不覆盖进度文案, 有结果时带项数); 页副标题定宽防长文案溢出; 其余功能防线同v74）
# 小鱼电脑清理 v73（深色高级界面: 深蓝灰底+蓝紫渐变, 左导航图标格, 顶部分类页签, 卡片网格圆角按钮; A级深挖补齐: 硬件监控/驱动备份回滚/游戏加速/Defender扫描/网络测速占用/蓝屏解析/护眼, 固件类只读显示不写; 照主人截图全挖 Legion Zone/联想管家磁盘清理: 新增磁盘瘦身页六大项——C盘清理分类(推荐清理/需确认清理/不常用系统应用, 安全项才预勾)、C盘游戏搬家、C盘软件/大文件搬家(目录用junction联接, 复制校验后才切换, 备份记录可回滚; 大文件复制哈希校验后才删源)、碎片清理(SSD只TRIM绝不碎片整理, 机械盘才整理)、大文件/重复文件专清、微信/QQ专清(只清cache/temp/AppWebCache, 聊天数据只提示不删); 系统修复六分类同v72; 其余防线同v72）
# 小鱼电脑清理 v72（照 Legion Zone 系统修复分类: 异常修复页加页签 全部/游戏异常修复/DLL修复/运行库修复/系统优化/电脑卡慢优化/电脑声音, 点哪类只查哪类(预取按类裁剪, 分类扫描不冒充全面体检健康分); 行名带分类前缀; 声音专项: 声卡驱动厂商/版本/日期/错误码检测+微软通用驱动提示+RPC依赖+一键声音修复(重启音频服务链/重扫设备, 驱动仍异常引导Windows可选更新与联想官网, 不乱下驱动不下单个DLL); DLL专项: 系统核心DLL/UCRT/媒体基础DLL缺失分组检测, 缺核心走SFC+DISM; 游戏补GameDVR后台录制/游戏服务/显卡驱动新旧; 运行库补.NET桌面运行时; 卡慢补最近开机耗时; 优化补系统版本/视觉效果现状; 其余功能防线同v71）
# 小鱼电脑清理 v71（更新机制优化: raw破缓存时间戳+no-cache头/主备双地址/失败自动重试/点一下直接下载校验替换并自动重启新版不再二次确认/静默检查按钮变一键升级/按钮显示当前版本/原地替换失败落同目录新版文件自动打开; 其余功能防线同v70）
# 小鱼电脑清理 v70（合并版: v68提速全套[并行检测/共享缓存/轻修复并行/DISM-SFC实时进度/不中途杀DISM/异常实时排前] + v69安全加固[路径规范化+祖先链接拦截/注册表字面删除/隔离区链接检查/System32硬保护/驱动先备份/杀进程验身份/确认默认否/取消看门狗/更新验语法CRLF原子替换/winget指定源/签名收紧/忙锁finally/关窗拦截]; 界面保留浅色, 不采用深炭侧栏）
# 小鱼电脑清理 v68（提速版:检测慢查询RunspacePool并行预取+每项8秒限时超时降级报注意/共享缓存扩到进程服务卸载计划任务Appx/Get-PathSize用.NET枚举少建对象Pump降频/列表Timer排水提速+Sort节流800ms或异常到达才排+AddRange批量/轻修复并行重修复串行/静默更新延后到窗口显示后3秒/长修复实时进度百分比+已用时间+当前步骤DISM按块解析; 防线不变。v66/v67:运行库软件内静默修复:winget/微软官方包不跳浏览器; 检测提速:异常设备服务端过滤/去掉签名驱动全量枚举/事件日志单查/网关ping限时/状态实时计数; 排序修:异常注意排最前正常沉底且检测中实时排; 修复去重; v65删副标题小字防叠糊; 首页彻底隐藏列表卡/空状态灰框; 健康分未体检显示--; v64修文字糊叠: 去渐变自绘背景改纯色底, 透明标签改实底防旧字残留, 导航/按钮图标换雅黑可显字形, 自绘文字AntiAlias+先清背景; v63质感升级:质感升级:隐藏黑窗/健康分圆环/统计卡图标趋势/导航圆角图标/背景微渐变/按钮图标; 新增MMCSS与Camera Frame Server/DCOM检测修复; 保留 v61异常可自行修复+界面美化+同类功能，保留 v54 检测做全/自动升级，保留 v53 残留漏检修复/界面、v52 注册表防线与 v43 真机假死修复整套）
# 小鱼电脑清理 v69（续审优化：路径规范化+祖先链接拦截、注册表字面删除、隔离区链接检查、驱动先备份不强卸、杀进程验身份、取消真停不残留、扫描看门狗、更新验语法/CRLF/原子替换、确认框默认否并列项目、忙锁防重入、进程等待超时）
# v61: 按钮全部胶囊圆角自绘(Region+Paint渐变/纯色+try/catch兜底): 主按钮蓝紫渐变白字16粗高52+微阴影/次按钮#EEF2FF蓝紫字无边框/危险浅红底深红字/导航胶囊; 间距16/文字居中/悬停变深按下更深; 功能防线不变。
# v60: 换浅色主题(主人嫌纯黑)——背景#F5F7FA/卡片纯白圆角16细边框微阴影/导航白底选中蓝紫胶囊/文字深灰/表格白底隔行#F8FAFC/状态徽章深绿黄红,删深色光晕; 布局功能防线不变。
# v59: 修列表不显示——共享 ListView 不再切页换父容器(换父+四边锚定在150%缩放下尺寸被压没,检测91项列表全空); 列表卡片常驻窗体右侧,切页只调显隐/位置,Resize显式算Bounds; 检测完自动切异常修复页滚顶; 界面质感:径向光晕/导航亮条/分隔线/按钮阴影/状态细条。
# v58: 修绘制崩溃——主按钮 Paint 的 DrawString 误传 Rectangle(应为 RectangleF)致真机红叉弹窗; 改 RectangleF+float 角度, LinearGradientBrush/FillRectangle 同步用 RectangleF; 全部 Paint/圆角自绘加 try/catch 兜底降级纯色+文字, 绝不红叉绝不弹窗。
# v55: 检测异常/注意行可勾选自行修复(修复按钮与删除分开,默认不勾,修复前确认+还原点,逐项报结果修完复检); 界面深色玻璃感(渐变标题/圆角悬停/统计卡/进度条)布局加宽防截断; 同类功能:开机加速(可禁用可恢复)/隐私痕迹/大文件/软件卸载器/驱动列表/网络急救。
# v56: 界面重做(左侧导航真切换9页/首页健康分大字+三统计卡/深色克制配色表格去整行填充只留徽章色/圆角大按钮每页<=6/工具箱分组); 功能防线修复检查更新全保留。
# v57 界面再优化(Linear/便当卡: 首页只留健康分大卡+三统计卡+两大按钮大量留白/导航窄胶囊高亮/卡片圆角16细边框/按钮胶囊渐变只主按钮/表格无网格行高36/删除改描边红字删刺眼大块)。
# v62: 穷尽审计修复——列宽动态适配说明列不再截断; 最小窗口=默认尺寸防150%缩放卡片溢出; AutoScaleMode=None防字体缩放错位; 缓存/大文件页按钮加宽; 排序保留徽章字体并重刷隔行色; 清理/忽略后刷新空状态; 非检测修复不再跳异常页复检。
# v57: 紧急修启动崩溃——UseItemStyleForSubItems 是 ListViewItem 的属性, v56 误设到 ListView 上真机报错; 改为每行 $item 上设 $false(Add-Row 与 Sort-Rows 重建行两处), 徽章色才生效; bat 头 title 改 v57。
# v54: 系统检测扩全(运行库逐版逐架构/DLL/声音/打印机逐台/网络/游戏/卡慢/优化现状/关键服务/异常设备/事件日志/常用软件,约60项,异常排前双击看详情); 提速(服务/卸载清单/进程批量预加载共用,CIM只取所需字段); 自动升级(检查更新按钮+启动静默提示,主人确认才下载校验备份原地替换,失败不替换); 版本号单一变量 $script:Version。
# v53: 已装词表分强/弱(进程/服务/计划任务只作弱证据,不再洗白残留文件夹); 白名单收紧(unrealengine/unity 未装就报,厂商父目录子目录逐个判,子串误杀收紧); 已知残留名单(清理大师/迅游/雷神/com.follow等未装直接中置信,com.follow\clash 近7天改动标低可能在用); 最近改动仅含exe才扣分; 残留按置信度排序低置信截断报数; 一键清理只清绿色非高危缓存; 防火墙备份不覆盖; 驱动包/设备/PATH参数校验; 计划任务/Run项删除前复查程序仍不存在; 管理员重启取消不关窗口; 界面配色分组美化。
# v52: 文件关联扫描跳过系统外壳对象(*/Directory/Drive/Folder等15叶); 注册表删除名单拒绝 SOFTWARE/WOW6432Node 本身与 HKCR 系统叶; RegistryValue 白名单(只许 Run 开机项/IFEO Debugger/AppInit_DLLs); AppInit_DLLs 全部 DLL 都不存在才报; 计划任务删除前复查非微软任务; 服务名校验防注入; 只提示行(Action=None)在 Add-Row 层全局永不预勾。v43 静默确认整套(-NonInteractive/$ConfirmPreference='None'/全部 -Confirm:$false/Pump-UI/Remove-SafeItem 无 Confirm 回退)原样保留。
# v43: 根因=Remove-SafeItem 目录删除失败时回退 Remove-Item 无 -Recurse/-Confirm:$false, 非空目录(子项被占用删不掉)触发控制台确认, GUI 等输入显示未响应。修复: 目录/链接回退绝不再用 Remove-Item(只重试非递归 .NET 删除, 删不掉就留着如实报剩余, 也避免 -Recurse 穿透嵌套链接); 所有 Remove-Item/Remove-ItemProperty/Remove-NetFirewallRule/Stop-Service/Clear-RecycleBin/Move-Item/Stop-Process 补 -Confirm:$false; 全局 $ConfirmPreference='None'(用户确认只走 GUI 弹窗); powershell 启动加 -NonInteractive(残余提示直接报错不挂起); Remove-SafeItem 每200节点 Pump-UI 防未响应。
# v42: 主人上传 v41 审计后定版。
# v42: 去掉 cacheSubNames 尾逗号(潜在解析风险, 本机无pwsh未实测v41是否整脚本无法解析); 硬拦截命中的缓存行改为只提示(Action=None且强制默认不勾, 如OfficeFileCache/企微WXWork/搜索索引, 不再假装能删); Photoshop系统盘根目录暂存文件窄例外(只删根目录Photoshop Temp*文件); 全文件统一CRLF。
# v41: Arc/Zen/Floorp/Brave/Vivaldi/OperaGX浏览器缓存补齐、Telegram媒体缓存、石墨/语雀/腾讯文档/夸克网盘/123云盘/VLC缓存、腾讯会议日志、Photoshop暂存临时文件、Copilot/Widgets缓存；腾讯会议录制/IDM未完成下载/OneDrive同步/Telegram tdata只提示；硬拦截扩围(Storable侧边栏/DwnlData/录制目录/tdata本体)；通用扫描跳过硬拦截路径且不再扫Service Worker离线缓存。
# v40: 剪映/CapCut草稿素材子目录硬跳过、Recall/LarkShell/企微聊天文件硬拦截与大户提示、夸克/UC浏览器缓存、百度网盘纯缓存子目录、WPS本地缓存、下载目录大户与重复文件只提示、修乱码。 - 联想拯救者 Y9000P 2023 (i9 / RTX 4060) 安全优化版
# v39: 安全递归删除(嵌套链接不穿透)+服务备份校验+事件日志归档过滤修复(v37/v38 均有此三处缺口, 非 v38 独有退化)。
# v39 正式版另修: 扫描去重键带 Filter(否则归档/图标缓存行被同路径先行项吞掉)、PATH/计划任务备份校验、CacheFiles/DeepFiles 链接目标拦截、删除改迭代防深层递归爆栈。
# v38: 全网最佳实践融合(微软存储感知/BleachBit/Winapp2/BCU/社区脚本) - 临时文件年龄门槛、登录态硬拦截、浏览器着色器缓存、微信QQ聊天文件分级、Docker/WSL只提示。
# v37: 全选只选安全缓存; 事件日志整项禁用; 不自动 takeown/icacls; 诊断数据默认不勾; 残留/注册表推测降级; MSI/驱动补查与备份。
# 功能: 缓存垃圾扫描清理 + 卸载残留(文件夹/注册表)扫描隔离
# 安全原则: 先扫描预览, 缓存默认勾选, 残留默认不勾选; 残留默认移入隔离区而非直接删除。
# 无需安装任何东西, Windows 自带 PowerShell 即可运行。

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
# v88 脱离隐藏控制台: bat头用隐藏PowerShell拉起界面, 控制台窗与窗体同进程共用任务栏按钮,
# 最小化后点任务栏可能只还原隐藏黑窗、界面回不来。FreeConsole后窗体独占任务栏按钮, 点图标必还原界面。
try {
    if (-not ('XiaoyuNative.ConsoleDetach' -as [type])) {
        Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; namespace XiaoyuNative { public static class ConsoleDetach { [DllImport("kernel32.dll")] public static extern bool FreeConsole(); [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow(); [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow); } }'
    }
    # v0.02 先把共享控制台窗彻底隐藏(SW_HIDE)再脱离: bat的最小化黑窗不再留在任务栏和界面抢按钮/分组
    try { $cwnd = [XiaoyuNative.ConsoleDetach]::GetConsoleWindow(); if ($cwnd -ne [IntPtr]::Zero) { [void][XiaoyuNative.ConsoleDetach]::ShowWindow($cwnd, 0) } } catch { }
    [void][XiaoyuNative.ConsoleDetach]::FreeConsole()
} catch { }
[System.Windows.Forms.Application]::EnableVisualStyles()
# v79 全局异常兜底: 界面线程异常只记日志+状态栏提示, 绝不弹 Unhandled exception 窗口
try { [System.Windows.Forms.Application]::SetUnhandledExceptionMode([System.Windows.Forms.UnhandledExceptionMode]::CatchException) } catch { }
[System.Windows.Forms.Application]::add_ThreadException({ param($sender, $e)
    try { Write-Log ("界面异常已兜底: " + $e.Exception.ToString()) } catch { }
    try { if ($lblStatus) { $lblStatus.Text = '刚才有个界面小错误，已记日志，不影响列表和已勾选项。' } } catch { }
})
try { [AppDomain]::CurrentDomain.add_UnhandledException({ param($sender, $e) try { Write-Log ("未处理异常已记录: " + [string]$e.ExceptionObject) } catch { } }) } catch { }
# v43: GUI 程序绝不弹控制台确认(用户确认只走 MessageBox); 否则删除非空目录等会在黑窗口等输入, GUI 显示未响应
$ConfirmPreference = 'None'

$script:QuarantineRoot = Join-Path $env:USERPROFILE 'XiaoyuCleanerQuarantine'
$script:LogFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner.log'
# 版本号双轨(主人定0.01开始): 显示版0.01起递增, 内部版93起单调递增只作更新比较与校验,
# 这样旧v92读到内部版93能认新版升上来; 以后升级只改下面内部版+1, 显示版自动跟着变(93=0.01, 94=0.02, 192=1.00)
$script:Version = 102
function Format-DisplayVersion([int]$internal) {
    if ($internal -le 92) { return [string]$internal }  # 旧整数版原样显示, 不冒充0.xx
    return ((($internal - 92) / 100).ToString('0.00', [Globalization.CultureInfo]::InvariantCulture))
}
$script:DisplayVersion = Format-DisplayVersion $script:Version
$script:RepairBatchSeq = 0
$script:CurrentRepairBatch = 0
$script:SfcFixCache = $null
$script:LastProcessOutputTail = ''
$script:LastProcessLastPct = $null
$script:LastProcessStalled = $false
$script:LastProcessTimedOut = $false
# 更新源(可配置): 主人 GitHub 仓 raw 地址, 仓里放 XiaoyuCleaner.bat + version.txt(第一行内部整数版如100, 第二行SHA256; 写0.08旧版解析不了升不上来)
$script:UpdateBatUrl = 'https://raw.githubusercontent.com/youjjmnb/xiaoyu-cleaner/main/XiaoyuCleaner.bat'
$script:UpdateVersionUrl = 'https://raw.githubusercontent.com/youjjmnb/xiaoyu-cleaner/main/version.txt'
# v80 国内镜像加速(不用VPN也能更新): 直连 raw 失败后按顺序把原地址拼在镜像前缀后依次试,
# 任一镜像挂了自动换下一个; 公益镜像会换域名, 所以备多个。校验同直连, 镜像给错文件过不了校验。
$script:UpdateMirrorPrefixes = @(
    'https://gh-proxy.com/'
    'https://tvv.tw/'
    'https://ghproxy.imciel.com/'
    'https://fastgit.cc/'
    'https://github.ednovas.xyz/'
    'https://xsadwsd.kdns.fr/'
)
# jsDelivr 正规CDN兜底(国内有节点); 分支文件有缓存可能慢一截, 放最后
$script:UpdateCdnVersionUrl = 'https://cdn.jsdelivr.net/gh/youjjmnb/xiaoyu-cleaner@main/version.txt'
$script:UpdateCdnBatUrl = 'https://cdn.jsdelivr.net/gh/youjjmnb/xiaoyu-cleaner@main/XiaoyuCleaner.bat'

function Write-Log([string]$msg) {
    # v68: 轮转检查降频(每50条查一次大小), AppendAllText 直写代替 Add-Content 管线, 不阻塞界面
    if ($null -eq $script:LogCounter) { $script:LogCounter = 0 }
    $script:LogCounter++
    if (($script:LogCounter % 50) -eq 1) {
        try {
            if ((Test-Path -LiteralPath $script:LogFile) -and (Get-Item -LiteralPath $script:LogFile).Length -gt 2MB) {
                Move-Item -LiteralPath $script:LogFile -Destination ($script:LogFile + '.old') -Force -Confirm:$false -ErrorAction SilentlyContinue
            }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    }
    $line = "[{0}] {1}`r`n" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $msg
    try { [IO.File]::AppendAllText($script:LogFile, $line, [Text.Encoding]::UTF8) }
    catch {
        # 后台扫描与界面同时写日志撞车时等一下重试一次, 仍失败就丢这一条不卡界面
        try { Start-Sleep -Milliseconds 30; [IO.File]::AppendAllText($script:LogFile, $line, [Text.Encoding]::UTF8) } catch { }
    }
}

function Format-Size([long]$bytes) {
    if ($bytes -lt 1KB) { return "$bytes B" }
    if ($bytes -lt 1MB) { return ('{0:N1} KB' -f ($bytes / 1KB)) }
    if ($bytes -lt 1GB) { return ('{0:N1} MB' -f ($bytes / 1MB)) }
    return ('{0:N2} GB' -f ($bytes / 1GB))
}

$script:SizeCache = @{}
$script:LastPump = [DateTime]::MinValue
function Pump-UI {
    $now = [DateTime]::UtcNow
    if (($now - $script:LastPump).TotalMilliseconds -ge 60) {  # v0.02 Pump节流60ms: 最小化/还原/点击消息更快被处理, 仍不逐循环打断扫描
        $script:LastPump = $now
        [System.Windows.Forms.Application]::DoEvents()
    }
}
# v0.02 长阻塞移出界面线程: 后台runspace跑, 界面只Pump等待+报已用时间, 最小化/还原/拖动都不卡死
function Invoke-BackgroundWithPump([scriptblock]$work, [string]$label = '', [int]$timeoutSec = 900) {
    $rs = [runspacefactory]::CreateRunspace()
    $rs.ApartmentState = 'STA'; $rs.ThreadOptions = 'ReuseThread'; $rs.Open()
    $ps = [powershell]::Create(); $ps.Runspace = $rs
    [void]$ps.AddScript($work.ToString())
    $handle = $ps.BeginInvoke()
    $startedAt = [DateTime]::UtcNow; $lastReport = [DateTime]::MinValue
    try {
        while (-not $handle.IsCompleted) {
            Pump-UI
            if ($script:CancelScan -or ($script:SharedState -and $script:SharedState.Cancel)) {
                try { [void]$ps.BeginStop($null, $null) } catch { }
                throw 'XIAOYU_USER_CANCEL'
            }
            $elapsed = ([DateTime]::UtcNow - $startedAt).TotalSeconds
            if ($label -and (([DateTime]::UtcNow - $lastReport).TotalMilliseconds -ge 1000)) {
                $lastReport = [DateTime]::UtcNow
                try { Set-Status "$label……已用 $([int]$elapsed) 秒（后台在跑，窗口可最小化，点任务栏能回来）" } catch { }
            }
            if ($timeoutSec -gt 0 -and $elapsed -ge $timeoutSec) {
                try { [void]$ps.BeginStop($null, $null) } catch { }
                throw "$label 超过 $timeoutSec 秒未完成，已请求停止后台任务（可能仍在收尾），稍后复检确认状态。"
            }
            Start-Sleep -Milliseconds 50
        }
        $out = @($ps.EndInvoke($handle))
        if ($ps.HadErrors -and $ps.Streams.Error.Count -gt 0) { throw [string]$ps.Streams.Error[0].Exception.Message }
        return $out
    } finally {
        try { $ps.Dispose() } catch { }
        try { $rs.Close(); $rs.Dispose() } catch { }
    }
}
function Invoke-CheckpointWithPump([string]$description) {
    # 还原点创建常要一两分钟, 以前在界面线程同步等=窗口假死最小化回不来; 改后台跑
    $desc = $description.Replace("'", "''")
    [void](Invoke-BackgroundWithPump ([scriptblock]::Create("Checkpoint-Computer -Description '$desc' -RestorePointType MODIFY_SETTINGS -Confirm:`$false -ErrorAction Stop")) '正在创建系统还原点' 900)
}

function Get-PathSize([string]$path, [string]$filter, [switch]$NoCache) {
    if (-not $path) { return [long]0 }
    $cacheKey = ($path + '|' + $filter).ToLowerInvariant()
    if (-not $NoCache -and $script:SizeCache.ContainsKey($cacheKey)) { return [long]$script:SizeCache[$cacheKey] }
    [long]$sum = 0
    try {
        # v68: .NET 枚举代替 Get-ChildItem 管线; DirectoryInfo.EnumerateFiles 直接给带长度的 FileInfo,
        # 不再逐文件 New-Object FileInfo/逐目录 GetAttributes; Pump/取消检查降频到每50个目录或2000个文件
        if ([IO.Directory]::Exists($path)) {
            $stack = New-Object System.Collections.Generic.Stack[string]
            $stack.Push($path)
            $dirSeen = 0; $fileSeen = 0
            while ($stack.Count -gt 0) {
                $cur = $stack.Pop()
                $dirSeen++
                if (($dirSeen % 50) -eq 0) { Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' } }
                try {
                    $di = New-Object IO.DirectoryInfo($cur)
                    if ($filter) {
                        foreach ($fi in $di.EnumerateFiles($filter)) {
                            try { $sum += [long]$fi.Length } catch { }
                            $fileSeen++
                            if (($fileSeen % 2000) -eq 0) { Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' } }
                        }
                    } else {
                        foreach ($fi in $di.EnumerateFiles()) {
                            try { $sum += [long]$fi.Length } catch { }
                            $fileSeen++
                            if (($fileSeen % 2000) -eq 0) { Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' } }
                        }
                        foreach ($sub in $di.EnumerateDirectories()) {
                            try {
                                if ($sub.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
                            } catch { continue }
                            $stack.Push($sub.FullName)
                        }
                    }
                } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            }
        } elseif ([IO.File]::Exists($path)) {
            if (-not $filter -or ([IO.Path]::GetFileName($path) -like $filter)) {
                $sum = [long](New-Object IO.FileInfo($path)).Length
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    if (-not $NoCache) { $script:SizeCache[$cacheKey] = $sum }
    return $sum
}


# ---------- v68 共享缓存: 进程/服务/卸载清单/计划任务/Appx 跨扫描共用(带TTL, 修复后清空) ----------
# 界面与后台扫描 runspace 共用同一份同步哈希表(Start-BackgroundScan 按引用传入)。
# 只缓存只读清单; 删除/修复前的安全复查仍实时查, 绝不用缓存代替。数据一律转成普通哈希表, 跨 runspace 安全。
$script:SharedCache = [hashtable]::Synchronized(@{})
function Get-SharedCacheEntry([string]$key, [int]$ttlSec) {
    try {
        if ($script:SharedCache -and $script:SharedCache.ContainsKey($key)) {
            $e = $script:SharedCache[$key]
            if ($e -and (([DateTime]::UtcNow - $e.At).TotalSeconds -lt $ttlSec)) { return $e.Data }
        }
    } catch { }
    return $null
}
function Set-SharedCacheEntry([string]$key, $data) {
    try {
        if (-not $script:SharedCache) { $script:SharedCache = [hashtable]::Synchronized(@{}) }
        $script:SharedCache[$key] = @{ At = [DateTime]::UtcNow; Data = $data }
    } catch { }
}
function Clear-SharedCache {
    try { if ($script:SharedCache) { $script:SharedCache.Clear() } } catch { }
}
function Get-CachedProcesses([int]$ttlSec = 20) {
    $c = Get-SharedCacheEntry 'Processes' $ttlSec
    if ($null -ne $c) { return $c }
    $list = New-Object System.Collections.Generic.List[object]
    foreach ($p in (Get-Process -ErrorAction SilentlyContinue)) {
        try { $ticks = [long]0; try { if ($p.StartTime) { $ticks = [long]$p.StartTime.Ticks } } catch { }; $list.Add(@{ Id = [int]$p.Id; ProcessName = [string]$p.ProcessName; WorkingSet64 = [long]$p.WorkingSet64; StartTimeTicks = $ticks }) } catch { }
    }
    $arr = $list.ToArray()
    Set-SharedCacheEntry 'Processes' $arr
    return $arr
}
function Get-CachedServices([int]$ttlSec = 45) {
    $c = Get-SharedCacheEntry 'Services' $ttlSec
    if ($null -ne $c) { return $c }
    $list = New-Object System.Collections.Generic.List[object]
    foreach ($s in (Get-Service -ErrorAction SilentlyContinue)) {
        $list.Add(@{ Name = [string]$s.Name; DisplayName = [string]$s.DisplayName; Status = [string]$s.Status; StartType = [string]$s.StartType })
    }
    $arr = $list.ToArray()
    Set-SharedCacheEntry 'Services' $arr
    return $arr
}
function Get-CachedUninstallApps([int]$ttlSec = 30) {
    $c = Get-SharedCacheEntry 'UninstallApps' $ttlSec
    if ($null -ne $c) { return $c }
    $list = New-Object System.Collections.Generic.List[object]
    foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*')) {
        foreach ($app in (Get-ItemProperty -Path $k -ErrorAction SilentlyContinue)) {
            $list.Add(@{ DisplayName = [string]$app.DisplayName; DisplayVersion = [string]$app.DisplayVersion; Publisher = [string]$app.Publisher; EstimatedSize = $app.EstimatedSize; UninstallString = [string]$app.UninstallString; InstallLocation = [string]$app.InstallLocation; DisplayIcon = [string]$app.DisplayIcon; InstallDate = [string]$app.InstallDate })
        }
    }
    $arr = $list.ToArray()
    Set-SharedCacheEntry 'UninstallApps' $arr
    return $arr
}
function Get-CachedScheduledTasks([int]$ttlSec = 45) {
    $c = Get-SharedCacheEntry 'ScheduledTasks' $ttlSec
    if ($null -ne $c) { return $c }
    $list = New-Object System.Collections.Generic.List[object]
    try {
        foreach ($task in (Get-ScheduledTask -ErrorAction SilentlyContinue)) {
            $execs = New-Object System.Collections.Generic.List[string]
            foreach ($act in $task.Actions) { if ($act.Execute) { $execs.Add([string]$act.Execute) } }
            $list.Add(@{ TaskName = [string]$task.TaskName; TaskPath = [string]$task.TaskPath; State = [string]$task.State; Execute = $execs.ToArray() })
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    $arr = $list.ToArray()
    Set-SharedCacheEntry 'ScheduledTasks' $arr
    return $arr
}
function Get-CachedAppx([int]$ttlSec = 60) {
    $c = Get-SharedCacheEntry 'AppxPackages' $ttlSec
    if ($null -ne $c) { return $c }
    $list = New-Object System.Collections.Generic.List[object]
    try {
        foreach ($app in (Get-AppxPackage -ErrorAction SilentlyContinue)) {
            $list.Add(@{ Name = [string]$app.Name; Version = [string]$app.Version; PackageFullName = [string]$app.PackageFullName; PackageFamilyName = [string]$app.PackageFamilyName; PublisherDisplayName = [string]$app.PublisherDisplayName; IsFramework = [bool]$app.IsFramework })
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    $arr = $list.ToArray()
    Set-SharedCacheEntry 'AppxPackages' $arr
    return $arr
}

# ---------- v68 并行预取: 慢查询 RunspacePool 并行跑, 每项限时, 超时降级不卡死 ----------
# $jobs = @(@{ Key='Sound'; Script='...只返回普通数据(哈希表/数组/字符串/数字)...' }, ...)
# 返回哈希表 Key -> @{ State='Ok'|'Error'|'Timeout'; Data=...; Error='...' }
# 全部任务同时启动, 统一截止时间 = 启动 + timeoutSec, 即每项最多等 timeoutSec 秒。
# 超时任务只请求 BeginStop 且不 Dispose 池(Dispose 会等卡住的查询, 反而卡死), 池随进程回收。
function Invoke-ParallelPrefetch($jobs, [int]$timeoutSec = 8, [int]$maxThreads = 6, [string]$label = '并行预取') {
    $result = @{}
    if (-not $jobs -or $jobs.Count -eq 0) { return $result }
    $wrapper = @'
param($jobScript)
try {
    $d = & ([scriptblock]::Create($jobScript))
    @{ Ok = $true; Data = $d }
} catch {
    @{ Ok = $false; Error = [string]$_.Exception.Message }
}
'@
    $pool = $null
    try {
        $pool = [runspacefactory]::CreateRunspacePool(1, [Math]::Max(1, [Math]::Min($maxThreads, $jobs.Count)))
        $pool.ApartmentState = 'MTA'
        $pool.Open()
    } catch { $pool = $null }
    if (-not $pool) {
        # 池建不起来就退回串行直查(功能不丢, 只是慢), 不让检测整体失败
        foreach ($job in $jobs) {
            try {
                $d = & ([scriptblock]::Create([string]$job.Script))
                $result[$job.Key] = @{ State = 'Ok'; Data = $d }
            } catch {
                if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw }
                $result[$job.Key] = @{ State = 'Error'; Data = $null; Error = [string]$_.Exception.Message }
            }
        }
        return $result
    }
    $pending = New-Object System.Collections.Generic.List[object]
    foreach ($job in $jobs) {
        $ps = [powershell]::Create()
        $ps.RunspacePool = $pool
        [void]$ps.AddScript($wrapper).AddArgument([string]$job.Script)
        $handle = $ps.BeginInvoke()
        $pending.Add(@{ Key = [string]$job.Key; PS = $ps; Handle = $handle })
    }
    $deadline = [DateTime]::UtcNow.AddSeconds($timeoutSec)
    $lastReport = [DateTime]::MinValue
    $timedOutAny = $false
    while ($pending.Count -gt 0) {
        Pump-UI
        if ($script:CancelScan) {
            foreach ($p in $pending) { try { [void]$p.PS.BeginStop($null, $null) } catch { } }
            throw 'XIAOYU_USER_CANCEL'
        }
        $now = [DateTime]::UtcNow
        for ($i = $pending.Count - 1; $i -ge 0; $i--) {
            $p = $pending[$i]
            if ($p.Handle.IsCompleted) {
                try {
                    $out = @($p.PS.EndInvoke($p.Handle))
                    $r = if ($out.Count -gt 0) { $out[0] } else { $null }
                    if ($r -and $r.PSObject -and $r.PSObject.BaseObject -is [hashtable]) { $r = $r.PSObject.BaseObject }
                    if ($r -and $r.Ok) { $result[$p.Key] = @{ State = 'Ok'; Data = $r.Data } }
                    else { $result[$p.Key] = @{ State = 'Error'; Data = $null; Error = [string]$r.Error } }
                } catch {
                    $result[$p.Key] = @{ State = 'Error'; Data = $null; Error = [string]$_.Exception.Message }
                }
                try { $p.PS.Dispose() } catch { }
                $pending.RemoveAt($i)
            } elseif ($now -ge $deadline) {
                $result[$p.Key] = @{ State = 'Timeout'; Data = $null; Error = "查询超过 $timeoutSec 秒未返回" }
                $timedOutAny = $true
                try { [void]$p.PS.BeginStop($null, $null) } catch { }
                $pending.RemoveAt($i)
            }
        }
        if ($pending.Count -gt 0) {
            if (($now - $lastReport).TotalMilliseconds -ge 1000) {
                $lastReport = $now
                $doneCount = $jobs.Count - $pending.Count
                $leftSec = [Math]::Max(0, [int]($deadline - $now).TotalSeconds)
                Set-Status "$label：慢查询并行跑，已完成 $doneCount/$($jobs.Count) 项，最多再等 $leftSec 秒（超时的项会标注意跳过，不卡死）……"
            }
            Start-Sleep -Milliseconds 40
        }
    }
    if (-not $timedOutAny) {
        try { $pool.Close(); $pool.Dispose() } catch { }
    }
    return $result
}


# ---------- v83 百分比进度: 真实值优先, 没有真实值按已用时间估算并标注 ----------
# 估算曲线: 95*(1-exp(-已用/预计时长)), 越接近预计时长涨得越慢, 最高95%, 跑完才100%, 不假装完成。
function Get-EstimatedPercent([double]$elapsedSec, [int]$expectedSec) {
    if ($expectedSec -le 0) { $expectedSec = 180 }
    if ($elapsedSec -le 0) { return 1 }
    $pct = 95.0 * (1.0 - [Math]::Exp(-$elapsedSec / [double]$expectedSec))
    return [int][Math]::Max(1, [Math]::Min(95, [Math]::Round($pct)))
}
function Get-ExpectedSeconds([string]$label) {
    if ($label -match 'CheckHealth|快速检查组件') { return 60 }
    if ($label -match 'SFC') { return 300 }
    if ($label -match 'DISM.*RestoreHealth|修复映像') { return 600 }
    if ($label -match '组件清理|WinSxS') { return 600 }
    if ($label -match 'DISM') { return 300 }
    if ($label -match 'Windows 系统更新|Windows 驱动更新') { return 1800 }
    if ($label -match '全部软件|商店应用|运行库自动|核对已装运行库') { return 1200 }
    if ($label -match 'winget') { return 240 }
    if ($label -match 'Defender 全盘') { return 1800 }
    if ($label -match 'Defender') { return 300 }
    if ($label -match '搬家复制|备份全部驱动|回滚驱动') { return 300 }
    if ($label -match 'TRIM|碎片整理') { return 180 }
    if ($label -match '静默安装') { return 180 }
    return 180
}
function Set-ProgressPercent([int]$pct, [string]$text) {
    try {
        $v = [Math]::Max(0, [Math]::Min(100, $pct))
        if ($progress) {
            $progress.Visible = $true
            $progress.Style = 'Continuous'
            $progress.Minimum = 0; $progress.Maximum = 100
            $progress.Value = $v
            $progress.BringToFront()
        }
        if ($lblProgress) {
            $lblProgress.Text = $text
            $lblProgress.Visible = $true
            $lblProgress.BringToFront()
        }
    } catch { }
}
function Format-BytesText([long]$bytes) {
    if ($bytes -ge 1GB) { return ('{0:0.00} GB' -f ($bytes / 1GB)) }
    if ($bytes -ge 1MB) { return ('{0:0.0} MB' -f ($bytes / 1MB)) }
    if ($bytes -ge 1KB) { return ('{0:0} KB' -f ($bytes / 1KB)) }
    return "$bytes B"
}
# v83 流式下载: 实时百分比(有Content-Length是真实值)/已下载大小/速度; 没总大小按时间估算并标注。
function Invoke-DownloadWithProgress([string]$url, [string]$outFile, [string]$label, [int]$timeoutSec = 600, $headers = $null, [int]$stallSec = 0, [long]$maxBytes = 0) {
    try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
    $req = [Net.HttpWebRequest]::Create($url)
    $req.Method = 'GET'
    $req.AllowAutoRedirect = $true
    $req.UserAgent = 'XiaoyuCleaner'
    $req.Timeout = [Math]::Min(5000, [Math]::Max(3000, $timeoutSec * 1000))
    $req.ReadWriteTimeout = if ($stallSec -gt 0) { $stallSec * 1000 } else { [Math]::Max(10000, $timeoutSec * 1000) }
    if ($headers) {
        foreach ($k in $headers.Keys) {
            try { $req.Headers[[string]$k] = [string]$headers[$k] } catch { }
        }
    }
    $resp = $null; $inStream = $null; $outStream = $null
    $startedAt = [DateTime]::UtcNow
    $deadline = $startedAt.AddSeconds($timeoutSec)
    try {
        $resp = $req.GetResponse()
        $total = [long]$resp.ContentLength
        if ($maxBytes -gt 0 -and $total -gt $maxBytes) { throw "$label 太大（服务器报 $(Format-BytesText $total)，上限 $(Format-BytesText $maxBytes)），已拒绝下载，防镜像给错文件塞满磁盘。" }
        $inStream = $resp.GetResponseStream()
        $outStream = New-Object IO.FileStream($outFile, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
        $buf = [Array]::CreateInstance([byte], 65536)
        [long]$doneBytes = 0
        $lastUi = [DateTime]::MinValue
        while ($true) {
            if ($script:CancelScan -or ($script:SharedState -and $script:SharedState.Cancel)) { throw 'XIAOYU_USER_CANCEL' }
            if ([DateTime]::UtcNow -gt $deadline) { throw "$label 下载超过 $timeoutSec 秒还没下完，已停止这次下载，换个网络或开代理重试。" }
            $n = $inStream.Read($buf, 0, $buf.Length)
            if ($n -le 0) { break }
            $outStream.Write($buf, 0, $n)
            $doneBytes += $n
            if ($maxBytes -gt 0 -and $doneBytes -gt $maxBytes) { throw "$label 超过大小上限 $(Format-BytesText $maxBytes) 还在下，已停止这次下载（源可能给错文件）。" }
            $nowUi = [DateTime]::UtcNow
            if (($nowUi - $lastUi).TotalMilliseconds -ge 200) {
                $lastUi = $nowUi
                $elapsed = ($nowUi - $startedAt).TotalSeconds
                $speed = if ($elapsed -gt 0.2) { Format-BytesText ([long]($doneBytes / $elapsed)) } else { '0 B' }
                if ($total -gt 0) {
                    $pct = [int][Math]::Max(0, [Math]::Min(100, [Math]::Round($doneBytes * 100.0 / $total)))
                    Set-ProgressPercent $pct "$pct%"
                    $eta = if ($elapsed -gt 0.2 -and $doneBytes -gt 0) { [int][Math]::Ceiling(($total - $doneBytes) * $elapsed / $doneBytes) } else { 0 }
                    Set-Status "$label：$pct% · $(Format-BytesText $doneBytes) / $(Format-BytesText $total) · $speed/s · 约剩 $eta 秒（别关窗口）"
                } else {
                    $pct = Get-EstimatedPercent $elapsed 60
                    Set-ProgressPercent $pct "约$pct%"
                    Set-Status "$label：约$pct%（估算，服务器没给总大小）· 已下载 $(Format-BytesText $doneBytes) · $speed/s（别关窗口）"
                }
                Pump-UI
            }
        }
        if ($total -gt 0 -and $doneBytes -ne $total) { throw "$label 下载被截断：应下 $(Format-BytesText $total)，只收到 $(Format-BytesText $doneBytes)，不拿半截文件安装/替换，换个网络重试。" }
        if ($doneBytes -le 0) { throw "$label 下载到 0 字节，源可能挂了，换个网络重试。" }
        $outStream.Flush()
        Set-ProgressPercent 100 '100%'
        Set-Status "$label：100% · 共 $(Format-BytesText $doneBytes)，下载完成。"
        return $doneBytes
    } finally {
        if ($outStream) { try { $outStream.Dispose() } catch { } }
        if ($inStream) { try { $inStream.Dispose() } catch { } }
        if ($resp) { try { $resp.Close() } catch { } }
    }
}

# ---------- v68 长修复实时进度: 异步按块读 stdout/stderr, 解析百分比/已用时间/当前步骤 ----------
# DISM/SFC 进度行用回车(\r)刷新不换行, 逐行读会卡住不更新, 所以按字节块 ReadAsync + 正则提取最后百分比。
# 编码自适应: BOM/空字节判 UTF-16(SFC 重定向常见), 否则系统 ANSI(中文 Windows 为 GBK); winget/官方包传 UTF8。
# v0.06 超时/停滞只停自己启动的进程树(按自有PID+进程名核对, 绝不按进程名乱杀):
# timeoutSec=硬上限秒数(0=不设); stallSec=真实百分比没涨/无输出的停滞上限秒数(0=不检测)。
# DISM卡63%这类假死到阈值自动跳过这一步并抛错记失败, 不冒充成功, 整批其它修复继续。
function Stop-OwnProcessTree($proc, [int]$ownPid, [string]$expectedName) {
    try {
        if (-not $proc -or $proc.HasExited -or $proc.Id -ne $ownPid) { return }
        if ($expectedName -and $proc.ProcessName -ne $expectedName) { try { $proc.Kill() } catch { }; return }
        try { & taskkill.exe /PID $ownPid /T /F 2>$null | Out-Null } catch { }
        try { if (-not $proc.HasExited) { [void]$proc.WaitForExit(5000) } } catch { }
        try { if (-not $proc.HasExited -and $proc.Id -eq $ownPid) { $proc.Kill(); [void]$proc.WaitForExit(3000) } } catch { }
    } catch { }
}
function Invoke-ProcessWithProgress([string]$file, [string[]]$argList, [string]$stepLabel, [string]$logFile, [string]$errLogFile = '', [int]$timeoutSec = 0, [string]$encodingName = 'Auto', [int]$stallSec = 0) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $file
    $quoted = foreach ($a in $argList) {
        if ($a -match '[\s"]') { '"' + ($a -replace '"', '\"') + '"' } else { $a }
    }
    $psi.Arguments = ($quoted -join ' ')
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $psi.WindowStyle = 'Hidden'
    $proc = New-Object System.Diagnostics.Process
    $proc.StartInfo = $psi
    $logWriter = $null; $errWriter = $null
    if ($logFile) {
        try { $logWriter = New-Object IO.StreamWriter($logFile, $true, [Text.Encoding]::UTF8); $logWriter.AutoFlush = $true } catch { $logWriter = $null }
    }
    if ($errLogFile) {
        try { $errWriter = New-Object IO.StreamWriter($errLogFile, $true, [Text.Encoding]::UTF8); $errWriter.AutoFlush = $true } catch { $errWriter = $null }
    }
    $startedAt = [DateTime]::UtcNow
    try {
        [void]$proc.Start()
    } catch {
        if ($logWriter) { $logWriter.Dispose() }
        if ($errWriter) { $errWriter.Dispose() }
        throw
    }
    $ownPid = $proc.Id
    $streams = @(
        @{ Stream = $proc.StandardOutput.BaseStream; Buf = [Array]::CreateInstance([byte], 4096); Task = $null; Decoder = $null; EncName = $encodingName; Writer = $logWriter; Done = $false },
        @{ Stream = $proc.StandardError.BaseStream; Buf = [Array]::CreateInstance([byte], 4096); Task = $null; Decoder = $null; EncName = $encodingName; Writer = $(if ($errWriter) { $errWriter } else { $logWriter }); Done = $false }
    )
    foreach ($st in $streams) {
        try { $st.Task = $st.Stream.ReadAsync($st.Buf, 0, $st.Buf.Length) } catch { $st.Done = $true }
    }
    $textTail = ''
    $lastPct = $null
    $lastLine = ''
    $lastUi = [DateTime]::MinValue
    $timedOut = $false
    $stallTimedOut = $false
    $userCancelled = $false
    $lastProgressAt = $startedAt
    $lastProgressPct = $null
    $lastOutputAt = $startedAt
    $script:LastProcessOutputTail = ''
    $script:LastProcessLastPct = $null
    $script:LastProcessStalled = $false
    $script:LastProcessTimedOut = $false
    $exitedAt = $null
    try {
        while ($true) {
            $anyData = $false
            foreach ($st in $streams) {
                if ($st.Done -or -not $st.Task) { continue }
                if (-not $st.Task.IsCompleted) { continue }
                $count = 0
                try { $count = [int]$st.Task.Result } catch { $count = 0 }
                if ($count -le 0) { $st.Done = $true; $st.Task = $null; continue }
                $anyData = $true
                $lastOutputAt = [DateTime]::UtcNow
                if (-not $st.Decoder) {
                    $enc = $null
                    if ($st.EncName -eq 'UTF8') { $enc = [Text.Encoding]::UTF8 }
                    elseif ($count -ge 2 -and $st.Buf[0] -eq 0xFF -and $st.Buf[1] -eq 0xFE) { $enc = [Text.Encoding]::Unicode }
                    elseif ($count -ge 2 -and $st.Buf[0] -eq 0xFE -and $st.Buf[1] -eq 0xFF) { $enc = [Text.Encoding]::BigEndianUnicode }
                    elseif ($count -ge 3 -and $st.Buf[0] -eq 0xEF -and $st.Buf[1] -eq 0xBB -and $st.Buf[2] -eq 0xBF) { $enc = [Text.Encoding]::UTF8 }
                    else {
                        $nullOdd = 0; $check = [Math]::Min($count, 200)
                        for ($bi = 1; $bi -lt $check; $bi += 2) { if ($st.Buf[$bi] -eq 0) { $nullOdd++ } }
                        if ($check -ge 10 -and $nullOdd -gt ($check / 4)) { $enc = [Text.Encoding]::Unicode }
                        else { $enc = [Text.Encoding]::Default }
                    }
                    $st.Decoder = $enc.GetDecoder()
                }
                $chars = [Array]::CreateInstance([char], ($count * 2 + 16))
                $charCount = 0
                try { $charCount = $st.Decoder.GetChars($st.Buf, 0, $count, $chars, 0, $false) } catch { $charCount = 0 }
                if ($charCount -gt 0) {
                    $chunk = [string]::new($chars, 0, $charCount)
                    $chunk = $chunk -replace "`0", ''
                    if ($st.Writer) { try { $st.Writer.Write($chunk) } catch { } }
                    $textTail += $chunk
                    if ($textTail.Length -gt 8000) { $textTail = $textTail.Substring($textTail.Length - 4000) }
                    $pctMatches = [regex]::Matches($textTail, '(\d+(?:\.\d+)?)\s*%')
                    if ($pctMatches.Count -gt 0) {
                        $v = 0.0
                        if ([double]::TryParse($pctMatches[$pctMatches.Count - 1].Groups[1].Value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$v)) {
                            if ($v -ge 0 -and $v -le 100) {
                                $lastPct = $v
                                if ($null -eq $lastProgressPct -or $v -gt ($lastProgressPct + 0.05)) { $lastProgressPct = $v; $lastProgressAt = [DateTime]::UtcNow }
                            }
                        }
                    }
                    foreach ($seg in ($chunk -split "[`r`n]+")) {
                        $segT = ($seg -replace '[\x00-\x08\x0B\x0C\x0E-\x1F]', '').Trim()
                        if ($segT) { $lastLine = $segT }
                    }
                }
                try { $st.Task = $st.Stream.ReadAsync($st.Buf, 0, $st.Buf.Length) } catch { $st.Done = $true; $st.Task = $null }
            }
            $elapsed = [DateTime]::UtcNow - $startedAt
            $nowUi = [DateTime]::UtcNow
            if (($nowUi - $lastUi).TotalMilliseconds -ge 250) {
                $lastUi = $nowUi
                $elapsedText = if ($elapsed.TotalHours -ge 1) { '{0:00}:{1:00}:{2:00}' -f [int]$elapsed.TotalHours, $elapsed.Minutes, $elapsed.Seconds } else { '{0:00}:{1:00}' -f [int]$elapsed.TotalMinutes, $elapsed.Seconds }
                $lineText = $lastLine
                if ($lineText.Length -gt 80) { $lineText = $lineText.Substring(0, 80) + '…' }
                # v83 百分比: 输出有真实百分比用真实值; 没有按已用时间估算并标注「约/估算」
                $isEst = ($null -eq $lastPct)
                $stepPct = if ($isEst) { Get-EstimatedPercent $elapsed.TotalSeconds (Get-ExpectedSeconds $stepLabel) } else { [int][Math]::Round($lastPct) }
                $stepPct = [Math]::Max(0, [Math]::Min(100, $stepPct))
                $pctText = if ($isEst) { "约$stepPct%" } elseif ($lastPct -eq [Math]::Floor($lastPct)) { '{0:0}%' -f $lastPct } else { '{0:0.0}%' -f $lastPct }
                $estNote = if ($isEst) { '（估算，系统还没报真实进度）' } else { '' }
                # SFC(1/2)/DISM(2/2) 两步合计百分比
                $comboText = ''
                if ($stepLabel -match '（1/2）') { $comboText = " · 两步合计约$([int][Math]::Round($stepPct / 2))%" }
                elseif ($stepLabel -match '（2/2）') { $comboText = " · 两步合计约$(50 + [int][Math]::Round($stepPct / 2))%" }
                # 修复总进度: 当前项内部进度折算进总项数
                $repairText = ''
                try {
                    if ($script:RepairTotal -and [int]$script:RepairTotal -gt 0) {
                        $overall = [int][Math]::Round((([int]$script:RepairDone) + $stepPct / 100.0) * 100.0 / [int]$script:RepairTotal)
                        $overall = [Math]::Max(0, [Math]::Min(99, $overall))
                        $repairText = "修复总进度约$overall%（$([int]$script:RepairDone)/$([int]$script:RepairTotal)项已完成）· "
                    }
                } catch { }
                $stallText = ''
                if ($stallSec -gt 0) {
                    $stallForUi = if ($null -ne $lastProgressPct) { ([DateTime]::UtcNow - $lastProgressAt).TotalSeconds } else { ([DateTime]::UtcNow - $lastOutputAt).TotalSeconds }
                    if ($stallForUi -ge 60) { $stallText = " · 进度已 $([int][Math]::Floor($stallForUi / 60))分$([int]($stallForUi % 60))秒没动，满 $([int][Math]::Round($stallSec / 60)) 分钟自动跳过这一步" }
                }
                Set-Status "$repairText$stepLabel：$pctText$estNote$comboText · 已用 $elapsedText$stallText$(if ($lineText) { ' · ' + $lineText } elseif ($isEst) { ' · 等待输出' })$(if ($script:CancelScan) { ' · 已点停止，当前系统更新装完就停后续' } else { '（别关窗口，点右上角「停止」可取消）' })"
                Set-ProgressPercent $stepPct $(if ($isEst) { "约$stepPct%" } else { "$stepPct%" })
            }
            Pump-UI
            if (($script:CancelScan -or ($script:SharedState -and $script:SharedState.Cancel)) -and -not $proc.HasExited) {
                if ($stepLabel -match 'Windows 系统更新|Windows 驱动更新') {
                    # WUA安装在系统服务里跑, 杀自有子进程停不掉它还会误报已取消; 当前项装完, 后续步骤由调用方查取消标记跳过
                } else {
                    $userCancelled = $true
                    Stop-OwnProcessTree $proc $ownPid ([IO.Path]::GetFileNameWithoutExtension($file))
                    break
                }
            }
            if ($proc.HasExited) {
                if (-not $exitedAt) { $exitedAt = [DateTime]::UtcNow }
                if ($streams[0].Done -and $streams[1].Done) { break }
                # 子进程占着管道时读任务可能迟迟不完成: 退出后最多再收 3 秒尾, 不卡死
                if (([DateTime]::UtcNow - $exitedAt).TotalSeconds -ge 3) { break }
            }
            $stallForSec = if ($null -ne $lastProgressPct) { ([DateTime]::UtcNow - $lastProgressAt).TotalSeconds } else { ([DateTime]::UtcNow - $lastOutputAt).TotalSeconds }
            if ($stallSec -gt 0 -and $stallForSec -ge $stallSec -and -not $proc.HasExited) {
                $stallTimedOut = $true
                $timedOut = $true
                Stop-OwnProcessTree $proc $ownPid ([IO.Path]::GetFileNameWithoutExtension($file))
                break
            }
            if ($timeoutSec -gt 0 -and $elapsed.TotalSeconds -ge $timeoutSec -and -not $proc.HasExited) {
                $timedOut = $true
                Stop-OwnProcessTree $proc $ownPid ([IO.Path]::GetFileNameWithoutExtension($file))
                break
            }
            Start-Sleep -Milliseconds 50
        }
    } finally {
        $script:LastProcessOutputTail = $textTail
        $script:LastProcessLastPct = $lastPct
        $script:LastProcessStalled = $stallTimedOut
        $script:LastProcessTimedOut = $timedOut
        try { if (-not $proc.HasExited) { [void]$proc.WaitForExit(3000) } } catch { }
        if ($logWriter) { try { $logWriter.Dispose() } catch { } }
        if ($errWriter) { try { $errWriter.Dispose() } catch { } }
        try {
            if (-not $timedOut -and $proc.HasExited) { Set-ProgressPercent 100 '100%' }
            elseif ($progress) { $progress.Style = 'Marquee' }
        } catch { }
    }
    if ($userCancelled) { throw 'XIAOYU_USER_CANCEL' }
    if ($stallTimedOut) {
        $pctNote = if ($null -ne $lastPct) { "进度停在 $('{0:0.0}' -f $lastPct)%" } else { '一直没报真实进度' }
        throw "已自动跳过：$stepLabel $pctNote，超过 $stallSec 秒没动，判定卡死，已只停自己启动的进程树（PID $ownPid），没算修复成功。日志在 $logFile。其它修复项会继续；先重启电脑、装齐 Windows 更新后再单独重试，不要连续反复跑这一步。"
    }
    if ($timedOut) { throw "已自动跳过：$stepLabel 超过 $timeoutSec 秒还没完成，已只停自己启动的进程树（PID $ownPid），没算修复成功。日志在 $logFile。其它修复项会继续；重启后再单独重试。" }
    $exitCode = 0
    try { $exitCode = $proc.ExitCode } catch { $exitCode = -1 }
    try { $proc.Dispose() } catch { }
    return $exitCode
}

function Normalize-Text([string]$s) {
    if (-not $s) { return '' }
    return ($s.ToLowerInvariant() -replace '[^a-z0-9\u4e00-\u9fff]', '')
}


# v69 路径规范化: 展开环境变量、GetFullPath 消 ..、拒 UNC/设备路径/ADS/尾随点空格; $null=不可信
function Normalize-PathForCheck([string]$path) {
    if (-not $path) { return $null }
    try {
        $x = [Environment]::ExpandEnvironmentVariables($path.Trim())
        if ($x -match '^(\\\\|//)') { return $null }
        if ($x -match '^[A-Za-z]:[^\\]') { return $null }
        if (($x -replace '^[A-Za-z]:','') -match ':') { return $null }
        foreach ($seg in ($x -split '\\')) { if ($seg -match '[. ]$' -and $seg -notin @('.','..')) { return $null } }
        return [IO.Path]::GetFullPath($x).TrimEnd('\').ToLowerInvariant()
    } catch { return $null }
}
function Test-AncestorReparse([string]$path) {
    try {
        $full = [IO.Path]::GetFullPath([Environment]::ExpandEnvironmentVariables($path))
        $parent = Split-Path -Parent $full
        while ($parent -and $parent.Length -gt 3) {
            if (Test-Path -LiteralPath $parent) {
                try { $attr = (Get-Item -LiteralPath $parent -Force -ErrorAction Stop).Attributes } catch { return $true }
                if ($attr -band [IO.FileAttributes]::ReparsePoint) { return $true }
            }
            $parent = Split-Path -Parent $parent
        }
        return $false
    } catch { return $true }
}
function Test-QuarantineSafe {
    if (-not (Test-Path -LiteralPath $script:QuarantineRoot)) { return $true }
    try {
        $it = Get-Item -LiteralPath $script:QuarantineRoot -Force -ErrorAction Stop
        if (-not $it.PSIsContainer) { return $false }
        if ($it.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $false }
        return -not (Test-AncestorReparse $script:QuarantineRoot)
    } catch { return $false }
}
function Wait-ProcTimeout($proc, [int]$timeoutSec, [string]$label) {
    $deadline = (Get-Date).AddSeconds($timeoutSec)
    while (-not $proc.HasExited) {
        Pump-UI
        # v0.06 不再无限续命等卡死的系统修复; 超时/取消只停自有进程并跳过记失败
        if ($script:CancelScan -or ($script:SharedState -and $script:SharedState.Cancel)) {
            try { $proc.Kill() } catch { }
            throw 'XIAOYU_USER_CANCEL'
        } elseif ((Get-Date) -gt $deadline) {
            try { $proc.Kill() } catch { }
            throw "$label 超过 $timeoutSec 秒没结束，已停止它（防假死）。稍后重试，或看日志排查。"
        }
        Start-Sleep -Milliseconds 500
    }
    try { $proc.WaitForExit() } catch { }
}

# 绝不允许删除/移动的路径(本身)
function Test-ProtectedPath([string]$path) {
    if (-not $path) { return $true }
    $p = Normalize-PathForCheck $path
    if (-not $p -or $p.Length -le 3) { return $true }                       # 盘符根目录
    $protected = @(
        $env:SystemRoot, $env:ProgramFiles, ${env:ProgramFiles(x86)},
        $env:ProgramData, $env:USERPROFILE, $env:APPDATA, $env:LOCALAPPDATA, $env:PUBLIC,
        (Join-Path $env:SystemRoot 'System32'), (Join-Path $env:SystemRoot 'SysWOW64'),
        (Join-Path $env:SystemDrive 'Users'),
        (Join-Path $env:USERPROFILE 'Documents'), (Join-Path $env:USERPROFILE 'Desktop'),
        (Join-Path $env:USERPROFILE 'Downloads'), (Join-Path $env:USERPROFILE 'Pictures'),
        (Join-Path $env:USERPROFILE 'Videos'), (Join-Path $env:USERPROFILE 'Music'),
        (Join-Path $env:USERPROFILE 'Saved Games'), $script:QuarantineRoot
    )
    # v87 System32 窄放行: 只有这几个日志/打印/系统账户临时缓存目录及其内容可清(需管理员, 删不掉如实报);
    # System32 本身和其它子目录仍硬保护。旧版全拦导致这几项勾了必失败、口径还说可清。
    foreach ($a in @((Join-Path $env:SystemRoot 'System32\LogFiles'), (Join-Path $env:SystemRoot 'System32\spool\PRINTERS'),
                     (Join-Path $env:SystemRoot 'System32\config\systemprofile\AppData\Local\Temp'),
                     (Join-Path $env:SystemRoot 'System32\winevt\Logs'))) {
        $an = Normalize-PathForCheck $a
        if ($an -and ($p -eq $an -or $p.StartsWith($an + '\'))) { return $false }
    }
    foreach ($x in $protected) {
        $xn = Normalize-PathForCheck $x
        if ($xn -and $p -eq $xn) { return $true }
    }
    foreach ($x in @((Join-Path $env:SystemRoot 'System32'), (Join-Path $env:SystemRoot 'SysWOW64'), $script:QuarantineRoot)) {
        $xn = Normalize-PathForCheck $x
        if ($xn -and $p.StartsWith($xn + '\')) { return $true }
    }
    return $false
}

function Test-DangerousPath([string]$path) {
    if (-not $path) { return $true }
    $p = Normalize-PathForCheck $path
    if (-not $p) { return $true }
    # v38 硬拦截: 登录态/聊天数据库永不删(BleachBit/社区经验: Cookies/Login Data 与缓存同目录, 整删=登出丢密码; 微信Msg/QQ数据库删了不可恢复)
    if ($p -match '\\(cookies|login data|bookmarks|history|extensions|local storage|session storage|indexeddb|places\.sqlite|logins\.json|key4\.db|msg|msgattach|db_storage|nt_data\\(file|pic|video))($|\\)') { return $true }
    if ($p -match 'user data$|\\default$|profiles\\[^\\]+$') { return $true }
    # v40 硬拦截: Recall快照库/LarkShell重置级数据/企微Documents聊天文件, 只提示不删, 走官方入口
    if ($p -match 'coreaiplatform|larkshell|documents\\wxwork|officefilecache') { return $true }
    # v41 硬拦截: Arc侧边栏/Spaces文件、IDM未完成下载分片、腾讯会议录制目录、Telegram tdata本体(只许清user_data下cache/media_cache)、OneDrive同步目录(logs除外)
    if ($p -match 'storable(sidebar|archive|windows).*\.json$|\\dwnldata($|\\)|documents\\tencentmeeting($|\\)') { return $true }
    if ($p -match 'telegram desktop\\tdata$|telegram desktop\\tdata\\user_data$') { return $true }
    if ($p -match '\\onedrive($|\\(?!logs($|\\)))') { return $true }
    # v41(B/C路复核): 打包应用LocalState/Settings/SystemAppData、Defender隔离区、搜索索引、NGen、WebView2根、Zen会话备份、育碧存档 永不删
    if ($p -match '\\packages\\[^\\]+\\(localstate|settings|systemappdata)($|\\)|windows defender\\quarantine|microsoft\\search\\data|nativeimages_|\\ebwebview$|zen-sessions-backup|\\savegames($|\\)') { return $true }
    $allow = @(
        (Join-Path $env:SystemRoot 'Temp'), (Join-Path $env:SystemRoot 'Logs'),
        (Join-Path $env:SystemRoot 'Panther'), (Join-Path $env:SystemRoot 'Minidump'),
        (Join-Path $env:SystemRoot 'LiveKernelReports'), (Join-Path $env:SystemRoot 'Prefetch'),
        (Join-Path $env:SystemRoot 'SoftwareDistribution\Download'),
        (Join-Path $env:SystemRoot 'ServiceProfiles\LocalService\AppData\Local\FontCache'),
        (Join-Path $env:SystemRoot 'ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization'),
        (Join-Path $env:SystemRoot 'Downloaded Program Files'),
        (Join-Path $env:SystemRoot 'System32\winevt\Logs'),
        (Join-Path $env:SystemRoot 'System32\LogFiles'),
        (Join-Path $env:SystemRoot 'System32\spool\PRINTERS'),
        (Join-Path $env:SystemRoot 'WinSxS\Temp')
    )
    foreach ($a in $allow) {
        $al = Normalize-PathForCheck $a
        if (-not $al) { continue }
        if ($p -eq $al -or $p.StartsWith($al + '\')) { return $false }
    }
    $danger = @(
        (Join-Path $env:SystemRoot 'System32'), (Join-Path $env:SystemRoot 'SysWOW64'),
        (Join-Path $env:SystemRoot 'WinSxS'),
        (Join-Path $env:SystemRoot 'System32\DriverStore')
    )
    foreach ($d in $danger) {
        $dl = Normalize-PathForCheck $d
        if (-not $dl) { continue }
        if ($p -eq $dl -or $p.StartsWith($dl + '\')) { return $true }
    }
    return $false
}

function Test-IsAdmin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    return $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}


# 路径本身是不是链接(junction/符号链接): 是的话删它里面的东西等于删链接指向的真实目录, 必须拒绝
function Test-IsReparsePoint([string]$path) {
    try {
        $attr = [IO.File]::GetAttributes($path)
        return [bool]($attr -band [IO.FileAttributes]::ReparsePoint)
    } catch { return (Test-Path -LiteralPath $path) }
}

# 安全删除一个条目: 绝不顺着链接删到目标目录(嵌套链接也只删链接本身)。
# 用显式栈迭代而非递归, 深层目录(node_modules 等)不会爆调用栈。
function Remove-SafeItem([string]$path, [switch]$AllowQuarantine) {
    if (Test-ProtectedPath $path) {
        # v87 只有彻底删除隔离区专用通道可放行隔离区内部条目; 其它调用仍硬拦
        $insideQ = $false
        if ($AllowQuarantine) {
            $pn = Normalize-PathForCheck $path; $qn = Normalize-PathForCheck $script:QuarantineRoot
            if ($pn -and $qn -and $pn.StartsWith($qn + '\')) { $insideQ = $true }
        }
        if (-not $insideQ) { return }
    }
    if (Test-AncestorReparse $path) { throw "祖先目录是链接，已拒绝删除：$path" }
    $stack = New-Object System.Collections.Generic.Stack[object]
    $stack.Push(@{ P = $path; Expanded = $false })
    $nodeCount = 0
    while ($stack.Count -gt 0) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
        $nodeCount++
        if ($nodeCount % 200 -eq 0) { try { Pump-UI } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } } }
        $node = $stack.Pop()
        $p = [string]$node.P
        try { $attr = [IO.File]::GetAttributes($p) } catch { continue }
        if ($attr -band [IO.FileAttributes]::ReparsePoint) {
            # 链接只删链接本身, 绝不进目标目录; 不用 -Recurse
            # v43: 链接删除失败也不回退 Remove-Item(无 -Recurse 会弹控制台确认, 带 -Recurse 可能穿透目标); 删不掉就留着
            try {
                if ($attr -band [IO.FileAttributes]::Directory) { [IO.Directory]::Delete($p, $false) }
                else { [IO.File]::Delete($p) }
            } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            continue
        }
        if ($attr -band [IO.FileAttributes]::Directory) {
            if (-not $node.Expanded) {
                $stack.Push(@{ P = $p; Expanded = $true })
                foreach ($child in @(Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue)) {
                    $stack.Push(@{ P = $child.FullName; Expanded = $false })
                }
            } else {
                try { [IO.File]::SetAttributes($p, [IO.FileAttributes]::Directory) } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
                # v43 真机 bug: 子项被占用删不掉时目录非空, 旧回退 Remove-Item 无 -Recurse/-Confirm:$false
                # 会在控制台弹 Confirm 等输入, GUI 卡未响应(Steam htmlcache\WebStorage 实测)。
                # 现在只做非递归 .NET 删除, 非空就留着, 由上层按剩余大小如实报失败; 绝不 -Recurse 穿透嵌套链接。
                try { [IO.Directory]::Delete($p, $false) } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            }
        } else {
            try { [IO.File]::SetAttributes($p, [IO.FileAttributes]::Normal) } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            try { [IO.File]::Delete($p) } catch {
                try { Remove-Item -LiteralPath $p -Force -Confirm:$false -ErrorAction SilentlyContinue } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            }
        }
    }
}

# 安全清空一个文件夹的内容(保留文件夹本身), 不顺着链接删
function Clear-SafeFolder([string]$path, [switch]$AllowQuarantineRoot) {
    if ($AllowQuarantineRoot) {
        # v87 彻底删除隔离区: 只认隔离区根目录本身+根目录非链接, 内容逐项走隔离区专用放行;
        # 旧版根目录在受保护名单里, Clear-SafeFolder 必抛错, 彻底删除永远失败。
        $pn = Normalize-PathForCheck $path; $qn = Normalize-PathForCheck $script:QuarantineRoot
        if (-not $pn -or -not $qn -or $pn -ne $qn) { throw "只允许彻底删除隔离区根目录本身，已拒绝：$path" }
        if (-not (Test-QuarantineSafe)) { throw "隔离区根目录是链接或不可信，已拒绝清空：$path" }
        foreach ($child in @(Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue)) {
            Remove-SafeItem $child.FullName -AllowQuarantine
        }
        return
    }
    if (Test-ProtectedPath $path) { throw "受保护路径，已拒绝清空：$path" }
    if ((Test-IsReparsePoint $path) -or (Test-AncestorReparse $path)) { throw "目标或祖先是链接，已拒绝清空：$path" }
    foreach ($child in @(Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue)) {
        Remove-SafeItem $child.FullName
    }
}

# ---------- 窗口 v78 界面重建 ----------
# 参考火绒/微软电脑管家: 白底, 灰边框, 单一蓝色, 无渐变无装饰; 实色底不用透明标签防花屏
$script:C_BG=[System.Drawing.Color]::FromArgb(243,245,247)
$script:C_CARD=[System.Drawing.Color]::FromArgb(255,255,255)
$script:C_BORDER=[System.Drawing.Color]::FromArgb(229,231,235)
$script:C_CARD2=[System.Drawing.Color]::FromArgb(249,250,251)
$script:C_TEXT=[System.Drawing.Color]::FromArgb(31,35,41)
$script:C_SUB=[System.Drawing.Color]::FromArgb(107,114,128)
$script:C_ACCENT=[System.Drawing.Color]::FromArgb(15,108,189)
$script:C_NAV=[System.Drawing.Color]::FromArgb(255,255,255)
$script:C_HOVER=[System.Drawing.Color]::FromArgb(243,244,246)
$script:RegionSizeCache = @{}
function Set-Rounded($ctl,[int]$radius) {
    try {
        $w=[int]$ctl.Width; $h=[int]$ctl.Height
        if ($w -le 0 -or $h -le 0) { return }
        $rk = 'R' + $ctl.GetHashCode(); if ($script:RegionSizeCache[$rk] -eq "$w,$h,$radius") { return }  # v0.02 同尺寸不重复建Region
        $script:RegionSizeCache[$rk] = "$w,$h,$radius"
        $path = New-Object System.Drawing.Drawing2D.GraphicsPath
        $r=[int][Math]::Min($radius,[Math]::Min($w,$h))
        if ($r -le 0) { return }
        $path.AddArc(0,0,$r,$r,180,90); $path.AddArc($w-$r,0,$r,$r,270,90)
        $path.AddArc($w-$r,$h-$r,$r,$r,0,90); $path.AddArc(0,$h-$r,$r,$r,90,90)
        $path.CloseFigure()
        $oldRegion = $ctl.Region
        $ctl.Region = New-Object System.Drawing.Region($path)
        $path.Dispose(); if ($oldRegion) { try { $oldRegion.Dispose() } catch { } }
    } catch { }
}
function Style-Card($ctl,$accent=$null) {
    # v78: 白底+灰边框, 无阴影无彩色顶条; $accent 参数保留兼容旧调用, 不再绘制
    Set-Rounded $ctl 16
    $ctl.Add_Resize({ Set-Rounded $this 16; $this.Invalidate() })  # v87 卡片缩放后Region按新尺寸重建, 不再按旧宽裁切
    $ctl.Add_Paint({ param($s2,$e)
        try {
            if ($s2.Width -le 4 -or $s2.Height -le 4) { return }
            $e.Graphics.SmoothingMode=[System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $gp=Get-RoundRectPath ([float]0) ([float]0) ([float]($s2.Width-1)) ([float]($s2.Height-1)) ([float]8)
            try {
                $wb=New-Object System.Drawing.SolidBrush($script:C_CARD)
                try { $e.Graphics.FillPath($wb,$gp) } finally { $wb.Dispose() }
                $pen=New-Object System.Drawing.Pen($script:C_BORDER,[float]1)
                try { $e.Graphics.DrawPath($pen,$gp) } finally { $pen.Dispose() }
            } finally { $gp.Dispose() }
        } catch { try { $fb=New-Object System.Drawing.SolidBrush($script:C_CARD); try { $e.Graphics.FillRectangle($fb,[System.Drawing.RectangleF]::new([float]0,[float]0,[float]$s2.Width,[float]$s2.Height)) } finally { $fb.Dispose() } } catch { } }
    })
}
# v0.04 自定义窗体拦截最小化: WndProc 吞掉 SC_MINIMIZE 改发 MinimizeRequested 事件转托盘,
# 窗口永远不进真最小化状态, 任务栏还原这条死路直接不存在。建不出来退回普通窗体靠 Resize 兜底。
$script:MinimizeInterceptOk = $false
try {
    if (-not ('XiaoyuCleaner.MainForm' -as [type])) {
        Add-Type -ReferencedAssemblies @([System.Windows.Forms.Form].Assembly.Location, [System.Drawing.Point].Assembly.Location) -TypeDefinition 'using System; using System.Windows.Forms; namespace XiaoyuCleaner { public class MainForm : Form { public event EventHandler MinimizeRequested; protected override void WndProc(ref Message m) { if (m.Msg == 0x0112) { long cmd = m.WParam.ToInt64() & 0xFFF0; if (cmd == 0xF020) { EventHandler h = MinimizeRequested; if (h != null) { h(this, EventArgs.Empty); } return; } } base.WndProc(ref m); } } }'
    }
    $form = New-Object XiaoyuCleaner.MainForm
    $script:MinimizeInterceptOk = $true
} catch {
    try { Write-Log "自定义窗体创建失败, 退回普通窗体+Resize兜底转托盘: $($_.Exception.Message)" } catch { }
    $form = New-Object System.Windows.Forms.Form
}
$form.Text = "小鱼电脑清理 v$script:DisplayVersion"
$form.Size = New-Object System.Drawing.Size(1400, 880)
$form.MinimumSize = New-Object System.Drawing.Size(920, 680)  # v87 最小高680: 首页两行按钮+底部进度/状态栏不重叠; 宽度响应式同v81
$form.AutoScaleMode = 'None'  # v62: 固定布局, 防150%缩放字体放大错位截断(系统位图缩放保布局)
$form.StartPosition = 'CenterScreen'
$form.ShowInTaskbar = $true  # v0.05 任务栏按钮永远在, 任何路径都不许关
$form.MinimizeBox = $false  # v0.05 最稳根治: 最小化按钮变灰禁用, 主人真机托盘方案仍点不开, 不再给窗口任何藏起来的机会
$form.MaximizeBox = $true
$form.WindowState = 'Normal'
$script:MainShown = $false
function Ensure-OnScreen {
    # v0.02 还原后窗口若跑到所有屏幕工作区外(换显示器/缩放变化), 拉回主屏中央, 不让它还原了也看不见
    try {
        if (-not $form -or $form.IsDisposed -or $form.WindowState -eq 'Minimized') { return }
        $b = $form.Bounds; $visible = $false
        foreach ($scr in [System.Windows.Forms.Screen]::AllScreens) { if ($scr.WorkingArea.IntersectsWith($b)) { $visible = $true; break } }
        if (-not $visible) {
            $wa = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
            $form.Location = New-Object System.Drawing.Point([Math]::Max($wa.X, $wa.X + [int](($wa.Width - $form.Width) / 2)), [Math]::Max($wa.Y, $wa.Y + [int](($wa.Height - $form.Height) / 2)))
        }
    } catch { }
}
function Restore-MainWindow {
    # v0.02 弹窗前先把主窗还原到前台: 修复/清理在最小化期间完成时, 无主弹窗会禁用主窗又自己看不见,
    # 点任务栏/Alt+Tab都回不来(主人视频实证)。带owner+先还原, 弹窗必出现在界面前面。
    try {
        if (-not $form -or $form.IsDisposed -or -not $script:MainShown) { return }
        if ($form.WindowState -eq 'Minimized') { $form.WindowState = 'Normal' }
        $form.ShowInTaskbar = $true  # v0.05 弹窗前确保任务栏按钮在+显示
        if (-not $form.Visible) { $form.Show() }
        Ensure-OnScreen
        $form.BringToFront(); $form.Activate()
    } catch { }
}
function Show-MsgBox {
    # 调用形如 Show-MsgBox @('文字','标题',按钮,图标,默认按钮), 与原MessageBox::Show参数顺序一致
    param([Parameter(Position=0)][object[]]$A)
    $Text = [string]$A[0]
    $Caption = if ($A.Count -gt 1 -and $A[1]) { [string]$A[1] } else { '小鱼电脑清理' }
    $Buttons = if ($A.Count -gt 2 -and $null -ne $A[2]) { $A[2] } else { [System.Windows.Forms.MessageBoxButtons]::OK }
    $Icon = if ($A.Count -gt 3 -and $null -ne $A[3]) { $A[3] } else { [System.Windows.Forms.MessageBoxIcon]::None }
    $DefaultButton = if ($A.Count -gt 4 -and $null -ne $A[4]) { $A[4] } else { [System.Windows.Forms.MessageBoxDefaultButton]::Button1 }
    Restore-MainWindow
    if ($null -eq $script:ModalDepth) { $script:ModalDepth = 0 }
    $script:ModalDepth++
    try {
        if ($form -and -not $form.IsDisposed -and $script:MainShown -and $form.Visible -and $form.IsHandleCreated) {
            return [System.Windows.Forms.MessageBox]::Show($form, $Text, $Caption, $Buttons, $Icon, $DefaultButton)
        }
        return [System.Windows.Forms.MessageBox]::Show($Text, $Caption, $Buttons, $Icon, $DefaultButton)
    } finally { $script:ModalDepth-- }
}
function Open-SystemRepairUpdate {
    # v0.07 一键系统修复更新: MMCSS等系统文件 SFC/DISM 修不回时, 走微软官方就地修复升级。
    # 本程序负责带确认地一键打开设置「系统-恢复」入口; 微软的「立即重新安装」必须主人亲手点,
    # 不能静默替装(下载数GB+多次重启, 替点等于替主人做大决定)。打开失败逐级退到更新页/手动路径, 不假装已打开。
    $ask = Show-MsgBox @("打开 Windows「系统修复更新」吗？`n`n这是微软官方的就地修复升级：重新安装当前 Windows 来补回 mmcss.dll 这类丢了/修不回的系统文件，文件、应用和设置都保留，不是格式化。`n`n点「是」后本程序会打开设置「系统 → 恢复」，你在那一页点「使用 Windows 更新修复问题」下面的「立即重新安装」才真正开始（这一步微软要求你亲手点，本程序不能替你点、也不能静默安装）。`n`n开始前先保存好正在写的东西、插上电源：要联网下载数 GB，期间会重启几次，整个过程可能要几十分钟。没准备好就点「否」，准备好再点本按钮。", '一键系统修复更新', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($ask -ne [System.Windows.Forms.DialogResult]::Yes) {
        try { Set-Status '已取消打开系统修复更新。准备好保存工作、插上电源后，再点「一键系统修复更新」。' } catch { }
        return $false
    }
    $opened = ''
    foreach ($uri in @('ms-settings:recovery','ms-settings:windowsupdate')) {
        try { Start-Process $uri -ErrorAction Stop; $opened = $uri; break } catch { }
    }
    if ($opened -eq 'ms-settings:recovery') {
        try { Write-Log '用户确认打开系统修复更新入口 ms-settings:recovery' } catch { }
        try { Set-Status '已打开设置「系统 → 恢复」：点「使用 Windows 更新修复问题」下面的「立即重新安装」，按微软向导走完并重启；回来再点全面检测复检 MMCSS。' } catch { }
        return $true
    }
    if ($opened -eq 'ms-settings:windowsupdate') {
        try { Write-Log '恢复页打开失败, 已退到 Windows 更新页 ms-settings:windowsupdate' } catch { }
        try { Set-Status '恢复页没打开，已打开 Windows 更新页：先检查更新装齐并重启；仍修不好，手动进设置「系统 → 恢复」点「立即重新安装」。' } catch { }
        [void](Show-MsgBox @('恢复页没能直接打开，已改打开 Windows 更新页。先点「检查更新」装齐并重启；如果 MMCSS 还是修不好，手动打开设置 → 系统 → 恢复，点「使用 Windows 更新修复问题」下面的「立即重新安装」。', '一键系统修复更新'))
        return $true
    }
    try { Write-Log '系统修复更新入口打开失败: recovery 与 windowsupdate 都没打开' } catch { }
    try { Set-Status '系统设置页没打开。手动路径：设置 → 系统 → 恢复 →「使用 Windows 更新修复问题」→「立即重新安装」。' } catch { }
    [void](Show-MsgBox @('系统设置页没能打开，没假装成功。手动走：打开设置 → 系统 → 恢复，点「使用 Windows 更新修复问题」下面的「立即重新安装」。', '一键系统修复更新'))
    return $false
}

# ---------- v0.08 全部自动更新: 能自动的都在程序内自动装, 不跳浏览器不让主人找入口 ----------
function Get-LogTailText([string]$logFile, [int]$lines = 6) {
    try {
        if ($logFile -and (Test-Path -LiteralPath $logFile)) {
            $t = ((Get-Content -LiteralPath $logFile -Tail $lines -ErrorAction SilentlyContinue) -join '；').Trim()
            if ($t.Length -gt 300) { $t = $t.Substring($t.Length - 300) }
            return $t
        }
    } catch { }
    return ''
}
function Invoke-WingetAutoUpgrade([string[]]$wingetArgs, [string]$label, [int]$timeoutSec = 7200) {
    # 返回 @{State='ok|none|reboot|fail'; Text=...; Log=...}; winget 无可升级包有专用退出码, 不算失败
    $winget = Get-WingetExe
    if (-not $winget) { return @{ State = 'fail'; Text = '没找到 winget（应用安装程序），这一类没法自动更新；去微软商店装/更新「应用安装程序」后重试'; Log = '' } }
    $log = Join-Path $env:TEMP ('XiaoyuCleaner-autoupdate-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '.log')
    $code = Invoke-ProcessWithProgress $winget $wingetArgs $label $log ($log + '.err') $timeoutSec 'UTF8'
    Write-Log "全部自动更新 $label winget退出码 $code 日志 $log"
    $tail = Get-LogTailText $log
    if ($code -eq 0) { return @{ State = 'ok'; Text = "$label 完成"; Log = $log } }
    if ($code -eq 3010 -or $code -eq 1641) { return @{ State = 'reboot'; Text = "$label 完成，重启后完全生效"; Log = $log } }
    if ($code -eq -1978335189 -or $code -eq -1978335188 -or $tail -match 'No applicable update|No installed package found|没有可用的升级|找不到已安装|已是最新') {
        return @{ State = 'none'; Text = "$label：没有可升级的，已是最新"; Log = $log }
    }
    return @{ State = 'fail'; Text = "$label 没完全成功（winget 退出码 $code）。$tail 日志在 $log"; Log = $log }
}
function Invoke-RuntimeAutoUpgrade {
    # 运行库: 先 winget list 核对装了哪些, 装了的才逐个 upgrade; 没装的不乱装(缺失走系统修复页勾选装)
    $winget = Get-WingetExe
    if (-not $winget) { return @{ State = 'fail'; Text = '运行库自动更新：没找到 winget，跳过'; Log = '' } }
    $listLog = Join-Path $env:TEMP ('XiaoyuCleaner-runtimelist-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
    [void](Invoke-ProcessWithProgress $winget @('list','--source','winget','--accept-source-agreements','--disable-interactivity') '正在核对已装运行库' $listLog ($listLog + '.err') 600 'UTF8')
    $installedText = ''
    try { $installedText = [IO.File]::ReadAllText($listLog) } catch { }
    $runtimeIds = @(
        'Microsoft.VCRedist.2015+.x64','Microsoft.VCRedist.2015+.x86',
        'Microsoft.VCRedist.2013.x64','Microsoft.VCRedist.2013.x86',
        'Microsoft.VCRedist.2012.x64','Microsoft.VCRedist.2012.x86',
        'Microsoft.VCRedist.2010.x64','Microsoft.VCRedist.2010.x86',
        'Microsoft.DotNet.Runtime.9','Microsoft.DotNet.DesktopRuntime.9',
        'Microsoft.DotNet.Runtime.8','Microsoft.DotNet.DesktopRuntime.8',
        'Microsoft.DotNet.Runtime.7','Microsoft.DotNet.DesktopRuntime.7',
        'Microsoft.DotNet.Runtime.6','Microsoft.DotNet.DesktopRuntime.6',
        'Microsoft.DirectX','OpenAL.OpenAL','Microsoft.XNARedist','Nvidia.PhysX',
        'Microsoft.GameInput','Microsoft.EdgeWebView2Runtime'
    )
    $found = New-Object System.Collections.ArrayList
    foreach ($id in $runtimeIds) { if ($installedText -match [regex]::Escape($id)) { [void]$found.Add($id) } }
    if ($found.Count -eq 0) { return @{ State = 'none'; Text = '运行库自动更新：winget 没核对到已装运行库（可能不是 winget 装的），已由全部软件升级覆盖能覆盖的'; Log = $listLog } }
    $okN = 0; $noneN = 0; $failList = New-Object System.Collections.ArrayList; $needReboot = $false
    foreach ($id in $found) {
        if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
        Set-Status "运行库自动更新：正在升级 $id（共 $($found.Count) 个已装运行库逐个核对）……"; Pump-UI
        try {
            $r = Invoke-WingetAutoUpgrade @('upgrade','--id',$id,'--exact','--source','winget','--silent','--accept-package-agreements','--accept-source-agreements','--disable-interactivity') "运行库自动更新 $id" 1800
            if ($r.State -eq 'ok') { $okN++ } elseif ($r.State -eq 'reboot') { $okN++; $needReboot = $true } elseif ($r.State -eq 'none') { $noneN++ } else { [void]$failList.Add($id) }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } ; [void]$failList.Add("$id（$($_.Exception.Message)）") }
    }
    $state = if ($failList.Count -gt 0) { 'fail' } elseif ($needReboot) { 'reboot' } elseif ($okN -gt 0) { 'ok' } else { 'none' }
    $text = "运行库自动更新：核对到已装 $($found.Count) 个，升级了 $okN 个，已是最新 $noneN 个$(if ($failList.Count -gt 0) { '，没成 ' + $failList.Count + ' 个：' + ($failList -join '、') })$(if ($needReboot) { '，重启后完全生效' })"
    return @{ State = $state; Text = $text; Log = $listLog }
}
function Invoke-WuaAutoUpdate([string]$type, [string]$label) {
    # Windows 系统/驱动更新走微软官方 WUA 接口在子进程里搜/下/装, 界面只泵进度不假死;
    # 含可选更新(BrowseOnly 两档都搜并去重), 跳过预览版与需人工交互的; 不自动重启。
    if ($type -notin @('Software','Driver')) { throw "WUA 更新类型不合法: $type" }
    $child = @'
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$type = '__TYPE__'
try {
    foreach ($svc in @('wuauserv','bits')) { try { Start-Service -Name $svc -ErrorAction SilentlyContinue } catch { } }
    $session = New-Object -ComObject Microsoft.Update.Session
    try { $session.ClientApplicationID = 'XiaoyuCleaner' } catch { }
    $searcher = $session.CreateUpdateSearcher()
    $seen = @{}
    $updates = New-Object -ComObject Microsoft.Update.UpdateColl
    $skipped = 0
    foreach ($browse in @(0,1)) {
        Write-Host "正在搜索更新（可选档 $browse）..."
        $result = $searcher.Search("IsInstalled=0 and IsHidden=0 and Type='$type' and BrowseOnly=$browse")
        foreach ($u in $result.Updates) {
            $uid = ''
            try { $uid = [string]$u.Identity.UpdateID } catch { }
            if ($uid -and $seen.ContainsKey($uid)) { continue }
            if ($uid) { $seen[$uid] = $true }
            $title = [string]$u.Title
            if ($title -match 'Preview|预览') { $skipped++; Write-Host "跳过预览版: $title"; continue }
            try { if ($u.IsBeta) { $skipped++; Write-Host "跳过测试版: $title"; continue } } catch { }
            try {
                if ($u.InstallationBehavior.CanRequestUserInput) { $skipped++; Write-Host "跳过需人工交互: $title"; continue }
            } catch { }
            if (-not $u.EulaAccepted) {
                try { $u.AcceptEula() } catch { $skipped++; Write-Host "跳过许可没接受: $title"; continue }
            }
            [void]$updates.Add($u)
            Write-Host "待装: $title"
        }
    }
    Write-Host "共 $($updates.Count) 个可自动安装，跳过 $skipped 个"
    if ($updates.Count -eq 0) { exit 0 }
    $downloader = $session.CreateUpdateDownloader()
    $downloader.Updates = $updates
    Write-Host '正在从微软服务器下载更新（可能很久，不要关机）...'
    $dl = $downloader.Download()
    Write-Host "下载结果代码 $($dl.ResultCode)"
    if ($dl.ResultCode -eq 4 -or $dl.ResultCode -eq 5) { exit 1 }
    $installer = $session.CreateUpdateInstaller()
    $installer.Updates = $updates
    try { $installer.ForceQuiet = $true } catch { }
    Write-Host '正在安装更新（不要关机，不要断电）...'
    $inst = $installer.Install()
    Write-Host "安装结果代码 $($inst.ResultCode)，需要重启: $($inst.RebootRequired)"
    for ($i = 0; $i -lt $updates.Count; $i++) {
        try {
            $r = $inst.GetUpdateResult($i)
            Write-Host "$($updates.Item($i).Title) 结果 $($r.ResultCode)"
        } catch { }
    }
    if ($inst.ResultCode -eq 2) { if ($inst.RebootRequired) { exit 10 } else { exit 0 } }
    if ($inst.ResultCode -eq 3) { if ($inst.RebootRequired) { exit 13 } else { exit 3 } }
    exit 1
} catch {
    Write-Host "失败: $($_.Exception.Message)"
    exit 1
}
'@
    $child = $child.Replace('__TYPE__', $type)
    $enc = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($child))
    $log = Join-Path $env:TEMP ('XiaoyuCleaner-wua-' + $type + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
    $psExe = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    # 硬上限3小时只停自己子进程(WUA服务本身不受影响); 不设停滞跳过, 下载/安装长时间无输出是常态, 不能误杀
    $code = Invoke-ProcessWithProgress $psExe @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-EncodedCommand',$enc) $label $log ($log + '.err') 10800 'UTF8'
    Write-Log "全部自动更新 $label WUA退出码 $code 日志 $log"
    $tail = Get-LogTailText $log 8
    if ($code -eq 0) { return @{ State = 'ok'; Text = "$label 完成。$tail"; Log = $log } }
    if ($code -eq 10) { return @{ State = 'reboot'; Text = "$label 完成，需要重启一次才完全生效。$tail"; Log = $log } }
    if ($code -eq 3) { return @{ State = 'partial'; Text = "$label 部分成功（有的没装上）。$tail 日志在 $log"; Log = $log } }
    if ($code -eq 13) { return @{ State = 'partialreboot'; Text = "$label 部分成功，需要重启一次。$tail 日志在 $log"; Log = $log } }
    return @{ State = 'fail'; Text = "$label 没成功（退出码 $code）。$tail 日志在 $log"; Log = $log }
}
function Invoke-AllAutoUpdate([switch]$AlreadyConfirmed) {
    # v0.08 主人定: 尽量全部程序内自动更新。一次确认后自动跑完能自动的, 每步失败隔离, 不自动重启。管理员重启续跑时已确认过, 不再重复问。
    if (Test-AnyScan) { Set-Status '正在扫描，等扫描跑完或点右上角「停止」全停后再点全部自动更新。'; return }
    if ($script:BusyDestructive) { Set-Status '正在清理/修复/更新，先等它跑完再点全部自动更新。'; return }
    if ($script:UpdateBusy) { Set-Status '本程序正在升级自己，等它重启完再点全部自动更新。'; return }
    $ask = if ($AlreadyConfirmed) { [System.Windows.Forms.DialogResult]::Yes } else { Show-MsgBox @("全部自动更新吗？`n`n点「是」后本程序会在程序内自动依次更新，不用你再找入口：`n1. 先建系统还原点`n2. Defender 病毒库`n3. winget 全部软件（官方源，固定版本的不动）`n4. 已装运行库逐个核对升级（VC++/.NET/DirectX 等）`n5. Microsoft Store 应用`n6. Windows 系统更新（含可选更新，跳过预览版）`n7. Windows 官方驱动更新（含可选驱动）`n`n先保存好正在写的东西、插上电源：要联网下载，可能数 GB、几十分钟甚至更久；软件更新时正在用的软件可能被关闭或要求重启。不会自动重启电脑，装完需要重启会问你。`n`n自动不了的不会硬装：联想 BIOS/固件、NVIDIA/Realtek 原厂完整包、不在 winget/商店里的软件、预览版更新。没准备好点「否」。", '全部自动更新', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2) }
    if ($ask -ne [System.Windows.Forms.DialogResult]::Yes) { Set-Status '已取消全部自动更新。准备好保存工作、插上电源后再点。'; return }
    if (-not (Test-IsAdmin)) {
        $askAdmin = Show-MsgBox @("全部自动更新需要管理员权限（系统更新和驱动更新都要）。`n`n点「是」以管理员身份重新打开本程序，打开后会自动接着跑全部自动更新，不用再点第二次；点「否」取消。", '全部自动更新', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
        if ($askAdmin -ne [System.Windows.Forms.DialogResult]::Yes) { Set-Status '已取消全部自动更新（需要管理员权限）。'; return }
        try {
            $env:XIAOYU_AUTO_ALL_UPDATE = '1'
            if ($env:XIAOYU_BAT -and (Test-Path -LiteralPath $env:XIAOYU_BAT)) {
                Start-Process -FilePath $env:XIAOYU_BAT -Verb RunAs -ErrorAction Stop
            } else {
                Start-Process powershell.exe -Verb RunAs -ErrorAction Stop -ArgumentList @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-STA','-File',"`"$PSCommandPath`"")
            }
            $form.Close()
        } catch {
            $env:XIAOYU_AUTO_ALL_UPDATE = ''
            Set-Status '管理员重启已取消，全部自动更新没开始。'
        }
        return
    }
    Show-Page 'Repair'
    $results = New-Object System.Collections.ArrayList
    $needReboot = $false
    $partial = $false
    $restartNow = $false
    $cancelledAll = $false
    $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $true
    $script:RepairTotal = 0; $script:RepairDone = 0
    Set-ScanButtons $false
    try {
        Write-Log '全部自动更新开始'
        # 1 还原点(失败不拦: 24小时内建过会被系统拒绝, 属正常)
        try {
            Set-Status '全部自动更新 1/7：正在创建系统还原点……'; Pump-UI
            Enable-ComputerRestore -Drive $env:SystemDrive -Confirm:$false -ErrorAction SilentlyContinue
            Invoke-CheckpointWithPump 'XiaoyuCleaner 全部自动更新前'
            [void]$results.Add('还原点：已创建')
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add('还原点：已按停止要求中断') } else { [void]$results.Add("还原点：没建上（$($_.Exception.Message)；24 小时内建过会被系统拒绝，继续更新）") } }
        # 2 Defender 病毒库
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 2/7：正在更新 Defender 病毒库……'; Pump-UI
            [void](Invoke-BackgroundWithPump { Update-MpSignature -ErrorAction Stop } '正在更新 Defender 病毒库' 600)
            [void]$results.Add('Defender 病毒库：已更新')
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("Defender 病毒库：已按停止要求中断") } else { $partial = $true; [void]$results.Add("Defender 病毒库：没更新成（$($_.Exception.Message)；可能被火绒接管，火绒自家病毒库在火绒里更新）") } }
        # 3 winget 全部软件
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 3/7：正在升级全部软件（winget 官方源）……'; Pump-UI
            $r = Invoke-WingetAutoUpgrade @('upgrade','--all','--source','winget','--silent','--accept-package-agreements','--accept-source-agreements','--disable-interactivity') 'winget 全部软件升级' 7200
            [void]$results.Add("全部软件：$($r.Text)")
            if ($r.State -eq 'reboot') { $needReboot = $true } elseif ($r.State -eq 'fail') { $partial = $true }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("全部软件：已按停止要求中断") } else { $partial = $true; [void]$results.Add("全部软件：没跑完（$($_.Exception.Message)）") } }
        # 4 运行库逐个核对
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 4/7：正在核对升级已装运行库……'; Pump-UI
            $r = Invoke-RuntimeAutoUpgrade
            [void]$results.Add($r.Text)
            if ($r.State -eq 'reboot') { $needReboot = $true } elseif ($r.State -eq 'fail') { $partial = $true }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("运行库自动更新：已按停止要求中断") } else { $partial = $true; [void]$results.Add("运行库自动更新：没跑完（$($_.Exception.Message)）") } }
        # 5 Microsoft Store 应用
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 5/7：正在升级 Microsoft Store 应用……'; Pump-UI
            $r = Invoke-WingetAutoUpgrade @('upgrade','--all','--source','msstore','--silent','--accept-package-agreements','--accept-source-agreements','--disable-interactivity') 'Microsoft Store 应用升级' 3600
            [void]$results.Add("商店应用：$($r.Text)")
            if ($r.State -eq 'reboot') { $needReboot = $true } elseif ($r.State -eq 'fail') { $partial = $true }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("商店应用：已按停止要求中断") } else { $partial = $true; [void]$results.Add("商店应用：没跑完（$($_.Exception.Message)；商店应用也可在 Microsoft Store 里更新）") } }
        # 6 Windows 系统更新
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 6/7：正在搜索安装 Windows 系统更新……'; Pump-UI
            $r = Invoke-WuaAutoUpdate 'Software' 'Windows 系统更新'
            [void]$results.Add($r.Text)
            if ($r.State -match 'reboot') { $needReboot = $true }
            if ($r.State -match 'partial|fail') { $partial = $true }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("Windows 系统更新：已按停止要求中断") } else { $partial = $true; [void]$results.Add("Windows 系统更新：没跑完（$($_.Exception.Message)）") } }
        # 7 Windows 官方驱动更新
        if ($script:CancelScan) { $cancelledAll = $true }
        try {
            if ($cancelledAll) { throw 'XIAOYU_USER_CANCEL' }
            Set-Status '全部自动更新 7/7：正在搜索安装 Windows 官方驱动更新……'; Pump-UI
            $r = Invoke-WuaAutoUpdate 'Driver' 'Windows 驱动更新'
            [void]$results.Add($r.Text)
            if ($r.State -match 'reboot') { $needReboot = $true }
            if ($r.State -match 'partial|fail') { $partial = $true }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledAll = $true; [void]$results.Add("Windows 驱动更新：已按停止要求中断") } else { $partial = $true; [void]$results.Add("Windows 驱动更新：没跑完（$($_.Exception.Message)）") } }
        Write-Log ("全部自动更新结束 partial=$partial needReboot=${needReboot}: " + ($results -join ' | '))
        if ($cancelledAll) { [void]$results.Add('已按停止要求中断，后面的步骤没跑。已装好的更新保留，需要重启的重启后生效。') }
        $summary = ($results -join "`n")
        $summary += "`n`n自动不了的没硬装：联想 BIOS/固件与 Legion Zone 专有更新、NVIDIA/Realtek 原厂完整包、不在 winget/商店里的软件、预览版更新；系统文件修不回仍点「一键系统修复更新」。"
        if ($needReboot) {
            $askReboot = Show-MsgBox @(("全部自动更新$(if ($cancelledAll) { '已停止' } else { '跑完了' })$(if ($partial) { '（有几项没完全成功，看下面）' })，需要重启一次才完全生效。`n`n$summary`n`n现在重启吗？先保存好正在写的东西。点「否」稍后自己重启也行。"), '全部自动更新完成', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($askReboot -eq [System.Windows.Forms.DialogResult]::Yes) { $restartNow = $true }
        } else {
            [void](Show-MsgBox @(("全部自动更新$(if ($cancelledAll) { '已停止' } else { '跑完了' })$(if ($partial) { '（有几项没完全成功，看下面）' })。`n`n$summary"), '全部自动更新完成'))
        }
        Set-Status "全部自动更新$(if ($cancelledAll) { '已停止' } else { '完成' })$(if ($partial) { '（部分没成功，详情看弹窗和日志）' })$(if ($needReboot -and -not $restartNow) { '，记得重启一次' })。"
    } finally {
        $script:RepairTotal = 0; $script:RepairDone = 0
        Set-ScanButtons $true; $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false
    }
    if ($restartNow) {
        Write-Log '全部自动更新后用户确认立即重启'
        Restart-Computer -Confirm:$false
    }
}
# v0.05 托盘只保留打开/退出入口, 不再承担藏窗; 最小化已禁用, 窗口永远在任务栏。
function Hide-ToTray {
    # v0.05: 名字保留兼容旧调用点, 行为彻底反转——绝不Hide、绝不关ShowInTaskbar。
    # v0.04托盘藏窗主人真机仍点不开(图标藏溢出区), 本版最小化已禁用, 这里只做还原+提示。
    try {
        Restore-FromTray
        try { Set-Status '最小化已禁用，窗口一直留在任务栏；不用时点右上角关闭即可。' } catch { }
    } catch { }
}
function Restore-FromTray {
    try {
        if (-not $form -or $form.IsDisposed) { return }
        $form.ShowInTaskbar = $true
        if (-not $form.Visible) { $form.Show() }
        if ($form.WindowState -eq 'Minimized') { $form.WindowState = 'Normal' }
        Ensure-OnScreen
        # TopMost 翻一下再关, 绕过前台锁把窗口真带到最前面, 不只在任务栏闪
        try { $form.TopMost = $true; $form.BringToFront(); $form.Activate(); $form.TopMost = $false } catch { }
        try { $form.Invalidate($true) } catch { }
    } catch { }
}
try {
    $script:TrayIcon = New-Object System.Windows.Forms.NotifyIcon
    $script:TrayIcon.Icon = [System.Drawing.SystemIcons]::Application
    $script:TrayIcon.Text = "小鱼电脑清理 v$script:DisplayVersion（点我打开）"
    $trayMenu = New-Object System.Windows.Forms.ContextMenuStrip
    $trayOpen = $trayMenu.Items.Add('打开小鱼清理')
    $trayOpen.Add_Click({ Restore-FromTray })
    $trayExit = $trayMenu.Items.Add('退出')
    $trayExit.Add_Click({ try { Restore-FromTray; $form.Close() } catch { } })
    $script:TrayIcon.ContextMenuStrip = $trayMenu
    $script:TrayIcon.Add_MouseClick({ param($s2,$e) if ($e.Button -eq [System.Windows.Forms.MouseButtons]::Left) { Restore-FromTray } })
    $script:TrayIcon.Add_DoubleClick({ Restore-FromTray })
    $script:TrayIcon.Visible = $true
} catch { $script:TrayIcon = $null }
if ($script:MinimizeInterceptOk) {
    try { $form.Add_MinimizeRequested({ Hide-ToTray }) } catch { }
}
# v0.05 看门狗: Win+D/显示桌面等绕过SC_MINIMIZE把窗口真最小化或藏掉时, 500ms内自动拉回。
# 只在窗口已显示且没在关闭时动作; 正常使用永远不触发。
$script:FormClosing = $false
$script:MinimizeWatchdog = New-Object System.Windows.Forms.Timer
$script:MinimizeWatchdog.Interval = 500
$script:MinimizeWatchdog.Add_Tick({
    try {
        if (-not $script:MainShown -or $script:FormClosing) { return }
        if (-not $form -or $form.IsDisposed) { return }
        if ($form.WindowState -eq 'Minimized' -or -not $form.Visible -or -not $form.ShowInTaskbar) {
            Restore-FromTray
        }
    } catch { }
})
$script:MinimizeWatchdog.Start()
$form.Add_FormClosed({
    try { if ($script:TrayIcon) { $script:TrayIcon.Visible = $false; $script:TrayIcon.Dispose() } } catch { }
})
$form.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10.5)
$form.BackColor = $script:C_BG

# ---- 顶部标题栏: 简洁 ----
$pnlHeader = New-Object System.Windows.Forms.Panel
$pnlHeader.Location = New-Object System.Drawing.Point(0, 0)
$pnlHeader.Size = New-Object System.Drawing.Size(1280, 64)
$pnlHeader.Anchor = 'Top,Left,Right'
$pnlHeader.BackColor = $script:C_NAV
$form.Controls.Add($pnlHeader)
$pnlHeader.Add_Paint({ param($s2,$e) try { $pen=New-Object System.Drawing.Pen($script:C_BORDER,[float]1); try { $e.Graphics.DrawLine($pen,[float]0,[float]($s2.Height-1),[float]$s2.Width,[float]($s2.Height-1)) } finally { $pen.Dispose() } } catch { } })
$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = "小鱼电脑清理 v$script:DisplayVersion"
$lblTitle.Location = New-Object System.Drawing.Point(24, 16)
$lblTitle.AutoSize = $true
$lblTitle.BackColor = $script:C_NAV
$lblTitle.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 15, [System.Drawing.FontStyle]::Bold)
$lblTitle.ForeColor = $script:C_TEXT
$pnlHeader.Controls.Add($lblTitle)
$adminText = if (Test-IsAdmin) { '管理员' } else { '普通模式' }
$lblAdmin = New-Object System.Windows.Forms.Label
$lblAdmin.Text = $adminText
$lblAdmin.Location = New-Object System.Drawing.Point(252, 24)
$lblAdmin.AutoSize = $true
$lblAdmin.BackColor = $script:C_NAV
$lblAdmin.ForeColor = $script:C_SUB
$pnlHeader.Controls.Add($lblAdmin)

$script:BtnState = @{}
function Get-CapsulePath([float]$x,[float]$y,[float]$w,[float]$h) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = [float][Math]::Min($h,$w)
    $p.AddArc($x,$y,$d,$d,[float]180,[float]90)
    $p.AddArc([float]($x+$w-$d),$y,$d,$d,[float]270,[float]90)
    $p.AddArc([float]($x+$w-$d),[float]($y+$h-$d),$d,$d,[float]0,[float]90)
    $p.AddArc($x,[float]($y+$h-$d),$d,$d,[float]90,[float]90)
    $p.CloseFigure()
    return $p
}
function Set-PillRegion($ctl) {
    try {
        $w=[int]$ctl.Width; $h=[int]$ctl.Height
        if ($w -le 0 -or $h -le 0) { return }
        $rk = 'P' + $ctl.GetHashCode(); if ($script:RegionSizeCache[$rk] -eq "$w,$h") { return }
        $script:RegionSizeCache[$rk] = "$w,$h"
        $path = Get-RoundRectPath ([float]0) ([float]0) ([float]$w) ([float]$h) (Get-BtnRadius ([float]$h))
        try { $oldRegion = $ctl.Region; $ctl.Region = New-Object System.Drawing.Region($path); if ($oldRegion) { try { $oldRegion.Dispose() } catch { } } } finally { $path.Dispose() }
    } catch { }
}

# v77 自绘线条图标: 不靠 Segoe Fluent/MDL2 字体(缺字变豆腐块), GDI+ 矢量线条, 任意缩放不糊
function Get-RoundRectPath([float]$x,[float]$y,[float]$w,[float]$h,[float]$r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = [float]([Math]::Min($r*2,[Math]::Min($w,$h)))
    $p.AddArc($x,$y,$d,$d,[float]180,[float]90)
    $p.AddArc([float]($x+$w-$d),$y,$d,$d,[float]270,[float]90)
    $p.AddArc([float]($x+$w-$d),[float]($y+$h-$d),$d,$d,[float]0,[float]90)
    $p.AddArc($x,[float]($y+$h-$d),$d,$d,[float]90,[float]90)
    $p.CloseFigure()
    return $p
}
function Get-BtnRadius([float]$h) { return [float]6 }  # v78 统一小圆角, 不用胶囊
function Draw-NavIcon($g,[string]$key,[float]$cx,[float]$cy,$col) {
    $pen = New-Object System.Drawing.Pen($col,[float]1.8)
    $pen.StartCap=[System.Drawing.Drawing2D.LineCap]::Round; $pen.EndCap=[System.Drawing.Drawing2D.LineCap]::Round
    $pen.LineJoin=[System.Drawing.Drawing2D.LineJoin]::Round
    $br = New-Object System.Drawing.SolidBrush($col)
    try {
        $P = { param($dx,$dy) [System.Drawing.PointF]::new([float]($cx+$dx),[float]($cy+$dy)) }
        switch ($key) {
            'Home' { # 房子
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-9) 1),(& $P 0 (-9)),(& $P 9 1)))
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-6) (-2)),(& $P (-6) 8),(& $P 6 8),(& $P 6 (-2))))
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-2) 8),(& $P (-2) 3),(& $P 2 3),(& $P 2 8)))
            }
            'Cache' { # 垃圾桶
                $g.DrawLine($pen,(& $P (-8) (-6)),(& $P 8 (-6)))
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-3) (-6)),(& $P (-3) (-9)),(& $P 3 (-9)),(& $P 3 (-6))))
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-6) (-3)),(& $P (-5) 8),(& $P 5 8),(& $P 6 (-3))))
                $g.DrawLine($pen,(& $P (-2) 0),(& $P (-2) 5)); $g.DrawLine($pen,(& $P 2 0),(& $P 2 5))
            }
            'Disk' { # 硬盘
                $g.DrawRectangle($pen,[float]($cx-9),[float]($cy-6),[float]18,[float]12)
                $g.DrawLine($pen,(& $P (-9) 2),(& $P 9 2))
                $g.FillEllipse($br,[float]($cx+4),[float]($cy+3),[float]3,[float]3)
            }
            'Monitor' { # 显示器+脉搏
                $g.DrawRectangle($pen,[float]($cx-10),[float]($cy-8),[float]20,[float]14)
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-6) 1),(& $P (-2) 1),(& $P 0 (-3)),(& $P 2 3),(& $P 4 1),(& $P 6 1)))
                $g.DrawLine($pen,(& $P 0 6),(& $P 0 9)); $g.DrawLine($pen,(& $P (-5) 9),(& $P 5 9))
            }
            'Residue' { # 残留盒+叉
                $g.DrawRectangle($pen,[float]($cx-8),[float]($cy-7),[float]16,[float]14)
                $g.DrawLine($pen,(& $P (-8) (-3)),(& $P 8 (-3)))
                $g.DrawLine($pen,(& $P (-3) 0),(& $P 3 5)); $g.DrawLine($pen,(& $P 3 0),(& $P (-3) 5))
            }
            'Repair' { # 盾牌+对勾
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P 0 (-9)),(& $P 7 (-6)),(& $P 7 1),(& $P 0 9),(& $P (-7) 1),(& $P (-7) (-6)),(& $P 0 (-9))))
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-3) 0),(& $P (-1) 3),(& $P 4 (-3))))
            }
            'Startup' { # 电源
                $g.DrawArc($pen,[float]($cx-7),[float]($cy-6),[float]14,[float]14,[float]-60,[float]300)
                $g.DrawLine($pen,(& $P 0 (-9)),(& $P 0 (-1)))
            }
            'Privacy' { # 锁
                $g.DrawArc($pen,[float]($cx-5),[float]($cy-9),[float]10,[float]10,[float]180,[float]180)
                $g.DrawRectangle($pen,[float]($cx-7),[float]($cy-3),[float]14,[float]11)
                $g.FillEllipse($br,[float]($cx-1.5),[float]($cy+1),[float]3,[float]3)
            }
            'Big' { # 文件夹
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-9) 7),(& $P (-9) (-6)),(& $P (-3) (-6)),(& $P (-1) (-3)),(& $P 9 (-3)),(& $P 9 7),(& $P (-9) 7)))
            }
            'Software' { # 应用格
                foreach ($o in @(@(-8,-8),@(1,-8),@(-8,1),@(1,1))) { $g.DrawRectangle($pen,[float]($cx+$o[0]),[float]($cy+$o[1]),[float]7,[float]7) }
            }
            'Toolbox' { # 工具箱
                $g.DrawLines($pen,[System.Drawing.PointF[]]@((& $P (-4) (-4)),(& $P (-4) (-8)),(& $P 4 (-8)),(& $P 4 (-4))))
                $g.DrawRectangle($pen,[float]($cx-10),[float]($cy-4),[float]20,[float]12)
                $g.DrawLine($pen,(& $P (-10) 1),(& $P 10 1))
                $g.DrawRectangle($pen,[float]($cx-2),[float]($cy-1),[float]4,[float]4)
            }
            default { $g.DrawEllipse($pen,[float]($cx-6),[float]($cy-6),[float]12,[float]12) }
        }
    } finally { $br.Dispose(); $pen.Dispose() }
}
# v78 按键: primary/repair 单一蓝色 / normal 白底灰边框 / danger 白底红边框 / ghost 透明 / tab 灰底选中 / nav 灰底选中
# 高度分档: 首页主56 内容52 导航48 页签44 顶栏40; 字号: 内容13(主/修复/危险粗, 次/幽灵常规) 页签/导航/顶栏12; 圆角全胶囊
function Paint-Pill($s,$e) {
    try {
        $w=[float]$s.Width; $h=[float]$s.Height
        if ($w -le 2 -or $h -le 2) { return }
        $st = $script:BtnState[$s]
        $style = if ($st) { [string]$st.Style } else { 'normal' }
        $hover = ($st -and $st.Hover); $down = ($st -and $st.Down)
        $selected = ($st -and $st.Selected)
        $alert = ($st -and $st.Alert)
        $e.Graphics.SmoothingMode=[System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $e.Graphics.TextRenderingHint=[System.Drawing.Text.TextRenderingHint]::AntiAlias
        # 先用父背景填满, 圆角外不留方角残影
        $bgc = if ($s.Parent) { $s.Parent.BackColor } else { $script:C_BG }
        if ($bgc -eq [System.Drawing.Color]::Transparent) { $bgc = $script:C_CARD }
        $bb = New-Object System.Drawing.SolidBrush($bgc)
        try { $e.Graphics.FillRectangle($bb,[System.Drawing.RectangleF]::new([float]0,[float]0,$w,$h)) } finally { $bb.Dispose() }
        $isGrad = ($s.Enabled -and -not $alert -and ($style -eq 'primary' -or $style -eq 'repair' -or $false))  # v78 页签选中不用色块填充
        $shadowH = [float]0  # v78 无按钮阴影
        $bodyH = [float]($h - $shadowH)
        if ($shadowH -gt 0) {
            $sh = Get-RoundRectPath ([float]1) ([float]3) ([float]($w-2)) ([float]($bodyH-1)) (Get-BtnRadius $bodyH)
            $shCol = if ($alert) { [System.Drawing.Color]::FromArgb(50,217,119,6) } else { [System.Drawing.Color]::FromArgb(45,15,108,189) }
            $sb = New-Object System.Drawing.SolidBrush($shCol)
            try { $e.Graphics.FillPath($sb,$sh) } finally { $sb.Dispose(); $sh.Dispose() }
        }
        $path = Get-RoundRectPath ([float]0) ([float]0) $w $bodyH (Get-BtnRadius $bodyH)
        $fg = $script:C_TEXT; $borderCol = $null
        try {
            if (-not $s.Enabled) {
                $fb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(241,245,249))
                try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                $fg = [System.Drawing.Color]::FromArgb(148,163,184); $borderCol = [System.Drawing.Color]::FromArgb(226,232,240)
            } elseif ($alert) {
                $fill = if ($down) { [System.Drawing.Color]::FromArgb(217,119,6) } elseif ($hover) { [System.Drawing.Color]::FromArgb(245,158,11) } else { [System.Drawing.Color]::FromArgb(251,191,36) }
                $fb = New-Object System.Drawing.SolidBrush($fill)
                try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                $fg = [System.Drawing.Color]::FromArgb(15,20,32)
            } elseif ($isGrad) {
                $fill = if ($down) { [System.Drawing.Color]::FromArgb(12,74,130) } elseif ($hover) { [System.Drawing.Color]::FromArgb(17,94,163) } else { [System.Drawing.Color]::FromArgb(15,108,189) }
                $fb = New-Object System.Drawing.SolidBrush($fill)
                try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                $fg = [System.Drawing.Color]::White
            } elseif ($style -eq 'danger') {
                $fill = if ($down) { [System.Drawing.Color]::FromArgb(254,226,226) } elseif ($hover) { [System.Drawing.Color]::FromArgb(254,242,242) } else { [System.Drawing.Color]::White }
                $fb = New-Object System.Drawing.SolidBrush($fill)
                try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                $fg = [System.Drawing.Color]::FromArgb(185,28,28); $borderCol = [System.Drawing.Color]::FromArgb(252,165,165)
            } elseif ($style -eq 'ghost') {
                if ($hover -or $down) {
                    $fill = if ($down) { [System.Drawing.Color]::FromArgb(229,231,235) } else { [System.Drawing.Color]::FromArgb(243,244,246) }
                    $fb = New-Object System.Drawing.SolidBrush($fill)
                    try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                }
                $fg = if ($hover -or $down) { $script:C_TEXT } else { $script:C_SUB }
            } elseif ($style -eq 'nav') {
                if ($selected -or $hover -or $down) {
                    $fill = if ($selected) { [System.Drawing.Color]::FromArgb(238,242,247) } elseif ($down) { [System.Drawing.Color]::FromArgb(229,231,235) } else { [System.Drawing.Color]::FromArgb(243,244,246) }
                    $fb = New-Object System.Drawing.SolidBrush($fill)
                    try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                }
                $fg = if ($selected) { $script:C_TEXT } else { $script:C_SUB }
            } else {
                # normal / tab 未选中: 白底 + 灰边框, 悬停浅灰
                $fill = if ($style -eq 'tab' -and $selected) { [System.Drawing.Color]::FromArgb(238,242,247) } elseif ($down) { [System.Drawing.Color]::FromArgb(229,231,235) } elseif ($hover) { [System.Drawing.Color]::FromArgb(243,244,246) } else { [System.Drawing.Color]::White }
                $fb = New-Object System.Drawing.SolidBrush($fill)
                try { $e.Graphics.FillPath($fb,$path) } finally { $fb.Dispose() }
                $fg = if ($style -eq 'tab' -and -not $selected) { $script:C_SUB } else { $script:C_TEXT }
                $borderCol = if ($hover -or $down) { [System.Drawing.Color]::FromArgb(156,163,175) } else { [System.Drawing.Color]::FromArgb(209,213,219) }
            }
            if ($borderCol) { $bp=New-Object System.Drawing.Pen($borderCol,[float]1); try { $e.Graphics.DrawPath($bp,$path) } finally { $bp.Dispose() } }
            # 键盘焦点内描边(不靠系统虚线框, 胶囊内缩2px)
            if ($s.Enabled -and $s.Focused) {
                $fp = Get-RoundRectPath ([float]2) ([float]2) ([float]($w-4)) ([float]($bodyH-4)) ([float][Math]::Max(4,(Get-BtnRadius $bodyH)-2))
                $fpen = New-Object System.Drawing.Pen($(if ($isGrad) { [System.Drawing.Color]::FromArgb(200,255,255,255) } else { [System.Drawing.Color]::FromArgb(15,108,189) }),[float]2)
                try { $e.Graphics.DrawPath($fpen,$fp) } finally { $fpen.Dispose(); $fp.Dispose() }
            }
        } finally { $path.Dispose() }
        $tb = New-Object System.Drawing.SolidBrush($fg)
        $sf = New-Object System.Drawing.StringFormat
        try {
            $sf.LineAlignment=[System.Drawing.StringAlignment]::Center
            $sf.FormatFlags=[System.Drawing.StringFormatFlags]::NoWrap
            $sf.Trimming=[System.Drawing.StringTrimming]::EllipsisCharacter
            if ($style -eq 'nav' -and $st -and $st.Icon) {
                try {
                    $iconCol = if (-not $s.Enabled) { [System.Drawing.Color]::FromArgb(156,163,175) } elseif ($selected) { $script:C_ACCENT } else { $script:C_SUB }
                    Draw-NavIcon $e.Graphics ([string]$st.Icon) ([float]24) ([float]($bodyH/2)) $iconCol
                } catch { }
                $sf.Alignment=[System.Drawing.StringAlignment]::Near
                $tr = [System.Drawing.RectangleF]::new([float]46,[float]0,[float]($w-54),$bodyH)
            } else {
                $sf.Alignment=[System.Drawing.StringAlignment]::Center
                $tr = [System.Drawing.RectangleF]::new([float]10,[float]0,[float]($w-20),$bodyH)
            }
            $e.Graphics.DrawString([string]$s.Text,$s.Font,$tb,$tr,$sf)
        } finally { $sf.Dispose(); $tb.Dispose() }
    } catch {
        try {
            $fb2 = New-Object System.Drawing.SolidBrush($script:C_CARD)
            try { $e.Graphics.FillRectangle($fb2,[System.Drawing.RectangleF]::new([float]0,[float]0,[float][Math]::Max(1,$s.Width),[float][Math]::Max(1,$s.Height))) } finally { $fb2.Dispose() }
            $tb2 = New-Object System.Drawing.SolidBrush($script:C_TEXT)
            $sf2 = New-Object System.Drawing.StringFormat
            try { $sf2.Alignment=[System.Drawing.StringAlignment]::Center; $sf2.LineAlignment=[System.Drawing.StringAlignment]::Center; $e.Graphics.DrawString([string]$s.Text,$s.Font,$tb2,[System.Drawing.RectangleF]::new([float]0,[float]0,[float][Math]::Max(1,$s.Width),[float][Math]::Max(1,$s.Height)),$sf2) } finally { $sf2.Dispose(); $tb2.Dispose() }
        } catch { }
    }
}
function Register-Pill($b,[string]$style) {
    $script:BtnState[$b] = @{ Style=$style; Hover=$false; Down=$false; Selected=$false; Alert=$false }
    $b.FlatStyle='Flat'; $b.FlatAppearance.BorderSize=0
    $b.FlatAppearance.MouseOverBackColor=[System.Drawing.Color]::Transparent
    $b.FlatAppearance.MouseDownBackColor=[System.Drawing.Color]::Transparent
    $b.UseVisualStyleBackColor=$false
    $b.BackColor=[System.Drawing.Color]::Transparent
    $b.Cursor=[System.Windows.Forms.Cursors]::Hand
    $b.TabStop=$true
    $b.Add_Paint({ param($s,$e) Paint-Pill $s $e })
    $b.Add_MouseEnter({ $st=$script:BtnState[$this]; if ($st) { $st.Hover=$true }; $this.Invalidate() })
    $b.Add_MouseLeave({ $st=$script:BtnState[$this]; if ($st) { $st.Hover=$false; $st.Down=$false }; $this.Invalidate() })
    $b.Add_MouseDown({ $st=$script:BtnState[$this]; if ($st) { $st.Down=$true }; $this.Invalidate() })
    $b.Add_MouseUp({ $st=$script:BtnState[$this]; if ($st) { $st.Down=$false }; $this.Invalidate() })
    $b.Add_EnabledChanged({ $this.Invalidate() })
    $b.Add_GotFocus({ $this.Invalidate() })
    $b.Add_LostFocus({ $this.Invalidate() })
    $b.Add_Resize({ Set-PillRegion $this; $this.Invalidate() })
    $b.Add_HandleCreated({ Set-PillRegion $this; $this.Invalidate() })
}
$script:ResponsiveButtons = New-Object System.Collections.Generic.List[object]
$script:ResponsiveFontSize = [float]11
function New-Button([string]$text, $parent, [int]$x, [int]$y, [int]$w, [int]$h, [string]$style='normal') {
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $text
    $b.Location = New-Object System.Drawing.Point($x, $y)
    $b.Size = New-Object System.Drawing.Size($w, $h)
    # v76 字号分档: 内容13(主/修复/危险粗体, 次/幽灵常规), 页签/顶栏12, 首页大主按钮(h>=56)15粗
    $fontSize = 11; $bold = $false
    switch ($style) {
        'primary' { }
        'repair'  { }
        'danger'  { }
        'tab'     { }
        'header'  { $style='normal' }
        'headerGhost' { $style='ghost' }
    }
    $fontStyle = if ($bold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }
    # 量宽防截断: 文字超按钮内宽就逐步缩字号(最低10), 150%位图缩放下也不截
    try {
        while ($fontSize -gt 10) {
            $probe = New-Object System.Drawing.Font('Microsoft YaHei UI',[float]$fontSize,$fontStyle)
            try { $tw = [System.Windows.Forms.TextRenderer]::MeasureText($text,$probe).Width } finally { $probe.Dispose() }
            if ($tw -le ($w - 28)) { break }
            $fontSize = $fontSize - 0.5
        }
    } catch { }
    $b.Font = New-Object System.Drawing.Font('Microsoft YaHei UI',[float]$fontSize,$fontStyle)
    $b.ForeColor = $script:C_TEXT
    Register-Pill $b $style
    $parent.Controls.Add($b)
    # v81 响应式登记: 内容页按钮记原始坐标, 窗口变窄时按可用宽度等比收窄
    try {
        if ($script:Pages) {
            foreach ($pgv in $script:Pages.Values) {
                if ([object]::ReferenceEquals($parent, $pgv)) {
                    $script:ResponsiveButtons.Add(@{ Btn = $b; X = $x; Y = $y; W = $w; H = $h; FontSize = [float]11 })
                    break
                }
            }
        }
    } catch { }
    Set-PillRegion $b
    return $b
}
function New-PageTitle($parent,[string]$text,[string]$sub) {
    # v78: 只留标题, $sub 参数保留兼容调用但不显示(删标题下解释文字)
    $t=New-Object System.Windows.Forms.Label; $t.Text=$text; $t.Location=New-Object System.Drawing.Point(28,20); $t.AutoSize=$true
    $t.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',16,[System.Drawing.FontStyle]::Bold); $t.ForeColor=$script:C_TEXT; $t.BackColor=$script:C_BG
    $parent.Controls.Add($t)
    $div=New-Object System.Windows.Forms.Panel; $div.Location=New-Object System.Drawing.Point(28,60); $div.Size=New-Object System.Drawing.Size(1048,1)
    $div.Anchor='Top,Left,Right'; $div.BackColor=$script:C_BORDER; $parent.Controls.Add($div)
}

# ---- 左侧导航 + 内容页 ----
$pnlNav = New-Object System.Windows.Forms.Panel
$pnlNav.Location = New-Object System.Drawing.Point(0, 64)
$pnlNav.Size = New-Object System.Drawing.Size(176, 736)
$pnlNav.Anchor = 'Top,Left,Bottom'
$pnlNav.BackColor = $script:C_NAV
$form.Controls.Add($pnlNav)
$script:Pages = @{}; $script:NavButtons = @{}; $script:CurrentPage = 'Home'
foreach ($pg in @('Home','Cache','Disk','Monitor','Residue','Repair','Startup','Privacy','Big','Software','Toolbox')) {
    $p = New-Object System.Windows.Forms.Panel
    $p.Location = New-Object System.Drawing.Point(176, 64)
    $p.Size = New-Object System.Drawing.Size(1104, 736)
    $p.Anchor = 'Top,Left,Bottom,Right'
    $p.BackColor = $script:C_BG
    $p.Visible = $false
    $form.Controls.Add($p)
    $script:Pages[$pg] = $p
}
function Show-Page([string]$name) {
    foreach ($k in $script:Pages.Keys) { $script:Pages[$k].Visible = ($k -eq $name) }
    foreach ($k in $script:NavButtons.Keys) {
        $nst = $script:BtnState[$script:NavButtons[$k]]
        if ($nst) { $nst.Selected = ($k -eq $name) }
        $script:NavButtons[$k].Font = New-Object System.Drawing.Font('Microsoft YaHei UI',([float]11),$(if ($k -eq $name) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }))
        $script:NavButtons[$k].Invalidate()
    }
    $script:CurrentPage = $name
    if ($name -eq 'Home') { try { Update-HomeOverview } catch { } }
    try { Layout-Responsive } catch { }
    # v59: 列表卡片常驻窗体, 切页绝不换父容器(换父+锚定会把尺寸压没)
    if ($script:ListCard) {
        $script:ListCard.Visible = ($name -ne 'Home')
        if ($name -eq 'Home') { if ($script:EmptyHint) { $script:EmptyHint.Visible = $false } }
        elseif ($script:ListCard.Visible) { Layout-ListCard; $script:ListCard.BringToFront(); Update-EmptyHint }
    }
    if ($progress) { $progress.BringToFront() }
    if ($lblProgress) { $lblProgress.BringToFront() }
    if ($lblStatus) {
        $lblStatus.BringToFront()
        # v75 状态栏随页更新; 扫描/清理修复中不覆盖进度文案
        if (-not $script:BusyDestructive -and -not ($script:ScanJobs -and $script:ScanJobs.Count -gt 0)) {
            $pageHints = @{
                Home=''; Cache='扫描后勾选，再删除。'
                Disk='选择一项扫描，勾选后应用。'; Monitor='选择一项，结果在下面。'
                Residue='默认不勾。删除先进隔离区。'; Repair='异常在最前。勾选后修复。'
                Startup='勾选后禁用或启用。'; Privacy='勾选后应用。'
                Big='勾选后删除，先进隔离区。'; Software='勾选后卸载。'
                Toolbox='选择一项，结果在下面。'
            }
            if ($pageHints.ContainsKey($name)) {
                $hint = $pageHints[$name]
                if ($name -ne 'Home' -and $list -and $list.Items.Count -gt 0) { $hint = $hint + "（列表里现有 $($list.Items.Count) 项）" }
                $lblStatus.Text = $hint
            }
        }
    }
}
$navDefs = @(@('Home','首页'),@('Cache','垃圾清理'),@('Disk','磁盘瘦身'),@('Monitor','硬件监控'),@('Residue','卸载残留'),@('Repair','系统修复'),@('Startup','开机加速'),@('Privacy','隐私清理'),@('Big','大文件'),@('Software','软件卸载'),@('Toolbox','工具箱'))  # v77 图标按页面键自绘, 不再单字
$ny = 16
foreach ($nd in $navDefs) {
    $nb = New-Object System.Windows.Forms.Button
    $nb.Text = $nd[1]; $nb.Tag = $nd[0]
    $nb.Location = New-Object System.Drawing.Point(12, $ny); $nb.Size = New-Object System.Drawing.Size(152, 40)
    $nb.FlatStyle='Flat'; $nb.FlatAppearance.BorderSize=0; $nb.BackColor=[System.Drawing.Color]::Transparent
    $nb.ForeColor=$script:C_SUB; $nb.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',11)
    $nb.TextAlign='MiddleLeft'; $nb.Cursor=[System.Windows.Forms.Cursors]::Hand; $nb.FlatAppearance.MouseOverBackColor=$script:C_HOVER; $nb.FlatAppearance.MouseDownBackColor=$script:C_BORDER
    Register-Pill $nb 'nav'; $script:BtnState[$nb].Icon = $nd[0]
    $nb.Add_Click({ Show-Page $this.Tag })
    $pnlNav.Controls.Add($nb); Set-PillRegion $nb; $script:NavButtons[$nd[0]] = $nb; $ny += 44
}

# ---- 首页: 一行数据汇总 + 操作按钮 ----
$pgHome = $script:Pages['Home']
New-PageTitle $pgHome '首页' ''
$cardHealth = New-Object System.Windows.Forms.Panel
$cardHealth.Location=New-Object System.Drawing.Point(28,88); $cardHealth.Size=New-Object System.Drawing.Size(1048,148); Style-Card $cardHealth; $cardHealth.BackColor=$script:C_CARD
$pgHome.Controls.Add($cardHealth)
$lblHealthCap = New-Object System.Windows.Forms.Label; $lblHealthCap.Text='健康分'; $lblHealthCap.Location=New-Object System.Drawing.Point(28,24); $lblHealthCap.AutoSize=$true
$lblHealthCap.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',11); $lblHealthCap.ForeColor=$script:C_SUB; $lblHealthCap.BackColor=$script:C_CARD; $cardHealth.Controls.Add($lblHealthCap)
$lblHealth = New-Object System.Windows.Forms.Label; $lblHealth.Text='--'; $lblHealth.Location=New-Object System.Drawing.Point(24,52); $lblHealth.Size=New-Object System.Drawing.Size(160,56)
$lblHealth.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',36,[System.Drawing.FontStyle]::Bold); $lblHealth.ForeColor=$script:C_TEXT; $lblHealth.BackColor=$script:C_CARD; $cardHealth.Controls.Add($lblHealth)
$script:HealthRing = $lblHealth  # v78 无圆环, 保留变量兼容 Update-StatCards 的 Invalidate
$lblHealthSub = New-Object System.Windows.Forms.Label; $lblHealthSub.Text='未体检'; $lblHealthSub.Location=New-Object System.Drawing.Point(28,112); $lblHealthSub.Size=New-Object System.Drawing.Size(200,24)
$lblHealthSub.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',10.5); $lblHealthSub.ForeColor=$script:C_SUB; $lblHealthSub.BackColor=$script:C_CARD; $cardHealth.Controls.Add($lblHealthSub)
$lblHealthTrend=New-Object System.Windows.Forms.Label; $lblHealthTrend.Text=''; $lblHealthTrend.Location=New-Object System.Drawing.Point(240,112); $lblHealthTrend.Size=New-Object System.Drawing.Size(200,24)
$lblHealthTrend.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',10.5); $lblHealthTrend.ForeColor=$script:C_SUB; $lblHealthTrend.BackColor=$script:C_CARD; $cardHealth.Controls.Add($lblHealthTrend)
$script:StatLabels = @{}; $script:StatTrends = @{}
$statX = 420
foreach ($sd in @(@('Bad','异常'),@('Warn','注意'),@('Ok','正常'))) {
    $cap=New-Object System.Windows.Forms.Label; $cap.Text=$sd[1]; $cap.Location=New-Object System.Drawing.Point($statX,24); $cap.AutoSize=$true
    $cap.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',11); $cap.ForeColor=$script:C_SUB; $cap.BackColor=$script:C_CARD; $cardHealth.Controls.Add($cap)
    $num=New-Object System.Windows.Forms.Label; $num.Text='--'; $num.Location=New-Object System.Drawing.Point(($statX-4),52); $num.Size=New-Object System.Drawing.Size(140,56)
    $num.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',36,[System.Drawing.FontStyle]::Bold); $num.ForeColor=$script:C_TEXT; $num.BackColor=$script:C_CARD; $cardHealth.Controls.Add($num)
    $trend=New-Object System.Windows.Forms.Label; $trend.Text=''; $trend.Location=New-Object System.Drawing.Point($statX,112); $trend.Size=New-Object System.Drawing.Size(180,24)
    $trend.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',10.5); $trend.ForeColor=$script:C_SUB; $trend.BackColor=$script:C_CARD; $cardHealth.Controls.Add($trend)
    $script:StatLabels[$sd[0]] = $num; $script:StatTrends[$sd[0]] = $trend; $statX += 200
}
function Update-StatCards {
  try {
    $bad=0; $warn=0; $ok=0
    foreach ($i in $list.Items) {
        if (-not $i.Tag -or $i.Tag.Type -ne '系统检测' -or $i.SubItems.Count -lt 5) { continue }
        if ($i.SubItems[4].Text -match '【异常】') { $bad++ } elseif ($i.SubItems[4].Text -match '【注意】') { $warn++ } else { $ok++ }
    }
    $script:StatLabels['Bad'].Text="$bad"; $script:StatLabels['Warn'].Text="$warn"; $script:StatLabels['Ok'].Text="$ok"
    if (($bad+$warn+$ok) -gt 0) {
        $score=[Math]::Max(0,100-$bad*10-$warn*3); $lblHealth.Text = "$score"; $lblHealthSub.Text='体检完成'
        if ($score -lt 50) { $lblHealth.ForeColor = [System.Drawing.Color]::FromArgb(185,28,28) } else { $lblHealth.ForeColor = $script:C_TEXT }
        $lblHealthTrend.Text = ''
        if ($bad -gt 0) { $script:StatLabels['Bad'].ForeColor = [System.Drawing.Color]::FromArgb(185,28,28) } else { $script:StatLabels['Bad'].ForeColor = $script:C_TEXT }
        $script:StatTrends['Bad'].Text = if ($bad -gt 0) { '去系统修复页处理' } else { '' }
        $script:StatTrends['Warn'].Text = ''
        $script:StatTrends['Ok'].Text = "共检测 $($bad+$warn+$ok) 项"
        if ($script:HealthRing) { $script:HealthRing.Invalidate() }
    }
  } catch { try { Write-Log ("Update-StatCards 异常已兜底: " + $_.Exception.ToString()) } catch { } }
}
# v85 首页总览卡(学微软电脑管家/CCleaner健康总览): C盘/内存/已运行/待重启, 只读
$cardOverview = New-Object System.Windows.Forms.Panel
$cardOverview.Location=New-Object System.Drawing.Point(28,248); $cardOverview.Size=New-Object System.Drawing.Size(1048,92); Style-Card $cardOverview; $cardOverview.BackColor=$script:C_CARD
$pgHome.Controls.Add($cardOverview)
$script:OverviewLabels = @{}
$ovX = 28
foreach ($od in @(@('Disk','C盘可用'),@('Mem','内存占用'),@('Up','已运行'),@('Reboot','待重启更新'))) {
    $cap=New-Object System.Windows.Forms.Label; $cap.Text=$od[1]; $cap.Location=New-Object System.Drawing.Point($ovX,16); $cap.AutoSize=$true
    $cap.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',11); $cap.ForeColor=$script:C_SUB; $cap.BackColor=$script:C_CARD; $cardOverview.Controls.Add($cap)
    $num=New-Object System.Windows.Forms.Label; $num.Text='--'; $num.Location=New-Object System.Drawing.Point(($ovX-4),44); $num.Size=New-Object System.Drawing.Size(220,32)
    $num.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',16,[System.Drawing.FontStyle]::Bold); $num.ForeColor=$script:C_TEXT; $num.BackColor=$script:C_CARD; $cardOverview.Controls.Add($num)
    $script:OverviewLabels[$od[0]] = $num; $ovX += 260
}
function Update-HomeOverview {
  try {
    try { $di = New-Object System.IO.DriveInfo($env:SystemDrive); if ($di.IsReady) { $script:OverviewLabels['Disk'].Text = (Format-Size ([long]$di.AvailableFreeSpace)) + ' / ' + (Format-Size ([long]$di.TotalSize)) } } catch { }
    try {
        $os = Get-CimInstance Win32_OperatingSystem -Property TotalVisibleMemorySize,FreePhysicalMemory,LastBootUpTime -ErrorAction Stop
        if ($os.TotalVisibleMemorySize -gt 0) { $usedPct = [Math]::Round((1 - $os.FreePhysicalMemory / $os.TotalVisibleMemorySize) * 100); $script:OverviewLabels['Mem'].Text = "$usedPct%（可用 $(Format-Size ([long]($os.FreePhysicalMemory * 1KB)))）" }
        if ($os.LastBootUpTime) { $span = (Get-Date) - $os.LastBootUpTime; $script:OverviewLabels['Up'].Text = if ($span.TotalDays -ge 1) { ('{0}天{1}小时' -f [int]$span.TotalDays, $span.Hours) } else { ('{0}小时{1}分' -f [int]$span.TotalHours, $span.Minutes) } }
    } catch { }
    try {
        $needReboot = (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
        $script:OverviewLabels['Reboot'].Text = if ($needReboot) { '有，重启一次' } else { '没有' }
        $script:OverviewLabels['Reboot'].ForeColor = if ($needReboot) { [System.Drawing.Color]::FromArgb(185,28,28) } else { $script:C_TEXT }
    } catch { }
  } catch { }
}
$btnSystemCheck = New-Button '一键体检' $pgHome 28 356 200 40 'primary'
$btnOneClick = New-Button '清理安全垃圾' $pgHome 240 356 200 40
$btnScanAll = New-Button '扫描全部' $pgHome 452 356 200 40 'ghost'
$btnHomeBoost = New-Button '智能加速' $pgHome 28 408 200 40
$btnHomeUpdates = New-Button '已装更新' $pgHome 240 408 200 40
$btnHomeBig = New-Button '大文件筛选' $pgHome 452 408 200 40
$btnHomeNet = New-Button '断网修复' $pgHome 664 408 200 40
$btnHomeAllUpdate = New-Button '全部自动更新' $pgHome 876 408 200 40 'repair'  # v0.08 程序内自动更新全部

# ---- 各功能页(每页大按钮<=6) ----
New-PageTitle $script:Pages['Cache'] '垃圾清理' ''
$btnCache = New-Button '只扫缓存' $script:Pages['Cache'] 28 76 220 40 'primary'
$btnDeep = New-Button '深度扫描' $script:Pages['Cache'] 260 76 220 40
$btnCleanMgr = New-Button '系统磁盘清理' $script:Pages['Cache'] 492 76 220 40
$btnAll = New-Button '全选安全项' $script:Pages['Cache'] 28 128 220 40 'ghost'
$btnNone = New-Button '全不选' $script:Pages['Cache'] 260 128 220 40 'ghost'
$btnClean = New-Button '删除已勾选' $script:Pages['Cache'] 492 128 220 40 'danger'


New-PageTitle $script:Pages['Disk'] '磁盘瘦身' ''
$btnDiskClean = New-Button 'C盘清理分类' $script:Pages['Disk'] 28 76 220 40 'primary'
$btnGameMove = New-Button 'C盘游戏搬家' $script:Pages['Disk'] 260 76 220 40
$btnSoftMove = New-Button '软件/大文件搬家' $script:Pages['Disk'] 492 76 220 40
$btnFragment = New-Button '碎片清理' $script:Pages['Disk'] 28 128 220 40
$btnBigDup = New-Button '大文件/重复专清' $script:Pages['Disk'] 260 128 220 40
$btnWeQq = New-Button '微信/QQ专清' $script:Pages['Disk'] 492 128 220 40
$btnDiskAll = New-Button '全选安全项' $script:Pages['Disk'] 28 180 220 40 'ghost'
$btnCleanDisk = New-Button '删除已勾选' $script:Pages['Disk'] 260 180 220 40 'danger'
$btnRepairDisk = New-Button '应用已勾选' $script:Pages['Disk'] 492 180 220 40 'repair'

New-PageTitle $script:Pages['Monitor'] '硬件监控' ''
$btnHardware = New-Button '硬件监控' $script:Pages['Monitor'] 28 76 220 40 'primary'
$btnDriverBak = New-Button '驱动备份/回滚' $script:Pages['Monitor'] 260 76 220 40
$btnGameBoost = New-Button '游戏加速' $script:Pages['Monitor'] 492 76 220 40
$btnDefender = New-Button 'Defender 扫描' $script:Pages['Monitor'] 28 128 220 40
$btnNetwork = New-Button '网络测速/占用' $script:Pages['Monitor'] 260 128 220 40
$btnBsod = New-Button '蓝屏解析' $script:Pages['Monitor'] 492 128 220 40
$btnEye = New-Button '护眼开关' $script:Pages['Monitor'] 28 180 220 40
$btnFirmware = New-Button '固件状态（只读）' $script:Pages['Monitor'] 260 180 220 40
$btnRepairMon = New-Button '应用已勾选' $script:Pages['Monitor'] 492 180 220 40 'repair'

New-PageTitle $script:Pages['Residue'] '卸载残留' ''
$btnResidue = New-Button '只扫卸载残留' $script:Pages['Residue'] 28 76 200 40 'primary'
$btnClean2 = New-Button '删除已勾选' $script:Pages['Residue'] 240 76 200 40 'danger'
$btnQuarantine = New-Button '打开隔离区' $script:Pages['Residue'] 452 76 200 40
$btnIgnore = New-Button '忽略已勾选' $script:Pages['Residue'] 664 76 200 40 'ghost'

New-PageTitle $script:Pages['Repair'] '系统修复' ''
# v0.08 八按钮等宽(122宽/10间距, 总宽1046不超设计宽1048, 响应式等比收窄+量宽缩字小屏不截断)
$btnSystemCheck2 = New-Button '全面检测' $script:Pages['Repair'] 28 128 122 40 'primary'
$btnRepair = New-Button '修复已勾选异常' $script:Pages['Repair'] 160 128 122 40 'repair'
$btnOneClickRepair = New-Button '一键勾选修复' $script:Pages['Repair'] 292 128 122 40 'repair'
$btnAllUpdate = New-Button '全部自动更新' $script:Pages['Repair'] 424 128 122 40 'repair'  # v0.08 软件/运行库/系统/驱动程序内自动更新
$btnSysRepairUpdate = New-Button '一键系统修复更新' $script:Pages['Repair'] 556 128 122 40 'repair'  # v0.07 MMCSS等修不了时一键打开微软就地修复升级入口(带确认)
$btnRestore = New-Button '创建还原点' $script:Pages['Repair'] 688 128 122 40
$btnReport = New-Button '导出报告' $script:Pages['Repair'] 820 128 122 40 'ghost'
$btnExportLog = New-Button '导出日志' $script:Pages['Repair'] 952 128 122 40 'ghost'  # v82 导出日志到桌面
# v72 Legion Zone 式分类页签: 全部+游戏异常/DLL/运行库/系统优化/卡慢优化/电脑声音
$script:SysScanCat = 'All'
$script:RepairTabButtons = @()
function Set-RepairTab([string]$cat) {
    $script:SysScanCat = $cat
    foreach ($tb2 in $script:RepairTabButtons) {
        $tst = $script:BtnState[$tb2]
        if ($tst) { $tst.Selected = ($tb2.Tag -eq $cat) }
        $tb2.Font = New-Object System.Drawing.Font('Microsoft YaHei UI',([float]$script:ResponsiveFontSize),$(if ($tb2.Tag -eq $cat) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }))
        $tb2.Invalidate()
    }
}
$tabDefs = @(@('All','全部'),@('Game','游戏异常修复'),@('Dll','DLL修复'),@('Runtime','运行库修复'),@('Optimize','系统优化'),@('Slow','电脑卡慢优化'),@('Sound','电脑声音'))
$tabX = 28
foreach ($td in $tabDefs) {
    $tabBtn = New-Button $td[1] $script:Pages['Repair'] $tabX 76 124 36 'tab'
    $tabBtn.Tag = $td[0]
    $tabBtn.Add_Click({
        Set-RepairTab $this.Tag
        Start-BackgroundScan ("Scan-System '" + $this.Tag + "'") $null
    })
    $script:RepairTabButtons += $tabBtn
    $tabX += 136
}
Set-RepairTab 'All'

New-PageTitle $script:Pages['Startup'] '开机加速' ''
$btnStartup = New-Button '扫描启动项' $script:Pages['Startup'] 28 76 200 40 'primary'
$btnRepair2 = New-Button '禁用/启用已勾选' $script:Pages['Startup'] 240 76 200 40 'repair'
$btnTasks = New-Button '计划任务' $script:Pages['Startup'] 452 76 200 40

New-PageTitle $script:Pages['Privacy'] '隐私清理' ''
$btnPrivacy = New-Button '扫描隐私痕迹' $script:Pages['Privacy'] 28 76 200 40 'primary'
$btnPrivacyHard = New-Button '隐私加固开关' $script:Pages['Privacy'] 240 76 200 40
$btnClean3 = New-Button '删除已勾选' $script:Pages['Privacy'] 452 76 200 40 'danger'
$btnRepair3 = New-Button '应用已勾选开关' $script:Pages['Privacy'] 664 76 200 40 'repair'

New-PageTitle $script:Pages['Big'] '大文件' ''
$btnBigFiles = New-Button '大文件查找' $script:Pages['Big'] 28 76 220 40 'primary'
$btnDiskMap = New-Button '磁盘空间分析' $script:Pages['Big'] 260 76 220 40
$btnDup = New-Button '重复文件' $script:Pages['Big'] 492 76 220 40
$btnEmpty = New-Button '空文件/空文件夹' $script:Pages['Big'] 28 128 220 40
$btnBigFilter = New-Button '按类型筛选大文件' $script:Pages['Big'] 260 128 220 40
$btnClean4 = New-Button '删除已勾选' $script:Pages['Big'] 492 128 220 40 'danger'

New-PageTitle $script:Pages['Software'] '软件卸载' ''
$btnSoftware = New-Button '扫描已装软件' $script:Pages['Software'] 28 76 200 40 'primary'
$btnRepair4 = New-Button '卸载已勾选' $script:Pages['Software'] 240 76 200 40 'repair'
$btnAppx = New-Button '预装应用' $script:Pages['Software'] 452 76 200 40

New-PageTitle $script:Pages['Toolbox'] '工具箱' ''
$tb = $script:Pages['Toolbox']
foreach ($g in @(@('系统',28),@('硬件驱动',380),@('维护',732))) {
    $gl=New-Object System.Windows.Forms.Label; $gl.Text=$g[0]; $gl.Location=New-Object System.Drawing.Point($g[1],80); $gl.AutoSize=$true
    $gl.Font=New-Object System.Drawing.Font('Microsoft YaHei UI',11,[System.Drawing.FontStyle]::Bold); $gl.ForeColor=$script:C_TEXT; $gl.BackColor=$script:C_BG; $tb.Controls.Add($gl)
}
$btnMem = New-Button '内存释放' $tb 28 108 160 36
$btnBattery = New-Button '电池健康' $tb 204 108 160 36
$btnCtxMenu = New-Button '右键菜单' $tb 28 152 160 36
$btnHosts = New-Button 'Hosts查看' $tb 204 152 160 36
$btnDriverPkg = New-Button '旧驱动包' $tb 380 108 160 36
$btnPower = New-Button '电源计划' $tb 556 108 160 36
$btnComponents = New-Button '组件清理 WinSxS' $tb 380 152 160 36
$btnRepair5 = New-Button '应用已勾选' $tb 556 152 160 36 'repair'
$btnAdmin = New-Button '管理员重启' $tb 732 108 160 36
$btnEmptyQ = New-Button '彻底删除隔离区' $tb 732 152 160 36 'danger'
$btnUpdates = New-Button '已装更新' $tb 908 108 160 36
$btnNetFix = New-Button '断网修复' $tb 908 152 160 36
# v0.08 删用不了的摆设入口(风扇除尘/默认应用/预下载状态/桌面整理/还原点管理/刷新率/文件恢复)后重排, 不留空洞
$btnTaskbarFix = New-Button '任务栏修复' $tb 28 196 160 36
$btnFloatBall = New-Button '桌面悬浮球' $tb 204 196 160 36
$btnPopupList = New-Button '弹窗拦截清单' $tb 380 196 160 36
$btnDnsBest = New-Button 'DNS优选' $tb 556 196 160 36
$btnTraffic = New-Button '流量监控' $tb 732 196 160 36
$btnBadLnk = New-Button '无效快捷方式' $tb 908 196 160 36
$btnShred = New-Button '文件粉碎' $tb 28 240 160 36
$btnHwReport = New-Button '硬件报告' $tb 204 240 160 36
$btnSoftUpdate = New-Button '软件自动更新' $tb 380 240 160 36  # v0.08 程序内自动更新入口
$btnSchedClean = New-Button '定时打开' $tb 556 240 160 36
$btnBootLog = New-Button '开机记录' $tb 732 240 160 36
$btnPermList = New-Button '权限清单' $tb 908 240 160 36
$btnNetDiag = New-Button '网络诊断' $tb 28 284 160 36
$btnUsbEject = New-Button 'U盘弹出' $tb 204 284 160 36
$btnPwdGen = New-Button '密码生成' $tb 380 284 160 36
$btnTimeline = New-Button '活动时间线' $tb 556 284 160 36
$btnDiskRepair = New-Button '磁盘修复' $tb 732 284 160 36
$btnSysSwitches = New-Button '系统开关' $tb 908 284 160 36
$btnArpDhcp = New-Button 'ARP/DHCP检测' $tb 28 328 160 36
$btnVulnList = New-Button '漏洞更新清单' $tb 204 328 160 36
$btnDriverAge = New-Button '驱动新旧清单' $tb 380 328 160 36
$btnServiceList = New-Button '服务项清单' $tb 556 328 160 36
$btnGlobalSearch = New-Button '全局文件搜索' $tb 732 328 160 36

$btnCancel = New-Button '停止' $pnlHeader 944 12 128 40 'danger'  # v0.08 红边醒目, 不再淡色幽灵样式看着像禁用点不了
$btnCancel.Anchor='Top,Right'; $btnCancel.Enabled=$false
$btnUpdate = New-Button "检查更新 v$script:DisplayVersion" $pnlHeader 1084 12 176 40 'header'
$btnUpdate.Anchor='Top,Right'
$script:CancelScan = $false
$script:SeenRows = @{}
function Set-ScanButtons([bool]$enabled) {
    # v0.08 并行扫描不互锁: 扫描中其它扫描按钮照常可点(可同时扫别的), 只锁清理/修复/更新等会撞车的;
    # 破坏性忙碌(清理/修复/全部自动更新)或自更新中才全锁。停止按钮只要有活在跑就可点, 且永远在顶栏最前。
    $scanning = ($script:ScanJobs -and $script:ScanJobs.Count -gt 0)
    $hardBusy = (-not $enabled) -and ($script:BusyDestructive -or $script:UpdateBusy)
    foreach ($b in @($btnOneClick,$btnScanAll,$btnClean,$btnClean2,$btnClean3,$btnClean4,$btnAll,$btnNone,$btnCache,$btnResidue,$btnDeep,$btnCleanMgr,$btnReport,$btnIgnore,$btnRestore,$btnEmptyQ,$btnQuarantine,$btnAdmin,$btnSystemCheck,$btnSystemCheck2,$btnUpdate,$btnRepair,$btnOneClickRepair,$btnAllUpdate,$btnHomeAllUpdate,$btnSysRepairUpdate,$btnExportLog,$btnRepair2,$btnRepair3,$btnRepair4,$btnRepair5,$btnStartup,$btnPrivacy,$btnBigFiles,$btnSoftware,$btnDup,$btnEmpty,$btnDiskMap,$btnMem,$btnBattery,$btnCtxMenu,$btnTasks,$btnPrivacyHard,$btnComponents,$btnDriverPkg,$btnAppx,$btnHosts,$btnPower,$btnDiskClean,$btnGameMove,$btnSoftMove,$btnCleanDisk,$btnFragment,$btnBigDup,$btnWeQq,$btnRepairDisk,$btnDiskAll,$btnHardware,$btnDriverBak,$btnGameBoost,$btnDefender,$btnNetwork,$btnBsod,$btnEye,$btnFirmware,$btnRepairMon,$btnHomeBoost,$btnHomeUpdates,$btnHomeBig,$btnHomeNet,$btnBigFilter,$btnUpdates,$btnNetFix,$btnTaskbarFix,$btnFloatBall,$btnPopupList,$btnDnsBest,$btnTraffic,$btnBadLnk,$btnShred,$btnHwReport,$btnSoftUpdate,$btnSchedClean,$btnBootLog,$btnPermList,$btnNetDiag,$btnUsbEject,$btnPwdGen,$btnTimeline,$btnDiskRepair,$btnSysSwitches,$btnArpDhcp,$btnVulnList,$btnDriverAge,$btnServiceList,$btnGlobalSearch)) {
        if ($b) { $b.Enabled = $enabled }
    }
    if (-not $enabled -and $scanning -and -not $hardBusy) {
        foreach ($b in @($btnScanAll,$btnCache,$btnResidue,$btnDeep,$btnSystemCheck,$btnSystemCheck2,$btnStartup,$btnPrivacy,$btnBigFiles,$btnSoftware,$btnDup,$btnEmpty,$btnDiskMap,$btnMem,$btnBattery,$btnCtxMenu,$btnTasks,$btnPrivacyHard,$btnDriverPkg,$btnAppx,$btnHosts,$btnPower,$btnDiskClean,$btnGameMove,$btnSoftMove,$btnFragment,$btnBigDup,$btnWeQq,$btnHardware,$btnDriverBak,$btnGameBoost,$btnDefender,$btnNetwork,$btnBsod,$btnEye,$btnFirmware,$btnBigFilter,$btnUpdates,$btnNetFix,$btnHomeBoost,$btnHomeUpdates,$btnHomeBig,$btnHomeNet)) { if ($b) { $b.Enabled = $true } }
    }
    foreach ($tb3 in @($script:RepairTabButtons)) { if ($tb3) { $tb3.Enabled = ($enabled -or ($scanning -and -not $hardBusy)) } }
    $btnCancel.Enabled = (-not $enabled)
    if ($enabled) { $btnCancel.Text = '停止' }
    try { $pnlHeader.BringToFront(); $btnCancel.BringToFront(); $btnUpdate.BringToFront() } catch { }
    # v87 恢复时无条件启用导航+列表: 旧版先把BusyDestructive清零再Set-ScanButtons $true,
    # 恢复分支永远进不去, 清理/修复后导航列表锁死。禁用时只在破坏性忙碌才锁导航。
    if ($enabled -or $script:BusyDestructive) {
        foreach ($k in @($script:NavButtons.Keys)) { $script:NavButtons[$k].Enabled = $enabled }
        if ($list) { $list.Enabled = $enabled }
    }
    if ($progress) { $progress.Visible = -not $enabled; $progress.Style = if ($enabled) { 'Blocks' } else { 'Marquee' } }
    if ($lblProgress) { $lblProgress.Visible = -not $enabled; $lblProgress.Text = '' }  # v83 扫描等无百分比阶段不留旧数字, 修复/下载随后写入
}
$script:IgnoreFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-ignore.txt'
$script:IgnorePaths = @{}
if (Test-Path -LiteralPath $script:IgnoreFile) {
    foreach ($line in (Get-Content -LiteralPath $script:IgnoreFile -ErrorAction SilentlyContinue)) {
        if ($line.Trim()) { $script:IgnorePaths[$line.Trim().ToLowerInvariant()] = $true }
    }
}

# v59: 列表卡片常驻窗体(不进页面容器), 位置由 Layout-ListCard 显式算
$script:ListCard = New-Object System.Windows.Forms.Panel
$script:ListCard.BackColor = $script:C_CARD
$script:ListCard.BorderStyle = 'None'
$script:ListCard.Add_Paint({ param($s,$e) try { $e.Graphics.SmoothingMode=[System.Drawing.Drawing2D.SmoothingMode]::AntiAlias; $gp=Get-RoundRectPath ([float]0) ([float]0) ([float][Math]::Max(2,$s.Width-1)) ([float][Math]::Max(2,$s.Height-1)) ([float]8); $pen=New-Object System.Drawing.Pen($script:C_BORDER,[float]1); try { $e.Graphics.DrawPath($pen,$gp) } finally { $pen.Dispose(); $gp.Dispose() } } catch { } })  # v77 列表卡圆角
$script:ListCard.Visible = $false
$form.Controls.Add($script:ListCard)
$list = New-Object System.Windows.Forms.ListView
$list.Location = New-Object System.Drawing.Point(10, 10)
$list.Size = New-Object System.Drawing.Size(1028, 434)
$list.View = 'Details'
$list.CheckBoxes = $true
$list.FullRowSelect = $true
$list.GridLines = $false
$list.Anchor = 'Top,Left'
$list.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10.5)
$list.BackColor = $script:C_CARD
$list.ForeColor = $script:C_TEXT
$list.BorderStyle = 'None'
$list.ShowItemToolTips = $true
$rowImg = New-Object System.Windows.Forms.ImageList
$rowImg.ImageSize = New-Object System.Drawing.Size(1, 36)
$list.SmallImageList = $rowImg
[void]$list.Columns.Add('类型', 96)
[void]$list.Columns.Add('建议', 84)
[void]$list.Columns.Add('名称 / 路径', 330)
[void]$list.Columns.Add('大小', 64)
[void]$list.Columns.Add('说明', 378)  # v62: 五列合计1008<=列表宽1028, 说明列不再被截断
$list.OwnerDraw = $true
$list.Add_DrawColumnHeader({ param($s2,$e) try { $hb=New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,255,255)); try { $e.Graphics.FillRectangle($hb,$e.Bounds) } finally { $hb.Dispose() }; $hp=New-Object System.Drawing.Pen($script:C_BORDER,[float]1); try { $e.Graphics.DrawRectangle($hp,$e.Bounds) } finally { $hp.Dispose() }; [System.Windows.Forms.TextRenderer]::DrawText($e.Graphics,$e.Header.Text,(New-Object System.Drawing.Font('Microsoft YaHei UI',10.5,[System.Drawing.FontStyle]::Bold)),(New-Object System.Drawing.Rectangle(($e.Bounds.X+8),$e.Bounds.Y,($e.Bounds.Width-12),$e.Bounds.Height)),$script:C_SUB,[System.Windows.Forms.TextFormatFlags]::VerticalCenter) } catch { $e.DrawDefault=$true } })
$list.Add_DrawItem({ param($s2,$e) $e.DrawDefault=$true })
$list.Add_DrawSubItem({ param($s2,$e) $e.DrawDefault=$true })
$script:ListCard.Controls.Add($list)
$script:EmptyHint = New-Object System.Windows.Forms.Label
$script:EmptyHint.Text = '暂无结果。'
$script:EmptyHint.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 11)
$script:EmptyHint.ForeColor = $script:C_SUB
$script:EmptyHint.BackColor = $script:C_CARD
$script:EmptyHint.TextAlign = 'MiddleCenter'
$script:EmptyHint.Visible = $false  # v65: 首页不显示空状态, 切到功能页才由 Update-EmptyHint 打开
$script:ListCard.Controls.Add($script:EmptyHint)
function Update-EmptyHint {
    if ($script:EmptyHint) { $script:EmptyHint.Visible = ($script:CurrentPage -ne 'Home' -and $script:ListCard -and $script:ListCard.Visible -and $list.Items.Count -eq 0); if ($script:EmptyHint.Visible) { $script:EmptyHint.BringToFront() } }
}
function Layout-ListCard {
    try {
        if (-not $script:ListCard) { return }
        if ($script:CurrentPage -eq 'Home') { $script:ListCard.Visible = $false; if ($script:EmptyHint) { $script:EmptyHint.Visible = $false }; return }
        # 列表卡在窗体上(窗体坐标), 按钮在页面里(页面顶=64): 顶边=64+按钮区底边+12
        # v78 Cache/Big 两行底168; Disk/Monitor 三行底220; Repair 页签76+按钮128底168; Toolbox 底204; 其余单行底116
        $btnBottom = switch ($script:CurrentPage) { 'Cache' { 168 } 'Big' { 168 } 'Disk' { 220 } 'Monitor' { 220 } 'Repair' { 168 } 'Toolbox' { 368 } default { 116 } }
        $top = 64 + $btnBottom + 12
        $x = 204; $w = [Math]::Max(320, $form.ClientSize.Width - $x - 28)
        $h = [Math]::Max(140, $form.ClientSize.Height - $top - 84)  # v87 底部留84对齐Layout-BottomBar(进度+两行状态), 列表不压状态栏
        $script:ListCard.Bounds = New-Object System.Drawing.Rectangle($x, $top, $w, $h); Set-Rounded $script:ListCard 16
        $list.Bounds = New-Object System.Drawing.Rectangle(10, 10, [Math]::Max(300,$w-20), [Math]::Max(140,$h-20))
        try {
            if ($list.Columns.Count -ge 5) {
                # v81 五列按列表实际宽度等比分配, 小屏说明列不被挤出截断
                $lw = [Math]::Max(420, $list.Width - 24)
                if ($lw -ge 1008) {
                    $list.Columns[0].Width = 96; $list.Columns[1].Width = 84; $list.Columns[2].Width = 330; $list.Columns[3].Width = 64
                    $list.Columns[4].Width = $lw - 96 - 84 - 330 - 64
                } else {
                    $cs = $lw / 1008.0
                    $list.Columns[0].Width = [Math]::Max(64, [int][Math]::Round(96 * $cs))
                    $list.Columns[1].Width = [Math]::Max(56, [int][Math]::Round(84 * $cs))
                    $list.Columns[2].Width = [Math]::Max(170, [int][Math]::Round(330 * $cs))
                    $list.Columns[3].Width = [Math]::Max(48, [int][Math]::Round(64 * $cs))
                    $list.Columns[4].Width = [Math]::Max(120, $lw - $list.Columns[0].Width - $list.Columns[1].Width - $list.Columns[2].Width - $list.Columns[3].Width)
                }
            }
        } catch { }
        if ($script:EmptyHint) { $script:EmptyHint.Bounds = New-Object System.Drawing.Rectangle(10, 60, [Math]::Max(300,$w-20), 60) }
    } catch { }
}
function Layout-BottomBar {
    # v87 进度条+百分比+状态栏贴窗体底部显式排: 首页按钮区底512, 最小高680时进度在约614, 不遮按钮;
    # 状态栏两行高38, 长文案换行显示。列表卡底部预留84与此对齐。
    try {
        if (-not $form -or -not $progress) { return }
        $cw = $form.ClientSize.Width; $ch = $form.ClientSize.Height
        $x = 204; $w = [Math]::Max(320, $cw - $x - 140)
        $progress.Bounds = New-Object System.Drawing.Rectangle($x, [Math]::Max(0,$ch-66), $w, 16)
        if ($lblProgress) { $lblProgress.Bounds = New-Object System.Drawing.Rectangle(($x+$w+8), [Math]::Max(0,$ch-67), 112, 18) }
        if ($lblStatus) { $lblStatus.Bounds = New-Object System.Drawing.Rectangle($x, [Math]::Max(0,$ch-46), [Math]::Max(320,$cw-$x-28), 38) }
    } catch { }
}
$script:LastLayoutSize = ''
function Layout-Responsive([switch]$Force) {
    # v88 最小化时ClientSize是小尺寸, 照常重排会把按钮/卡片按小窗缩放一遍且拖慢还原; 最小化直接跳过, 还原时Resize再重排
    try { if ($form -and $form.WindowState -eq 'Minimized') { return } } catch { }
    if ($script:LayoutBusy) { return }  # v88 防重入: 扫描DoEvents泵消息时嵌套Resize不重复进布局
    # v0.02 同尺寸跳过全量重排(还原动画/切页连发Resize时不再逐个按钮MeasureText), 尺寸真变了才排
    $sizeKey = ''; try { $sizeKey = "$($form.ClientSize.Width)x$($form.ClientSize.Height)" } catch { }
    if (-not $Force -and $sizeKey -and $sizeKey -eq $script:LastLayoutSize) { return }
    $script:LayoutBusy = $true
    try { try { $form.SuspendLayout() } catch { }; Layout-ResponsiveCore; $script:LastLayoutSize = $sizeKey }
    finally { try { $form.ResumeLayout($false) } catch { }; $script:LayoutBusy = $false }
}
function Layout-ResponsiveCore {
    # v81 响应式: 内容区可用宽不足设计宽1048时, 各页按钮/页签等比收窄(位置+宽度), 字号小收一档;
    # 首页健康卡、工具箱分组标签同步缩放; 列表由 Layout-ListCard 按实际宽度排。放大回设计宽自动还原。
    try {
        if (-not $form) { return }
        $contentW = [Math]::Max(520, $form.ClientSize.Width - 176)
        $avail = [Math]::Max(464, $contentW - 56)
        $scale = [Math]::Min(1.0, $avail / 1048.0)
        $script:ResponsiveFontSize = if ($scale -ge 0.85) { [float]11 } elseif ($scale -ge 0.72) { [float]10.5 } else { [float]10 }
        foreach ($e in $script:ResponsiveButtons) {
            try {
                $b = $e.Btn
                $nx = [int][Math]::Round(28 + ($e.X - 28) * $scale)
                $nw = [Math]::Max(72, [int][Math]::Round($e.W * $scale))
                if ($b.Location.X -ne $nx -or $b.Location.Y -ne $e.Y) { $b.Location = New-Object System.Drawing.Point($nx, $e.Y) }
                if ($b.Width -ne $nw -or $b.Height -ne $e.H) { $b.Size = New-Object System.Drawing.Size($nw, $e.H) }
                # v87 小屏按钮量宽缩字(最低8.5): 长文案如修复已勾选异常不再被省略号截断
                $fitSize = [float]$script:ResponsiveFontSize
                try {
                    while ($fitSize -gt 8.5) {
                        $probe = New-Object System.Drawing.Font('Microsoft YaHei UI', $fitSize, $(if ($script:BtnState[$b] -and $script:BtnState[$b].Selected) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }))
                        try { $tw = [System.Windows.Forms.TextRenderer]::MeasureText([string]$b.Text, $probe).Width } finally { $probe.Dispose() }
                        if ($tw -le ($nw - 18)) { break }
                        $fitSize = [float]($fitSize - 0.5)
                    }
                } catch { }
                if ([Math]::Abs([double]$e.FontSize - [double]$fitSize) -gt 0.01) {
                    $e.FontSize = $fitSize
                    $bst = $script:BtnState[$b]
                    $isBold = ($bst -and $bst.Selected)
                    $oldFont = $b.Font
                    $b.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', [float]$fitSize, $(if ($isBold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }))
                    try { if ($oldFont) { $oldFont.Dispose() } } catch { }
                }
            } catch { }
        }
        $ovCards = New-Object System.Collections.ArrayList
        if ($cardHealth) { [void]$ovCards.Add($cardHealth) }
        if ($cardOverview) { [void]$ovCards.Add($cardOverview) }
        foreach ($ovCard in $ovCards) {
            try {
                $ovCard.Width = $avail
                foreach ($c in $ovCard.Controls) {
                    try {
                        if (-not ($c.Tag -is [hashtable]) -or -not $c.Tag.ContainsKey('OrigX')) {
                            $c.Tag = @{ OrigX = $c.Location.X; OrigW = $c.Width }
                        }
                        $c.Location = New-Object System.Drawing.Point([int][Math]::Round($c.Tag.OrigX * $scale), $c.Location.Y)
                        if (-not $c.AutoSize) { $c.Width = [Math]::Max(56, [int][Math]::Round($c.Tag.OrigW * $scale)) }
                    } catch { }
                }
            } catch { }
        }
        if ($script:Pages -and $script:Pages['Toolbox']) {
            foreach ($c in $script:Pages['Toolbox'].Controls) {
                if ($c -is [System.Windows.Forms.Label]) {
                    try {
                        if (-not ($c.Tag -is [hashtable]) -or -not $c.Tag.ContainsKey('OrigX')) { $c.Tag = @{ OrigX = $c.Location.X } }
                        $c.Location = New-Object System.Drawing.Point([int][Math]::Round(28 + ($c.Tag.OrigX - 28) * $scale), $c.Location.Y)
                    } catch { }
                }
            }
        }
        if ($lblAdmin) { $lblAdmin.Visible = ($form.ClientSize.Width -ge 1020) }
        Layout-BottomBar
        Layout-ListCard
    } catch { }
}
$script:WasMinimized = $false
# v0.02 Resize防抖: 还原/拖动连发Resize只在停下100ms后排一次, 不在Resize事件里Activate/Invalidate连环触发
$script:LayoutTimer = New-Object System.Windows.Forms.Timer
$script:LayoutTimer.Interval = 100
$script:LayoutTimer.Add_Tick({
    $script:LayoutTimer.Stop()
    try {
        if ($form.WindowState -eq 'Minimized') { return }
        Layout-Responsive
        if ($script:WasMinimized) {
            $script:WasMinimized = $false
            Ensure-OnScreen
            try { $form.Invalidate($true) } catch { }
            try { $form.Activate() } catch { }
        }
    } catch { }
})
$form.Add_Resize({
    try {
        if ($form.WindowState -eq 'Minimized') {
            # v0.05 兜底: Win+D等绕过拦截真最小化了, 立刻还原Normal不藏窗不转托盘
            $script:LayoutTimer.Stop()
            try { [void]$form.BeginInvoke([System.Action]{ Restore-FromTray }) } catch { Restore-FromTray }
            return
        }
        $script:LayoutTimer.Stop(); $script:LayoutTimer.Start()
    } catch { }
})
# v54 双击看完整说明(检测行说明长, 列宽装不下时双击弹窗看全)
$list.Add_DoubleClick({
    if ($list.SelectedItems.Count -gt 0) {
        $it = $list.SelectedItems[0]
        [void](Show-MsgBox @(
            $it.SubItems[4].Text, ($it.SubItems[0].Text + '｜' + $it.SubItems[2].Text)))
    }
})

# 简单版: 残留永远先进隔离区, 不提供直接永久删除
$chkPermanent = New-Object PSObject -Property @{ Checked = $false }

$progress = New-Object System.Windows.Forms.ProgressBar
$progress.Location = New-Object System.Drawing.Point(204, 706)
$progress.Size = New-Object System.Drawing.Size(928, 18)
$progress.Anchor = 'Top,Left'  # v87 位置由Layout-BottomBar显式算, 不靠锚定偏移压按钮
$progress.MarqueeAnimationSpeed = 30
$progress.Visible = $false
$progress.ForeColor = $script:C_ACCENT
$form.Controls.Add($progress)
# v83 进度条右侧百分比数字(真实值或「约」估算)
$lblProgress = New-Object System.Windows.Forms.Label
$lblProgress.Text = ''
$lblProgress.Location = New-Object System.Drawing.Point(1140, 706)
$lblProgress.Size = New-Object System.Drawing.Size(112, 18)
$lblProgress.Anchor = 'Top,Left'
$lblProgress.BackColor = $script:C_BG
$lblProgress.ForeColor = $script:C_TEXT
$lblProgress.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 11, [System.Drawing.FontStyle]::Bold)
$lblProgress.TextAlign = 'MiddleLeft'
$lblProgress.Visible = $false
$form.Controls.Add($lblProgress)
$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Text = ''
$lblStatus.Location = New-Object System.Drawing.Point(204, 736)
$lblStatus.Size = New-Object System.Drawing.Size(1048, 38)
$lblStatus.Anchor = 'Top,Left'
$lblStatus.AutoEllipsis = $true  # v87 长状态两行显示+省略号, 不再单行裁切看不见尾巴
$lblStatus.BackColor = $script:C_BG
$lblStatus.ForeColor = $script:C_SUB
$lblStatus.BorderStyle = 'None'
$lblStatus.TextAlign = 'TopLeft'
$form.Controls.Add($lblStatus)

$script:LastStatus = [DateTime]::MinValue
function Set-Status([string]$msg) {
    $now = [DateTime]::UtcNow
    if (($now - $script:LastStatus).TotalMilliseconds -ge 120 -or $msg -match '完成|失败|停止|更新|升级|下载|校验|重启|最新版|新版') {
        $script:LastStatus = $now
        $lblStatus.Text = $msg
    }
    Pump-UI
}

function Get-Recommendation([string]$type, [string]$note, [bool]$checked, [string]$action) {
    if ($type -eq '系统检测') {
        if ($note -match '【异常】') { return @{ Text = '需注意'; Level = 2 } }
        if ($note -match '【注意】') { return @{ Text = '可修复'; Level = 1 } }
        return @{ Text = '正常'; Level = 0 }
    }
    if ($action -eq 'None' -or $type -eq '系统占用') { return @{ Text = '不建议删'; Level = 2 } }
    if ($note -match '不建议清|别动|不能直接删') { return @{ Text = '不建议删'; Level = 2 } }
    if ($note -match '置信度低') { return @{ Text = '不建议删'; Level = 2 } }
    if ($note -match '数据目录|丢数据|个人/根目录|可能是资料') { return @{ Text = '不建议删'; Level = 2 } }
    if ($type -match '搬家|碎片清理') { return @{ Text = '可执行'; Level = 1 } }
    if ($type -eq '不常用应用') { return @{ Text = '可卸载'; Level = 1 } }
    if ($type -eq '需确认清理') { return @{ Text = '谨慎删'; Level = 1 } }
    if ($type -eq '磁盘瘦身') { return @{ Text = '只看'; Level = 1 } }
    if (($type -eq '缓存垃圾' -or $type -eq '推荐清理') -and $checked) { return @{ Text = '建议删'; Level = 0 } }
    # v38: 推测类一律不给绿色。置信度高也只是推测, 必须逐项看路径。
    if ($type -in @('失效快捷方式','开机启动残留','空文件夹','失效链接')) {
        return @{ Text = '可删'; Level = 1 }
    }
    if ($type -in @('缓存垃圾','推荐清理','微信QQ专清')) { return @{ Text = '可删'; Level = 1 } }
    return @{ Text = '谨慎删'; Level = 1 }
}
function Test-HighRiskRow([string]$type, [string]$name, [string]$path, [string]$note, [string]$action) {
    if ($action -in @('None','SysFix','Registry','RegistryValue','Service','DriverPackage','DeviceRemove',
                      'FirewallRule','ScheduledTask','PathEntry','HibernateOff','RecycleBin','DeepFiles','ResidueFolder')) { return $true }
    if ($type -notin @('缓存垃圾','推荐清理')) { return $true }  # v87 磁盘瘦身推荐清理与缓存同判: 安全项真勾, 高危图案仍拦
    $hay = "$type $name $path $note"
    if ($hay -match 'ServiceProfiles|\\Packages\\|Windows\.old|FileRecv|MobileSync|iPhone 备份|模型|Ollama|HuggingFace|LM Studio|会话记录|事件日志|搜索索引|Prefetch|预读取|休眠|BaiduNetdisk|Everything|VirtualStore|微信视频|WPS 备份|workspaceStorage|\.android\\avd|Local Storage|leveldb|数据目录|丢数据|聊天文件|收藏表情|Recall|LarkShell|WXWork|草稿|录制|未完成下载|同步目录|Storable|tdata|Photoshop Temp|暂存盘|转储|MEMORY\.DMP|Minidump|LiveKernel|CrashDumps|WER|错误报告|诊断') { return $true }
    return $false
}
function Get-Consequence([string]$type, [string]$name, [string]$action) {
    if ($type -eq '系统检测') { return '' }  # v54 检测行说明已完整, 不再拼删除后果
    if ($action -eq 'None' -or $type -eq '系统占用') { return '后果：别删，可能系统异常甚至蓝屏' }
    if ($name -match '着色器|Shader|DXCache|GLCache|D3DSCache') { return '后果：游戏首次启动重新编译着色器，可能卡几分钟，之后恢复' }
    if ($name -match 'Chrome|Edge|Firefox|Brave|Opera|Vivaldi|浏览器') { return '后果：网页重新加载缓存，不影响书签/密码/历史' }
    if ($name -match '缩略图|图标缓存') { return '后果：桌面闪一下，图标重新生成' }
    if ($type -match '搬家') { return '后果：文件搬到别的盘，原位置留联接，软件照常打开；备份记录可回滚，搬前先关对应软件' }
    if ($type -eq '碎片清理') { return '后果：SSD 只做 TRIM 不伤盘；机械盘整理期间电脑会变慢，别关机' }
    if ($type -eq '不常用应用') { return '后果：卸载后可在微软商店装回，应用数据可能一并没了' }
    if ($name -match '微信|QQ|钉钉|飞书|企业微信') { return '后果：聊天图片/文件缓存重新下载，不删聊天记录（接收文件项除外）' }
    if ($name -match '剪映|CapCut') { return '后果：素材缓存重新生成，不动草稿' }
    if ($name -match '搜索索引') { return '后果：Windows 搜索要重建索引，期间搜文件变慢' }
    if ($name -match '事件日志|系统日志|诊断日志') { return '后果：排查问题时没历史记录' }
    if ($name -match 'Prefetch|预读取') { return '后果：软件首次启动稍慢，之后恢复' }
    if ($name -match '模型|Ollama|HuggingFace') { return '后果：模型删了要重新下载，可能几十GB' }
    switch ($action) {
        'CacheFolder'   { return '后果：缓存重新生成，一般无影响' }
        'CacheFiles'    { return '后果：缓存重新生成，一般无影响' }
        'RecycleBin'    { return '后果：清空后不可恢复' }
        'ResidueFolder' { return '后果：先进隔离区可恢复；彻底删隔离区后不可恢复，若误判可能丢该软件设置/存档' }
        'Registry'      { return '后果：先备份 .reg 可恢复；若误判可能丢该软件设置' }
        'RegistryValue' { return '后果：先备份 .reg 可恢复；该项不再生效（如开机自启）' }
        'Service'       { return '后果：服务被删，若误判相关软件/硬件功能可能失效' }
        'DriverPackage' { return '后果：旧驱动包没了，不能回滚到该版本；正在用的驱动不受影响' }
        'HibernateOff'  { return '后果：关闭休眠，失去快速启动' }
        'PathEntry'     { return '后果：命令行找不到该目录下的程序（目录本已不存在）' }
        'DeviceRemove'  { return '后果：下次插入该设备会重新装驱动' }
        'FirewallRule'  { return '后果：该程序联网时要重新授权' }
        'ScheduledTask' { return '后果：该定时任务不再运行（已备份 XML）' }
        'DeepFiles'     { return '后果：tmp/bak 等文件删后不可恢复' }
        default         { return '后果：确认后再删' }
    }
}
function Sort-Rows {
    if (-not $list -or $list.Items.Count -lt 2) { return }
    $original = New-Object System.Collections.ArrayList  # v84 禁 @($list.Items|...): ListViewItem+Tag哈希表混类型转 object[] 抛 Argument types do not match
    for ($oi = 0; $oi -lt $list.Items.Count; $oi++) { [void]$original.Add($list.Items[$oi]) }
    try {
        # v79 排序键先规范化成 int/long 再排: Tag 里混入字符串/空值时旧版 Sort-Object 比较会报 Argument types do not match
        $rows = New-Object System.Collections.Generic.List[object]
        foreach ($i in $list.Items) {
            $tag = $i.Tag
            $rankKey = 1; $levelKey = 1; [long]$sizeKey = 0
            if ($tag -is [hashtable]) {
                try { if ($null -ne $tag.Rank) { $rankKey = [int]$tag.Rank } } catch { $rankKey = 1 }
                try { if ($null -ne $tag.Level) { $levelKey = [int]$tag.Level } } catch { $levelKey = 1 }
                try { if ($null -ne $tag.Size) { $sizeKey = [long]$tag.Size } } catch { $sizeKey = 0 }
                $tag.Rank = $rankKey; $tag.Level = $levelKey; $tag.Size = $sizeKey
            }
            $textsList = New-Object System.Collections.Generic.List[string]  # v84 ArrayList/List 逐项 Add, 禁 @($i.SubItems|ForEach) 混类型转换
            $subFore = New-Object System.Collections.ArrayList
            $subFont = New-Object System.Collections.ArrayList
            for ($sj = 0; $sj -lt $i.SubItems.Count; $sj++) {
                $sub = $i.SubItems[$sj]
                if ($null -eq $sub.Text) { $textsList.Add('') } else { $textsList.Add([string]$sub.Text) }
                if ($sub.ForeColor -is [System.Drawing.Color]) { [void]$subFore.Add($sub.ForeColor) } else { [void]$subFore.Add($script:C_SUB) }
                if ($sub.Font -is [System.Drawing.Font]) { [void]$subFont.Add($sub.Font) } else { [void]$subFont.Add($null) }
            }
            while ($textsList.Count -lt 5) { $textsList.Add('') }
            $texts = $textsList.ToArray()
            $fore = $script:C_TEXT
            if ($i.ForeColor -is [System.Drawing.Color]) { $fore = $i.ForeColor }
            $rows.Add(@{ Texts = $texts; Checked = [bool]$i.Checked; Tag = $tag; Fore = $fore;
                        ToolTip = [string]$i.ToolTipText; SubFore = $subFore; SubFont = $subFont;
                        RankKey = $rankKey; LevelKey = $levelKey; SizeKey = $sizeKey })
        }
        $sorted = New-Object System.Collections.ArrayList  # v84 禁 @($rows|Sort-Object): 元素是含 Tag/颜色/字体的哈希表混类型
        $rows | Sort-Object @{ Expression = { $_.RankKey } }, @{ Expression = { $_.LevelKey } }, @{ Expression = { $_.SizeKey }; Descending = $true } | ForEach-Object { [void]$sorted.Add($_) }
        $items = New-Object 'System.Collections.Generic.List[System.Windows.Forms.ListViewItem]'
        $rowIdx = 0
        foreach ($r in $sorted) {
            $item = [System.Windows.Forms.ListViewItem]::new([string[]]$r.Texts)
            $item.ToolTipText = [string]$r.ToolTip
            $item.UseItemStyleForSubItems = $false
            $item.Checked = [bool]$r.Checked
            $item.Tag = $r.Tag
            if (($rowIdx % 2) -eq 0) { $item.BackColor = $script:C_CARD } else { $item.BackColor = $script:C_CARD2 }
            $rowIdx++
            if ($r.Fore -is [System.Drawing.Color]) { $item.ForeColor = $r.Fore }
            for ($k = 0; $k -lt [Math]::Min($r.SubFore.Count, $item.SubItems.Count); $k++) {
                if ($r.SubFore[$k] -is [System.Drawing.Color]) { $item.SubItems[$k].ForeColor = $r.SubFore[$k] }
                if ($r.SubFont[$k] -is [System.Drawing.Font]) { $item.SubItems[$k].Font = $r.SubFont[$k] }
            }
            $items.Add($item)
        }
        $list.BeginUpdate()
        try {
            $list.Items.Clear()
            $list.Items.AddRange($items.ToArray())
        } finally { $list.EndUpdate() }
        $script:LastSortAt = [DateTime]::UtcNow
        $script:SortPending = $false
    } catch {
        try { Write-Log ("Sort-Rows 异常已兜底: " + $_.Exception.ToString()) } catch { }
        try {
            if ($list.Items.Count -eq 0 -and $original.Count -gt 0) {
                $list.BeginUpdate()
                try {
                    $restoreItems = New-Object 'System.Collections.Generic.List[System.Windows.Forms.ListViewItem]'
                    foreach ($oi2 in $original) { if ($oi2 -is [System.Windows.Forms.ListViewItem]) { $restoreItems.Add($oi2) } }
                    $list.Items.AddRange($restoreItems.ToArray())
                } finally { $list.EndUpdate() }
            }
        } catch { }
        $script:SortPending = $false
        try { Set-Status '排序时有个小错误，已跳过排序，列表内容没丢。' } catch { }
    }
}
function Add-Row([string]$type, [string]$name, [string]$path, [long]$size,
                 [string]$note, [bool]$checked, [string]$action, [string]$extra) {
    if ($path -and $script:IgnorePaths.ContainsKey($path.ToLowerInvariant())) { return }
    if ($path) {
        $rowKey = ($path + '|' + $action + '|' + $extra).ToLowerInvariant()
        if ($script:SeenRows.ContainsKey($rowKey)) { return }
        $script:SeenRows[$rowKey] = $true
    }
    if ($action -in @('None','SysFix')) { $checked = $false }
    if (Test-HighRiskRow $type $name $path $note $action) { $checked = $false }  # v69 高风险永不预勾  # v52/v55: 只提示/修复行永不预勾, 一键清理不会碰它
    $rec = Get-Recommendation $type $note $checked $action
    $item = New-Object System.Windows.Forms.ListViewItem($type)
    [void]$item.SubItems.Add($rec.Text)
    [void]$item.SubItems.Add($name)
    [void]$item.SubItems.Add((Format-Size $size))
    $cons = Get-Consequence $type $name $action
    [void]$item.SubItems.Add($(if ($cons) { $note + '｜' + $cons } else { $note }))
    $item.UseItemStyleForSubItems = $false
    $item.Checked = $checked
    $item.ToolTipText = $note + "`n双击看完整说明"
    $item.BackColor = if (($list.Items.Count % 2) -eq 0) { $script:C_CARD } else { $script:C_CARD2 }
    $item.ForeColor = $script:C_TEXT
    # v78 标识只用于真异常: 只有 Level2 标红, 其余灰字不加粗
    $item.SubItems[1].ForeColor = if ($rec.Level -eq 2) { [System.Drawing.Color]::FromArgb(185,28,28) } else { $script:C_SUB }
    $item.SubItems[0].ForeColor = $script:C_SUB
    $item.SubItems[3].ForeColor = $script:C_SUB
    $item.SubItems[4].ForeColor = $script:C_SUB
    $rank = if ($note -match '【异常】') { 0 } elseif ($note -match '【注意】') { 1 } elseif ($note -match '【正常】') { 2 } elseif ($note -match '置信度高') { 0 } elseif ($note -match '置信度中') { 1 } elseif ($note -match '置信度低') { 2 } else { 1 }
    $item.Tag = @{ Type = $type; Path = $path; Size = [long]$size; Action = $action; Extra = $extra; Level = [int]$rec.Level; Rank = [int]$rank; HighRisk = (Test-HighRiskRow $type $name $path $note $action) }
    [void]$list.Items.Add($item)
}

function Remove-RowsByType([string[]]$types) {
    # v68: BeginUpdate整批删, 大列表不逐行重绘
    $list.BeginUpdate()
    try {
        for ($i = $list.Items.Count - 1; $i -ge 0; $i--) {
            if ($types -contains $list.Items[$i].Tag.Type) {
                $tag = $list.Items[$i].Tag
                if ($tag.Path) {
                    $script:SeenRows.Remove(($tag.Path + '|' + $tag.Action + '|' + $tag.Extra).ToLowerInvariant())
                }
                $list.Items.RemoveAt($i)
            }
        }
    } finally { $list.EndUpdate() }
}

# ---------- 缓存扫描 ----------
function Scan-Cache {
    Set-ScanButtons $false
    $script:SizeCache = @{}
    Remove-RowsByType @('缓存垃圾', '回收站', '大户提示', '隐私痕迹', '旧安装包', '系统占用')
    Set-Status '正在扫描缓存垃圾……'
    $targets = @(
        @{ N = '用户临时文件';        P = $env:TEMP; Checked = $true;  Note = '只清 1 天前的临时文件（存储感知式年龄门槛），占用中的会跳过' },
        @{ N = '系统临时文件';        P = (Join-Path $env:SystemRoot 'Temp'); Checked = $true; Note = '需要管理员权限才清得干净' },
        @{ N = 'Windows 网络缓存';    P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\INetCache'); Checked = $true; Note = '可安全清理' },
        @{ N = '缩略图缓存';          P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'); Filter = 'thumbcache*.db'; Checked = $true; Note = '清理后会自动重建' },
        @{ N = '崩溃转储';            P = (Join-Path $env:LOCALAPPDATA 'CrashDumps'); Checked = $false; Note = '诊断数据：程序崩溃转储，排查崩溃时别清，确认不用再勾' },
        @{ N = '错误报告';            P = (Join-Path $env:ProgramData 'Microsoft\Windows\WER\ReportArchive'); Checked = $false; Note = '诊断数据：Windows 错误报告存档，排查问题时别清' },
        @{ N = 'DirectX 着色器缓存';  P = (Join-Path $env:LOCALAPPDATA 'D3DSCache'); Checked = $false; Note = '游戏首次启动会重新编译' },
        @{ N = 'NVIDIA DXCache';      P = (Join-Path $env:LOCALAPPDATA 'NVIDIA\DXCache'); Checked = $false; Note = 'RTX 4060 驱动缓存，可重建' },
        @{ N = 'NVIDIA GLCache';      P = (Join-Path $env:LOCALAPPDATA 'NVIDIA\GLCache'); Checked = $false; Note = 'RTX 4060 驱动缓存，可重建' },
        @{ N = 'NVIDIA 计算缓存';     P = (Join-Path $env:APPDATA 'NVIDIA\ComputeCache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Chrome 缓存';         P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码/历史' },
        @{ N = 'Chrome 代码缓存';     P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\Code Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Edge 缓存';           P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码/历史' },
        @{ N = 'Edge 代码缓存';       P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\Code Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Firefox 缓存';        P = (Join-Path $env:APPDATA 'Mozilla\Firefox\Profiles\*\cache2'); Checked = $true; Note = '不删书签/密码/历史' },
        @{ N = 'pip 缓存';            P = (Join-Path $env:LOCALAPPDATA 'pip\Cache'); Checked = $false; Note = '开发缓存，下次装包会重新下载' },
        @{ N = 'npm 缓存';            P = (Join-Path $env:LOCALAPPDATA 'npm-cache'); Checked = $false; Note = '开发缓存，下次装包会重新下载' },
        @{ N = 'Windows 更新下载缓存'; P = (Join-Path $env:SystemRoot 'SoftwareDistribution\Download'); Checked = $false; Note = '更新后残留；需管理员，更新进行中勿清' },
        @{ N = 'LocalLow 临时文件';   P = (Join-Path $env:USERPROFILE 'AppData\LocalLow\Temp'); Checked = $true; Note = '可安全清理' },
        @{ N = '图标缓存';            P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'); Filter = 'iconcache*.db'; Checked = $true; Note = '清理后会自动重建' },
        @{ N = '系统日志';            P = (Join-Path $env:SystemRoot 'Logs'); Checked = $false; Note = 'Windows 日志，排查问题时有用' },
        @{ N = '安装日志 Panther';    P = (Join-Path $env:SystemRoot 'Panther'); Checked = $false; Note = '系统安装/升级日志' },
        @{ N = '蓝屏小转储';          P = (Join-Path $env:SystemRoot 'Minidump'); Checked = $false; Note = '诊断数据：蓝屏记录，不排查蓝屏且确认不用再勾' },
        @{ N = '蓝屏大转储';          P = $env:SystemRoot; Filter = 'MEMORY.DMP'; Checked = $false; Note = '诊断数据：蓝屏大转储，可能好几个 GB，排查蓝屏时别清' },
        @{ N = '内核报告';            P = (Join-Path $env:SystemRoot 'LiveKernelReports'); Checked = $false; Note = '诊断数据：系统卡死/崩溃报告，排查问题时别清' },
        @{ N = '错误报告队列';        P = (Join-Path $env:ProgramData 'Microsoft\Windows\WER\ReportQueue'); Checked = $false; Note = '诊断数据：待发送的错误报告，排查问题时别清' },
        @{ N = '传递优化缓存';        P = (Join-Path $env:ProgramData 'Microsoft\Windows\DeliveryOptimization\Cache'); Checked = $false; Note = '更新共享缓存，需管理员' },
        @{ N = '传递优化缓存(系统)';  P = (Join-Path $env:SystemRoot 'ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache'); Checked = $false; Note = '需管理员' },
        @{ N = 'Defender 扫描历史';   P = (Join-Path $env:ProgramData 'Microsoft\Windows Defender\Scans\History'); Checked = $false; Note = '杀毒扫描记录' },
        @{ N = '字体缓存';            P = (Join-Path $env:SystemRoot 'ServiceProfiles\LocalService\AppData\Local\FontCache'); Checked = $false; Note = '会重建，占用中删不掉属正常' },
        @{ N = '预读取 Prefetch';     P = (Join-Path $env:SystemRoot 'Prefetch'); Checked = $false; Note = '不建议清：不大，清了软件首次启动变慢' },
        @{ N = '旧系统 Windows.old';  P = (Join-Path $env:SystemDrive 'Windows.old'); Checked = $false; Note = '删了不能回退旧系统，确认新系统没问题再删' },
        @{ N = '升级残留 BT';         P = (Join-Path $env:SystemDrive '$Windows.~BT'); Checked = $false; Note = '系统升级残留' },
        @{ N = '升级残留 WS';         P = (Join-Path $env:SystemDrive '$Windows.~WS'); Checked = $false; Note = '系统升级残留' },
        @{ N = '升级残留 WinREAgent'; P = (Join-Path $env:SystemDrive '$WinREAgent'); Checked = $false; Note = '系统升级残留' },
        @{ N = '升级残留 GetCurrent'; P = (Join-Path $env:SystemDrive '$GetCurrent'); Checked = $false; Note = '系统升级残留' },
        @{ N = '系统安装文件 ESD';    P = (Join-Path $env:SystemDrive 'ESD'); Checked = $false; Note = '重装系统用的安装文件' },
        @{ N = 'Intel 着色器缓存';    P = (Join-Path $env:LOCALAPPDATA 'Intel\ShaderCache'); Checked = $false; Note = '核显着色器缓存，可重建' },
        @{ N = 'AMD 着色器缓存';      P = (Join-Path $env:LOCALAPPDATA 'AMD\DxCache'); Checked = $false; Note = '可重建' },
        @{ N = 'NVIDIA 驱动安装包';   P = (Join-Path $env:SystemDrive 'NVIDIA'); Checked = $false; Note = '驱动解压残留，通常几个 GB' },
        @{ N = 'NVIDIA 下载缓存';     P = (Join-Path $env:ProgramData 'NVIDIA Corporation\Downloader'); Checked = $false; Note = '驱动下载残留' },
        @{ N = 'NVIDIA App 缓存';     P = (Join-Path $env:LOCALAPPDATA 'NVIDIA Corporation\NVIDIA App\CefCache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Chrome GPU缓存';      P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\GPUCache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Edge GPU缓存';        P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\GPUCache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Brave 缓存';          P = (Join-Path $env:LOCALAPPDATA 'BraveSoftware\Brave-Browser\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码' },
        @{ N = 'Opera 缓存';          P = (Join-Path $env:APPDATA 'Opera Software\*\Cache'); Checked = $true; Note = '不删书签/密码' },
        @{ N = 'Vivaldi 缓存';        P = (Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码' },
        @{ N = 'QQ浏览器缓存';        P = (Join-Path $env:LOCALAPPDATA 'Tencent\QQBrowser\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码' },
        @{ N = '360浏览器缓存';       P = (Join-Path $env:LOCALAPPDATA '360Chrome\Chrome\User Data\*\Cache'); Checked = $true; Note = '不删书签/密码' },
        @{ N = 'Firefox 启动缓存';    P = (Join-Path $env:APPDATA 'Mozilla\Firefox\Profiles\*\startupCache'); Checked = $true; Note = '可重新生成' },
        @{ N = '微信4.0缓存';         P = (Join-Path $env:USERPROFILE 'Documents\xwechat_files\*\cache'); Checked = $false; Note = '先关微信再清；不动聊天记录' },
        @{ N = '微信小程序缓存';      P = (Join-Path $env:APPDATA 'Tencent\xwechat\*\cache'); Checked = $false; Note = '先关微信再清' },
        @{ N = 'QQ 临时文件';         P = (Join-Path $env:APPDATA 'Tencent\QQ\Temp'); Checked = $true; Note = '先关 QQ 再清' },
        @{ N = 'QQ 接收文件';         P = (Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\FileRecv'); Checked = $false; Note = '这是收到的文件不是缓存，确认不要了再删' },
        @{ N = '钉钉缓存';            P = (Join-Path $env:APPDATA 'DingTalk\Cache'); Checked = $false; Note = '先关钉钉再清' },
        @{ N = '飞书缓存';            P = (Join-Path $env:APPDATA 'Lark\Cache'); Checked = $false; Note = '先关飞书再清' },
        @{ N = '飞书缓存2';           P = (Join-Path $env:APPDATA 'Feishu\Cache'); Checked = $false; Note = '先关飞书再清' },
        @{ N = 'WPS 缓存';            P = (Join-Path $env:APPDATA 'Kingsoft\office6\cache'); Checked = $false; Note = '先关 WPS 再清' },
        @{ N = '网易云音乐缓存';      P = (Join-Path $env:LOCALAPPDATA 'Netease\CloudMusic\Cache'); Checked = $false; Note = '歌曲缓存' },
        @{ N = 'Steam 网页缓存';      P = (Join-Path $env:LOCALAPPDATA 'Steam\htmlcache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Steam 着色器缓存';    P = (Join-Path ${env:ProgramFiles(x86)} 'Steam\steamapps\shadercache'); Checked = $false; Note = '清了游戏要重新编译着色器' },
        @{ N = 'Steam 未下完的游戏';  P = (Join-Path ${env:ProgramFiles(x86)} 'Steam\steamapps\downloading'); Checked = $false; Note = '没下载完的游戏文件' },
        @{ N = 'Epic 启动器缓存';     P = (Join-Path $env:LOCALAPPDATA 'EpicGamesLauncher\Saved\webcache*'); Checked = $true; Note = '可重新生成' },
        @{ N = '育碧启动器缓存';      P = (Join-Path $env:LOCALAPPDATA 'Ubisoft Game Launcher\cache'); Checked = $false; Note = '先关育碧；可能要重新登录，ownership 激活子目录自动跳过，存档永不碰' },
        @{ N = '战网缓存';            P = (Join-Path $env:ProgramData 'Battle.net\Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'GOG 缓存';            P = (Join-Path $env:LOCALAPPDATA 'GOG.com\Galaxy\webcache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Discord 缓存';        P = (Join-Path $env:APPDATA 'discord\Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Discord 代码缓存';    P = (Join-Path $env:APPDATA 'discord\Code Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Spotify 缓存';        P = (Join-Path $env:LOCALAPPDATA 'Spotify\Storage'); Checked = $false; Note = '离线歌曲缓存，清了要重新下载' },
        @{ N = 'VS Code 缓存';        P = (Join-Path $env:APPDATA 'Code\Cache'); Checked = $true; Note = '可重新生成' },
        @{ N = 'VS Code 数据缓存';    P = (Join-Path $env:APPDATA 'Code\CachedData'); Checked = $true; Note = '可重新生成' },
        @{ N = 'Adobe 媒体缓存';      P = (Join-Path $env:APPDATA 'Adobe\Common\Media Cache Files'); Checked = $false; Note = '剪辑预览缓存，可能很大' },
        @{ N = 'Office 文件缓存';     P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Office\16.0\OfficeFileCache'); Checked = $false; Note = '只提示别勾：含待上传修改，手工删可能丢数据，去 Office 设置里删缓存' },
        @{ N = 'OneDrive 日志';       P = (Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive\logs'); Checked = $false; Note = '同步日志' },
        @{ N = 'pnpm 缓存';           P = (Join-Path $env:LOCALAPPDATA 'pnpm\store'); Checked = $false; Note = '开发缓存' },
        @{ N = 'NuGet 缓存';          P = (Join-Path $env:LOCALAPPDATA 'NuGet\http-cache'); Checked = $false; Note = '开发缓存' },
        @{ N = 'Gradle 缓存';         P = (Join-Path $env:USERPROFILE '.gradle\caches'); Checked = $false; Note = '开发缓存，可能很大' },
        @{ N = '剪映缓存';            P = (Join-Path $env:LOCALAPPDATA 'JianyingPro\User Data\Cache'); Checked = $false; Note = '可能几十GB，先关剪映；不动草稿' },
        @{ N = 'CapCut 缓存';         P = (Join-Path $env:LOCALAPPDATA 'CapCut\User Data\Cache'); Checked = $false; Note = '先关 CapCut；不动草稿' },
        @{ N = '百度网盘数据目录（非缓存）'; P = (Join-Path $env:LOCALAPPDATA 'baidu\BaiduNetdisk'); Checked = $false; Note = '数据目录·丢数据风险：整目录，含登录态/设置，先关百度网盘，确认不要再勾' },
        @{ N = '迅雷播放缓存';        P = (Join-Path $env:APPDATA 'Thunder Network\XMP'); Checked = $false; Note = '先关迅雷' },
        @{ N = '企业微信缓存';        P = (Join-Path $env:APPDATA 'Tencent\WXWork\Cache'); Checked = $false; Note = '先关企业微信' },
        @{ N = '夸克网盘缓存';        P = (Join-Path $env:LOCALAPPDATA 'Quark\Cache'); Checked = $false; Note = '先关夸克' },
        @{ N = '阿里云盘缓存';        P = (Join-Path $env:LOCALAPPDATA 'AliyunDrive\Cache'); Checked = $false; Note = '先关阿里云盘' },
        @{ N = 'WeGame 缓存';         P = (Join-Path $env:LOCALAPPDATA 'Tencent\WeGame\Cache'); Checked = $false; Note = '先关 WeGame；只清页面缓存，不碰 Roaming 登录态' },
        @{ N = 'OBS 日志';            P = (Join-Path $env:APPDATA 'obs-studio\logs'); Checked = $false; Note = '直播日志' },
        @{ N = 'OBS 崩溃记录';        P = (Join-Path $env:APPDATA 'obs-studio\crashes'); Checked = $false; Note = '崩溃记录' },
        @{ N = 'Unity 缓存';          P = (Join-Path $env:LOCALAPPDATA 'Unity\cache'); Checked = $false; Note = '开发缓存' },
        @{ N = 'Unreal 派生数据缓存'; P = (Join-Path $env:LOCALAPPDATA 'UnrealEngine\Common\DerivedDataCache'); Checked = $false; Note = '可能很大，重开项目会重建' },
        @{ N = 'Adobe 波形缓存';      P = (Join-Path $env:APPDATA 'Adobe\Common\Peak Files'); Checked = $false; Note = '剪辑波形缓存' },
        @{ N = 'Adobe CameraRaw 缓存'; P = (Join-Path $env:LOCALAPPDATA 'Adobe\CameraRaw\Cache'); Checked = $false; Note = '修图缓存' },
        @{ N = '新版 Teams 缓存';     P = (Join-Path $env:LOCALAPPDATA 'Packages\MSTeams_*\LocalCache\Microsoft\MSTeams\Cache'); Checked = $false; Note = '先关 Teams' },
        @{ N = '商店应用网络缓存';    P = (Join-Path $env:LOCALAPPDATA 'Packages\*\AC\INetCache'); Checked = $true; Note = '商店应用沙盒缓存' },
        @{ N = '商店应用临时状态';    P = (Join-Path $env:LOCALAPPDATA 'Packages\*\TempState'); Checked = $true; Note = '商店应用临时文件' },
        @{ N = '系统重置残留';        P = (Join-Path $env:SystemDrive '$SysReset'); Checked = $false; Note = '重置系统后留下的日志' },
        @{ N = '安装包解压残留 NVIDIA'; P = (Join-Path $env:SystemDrive 'NVIDIA'); Checked = $false; Note = '驱动安装包解压目录，装完没用' },
        @{ N = '安装包解压残留 AMD';  P = (Join-Path $env:SystemDrive 'AMD'); Checked = $false; Note = '驱动安装包解压目录，装完没用' },
        @{ N = '商店应用临时文件';    P = (Join-Path $env:LOCALAPPDATA 'Packages\*\AC\Temp'); Checked = $true; Note = '商店应用沙盒临时文件' },
        @{ N = '已下载的程序文件';    P = (Join-Path $env:SystemRoot 'Downloaded Program Files'); Checked = $false; Note = '旧 ActiveX 控件残留' },
        @{ N = '诊断日志';            P = (Join-Path $env:ProgramData 'Microsoft\Diagnosis\ETLLogs'); Checked = $false; Note = '系统诊断日志' },
        @{ N = '搜索索引';            P = (Join-Path $env:ProgramData 'Microsoft\Search\Data'); Checked = $false; Note = '不建议清，清了搜索要重建索引' },
        @{ N = 'Windows 事件日志（已禁用整项清空）'; P = (Join-Path $env:SystemRoot 'System32\winevt\Logs'); Checked = $false; Note = '不建议清：已禁用清空全部事件日志（含安全日志）；只可考虑下方旧归档项' },
        @{ N = 'Windows 系统日志文件'; P = (Join-Path $env:SystemRoot 'System32\LogFiles'); Checked = $false; Note = '系统日志，需管理员才清得掉；没管理员会跳过并报没权限' },
        @{ N = '打印队列残留';        P = (Join-Path $env:SystemRoot 'System32\spool\PRINTERS'); Checked = $false; Note = '卡住的打印任务，需管理员且先停打印服务才清得掉' },
        @{ N = 'WinSxS 临时文件';     P = (Join-Path $env:SystemRoot 'WinSxS\Temp'); Checked = $false; Note = '组件临时文件，需管理员' },
        @{ N = '服务账户临时文件';    P = (Join-Path $env:SystemRoot 'ServiceProfiles\*\AppData\Local\Temp'); Checked = $true; Note = '系统服务账户的临时文件' },
        @{ N = '系统账户临时文件';    P = (Join-Path $env:SystemRoot 'System32\config\systemprofile\AppData\Local\Temp'); Checked = $true; Note = 'SYSTEM 账户临时文件，需管理员才清得掉；占用中的会跳过' },
        @{ N = '更新下载缓存';        P = (Join-Path $env:SystemRoot 'SoftwareDistribution\Download'); Checked = $false; Note = '先停更新服务，管理员清理更稳' },
        @{ N = 'Windows 安装日志';    P = (Join-Path $env:SystemRoot 'Logs\SetupDiag'); Checked = $false; Note = '升级诊断日志' },
        @{ N = '最近使用记录';        P = (Join-Path $env:APPDATA 'Microsoft\Windows\Recent'); Checked = $false; Note = '隐私痕迹，清了最近文件列表没了' },
        @{ N = '跳转列表缓存';        P = (Join-Path $env:APPDATA 'Microsoft\Windows\Recent\AutomaticDestinations'); Checked = $false; Note = '任务栏跳转列表' },
        @{ N = '通知数据库';          P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Notifications'); Checked = $false; Note = '通知中心缓存' },
        @{ N = 'HuggingFace 模型缓存'; P = (Join-Path $env:USERPROFILE '.cache\huggingface'); Checked = $false; Note = 'AI 模型，可能几十GB，删了要重下' },
        @{ N = 'PyTorch 缓存';        P = (Join-Path $env:USERPROFILE '.cache\torch'); Checked = $false; Note = 'AI 模型缓存' },
        @{ N = 'Ollama 模型';         P = (Join-Path $env:USERPROFILE '.ollama\models'); Checked = $false; Note = '本地大模型，删了要重下' },
        @{ N = 'Cargo 注册表缓存';    P = (Join-Path $env:USERPROFILE '.cargo\registry\cache'); Checked = $false; Note = 'Rust 包缓存' },
        @{ N = 'Go 构建缓存';         P = (Join-Path $env:LOCALAPPDATA 'go-build'); Checked = $false; Note = 'Go 编译缓存' },
        @{ N = 'Go 模块缓存';         P = (Join-Path $env:USERPROFILE 'go\pkg\mod\cache'); Checked = $false; Note = 'Go 依赖缓存' },
        @{ N = 'Maven 本地仓库';      P = (Join-Path $env:USERPROFILE '.m2\repository'); Checked = $false; Note = 'Java 依赖，可能很大' },
        @{ N = 'Conda 包缓存';        P = (Join-Path $env:USERPROFILE 'miniconda3\pkgs'); Checked = $false; Note = '建议用 conda clean 清' },
        @{ N = 'Telegram 缓存';       P = (Join-Path $env:APPDATA 'Telegram Desktop\tdata\user_data\cache'); Checked = $false; Note = '先关 Telegram' },
        @{ N = 'Notion 缓存';         P = (Join-Path $env:APPDATA 'Notion\Cache'); Checked = $false; Note = '先关 Notion' },
        @{ N = 'PowerToys 日志';      P = (Join-Path $env:LOCALAPPDATA 'Microsoft\PowerToys\Logs'); Checked = $false; Note = '日志' },
        @{ N = 'Everything 数据目录（非缓存）'; P = (Join-Path $env:APPDATA 'Everything'); Checked = $false; Note = '数据目录·丢数据风险：含索引数据库和设置，删了要重建' },
        @{ N = 'VirtualStore 数据目录（非缓存）'; P = (Join-Path $env:LOCALAPPDATA 'VirtualStore'); Checked = $false; Note = '数据目录·丢数据风险：旧软件被重定向写入的数据，确认后再清' },
        @{ N = 'PowerShell 缓存';     P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\PowerShell\CommandAnalysis'); Checked = $true; Note = '命令分析缓存' },
        @{ N = '媒体播放器缓存';      P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Media Player\Transcoded Files Cache'); Checked = $true; Note = '转码缓存' },
        @{ N = '媒体播放器封面缓存';  P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Media Player\Art Cache'); Checked = $true; Note = '专辑封面缓存' },
        @{ N = '微信聊天缓存';        P = (Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Cache'); Checked = $false; Note = '聊天图片视频缓存，先关微信；不删聊天记录' },
        @{ N = '微信视频（数据目录）'; P = (Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Video'); Checked = $false; Note = '数据目录·丢数据风险：聊天视频原件，看内容再删' },
        @{ N = 'Adobe 媒体缓存';      P = (Join-Path $env:APPDATA 'Adobe\Common\Media Cache Files'); Checked = $false; Note = 'PR/AE 媒体缓存，可能几十GB' },
        @{ N = 'Adobe 媒体缓存数据库'; P = (Join-Path $env:APPDATA 'Adobe\Common\Media Cache'); Checked = $false; Note = 'PR/AE 缓存数据库' },
        @{ N = 'JetBrains 缓存';      P = (Join-Path $env:LOCALAPPDATA 'JetBrains\*\caches'); Checked = $false; Note = 'IDE 缓存，删了重新索引' },
        @{ N = 'Android Studio 缓存'; P = (Join-Path $env:LOCALAPPDATA 'Google\AndroidStudio*\caches'); Checked = $false; Note = 'IDE 缓存' },
        @{ N = 'VS Code 扩展安装包缓存'; P = (Join-Path $env:APPDATA 'Code\CachedExtensionVSIXs'); Checked = $true; Note = '扩展 vsix 缓存' },
        @{ N = 'Cursor 缓存';         P = (Join-Path $env:APPDATA 'Cursor\Cache'); Checked = $false; Note = '先关 Cursor' },
        @{ N = '豆包缓存';            P = (Join-Path $env:LOCALAPPDATA 'Doubao\*\Cache'); Checked = $false; Note = '先关豆包' },
        @{ N = '爱奇艺缓存';          P = (Join-Path $env:APPDATA 'IQIYI Video\*\Cache'); Checked = $false; Note = '视频缓存' },
        @{ N = 'QQ音乐缓存';          P = (Join-Path $env:APPDATA 'Tencent\QQMusic\Cache'); Checked = $false; Note = '音乐缓存，删了重新缓存' },
        @{ N = '酷狗缓存';            P = (Join-Path $env:APPDATA 'KuGou8\Cache'); Checked = $false; Note = '音乐缓存' },
        @{ N = 'WPS 文档备份（数据目录）'; P = (Join-Path $env:APPDATA 'kingsoft\office6\backup'); Checked = $false; Note = '数据目录·丢数据风险：文档自动备份，确认不用再删' },
        @{ N = 'Windows WebCache';    P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\WebCache'); Checked = $false; Note = '系统网页缓存数据库' },
        @{ N = 'Outlook 临时文件';    P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\INetCache\Content.Outlook'); Checked = $true; Note = '附件临时文件' },
        @{ N = 'NVIDIA 新驱动 DXCache'; P = (Join-Path $env:USERPROFILE 'AppData\LocalLow\NVIDIA\PerDriverVersion\DXCache'); Checked = $false; Note = '新版驱动着色器缓存，可重建' },
        @{ N = 'WebView2 缓存';       P = (Join-Path $env:LOCALAPPDATA '*\EBWebView\*\Cache'); Checked = $false; Note = '软件内嵌网页缓存，先关对应软件' },
        @{ N = '罗技 G HUB 缓存';     P = (Join-Path $env:LOCALAPPDATA 'LGHUB\depots'); Checked = $false; Note = '外设驱动下载缓存' },
        @{ N = 'Steam 日志';          P = (Join-Path $env:ProgramFiles 'Steam\logs'); Checked = $false; Note = 'Steam 运行日志' },
        @{ N = 'Steam 崩溃转储';      P = (Join-Path $env:ProgramFiles 'Steam\dumps'); Checked = $false; Note = 'Steam 崩溃转储' },
        @{ N = 'iPhone 备份';         P = (Join-Path $env:APPDATA 'Apple Computer\MobileSync\Backup'); Checked = $false; Note = '手机备份，可能几十GB，确认不用再删' },
        @{ N = 'Yarn 缓存';           P = (Join-Path $env:LOCALAPPDATA 'Yarn\Cache'); Checked = $false; Note = 'JS 包缓存，删了重新下载' },
        @{ N = 'Bun 缓存';            P = (Join-Path $env:USERPROFILE '.bun\install\cache'); Checked = $false; Note = 'JS 包缓存' },
        @{ N = 'uv 缓存';             P = (Join-Path $env:LOCALAPPDATA 'uv\cache'); Checked = $false; Note = 'Python 包缓存' },
        @{ N = 'Poetry 缓存';         P = (Join-Path $env:LOCALAPPDATA 'pypoetry\Cache'); Checked = $false; Note = 'Python 包缓存' },
        @{ N = 'Playwright 浏览器';   P = (Join-Path $env:LOCALAPPDATA 'ms-playwright'); Checked = $false; Note = '自动化浏览器，可能几GB，删了重新下载' },
        @{ N = 'Gradle 旧版本';       P = (Join-Path $env:USERPROFILE '.gradle\wrapper\dists'); Checked = $false; Note = '各版本 Gradle 发行包' },
        @{ N = 'NuGet HTTP 缓存';     P = (Join-Path $env:LOCALAPPDATA 'NuGet\v3-cache'); Checked = $false; Note = '.NET 包缓存' },
        @{ N = '迅雷播放缓存';        P = (Join-Path $env:APPDATA 'Thunder Network\XMP'); Checked = $false; Note = '迅雷看视频缓存；别删 Thunder 数据目录' },
        @{ N = 'qBittorrent 缓存';    P = (Join-Path $env:LOCALAPPDATA 'qBittorrent\cache'); Checked = $false; Note = 'BT 缓存' },
        @{ N = '搜狗输入法缓存';      P = (Join-Path $env:APPDATA 'SogouPY\cache'); Checked = $false; Note = '输入法缓存' },
        @{ N = '跳转列表自定义缓存';  P = (Join-Path $env:APPDATA 'Microsoft\Windows\Recent\CustomDestinations'); Checked = $false; Note = '任务栏跳转列表隐私痕迹' },
        @{ N = 'Cursor 数据缓存';     P = (Join-Path $env:APPDATA 'Cursor\CachedData'); Checked = $false; Note = '先关 Cursor；不动对话记录' },
        @{ N = 'Cursor 代码缓存';     P = (Join-Path $env:APPDATA 'Cursor\Code Cache'); Checked = $false; Note = '先关 Cursor' },
        @{ N = 'Windsurf 缓存';       P = (Join-Path $env:APPDATA 'Windsurf\Cache'); Checked = $false; Note = '先关 Windsurf' },
        @{ N = 'Trae 缓存';           P = (Join-Path $env:APPDATA 'Trae\Cache'); Checked = $false; Note = '先关 Trae' },
        @{ N = 'Claude Code 会话记录'; P = (Join-Path $env:USERPROFILE '.claude\projects'); Checked = $false; Note = '旧会话记录，删了不能恢复对话' },
        @{ N = 'Codex 会话记录';      P = (Join-Path $env:USERPROFILE '.codex\sessions'); Checked = $false; Note = '旧会话记录，删了不能恢复对话' },
        @{ N = 'LM Studio 模型';      P = (Join-Path $env:USERPROFILE '.lmstudio\models'); Checked = $false; Note = '本地大模型，删了要重下' },
        @{ N = 'Adobe Peak Files';    P = (Join-Path $env:APPDATA 'Adobe\Common\Peak Files'); Checked = $false; Note = '音频波形缓存' },
        @{ N = 'After Effects 磁盘缓存'; P = (Join-Path $env:LOCALAPPDATA 'Adobe\After Effects\*\Disk Cache*'); Checked = $false; Note = 'AE 渲染缓存，可能几十GB' },
        @{ N = '达芬奇渲染缓存';      P = (Join-Path $env:USERPROFILE 'Videos\CacheClip'); Checked = $false; Note = 'DaVinci 渲染缓存，可重建' },
        @{ N = 'Blender 缓存';        P = (Join-Path $env:LOCALAPPDATA 'Blender Foundation\Blender\Cache'); Checked = $false; Note = '渲染缓存' },
        @{ N = 'Unity GI 缓存';       P = (Join-Path $env:LOCALAPPDATA 'Unity\cache'); Checked = $false; Note = '光照烘焙缓存' },
        @{ N = 'Defender 本地副本缓存'; P = (Join-Path $env:ProgramData 'Microsoft\Windows Defender\Scans\History\CacheManager'); Checked = $false; Note = '杀毒扫描缓存，只动这一层' },
        @{ N = 'CBS 组件日志';        P = (Join-Path $env:SystemRoot 'Logs\CBS'); Checked = $false; Note = '系统组件安装日志，可能几个GB' },
        @{ N = '腾讯会议缓存';        P = (Join-Path $env:APPDATA 'Tencent\WeMeet\Cache'); Checked = $false; Note = '先关腾讯会议' },
        @{ N = '企业微信缓存';        P = (Join-Path $env:USERPROFILE 'Documents\WXWork\*\Cache'); Checked = $false; Note = '聊天文件·丢数据风险：Documents\WXWork 名叫 Cache 实为聊天文件存储，只提示别勾' },
        @{ N = 'Office 加载项缓存';   P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Office\16.0\Wef'); Checked = $false; Note = '清了加载项要重新加载' },
        @{ N = '酷我音乐缓存';        P = (Join-Path $env:APPDATA 'Kuwo\Cache'); Checked = $false; Note = '先关酷我' },
        @{ N = '哔哩哔哩缓存';        P = (Join-Path $env:APPDATA 'bilibili\Cache'); Checked = $false; Note = '先关哔哩哔哩' },
        @{ N = 'BitComet 缓存';       P = (Join-Path $env:APPDATA 'BitComet\torrents'); Checked = $false; Note = '种子记录，删了任务列表没了' },
        @{ N = '罗技 G HUB 日志';     P = (Join-Path $env:LOCALAPPDATA 'LGHUB\logs'); Checked = $false; Note = '不动 settings.db 配置' },
        @{ N = 'Elgato Stream Deck 缓存'; P = (Join-Path $env:APPDATA 'Elgato\StreamDeck\cache'); Checked = $false; Note = '先关 Stream Deck' },
        @{ N = '搜狗输入法皮肤缓存';  P = (Join-Path $env:LOCALAPPDATA 'SogouInput\cache'); Checked = $false; Note = '不动个人词库' },
        @{ N = '百度输入法缓存';      P = (Join-Path $env:LOCALAPPDATA 'Baidu\BaiduPinyin\cache'); Checked = $false; Note = '不动个人词库' },
        @{ N = 'UU加速器日志';        P = (Join-Path $env:LOCALAPPDATA 'Netease\UU\logs'); Checked = $false; Note = '加速器日志' },
        @{ N = '向日葵远程缓存';      P = (Join-Path $env:APPDATA 'Oray\SunloginClient\cache'); Checked = $false; Note = '先关向日葵' },
        @{ N = 'ToDesk 缓存';         P = (Join-Path $env:LOCALAPPDATA 'ToDesk\cache'); Checked = $false; Note = '先关 ToDesk' },
        @{ N = 'WinRAR 临时解压';     P = (Join-Path $env:TEMP 'Rar*'); Checked = $false; Note = '压缩包临时解压残留' },
        @{ N = 'Slack 缓存';          P = (Join-Path $env:APPDATA 'Slack\Cache'); Checked = $false; Note = '先关 Slack' },
        @{ N = 'Zoom 日志';           P = (Join-Path $env:APPDATA 'Zoom\logs'); Checked = $false; Note = '会议日志' },
        @{ N = 'Notion 缓存';         P = (Join-Path $env:APPDATA 'Notion\Cache'); Checked = $false; Note = '先关 Notion' },
        @{ N = 'Figma 缓存';          P = (Join-Path $env:APPDATA 'Figma\Cache'); Checked = $false; Note = '先关 Figma' },
        @{ N = 'Obsidian 缓存';       P = (Join-Path $env:APPDATA 'obsidian\Cache'); Checked = $false; Note = '不动笔记库' },
        @{ N = '必剪缓存';            P = (Join-Path $env:LOCALAPPDATA 'Bilibili\Bcut\Cache'); Checked = $false; Note = '不动草稿' },
        @{ N = 'Thunderbird 缓存';    P = (Join-Path $env:LOCALAPPDATA 'Thunderbird\Profiles\*\cache2'); Checked = $false; Note = '只清缓存，不动邮件' },
        @{ N = 'Autodesk 安装文件';   P = (Join-Path $env:SystemDrive 'Autodesk'); Checked = $false; Note = '安装包解压目录，可能5-30GB' },
        @{ N = 'Autodesk 本地缓存';   P = (Join-Path $env:LOCALAPPDATA 'Autodesk\*\Cache'); Checked = $false; Note = 'CAD 缓存' },
        @{ N = 'Yandex 浏览器缓存';   P = (Join-Path $env:LOCALAPPDATA 'Yandex\YandexBrowser\User Data\*\Cache'); Checked = $false; Note = '不删书签密码' },
        @{ N = 'Firefox 启动缓存';    P = (Join-Path $env:LOCALAPPDATA 'Mozilla\Firefox\Profiles\*\startupCache'); Checked = $false; Note = '先关 Firefox' },
        @{ N = 'VS Code 工作区状态（数据目录）'; P = (Join-Path $env:APPDATA 'Code\User\workspaceStorage'); Checked = $false; Note = '数据目录·丢数据风险：项目布局重置，对话记录可能没了' },
        @{ N = 'WinGet 安装缓存';     P = (Join-Path $env:LOCALAPPDATA 'Temp\WinGet'); Checked = $false; Note = '软件安装包临时文件' },
        @{ N = '事件日志归档';        P = (Join-Path $env:SystemRoot 'System32\winevt\Logs'); Filter = 'Archive-*.evtx'; Checked = $false; Note = '旧事件日志归档，只删 Archive 开头的旧文件，需管理员；当前日志整项禁用不清' },
        @{ N = '安卓模拟器数据目录（非缓存）'; P = (Join-Path $env:USERPROFILE '.android\avd'); Checked = $false; Note = '数据目录·丢数据风险：模拟器镜像，删了模拟器没了' },
        @{ N = 'Chrome 着色器缓存';   P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\GrShaderCache'); Checked = $false; Note = '先关 Chrome；只清着色器缓存，不碰 Cookies/密码/书签' },
        @{ N = 'Chrome Dawn 缓存';    P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\DawnCache'); Checked = $false; Note = '先关 Chrome；可重新生成' },
        @{ N = 'Chrome 网页应用缓存'; P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\*\Service Worker\CacheStorage'); Checked = $false; Note = '先关 Chrome；网页离线缓存，清了网站要重新下载' },
        @{ N = 'Edge 着色器缓存';     P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\GrShaderCache'); Checked = $false; Note = '先关 Edge；不碰 Cookies/密码/书签' },
        @{ N = 'Edge Dawn 缓存';      P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\DawnCache'); Checked = $false; Note = '先关 Edge；可重新生成' },
        @{ N = 'Edge 网页应用缓存';   P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\Service Worker\CacheStorage'); Checked = $false; Note = '先关 Edge；网页离线缓存' },
        @{ N = 'Firefox 离线缓存';    P = (Join-Path $env:LOCALAPPDATA 'Mozilla\Firefox\Profiles\*\OfflineCache'); Checked = $false; Note = '先关 Firefox；不动 places.sqlite 书签历史与密码' },
        @{ N = '微信收藏表情（数据目录）'; P = (Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\CustomEmotion'); Checked = $false; Note = '数据目录·丢数据风险：收藏表情，删了表情包没了' },
        @{ N = '微信聊天图片（聊天文件）'; P = (Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Image'); Checked = $false; Note = '聊天文件·丢数据风险：删了聊天里图片显示已过期，Msg 聊天库永不碰' },
        @{ N = '微信聊天文件（聊天文件）'; P = (Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\File'); Checked = $false; Note = '聊天文件·丢数据风险：收发的文件原件，确认不要再勾' },
        @{ N = 'QQ 网页缓存';         P = (Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\AppWebCache'); Checked = $false; Note = '先关 QQ；不动 nt_data 聊天文件与 Msg 数据库' },
        @{ N = 'Steam 仓库缓存';      P = (Join-Path ${env:ProgramFiles(x86)} 'Steam\depotcache'); Checked = $false; Note = '先关 Steam；清了要重新下载清单' },
        @{ N = 'Epic 仓库缓存';       P = (Join-Path $env:PROGRAMDATA 'Epic\EpicGamesLauncher\Data\VaultCache'); Checked = $false; Note = '先关 Epic；清了要重新下载' },
        @{ N = '战网 Agent 缓存';     P = (Join-Path $env:ProgramData 'Battle.net\Agent\data\cache'); Checked = $false; Note = '先关战网；可重新生成' },
        @{ N = '微软商店缓存';        P = (Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsStore_*\LocalCache'); Checked = $false; Note = '商店缓存；清不掉就用系统 wsreset，别删整个 Packages' },
        @{ N = 'Deno 缓存';           P = (Join-Path $env:LOCALAPPDATA 'deno'); Checked = $false; Note = '开发缓存，删了重新下载依赖' },
        @{ N = 'VS Code 日志';        P = (Join-Path $env:APPDATA 'Code\logs'); Checked = $false; Note = '编辑器日志' },
        @{ N = '夸克浏览器缓存';      P = (Join-Path $env:LOCALAPPDATA 'Quark\User Data\*\Cache'); Checked = $true; Note = '先关夸克；不删书签/密码/历史/cms_config' },
        @{ N = '夸克代码缓存';        P = (Join-Path $env:LOCALAPPDATA 'Quark\User Data\*\Code Cache'); Checked = $true; Note = '先关夸克；可重新生成' },
        @{ N = '夸克 GPU缓存';        P = (Join-Path $env:LOCALAPPDATA 'Quark\User Data\*\GPUCache'); Checked = $false; Note = '先关夸克；可重新生成' },
        @{ N = 'UC浏览器缓存';        P = (Join-Path $env:LOCALAPPDATA 'UCBrowser\User Data\*\Cache'); Checked = $true; Note = '先关 UC；不删书签/密码/历史' },
        @{ N = 'UC 代码缓存';         P = (Join-Path $env:LOCALAPPDATA 'UCBrowser\User Data\*\Code Cache'); Checked = $true; Note = '先关 UC；可重新生成' },
        @{ N = '百度网盘纯缓存';      P = (Join-Path $env:LOCALAPPDATA 'baidu\BaiduNetdisk\cache'); Checked = $false; Note = '缩略图/播放缓冲，先关百度网盘；未完成任务可能要重下，不动同步数据库' },
        @{ N = 'WPS 本地缓存';        P = (Join-Path $env:LOCALAPPDATA 'Kingsoft\WPS Office\cache'); Checked = $false; Note = '先关 WPS 再清；不动云文档与恢复草稿' },
        @{ N = 'QQ音乐本地缓存';      P = (Join-Path $env:LOCALAPPDATA 'Tencent\QQMusic\Cache'); Checked = $false; Note = '歌曲流缓存，删了重新缓冲；不动下载目录' },
        @{ N = '网易云歌曲流缓存';    P = (Join-Path $env:LOCALAPPDATA 'NetEase\CloudMusic\Cache\Cache'); Checked = $false; Note = '只清歌曲流缓存这一层，删了重新缓冲；不动下载与歌单' },
        @{ N = 'JetBrains 日志';      P = (Join-Path $env:LOCALAPPDATA 'JetBrains\*\log'); Checked = $false; Note = 'IDE 日志，不动设置与索引' }
        @{ N = 'Brave 代码缓存';      P = (Join-Path $env:LOCALAPPDATA 'BraveSoftware\Brave-Browser\User Data\*\Code Cache'); Checked = $true; Note = '先关 Brave；不碰钱包/同步/Cookies' }
        @{ N = 'Brave GPU缓存';       P = (Join-Path $env:LOCALAPPDATA 'BraveSoftware\Brave-Browser\User Data\*\GPUCache'); Checked = $false; Note = '先关 Brave；可重新生成' }
        @{ N = 'Vivaldi 代码缓存';    P = (Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\*\Code Cache'); Checked = $true; Note = '先关 Vivaldi；不碰标签/笔记' }
        @{ N = 'Vivaldi GPU缓存';     P = (Join-Path $env:LOCALAPPDATA 'Vivaldi\User Data\*\GPUCache'); Checked = $false; Note = '先关 Vivaldi；可重新生成' }
        @{ N = 'Opera 代码缓存';      P = (Join-Path $env:LOCALAPPDATA 'Opera Software\Opera Stable\Code Cache'); Checked = $false; Note = '先关 Opera；不碰书签/密码/工作区' }
        @{ N = 'Opera GX 缓存';       P = (Join-Path $env:LOCALAPPDATA 'Opera Software\Opera GX Stable\Cache'); Checked = $true; Note = '先关 Opera GX；不碰标签/主题/Cookies' }
        @{ N = 'Opera GX 代码缓存';   P = (Join-Path $env:LOCALAPPDATA 'Opera Software\Opera GX Stable\Code Cache'); Checked = $false; Note = '先关 Opera GX；可重新生成' }
        @{ N = 'Arc 缓存';            P = (Join-Path $env:LOCALAPPDATA 'Packages\TheBrowserCompany.Arc_*\LocalCache\Local\Arc\User Data\*\Cache'); Checked = $false; Note = '先关 Arc 并先导出 Spaces/标签；只清缓存，不碰 StorableSidebar.json 侧边栏文件' }
        @{ N = 'Arc 代码缓存';        P = (Join-Path $env:LOCALAPPDATA 'Packages\TheBrowserCompany.Arc_*\LocalCache\Local\Arc\User Data\*\Code Cache'); Checked = $false; Note = '先关 Arc；可重新生成' }
        @{ N = 'Zen 缓存';            P = (Join-Path $env:LOCALAPPDATA 'zen\Profiles\*\cache2'); Checked = $true; Note = '先关 Zen；不碰 places.sqlite 书签历史与密码' }
        @{ N = 'Zen 启动缓存';        P = (Join-Path $env:LOCALAPPDATA 'zen\Profiles\*\startupCache'); Checked = $true; Note = '先关 Zen；可重新生成' }
        @{ N = 'Floorp 缓存';         P = (Join-Path $env:LOCALAPPDATA 'Floorp\Profiles\*\cache2'); Checked = $false; Note = '先关 Floorp；路径随版本可能不同，扫到才显示，不碰书签密码' }
        @{ N = 'Telegram 媒体缓存';   P = (Join-Path $env:APPDATA 'Telegram Desktop\tdata\user_data\media_cache'); Checked = $false; Note = '聊天视频/语音缓存，先关 Telegram；云端还在，tdata 本体永不碰' }
        @{ N = 'Telegram 表情缓存';   P = (Join-Path $env:APPDATA 'Telegram Desktop\tdata\emoji'); Checked = $false; Note = '先关 Telegram；表情会重新下载' }
        @{ N = 'Discord GPU缓存';     P = (Join-Path $env:APPDATA 'discord\GPUCache'); Checked = $true; Note = '先关 Discord；不碰登录态' }
        @{ N = 'Slack 代码缓存';      P = (Join-Path $env:APPDATA 'Slack\Code Cache'); Checked = $false; Note = '先关 Slack；不碰 Local Storage/IndexedDB' }
        @{ N = 'Slack GPU缓存';       P = (Join-Path $env:APPDATA 'Slack\GPUCache'); Checked = $false; Note = '先关 Slack；可重新生成' }
        @{ N = '腾讯会议日志';        P = (Join-Path $env:APPDATA 'Tencent\WeMeet\Global\Logs'); Checked = $false; Note = '会议日志，先关腾讯会议；不动录制文件与登录信息' }
        @{ N = '腾讯文档缓存';        P = (Join-Path $env:APPDATA 'TDAppDesktop\Cache'); Checked = $false; Note = '先关腾讯文档；只清缓存子目录，不碰离线文档/登录态' }
        @{ N = '腾讯文档代码缓存';    P = (Join-Path $env:APPDATA 'TDAppDesktop\Code Cache'); Checked = $false; Note = '先关腾讯文档；可重新生成' }
        @{ N = '石墨缓存';            P = (Join-Path $env:APPDATA 'com.shimo.desktop.main\Cache'); Checked = $false; Note = '先关石墨；只清缓存子目录，不碰离线文档/登录态' }
        @{ N = '石墨代码缓存';        P = (Join-Path $env:APPDATA 'com.shimo.desktop.main\Code Cache'); Checked = $false; Note = '先关石墨；可重新生成' }
        @{ N = '语雀缓存';            P = (Join-Path $env:APPDATA 'yuque-desktop\Cache'); Checked = $false; Note = '先关语雀；只清缓存子目录，不碰离线文档/登录态' }
        @{ N = '语雀代码缓存';        P = (Join-Path $env:APPDATA 'yuque-desktop\Code Cache'); Checked = $false; Note = '先关语雀；可重新生成' }
        @{ N = '语雀更新缓存';        P = (Join-Path $env:LOCALAPPDATA 'yuque-desktop-updater'); Checked = $false; Note = '更新包缓存，可能有待装更新，确认后再勾' }
        @{ N = '夸克网盘缓存';        P = (Join-Path $env:APPDATA 'quark-cloud-drive\Cache'); Checked = $false; Note = '先关夸克网盘；不动下载/同步目录与登录态' }
        @{ N = '夸克网盘代码缓存';    P = (Join-Path $env:APPDATA 'quark-cloud-drive\Code Cache'); Checked = $false; Note = '先关夸克网盘；可重新生成' }
        @{ N = '夸克视频缓存';        P = (Join-Path $env:APPDATA 'Quark\Cache\videoCache'); Checked = $false; Note = '网盘播放器视频缓存，可能几十GB，先关夸克；不动下载文件' }
        @{ N = '123云盘日志';         P = (Join-Path $env:APPDATA '123pan\log'); Filter = '*.log'; Checked = $false; Note = '只清日志文件，先关123云盘；不动任务与登录态' }
        @{ N = '阿里云盘缓存2';       P = (Join-Path $env:LOCALAPPDATA 'Alibaba\AliyunDrive\Cache'); Checked = $false; Note = '先关阿里云盘；只清缓存子目录，不动下载/同步目录' }
        @{ N = 'VLC 封面缓存';        P = (Join-Path $env:APPDATA 'vlc\art\artistalbum'); Checked = $false; Note = '专辑封面缓存，不动 vlcrc 配置与播放历史' }
        @{ N = 'VLC 插件缓存';        P = (Join-Path $env:APPDATA 'vlc'); Filter = '*.cache-3'; Checked = $false; Note = '只清插件缓存文件，不动配置' }
        @{ N = '米哈游启动器网页缓存'; P = (Join-Path $env:LOCALAPPDATA 'HoYoverse\*\cache\QtWebEngine\Default\Cache'); Checked = $false; Note = '先关启动器/游戏；只清网页缓存，不碰游戏本体/存档/登录态' }
        @{ N = 'Canva 缓存';          P = (Join-Path $env:APPDATA 'Canva\Cache'); Checked = $false; Note = '先关 Canva；不动设计稿' }
        @{ N = 'Figma 代码缓存';      P = (Join-Path $env:APPDATA 'Figma\Code Cache'); Checked = $false; Note = '先关 Figma；不动设计稿' }
        @{ N = 'Photoshop 暂存临时文件'; P = $env:TEMP; Filter = 'Photoshop Temp*'; Checked = $false; Note = '暂存盘残留：务必先关 Photoshop 并确认工程已保存，崩溃恢复可能用到' }
        @{ N = 'Copilot 缓存';        P = (Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.Copilot_*\TempState'); Checked = $false; Note = '先关 Copilot；只清 TempState 临时区，LocalCache/LocalState 可能含令牌与会话永不碰' }
        @{ N = 'Widgets 小组件缓存';  P = (Join-Path $env:LOCALAPPDATA 'Packages\MicrosoftWindows.Client.WebExperience_*\TempState'); Checked = $false; Note = '只清 TempState 临时区；LocalCache/LocalState 含小组件状态不碰' }
        @{ N = 'Unity Hub 缓存';      P = (Join-Path $env:APPDATA 'UnityHub\Cache'); Checked = $false; Note = '先完全退出 Unity Hub；不动项目列表/许可证/Cookies' }
        @{ N = 'Unity Hub 代码缓存';  P = (Join-Path $env:APPDATA 'UnityHub\Code Cache'); Checked = $false; Note = '先完全退出 Unity Hub；可重新生成' }
        @{ N = 'Unity Hub GPU缓存';   P = (Join-Path $env:APPDATA 'UnityHub\GPUCache'); Checked = $false; Note = '先完全退出 Unity Hub；可重新生成' }
        @{ N = 'Godot 编辑器缓存';    P = (Join-Path $env:TEMP 'Godot'); Checked = $false; Note = '先关 Godot；不动 Roaming 设置/导出模板/游戏存档' }
        @{ N = 'Godot 本地缓存';      P = (Join-Path $env:LOCALAPPDATA 'Godot'); Checked = $false; Note = '版本路径不一，扫到才显示；先关 Godot' }
        @{ N = 'OBS 浏览器源缓存';    P = (Join-Path $env:APPDATA 'obs-studio\plugin_config\obs-browser\Cache'); Checked = $false; Note = '先关 OBS；不动场景/配置/录制文件' }
        @{ N = 'Cargo 解包缓存';      P = (Join-Path $env:USERPROFILE '.cargo\registry\src'); Checked = $false; Note = '可从本地 .crate 恢复；不动 bin/config/credentials' }
        @{ N = 'Cargo git检出缓存';   P = (Join-Path $env:USERPROFILE '.cargo\git\checkouts'); Checked = $false; Note = '可从本地仓库恢复；不动凭据' }
        @{ N = 'NuGet 插件缓存';      P = (Join-Path $env:LOCALAPPDATA 'NuGet\plugins-cache'); Checked = $false; Note = '纯缓存；不动全局包本体' }
        @{ N = '战网本地缓存';        P = (Join-Path $env:LOCALAPPDATA 'Battle.net\Cache'); Checked = $false; Note = '先关战网与 Agent；不动游戏安装登记' }
        @{ N = '坚果云日志';          P = (Join-Path $env:APPDATA 'Nutstore\Logs'); Checked = $false; Note = '只清日志；同步目录与账号数据库永不碰' }
        @{ N = 'Cherry Studio 缓存'; P = (Join-Path $env:APPDATA 'CherryStudio\Cache'); Checked = $false; Note = 'AI客户端缓存，先关软件；不动对话记录' }
        @{ N = 'Chatbox 缓存';       P = (Join-Path $env:APPDATA 'xyz.chatboxapp.app\Cache'); Checked = $false; Note = 'AI客户端缓存，先关软件；不动对话记录' }
        @{ N = 'Kimi 缓存';          P = (Join-Path $env:APPDATA 'Kimi\Cache'); Checked = $false; Note = 'AI客户端缓存，先关软件；不动对话记录' }
        @{ N = 'Poe 缓存';           P = (Join-Path $env:APPDATA 'Poe\Cache'); Checked = $false; Note = 'AI客户端缓存，先关软件；不动对话记录' }
        @{ N = 'Grammarly 缓存';     P = (Join-Path $env:APPDATA 'Grammarly\Cache'); Checked = $false; Note = '先关 Grammarly；不动文档' }
        @{ N = 'Perplexity 缓存';    P = (Join-Path $env:LOCALAPPDATA 'Perplexity\Cache'); Checked = $false; Note = 'AI客户端缓存，先关软件' }
        @{ N = 'Docker Desktop 日志'; P = (Join-Path $env:LOCALAPPDATA 'Docker\log'); Checked = $false; Note = '只清日志；镜像/容器/卷数据永不碰' }
        @{ N = 'Snipaste 缓存';      P = (Join-Path $env:APPDATA 'Snipaste\cache'); Checked = $false; Note = '先关 Snipaste；不动贴图历史' }
        @{ N = 'NVIDIA Broadcast 缓存'; P = (Join-Path $env:LOCALAPPDATA 'NVIDIA Corporation\NVIDIA Broadcast\Cache'); Checked = $false; Note = '先关 Broadcast；可重新生成' }
        @{ N = 'Panther 新系统安装日志'; P = (Join-Path $env:SystemRoot 'Panther\NewOs\Panther'); Checked = $false; Note = '系统升级日志，排查升级失败时别清' }
        @{ N = 'Photoshop 暂存根目录残留'; P = ($env:SystemDrive + '\'); Filter = 'Photoshop Temp*'; Checked = $false; Note = '系统盘根目录暂存残留：务必先关 Photoshop 并确认工程已保存' }
    )
    $seen = @{}
    $total = [long]0; $count = 0
    $script:CancelScan = $false
    $targetIndex = 0
    foreach ($t in $targets) {
        if ($script:CancelScan) { break }
        $targetIndex++
        Set-Status "正在扫描缓存垃圾（$targetIndex/$($targets.Count)）：$($t.N)……"
        if (-not $t.P) { continue }
        $paths = @()
        if ($t.P -like '*`**') {
            $paths = @(Get-Item -Path $t.P -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })
        } elseif (Test-Path -LiteralPath $t.P) {
            $paths = @($t.P)
        }
        foreach ($p in $paths) {
            $key = ($p + '|' + [string]$t.Filter).ToLowerInvariant()
            if ($seen.ContainsKey($key)) { continue }
            $seen[$key] = $true
            $size = Get-PathSize $p $t.Filter
            if ($size -le 0) { continue }
            $action = if (Test-DangerousPath $p) { 'None' } elseif ($t.Filter) { 'CacheFiles' } elseif ($p -like '*\System32\winevt\Logs') { 'None' } else { 'CacheFolder' }
            Add-Row '缓存垃圾' "$($t.N)  —  $p" $p $size $t.Note ([bool]$t.Checked -and $action -ne 'None') $action ([string]$t.Filter)
            $total += $size; $count++
        }
    }

    # 通用应用缓存: AppData 两层深, 厂商\软件\Cache 也挖得到
    Set-Status '正在扫各软件自带的缓存……'
    $skipApps = @('packages','temp')
    $cacheSubNames = @('Cache','Code Cache','GPUCache','CachedData','cache','Temp','tmp','Logs','logs',
                       'CrashDumps','dumps','Crashpad','DawnCache','ShaderCache','Media Cache')  # v38/v41: 不扫 Local Storage\leveldb / blob_storage / Service Worker离线缓存, 那是登录态、应用状态与离线文档
    foreach ($baseDir in @($env:APPDATA, $env:LOCALAPPDATA)) {
        foreach ($app in (Get-ChildItem -LiteralPath $baseDir -Directory -Force -ErrorAction SilentlyContinue)) {
            if ($script:CancelScan) { break }
            if ($skipApps -contains $app.Name.ToLowerInvariant()) { continue }
            Set-Status "正在扫各软件自带的缓存：$($app.Name)……"
            $appDirs = @($app)
            $appDirs += @(Get-ChildItem -LiteralPath $app.FullName -Directory -Force -ErrorAction SilentlyContinue |
                          Where-Object { $cacheSubNames -notcontains $_.Name })
            foreach ($appDir in $appDirs) {
                if ($script:CancelScan) { break }
                foreach ($subName in $cacheSubNames) {
                    $cp = Join-Path $appDir.FullName $subName
                    if (-not (Test-Path -LiteralPath $cp)) { continue }
                    # v41: 通用扫描不许把硬拦截目录(LarkShell/Recall/WXWork/登录态等)里的缓存子目录报成可删项
                    if (Test-DangerousPath $cp) { continue }
                    if (Test-IsReparsePoint $cp) { continue }
                    $key = $cp.ToLowerInvariant()
                    if ($seen.ContainsKey($key)) { continue }
                    $seen[$key] = $true
                    $size = Get-PathSize $cp $null
                    $isLog = ($subName -in @('Logs','logs','CrashDumps','dumps','Crashpad'))
                    if ($isLog -and $size -lt 10MB) { continue }
                    if (-not $isLog -and $size -lt 512KB) { continue }
                    $dispName = if ($appDir -eq $app) { $app.Name } else { "$($app.Name)\$($appDir.Name)" }
                    Add-Row '缓存垃圾' "$dispName $subName  —  $cp" $cp $size '软件自带缓存/日志，确认后再勾' $false 'CacheFolder' ''
                    $total += $size; $count++
                }
            }
        }
    }
    # 大户占用提示: 只报大小不删, 删了会丢数据
    foreach ($big in @(
        @{ N = '雷电模拟器数据'; P = (Join-Path $env:SystemDrive 'LDPlayer\vms') },
        @{ N = '夜神模拟器数据'; P = (Join-Path $env:LOCALAPPDATA 'Nox') },
        @{ N = 'BlueStacks 数据'; P = (Join-Path $env:ProgramData 'BlueStacks_nxt') },
        @{ N = 'MuMu 模拟器数据'; P = (Join-Path $env:ProgramFiles 'Netease\MuMuPlayer-12.0\vms') },
        @{ N = 'VMware 虚拟机'; P = (Join-Path $env:USERPROFILE 'Documents\Virtual Machines') },
        @{ N = 'VirtualBox 虚拟机'; P = (Join-Path $env:USERPROFILE 'VirtualBox VMs') },
        @{ N = 'Outlook 数据文件'; P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Outlook') },
        @{ N = '百度网盘下载目录'; P = (Join-Path $env:USERPROFILE 'Documents\BaiduNetdiskDownload') },
        @{ N = '百度网盘同步空间'; P = (Join-Path $env:USERPROFILE 'BaiduNetdiskWorkspace') },
        @{ N = '阿里云盘下载目录'; P = (Join-Path $env:USERPROFILE 'Documents\AliyunDrive') },
        @{ N = '迅雷下载目录'; P = (Join-Path $env:USERPROFILE 'Downloads\迅雷下载') },
        @{ N = '游戏录制 Captures'; P = (Join-Path $env:USERPROFILE 'Videos\Captures') },
        @{ N = '屏幕录制'; P = (Join-Path $env:USERPROFILE 'Videos\Screen Recordings') },
        @{ N = '截图文件夹'; P = (Join-Path $env:USERPROFILE 'Pictures\Screenshots') },
        @{ N = '游戏存档 Saved Games'; P = (Join-Path $env:USERPROFILE 'Saved Games') },
        @{ N = 'Docker 虚拟磁盘'; P = (Join-Path $env:LOCALAPPDATA 'Docker\wsl\data') },
        @{ N = '飞书 LarkShell 数据'; P = (Join-Path $env:APPDATA 'LarkShell') },
        @{ N = 'Windows Recall 快照库'; P = (Join-Path $env:LOCALAPPDATA 'CoreAIPlatform.00') },
        @{ N = '哔哩哔哩离线下载'; P = (Join-Path $env:USERPROFILE 'Videos\bilibili') },
        @{ N = '钉钉接收文件'; P = (Join-Path $env:USERPROFILE 'Documents\DingTalk') },
        @{ N = '企业微信聊天文件'; P = (Join-Path $env:USERPROFILE 'Documents\WXWork') },
        @{ N = '下载文件夹'; P = (Join-Path $env:USERPROFILE 'Downloads') },
        @{ N = '腾讯会议录制文件'; P = (Join-Path $env:USERPROFILE 'Documents\TencentMeeting') },
        @{ N = 'IDM 未完成下载分片'; P = (Join-Path $env:APPDATA 'IDM\DwnlData') },
        @{ N = 'Telegram 本地数据 tdata'; P = (Join-Path $env:APPDATA 'Telegram Desktop\tdata') },
        @{ N = 'OneDrive 同步目录'; P = (Join-Path $env:USERPROFILE 'OneDrive') },
        @{ N = 'Wallpaper Engine 壁纸'; P = (Join-Path ${env:ProgramFiles(x86)} 'Steam\steamapps\workshop\content\431960') }
    )) {
        if (Test-Path -LiteralPath $big.P) {
            $bsize = Get-PathSize $big.P $null
            if ($bsize -gt 1GB) {
                Add-Row '大户提示' "$($big.N)  —  $($big.P)" $big.P $bsize '占用大户，只提示不删：不用了去软件里删实例/压缩，或搬到其它盘' $false 'None' ''
                $count++
            }
        }
    }
    # 隐私痕迹: MUICache/UserAssist/RecentDocs(默认不勾)
    foreach ($priv in @(
        @{ N = 'MUICache 程序名记录'; K = 'HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\MuiCache' },
        @{ N = 'UserAssist 运行记录'; K = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist' },
        @{ N = 'RecentDocs 最近文档记录'; K = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs' },
        @{ N = 'RunMRU 运行框记录'; K = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU' }
    )) {
        if (Test-Path -LiteralPath $priv.K) {
            Add-Row '隐私痕迹' "$($priv.N)  —  $($priv.K)" '' 0 '隐私痕迹，删了不影响使用，开始菜单常用列表可能重置' $false 'Registry' $priv.K
            $count++
        }
    }
    # 下载目录旧安装包: 超过 180 天的 exe/msi/zip 大文件提示
    try {
        $dlDir = Join-Path $env:USERPROFILE 'Downloads'
        foreach ($f in (Get-ChildItem -LiteralPath $dlDir -File -Force -ErrorAction SilentlyContinue |
                        Where-Object { $_.Extension -in @('.exe','.msi','.zip','.rar','.7z','.iso') -and
                                       $_.Length -gt 50MB -and $_.LastWriteTime -lt (Get-Date).AddDays(-180) })) {
            Add-Row '旧安装包' "$($f.Name)  —  $($f.FullName)" $dlDir ([long]$f.Length) '下载目录放了半年以上的大安装包/压缩包，确认不用再删' $false 'CacheFiles' $f.Name
            $total += [long]$f.Length; $count++
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # v40 重复文件只提示: 下载目录同大小同类型只报数量大小, 绝不自动删
    try {
        $dlDir2 = Join-Path $env:USERPROFILE 'Downloads'
        $dlFiles = @(Get-ChildItem -LiteralPath $dlDir2 -File -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 10MB })
        $dupGroups = @($dlFiles | Group-Object { $_.Length.ToString() + '|' + $_.Extension.ToLowerInvariant() } | Where-Object { $_.Count -gt 1 })
        if ($dupGroups.Count -gt 0) {
            $dupSize = [long]0; $dupCount = 0
            foreach ($g in $dupGroups) { $dupCount += ($g.Count - 1); $dupSize += [long]$g.Group[0].Length * ($g.Count - 1) }
            Add-Row '大户提示' "下载目录疑似重复大文件 $dupCount 个  —  $dlDir2" $dlDir2 $dupSize '只提示不删：同大小同类型可能是副本，也可能是不同文件，自己核对后再删' $false 'None' ''
            $count++
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # 回收站
    try {
        $shell = New-Object -ComObject Shell.Application
        $bin = $shell.Namespace(0xA)
        $binSize = [long]0
        foreach ($i in $bin.Items()) { $binSize += [long]$i.Size }
        if ($binSize -gt 0) {
            Add-Row '回收站' '回收站（清空后不可恢复）' '' $binSize '默认不勾选，确认里面没重要文件再清' $false 'RecycleBin' ''
            $total += $binSize; $count++
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    $hiber = Join-Path $env:SystemDrive 'hiberfil.sys'
    if (Test-Path -LiteralPath $hiber) {
        $hsize = (Get-Item -LiteralPath $hiber -Force -ErrorAction SilentlyContinue).Length
        if ($hsize -gt 0) {
            Add-Row '系统占用' '休眠文件 hiberfil.sys' $hiber ([long]$hsize) '勾选清理=关闭休眠，会失去快速启动' $false 'HibernateOff' ''
        }
    }
    foreach ($sysFile in @('pagefile.sys','swapfile.sys')) {
        $sf = Join-Path $env:SystemDrive $sysFile
        if (Test-Path -LiteralPath $sf) {
            $ssize = (Get-Item -LiteralPath $sf -Force -ErrorAction SilentlyContinue).Length
            if ($ssize -gt 0) {
                Add-Row '系统占用' $sysFile $sf ([long]$ssize) '虚拟内存，不能直接删，别动' $false 'None' ''
            }
        }
    }
    Set-Status '正在统计系统占用（驱动仓库/还原点/Steam 库）……'
    $driverStore = Join-Path $env:SystemRoot 'System32\DriverStore\FileRepository'
    if (Test-Path -LiteralPath $driverStore) {
        Add-Row '系统占用' '驱动仓库 DriverStore' $driverStore (Get-PathSize $driverStore $null) '旧驱动包用「系统磁盘清理」清，别手删' $false 'None' ''
    }
    if (Test-IsAdmin) {
        try {
            $vss = & vssadmin.exe list shadowstorage 2>$null | Out-String
            if ($vss -match '(?i)(Used Shadow Copy Storage space|已用卷影副本存储空间)[^0-9]*([0-9.]+)\s*(GB|MB|KB)') {
                $num = [double]$Matches[2]
                $mult = switch ($Matches[3].ToUpper()) { 'GB' { 1GB } 'MB' { 1MB } default { 1KB } }
                Add-Row '系统占用' '系统还原点' (Join-Path $env:SystemDrive 'System Volume Information') ([long]($num * $mult)) '在系统保护设置里删旧还原点' $false 'None' ''
            }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    }
    # Steam 所有游戏库的着色器/下载缓存
    try {
        $steamPath = (Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam' -Name SteamPath -ErrorAction SilentlyContinue).SteamPath
        $libraries = @()
        if ($steamPath) {
            $libraries += $steamPath
            $vdf = Join-Path $steamPath 'steamapps\libraryfolders.vdf'
            if (Test-Path -LiteralPath $vdf) {
                foreach ($m in [regex]::Matches((Get-Content -LiteralPath $vdf -Raw), '"path"\s+"([^"]+)"')) {
                    $libraries += ($m.Groups[1].Value -replace '\\\\', '\')
                }
            }
        }
        foreach ($lib in ($libraries | Select-Object -Unique)) {
            foreach ($sub in @('steamapps\shadercache','steamapps\downloading','steamapps\temp')) {
                $sp = Join-Path $lib $sub
                if (Test-Path -LiteralPath $sp) {
                    $ssize2 = Get-PathSize $sp $null
                    if ($ssize2 -gt 0) {
                        Add-Row '缓存垃圾' "Steam 游戏库 $sub — $sp" $sp $ssize2 '先关 Steam；着色器清了游戏要重新编译' $false 'CacheFolder' ''
                    }
                }
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    Set-ScanButtons $true
    Set-Status ("缓存扫描完成：共 {0} 项，约 {1}。已勾选的是可安全清理的，点「删除已勾选」即可。" -f $count, (Format-Size $total))
}

# ---------- 卸载残留扫描 ----------
function Add-Token($list, [string]$text) {
    if (-not $text) { return }
    $n = Normalize-Text $text
    if ($n.Length -ge 3) { $list.Add($n) }
    foreach ($w in ($text -split '[^A-Za-z0-9\u4e00-\u9fff]+')) {
        $wn = Normalize-Text $w
        if ($wn.Length -ge 4) { $list.Add($wn) }
    }
    # 驼峰拆词: WeChatHelper -> wechat / helper
    foreach ($w in [regex]::Split($text, '(?<=[a-z])(?=[A-Z])')) {
        $wn = Normalize-Text $w
        if ($wn.Length -ge 4) { $list.Add($wn) }
    }
}

# 已安装程序强证据清单: 卸载注册表 + 商店应用 + 快捷方式 + Scoop/Chocolatey。v53: 进程/服务/计划任务降为弱证据(残留服务/任务不能反过来洗白残留文件夹)
$script:CachedTokens = $null
$script:CachedWeakTokens = $null
function Get-InstalledTokens {
    if ($script:CachedTokens) { return $script:CachedTokens }
    $tokens = New-Object System.Collections.Generic.List[string]
    $keys = @(
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    foreach ($k in $keys) {
        foreach ($app in (Get-ItemProperty -Path $k -ErrorAction SilentlyContinue)) {
            Add-Token $tokens ([string]$app.DisplayName)
            Add-Token $tokens ([string]$app.Publisher)
            if ($app.InstallLocation) {
                Add-Token $tokens (Split-Path ([string]$app.InstallLocation).TrimEnd('\') -Leaf)
            }
            if ($app.DisplayIcon) {
                Add-Token $tokens ([IO.Path]::GetFileNameWithoutExtension(([string]$app.DisplayIcon -split ',')[0].Trim(' ', '"')))
            }
        }
    }
    try {
        foreach ($pkg in (Get-AppxPackage -ErrorAction SilentlyContinue)) {
            Add-Token $tokens $pkg.Name
            Add-Token $tokens $pkg.PublisherDisplayName
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # v53: 进程/服务/计划任务不在强证据里, 见 Get-WeakTokens
    # 开始菜单/桌面快捷方式名: 装了但没注册卸载项的便携软件也算在用
    foreach ($lr in @((Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
                      (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs'),
                      (Join-Path $env:USERPROFILE 'Desktop'))) {
        foreach ($lnk in (Get-ChildItem -LiteralPath $lr -Filter '*.lnk' -Recurse -Attributes !ReparsePoint -File -Force -ErrorAction SilentlyContinue)) {
            Add-Token $tokens ([IO.Path]::GetFileNameWithoutExtension($lnk.Name))
        }
    }
    # Scoop/Chocolatey 装的软件也算已安装, 别误判残留
    foreach ($pkgRoot in @((Join-Path $env:USERPROFILE 'scoop\apps'), (Join-Path $env:ProgramData 'chocolatey\lib'))) {
        foreach ($pkgDir in (Get-ChildItem -LiteralPath $pkgRoot -Directory -Force -ErrorAction SilentlyContinue)) {
            Add-Token $tokens $pkgDir.Name
        }
    }
    $script:CachedTokens = $tokens
    return $tokens
}

# 弱证据: 正在运行的进程/服务/计划任务名。只用来在说明里提示,不单独洗白文件夹
function Get-WeakTokens {
    if ($script:CachedWeakTokens) { return $script:CachedWeakTokens }
    $tokens = New-Object System.Collections.Generic.List[string]
    # v68: 进程/服务/计划任务走共享缓存共用; 服务改 Get-Service(原 Win32_Service CIM 全量最慢一档)
    try { foreach ($proc in @(Get-CachedProcesses 20)) { Add-Token $tokens $proc.ProcessName } } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    try { foreach ($svc in @(Get-CachedServices 45)) { Add-Token $tokens $svc.Name; Add-Token $tokens $svc.DisplayName } } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    try {
        foreach ($task in @(Get-CachedScheduledTasks 45)) {
            Add-Token $tokens $task.TaskName
            foreach ($exe in @($task.Execute | ForEach-Object { $_ })) { if ($exe) { Add-Token $tokens ([IO.Path]::GetFileNameWithoutExtension([string]$exe)) } }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    $script:CachedWeakTokens = $tokens
    return $tokens
}
function Test-NameMatchesInstalled([string]$name, $tokens) {
    $norm = Normalize-Text $name
    if ($norm.Length -lt 3) { return $true }
    foreach ($t in $tokens) {
        if ($t -eq $norm) { return $true }
        # v53 子串收紧: 短词不互相洗白(如 clean/follow 这类通用词), 至少5字才许包含匹配
        if ($norm.Length -ge 5 -and $t.Contains($norm)) { return $true }
        if ($t.Length -ge 5 -and $norm.Contains($t)) { return $true }
    }
    return $false
}
# v53 已知残留名单: 清理大师/加速器等常见卸载残留。对应程序未装(强证据无精确命中)就直接列中置信
function Get-KnownResidueInfo([string]$nameLower, $strongTokens) {
    $known = @(
        @{ Pat = '^diskcleanmaster(sdk)?$'; Keys = @('diskcleanmaster'); Label = '清理大师残留' },
        @{ Pat = '^diskcleanup$'; Keys = @('diskcleanup'); Label = '清理大师残留' },
        @{ Pat = '^pccleanfixmasterlz$'; Keys = @('pccleanfixmasterlz'); Label = '清理大师残留' },
        @{ Pat = '^xunyou'; Keys = @('xunyou','迅游'); Label = '迅游加速器残留' },
        @{ Pat = '^leigod'; Keys = @('leigod','雷神'); Label = '雷神加速器残留' },
        @{ Pat = '^com\.follow$'; Keys = @('follow'); Label = 'Follow 残留' }
    )
    foreach ($k in $known) {
        if ($nameLower -match $k.Pat) {
            foreach ($key in $k.Keys) { if ($strongTokens -contains $key) { return $null } }
            return $k.Label
        }
    }
    return $null
}

function Scan-Residue {
    Set-ScanButtons $false
    $script:SizeCache = @{}
    $script:CachedTokens = $null  # 每次重扫刷新已装清单, 避免刚装/卸的软件用旧词表
    $script:CachedWeakTokens = $null
    $script:CancelScan = $false
    Remove-RowsByType @('卸载残留', '注册表残留', '失效快捷方式', '开机启动残留', '计划任务残留', '服务残留', '防火墙残留', '右键菜单残留', 'COM组件残留', '文件关联残留', 'MSI孤儿包', '旧驱动包', '环境变量残留', '字体残留', 'Prefetch残留', '幽灵设备', '劫持残留', '失效链接', '空文件夹', '图标残留', '扩展组件残留')
    Set-Status '正在读取已安装程序列表……'
    $tokens = Get-InstalledTokens
    $weakTokens = Get-WeakTokens

    # 拯救者 Y9000P 驱动/厂商目录白名单: 永不列为残留
    $whitelist = @('microsoft','windows','lenovo','legion','intel','nvidia','amd','realtek',
                   'nahimic','dolby','synaptics','elan','killer','mediatek','qualcomm','broadcom',
                   'packages','temp','cache','crashdumps','d3dscache','google','mozilla',
                   'common files','windowsapps','system volume information','$recycle.bin',
                   'program files','program files (x86)','appdata','local','roaming','start menu',
                   'desktop','documents','downloads','pictures','music','videos','onedrive',
                   'windows defender','windows kits','dotnet','microsoft.net','visual studio',
                   'directx','openal','vulkan','steam','epic games','riot games','battle.net',
                   'ubisoft','gog.com','rockstar games','mihoyo','hoyoverse','tencent','netease',
                   'bilibili','bytedance','alibaba','baidu','kingsoft','wps','adobe','autodesk',
                   'jetbrains','docker','vmware','virtualbox','oracle',
                   'java','python','nodejs','github','obs-studio','vlc','potplayer','telegram desktop',
                   'discord','spotify','zoom','slack','notion','obsidian','foxit','everything','powertoys',
                   'recent','sendto','cookies','nethood','printhood','ansel','inetpub','lxwp',
                   'application data','local settings','my documents','开始菜单','「开始」菜单',
                   '照片','图片','资料','文档','备份','存档','视频','音乐','下载','工作','学习','个人','家庭','重要','游戏存档','saved games')
    $roots = @(
        @{ Label = 'AppData\Roaming';   P = $env:APPDATA },
        @{ Label = 'AppData\Local';     P = $env:LOCALAPPDATA },
        @{ Label = 'AppData\LocalLow';  P = (Join-Path $env:USERPROFILE 'AppData\LocalLow') },
        @{ Label = 'ProgramData';       P = $env:ProgramData },
        @{ Label = 'Program Files';     P = $env:ProgramFiles },
        @{ Label = 'Program Files (x86)'; P = ${env:ProgramFiles(x86)} },
        @{ Label = '用户目录隐藏文件夹'; P = $env:USERPROFILE },
        @{ Label = 'Public';            P = $env:PUBLIC },
        @{ Label = '系统盘根目录';       P = $env:SystemDrive + '\' },
        @{ Label = 'VirtualStore';      P = (Join-Path $env:LOCALAPPDATA 'VirtualStore') },
        @{ Label = '开始菜单程序';       P = (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs') },
        @{ Label = '开始菜单程序(公共)'; P = (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs') },
        @{ Label = 'Scoop 应用';        P = (Join-Path $env:USERPROFILE 'scoop\apps') },
        @{ Label = 'Chocolatey 包';     P = (Join-Path $env:ProgramData 'chocolatey\lib') },
        @{ Label = 'My Games 存档';     P = (Join-Path $env:USERPROFILE 'Documents\My Games') }
    )
    foreach ($drv in (Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
        if ($drv.Root -and $drv.Root -ne $env:SystemDrive + '\') {
            $roots += @{ Label = "其它盘 $($drv.Root)"; P = $drv.Root }
        }
    }
    $found = New-Object System.Collections.Generic.List[object]
    $candidates = New-Object System.Collections.Generic.List[object]
    foreach ($root in $roots) {
        if (-not $root.P -or -not (Test-Path -LiteralPath $root.P)) { continue }
        Set-Status "正在推测残留：$($root.Label) ……"
        foreach ($dir in (Get-ChildItem -LiteralPath $root.P -Directory -Force -ErrorAction SilentlyContinue)) {
            if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
            $nameLower = $dir.Name.ToLowerInvariant()
            $knownLabel = Get-KnownResidueInfo $nameLower $tokens
            if ($knownLabel) {
                $candidates.Add(@{ Dir = $dir; RootLabel = $root.Label; Known = $knownLabel; Weak = (Test-NameMatchesInstalled $dir.Name $weakTokens); Why = "已知残留名单（$knownLabel），对应程序未安装" })
                continue
            }
            # v53: 厂商大户父目录不整跳过, 子目录逐个判(旧版白名单直接 continue, 子目录残留全漏)
            $vendorParents = @('tencent','bytedance','netease','bilibili','alibaba','baidu','kingsoft','adobe','autodesk','google','mozilla','steam','epic games','riot games','ubisoft','mihoyo','hoyoverse')
            if ($vendorParents -contains $nameLower) {
                if ($root.Label -notlike '*根目录*' -and $root.Label -ne '用户目录隐藏文件夹') {
                    foreach ($sub in (Get-ChildItem -LiteralPath $dir.FullName -Directory -Force -ErrorAction SilentlyContinue)) {
                        if ($whitelist -contains $sub.Name.ToLowerInvariant()) { continue }
                        $subKnown = Get-KnownResidueInfo $sub.Name.ToLowerInvariant() $tokens
                        if ($subKnown) {
                            $candidates.Add(@{ Dir = $sub; RootLabel = $root.Label; Known = $subKnown; Weak = $false; Why = "已知残留名单（$subKnown），对应程序未安装" })
                        } elseif (-not (Test-NameMatchesInstalled $sub.Name $tokens)) {
                            $candidates.Add(@{ Dir = $sub; RootLabel = $root.Label; Weak = (Test-NameMatchesInstalled $sub.Name $weakTokens); Why = "厂商 $($dir.Name) 还在，但这个子目录对不上任何已装程序" })
                        }
                    }
                }
                continue
            }
            if ($whitelist -contains $nameLower) { continue }
            $skip = $false
            foreach ($w in $whitelist) {
                # v53 子串误杀收紧: 只许长白名单词作前缀(如 microsoft*), 不再 Contains 全段匹配
                if ($w.Length -ge 8 -and $nameLower.StartsWith($w)) { $skip = $true; break }
            }
            if ($skip) { continue }
            if (Test-NameMatchesInstalled $dir.Name $tokens) {
                # 父目录是已装厂商/程序时, 再往深一层看子目录: 厂商还在, 某个旧产品可能已卸
                if ($root.Label -notlike '*根目录*' -and $root.Label -ne '用户目录隐藏文件夹') {
                    foreach ($sub in (Get-ChildItem -LiteralPath $dir.FullName -Directory -Force -ErrorAction SilentlyContinue)) {
                        if ($whitelist -contains $sub.Name.ToLowerInvariant()) { continue }
                        if (-not (Test-NameMatchesInstalled $sub.Name $tokens)) {
                            $candidates.Add(@{ Dir = $sub; RootLabel = $root.Label; Weak = (Test-NameMatchesInstalled $sub.Name $weakTokens); Why = "厂商 $($dir.Name) 还在，但这个子目录对不上任何已装程序" })
                        }
                    }
                }
                continue
            }
            $candidates.Add(@{ Dir = $dir; RootLabel = $root.Label; Weak = (Test-NameMatchesInstalled $dir.Name $weakTokens); Why = '对不上任何已装程序/快捷方式' })
        }
    }
    foreach ($cand in $candidates) {
        Pump-UI
        if ($script:CancelScan) { break }
        $dir = $cand.Dir
        [long]$size = 0; $exe = $null; $hasData = $false; $hasPersonal = $false
        $stack = New-Object System.Collections.Generic.Stack[object]
        $stack.Push(@{ Path = $dir.FullName; Depth = 0 })
        $seenDirs = 0
        while ($stack.Count -gt 0) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
            $cur = $stack.Pop(); $seenDirs++
            if ($seenDirs % 30 -eq 0) { Pump-UI }
            try {
                foreach ($file in [IO.Directory]::GetFiles($cur.Path)) {
                    try {
                        $fi = New-Object IO.FileInfo($file)
                        $size += [long]$fi.Length
                        if (-not $exe -and $cur.Depth -le 2 -and $fi.Extension -eq '.exe') { $exe = $fi }
                        if (-not $hasData -and $cur.Depth -le 3 -and $fi.Extension.ToLowerInvariant() -in @('.sav','.db','.sqlite','.sqlite3','.dat')) { $hasData = $true }
                        if (-not $hasPersonal -and $cur.Depth -le 3 -and $fi.Extension.ToLowerInvariant() -in @('.docx','.xlsx','.pptx','.pdf','.jpg','.jpeg','.png','.gif','.mp4','.mov','.mp3','.zip','.rar','.7z','.psd','.blend')) { $hasPersonal = $true }
                    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
                }
                foreach ($sub in [IO.Directory]::GetDirectories($cur.Path)) {
                    try {
                        if ([IO.File]::GetAttributes($sub) -band [IO.FileAttributes]::ReparsePoint) { continue }
                    } catch { continue }
                    $stack.Push(@{ Path = $sub; Depth = $cur.Depth + 1 })
                }
            } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
        }
        $ageDays = [int]((Get-Date) - $dir.LastWriteTime).TotalDays
        # exe 的公司/产品名对得上已装程序 => 还在用, 放过
        if ($exe) {
            try {
                $vi = [System.Diagnostics.FileVersionInfo]::GetVersionInfo($exe.FullName)
                if ((Test-NameMatchesInstalled ([string]$vi.ProductName) $tokens) -and ([string]$vi.ProductName).Length -ge 3) { continue }
                if ((Test-NameMatchesInstalled ([string]$vi.CompanyName) $tokens) -and ([string]$vi.CompanyName).Length -ge 3 -and $ageDays -lt 90) { continue }
            } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
        }
        $score = 0
        if ($size -eq 0) { $score += 3 }
        if ($ageDays -ge 365) { $score += 2 } elseif ($ageDays -ge 180) { $score += 1 }
        if (-not $exe) { $score += 1 } else { $score -= 3 }
        if ($hasData) { $score -= 2 }
        if ($hasPersonal) { $score -= 4 }
        if ($ageDays -lt 30 -and $exe) { $score -= 2 }  # v53: 最近改动仅含exe时扣分,不再一票降级
        $isPersonalRoot = ($cand.RootLabel -match '根目录|用户目录|Public|My Games|其它盘')
        if ($isPersonalRoot) { $score -= 4 }
        # v38: 只有空文件夹才可能评高; 非空一律最高中, 个人根目录/含个人文件最高低
        $followInUse = $false
        if ($dir.Name -ieq 'com.follow') {
            $clashDir = Join-Path $dir.FullName 'clash'
            if ((Test-Path -LiteralPath $clashDir) -and ((Get-Date) - (Get-Item -LiteralPath $clashDir -Force).LastWriteTime).TotalDays -lt 7) { $followInUse = $true }
        }
        $level = if ($size -eq 0 -and $score -ge 5 -and -not $isPersonalRoot) { '高' } elseif ($score -ge 3 -and -not $hasPersonal -and -not $isPersonalRoot) { '中' } else { '低' }
        if ($cand.Known -and -not $hasPersonal -and -not $isPersonalRoot -and -not $followInUse -and $level -eq '低') { $level = '中' }
        if ($followInUse) { $level = '低' }
        $note = "推测残留（置信度$level）：$($cand.Why)；$ageDays 天未修改；仅推测，逐项看路径，不认识就忽略"
        if ($isPersonalRoot) { $note += '；个人/根目录文件夹，可能是资料/存档，默认不建议删' }
        if ($exe) { $note += '；含 exe，可能仍在使用' }
        if ($hasData) { $note += '；含存档/数据库文件，删前想清楚' }
        if ($hasPersonal) { $note += '；含文档/照片/视频等个人文件，默认不建议删' }
        if ($size -eq 0) { $note += '；空文件夹' }
        if ($cand.Weak) { $note += '；有同名进程/服务/计划任务在跑或残留，删前确认不是正在用的软件' }
        if ($followInUse) { $note += '；com.follow\clash 近7天有改动，可能在用（代理相关），先别删' }
        $rank = if ($level -eq '高') { 0 } elseif ($level -eq '中') { 1 } else { 2 }
        $found.Add(@{ Path = $dir.FullName; Size = $size; Note = $note; Score = $score; Rank = $rank })
    }
    # v53: 高/中置信全列前面, 低置信截断到总数400并报数, 真残留不埋没
    $sortedAll = @($found | Sort-Object @{ Expression = { $_.Rank } }, @{ Expression = { $_.Score }; Descending = $true }, @{ Expression = { $_.Size }; Descending = $true })
    $sorted = @($sortedAll | Select-Object -First 400)
    $script:ResidueTruncated = $sortedAll.Count - $sorted.Count
    foreach ($f in $sorted) {
        Add-Row '卸载残留' $f.Path $f.Path ([long]$f.Size) $f.Note $false 'ResidueFolder' ''
    }

    # 注册表卸载项残留: 安装目录/卸载程序已不存在
    Set-Status '正在扫描注册表卸载项……'
    $regCount = 0
    $regKeys = @(
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall'
    )
    foreach ($rk in $regKeys) {
        foreach ($sub in (Get-ChildItem -Path $rk -ErrorAction SilentlyContinue)) {
            $props = Get-ItemProperty -Path $sub.PSPath -ErrorAction SilentlyContinue
            if (-not $props.DisplayName) { continue }
            $orphan = $false; $why = ''
            $loc = [Environment]::ExpandEnvironmentVariables(([string]$props.InstallLocation).Trim(' ', '"'))
            if ($loc -and $loc -match '^[A-Za-z]:\\' -and -not (Test-Path -LiteralPath $loc)) {
                $orphan = $true; $why = "安装目录已不存在: $loc"
            }
            if (-not $orphan -and $props.UninstallString) {
                $us = [Environment]::ExpandEnvironmentVariables([string]$props.UninstallString)
                $exe = $null
                if ($us -match '^\s*"([^"]+\.exe)"') { $exe = $Matches[1] }
                elseif ($us -match '^\s*([A-Za-z]:\\.+?\.exe)') { $exe = $Matches[1] }
                if ($exe -and $exe -notmatch 'msiexec' -and -not (Test-Path -LiteralPath $exe)) {
                    $orphan = $true; $why = "卸载程序已不存在: $exe"
                }
            }
            if ($orphan) {
                Add-Row '注册表残留' "$($props.DisplayName)  —  $($sub.Name)" '' 0 $why $false 'Registry' $sub.PSPath
                $regCount++
            }
        }
    }

    # 商店应用残留: Local\Packages 里已卸载应用的包目录
    Set-Status '正在扫描商店应用残留……'
    try {
        $pkgNames = @{}
        foreach ($pkg in (Get-AppxPackage -ErrorAction SilentlyContinue)) { $pkgNames[$pkg.PackageFamilyName.ToLowerInvariant()] = $true }
        $pkgRoot = Join-Path $env:LOCALAPPDATA 'Packages'
        foreach ($dir in (Get-ChildItem -LiteralPath $pkgRoot -Directory -Force -ErrorAction SilentlyContinue)) {
            $ln = $dir.Name.ToLowerInvariant()
            if ($pkgNames.ContainsKey($ln)) { continue }
            if ($ln -like 'microsoft*' -or $ln -like 'windows*' -or $ln -like '*microsoftedge*') { continue }
            if ($dir.LastWriteTime -gt (Get-Date).AddDays(-180)) { continue }  # 近期改过的可能是其它用户/预配包, 不报
            $size = Get-PathSize $dir.FullName $null
            Add-Row '卸载残留' $dir.FullName $dir.FullName $size '推测：商店应用包目录对不上当前用户已装应用，且半年未改；其它用户/预配包也可能这样，逐项确认' $false 'ResidueFolder' ''
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

    # 失效快捷方式: 桌面/开始菜单里指向已不存在程序的 .lnk
    Set-Status '正在扫描失效快捷方式……'
    try {
        $wsh = New-Object -ComObject WScript.Shell
        $lnkRoots = @(
            (Join-Path $env:USERPROFILE 'Desktop'),
            (Join-Path $env:PUBLIC 'Desktop'),
            (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
            (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs'),
            (Join-Path $env:APPDATA 'Microsoft\Windows\SendTo'),
            (Join-Path $env:APPDATA 'Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar')
        )
        foreach ($lr in $lnkRoots) {
            foreach ($lnk in (Get-ChildItem -LiteralPath $lr -Filter '*.lnk' -Recurse -Attributes !ReparsePoint -File -Force -ErrorAction SilentlyContinue)) {
                try {
                    $target = $wsh.CreateShortcut($lnk.FullName).TargetPath
                    if ($target -and $target -match '^[A-Za-z]:\\' -and -not (Test-Path -LiteralPath $target)) {
                        Add-Row '失效快捷方式' "$($lnk.Name)  —  $target" $lnk.FullName 0 '指向的程序已经不存在了' $false 'ResidueFolder' ''
                    }
                } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

    # 开机启动残留: Run 注册表里指向已不存在程序的项
    Set-Status '正在扫描开机启动残留……'
    foreach ($runKey in @('HKCU:\Software\Microsoft\Windows\CurrentVersion\Run',
                          'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run',
                          'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run')) {
        $props = Get-ItemProperty -Path $runKey -ErrorAction SilentlyContinue
        if (-not $props) { continue }
        foreach ($prop in $props.PSObject.Properties) {
            if ($prop.Name -like 'PS*') { continue }
            $val = [Environment]::ExpandEnvironmentVariables([string]$prop.Value)
            $exe = $null
            if ($val -match '^\s*"([^"]+\.exe)"') { $exe = $Matches[1] }
            elseif ($val -match '^\s*([A-Za-z]:\\.+?\.exe)') { $exe = $Matches[1] }
            if ($exe -and -not (Test-Path -LiteralPath $exe)) {
                $psPath = (Get-Item -Path $runKey).PSPath
                Add-Row '开机启动残留' "$($prop.Name)  —  $exe" '' 0 '开机自启指向的程序已不存在' $false 'RegistryValue' "$psPath|$($prop.Name)"
            }
        }
    }

    # 计划任务残留: 任务指向已不存在的程序(跳过微软系统任务)
    Set-Status '正在扫描计划任务残留……'
    try {
        foreach ($task in (Get-ScheduledTask -ErrorAction SilentlyContinue)) {
            if ($task.TaskPath -like '\Microsoft\*') { continue }
            foreach ($act in $task.Actions) {
                $exe = [Environment]::ExpandEnvironmentVariables([string]$act.Execute).Trim(' ', '"')
                if ($exe -match '^[A-Za-z]:\\.*\.exe$' -and -not (Test-Path -LiteralPath $exe)) {
                    Add-Row '计划任务残留' "$($task.TaskPath)$($task.TaskName)  —  $exe" '' 0 '计划任务指向的程序已不存在' $false 'ScheduledTask' "$($task.TaskPath)|$($task.TaskName)"
                    break
                }
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

    # 服务残留: 服务程序文件已不存在(需管理员才能删)
    Set-Status '正在扫描服务残留……'
    try {
        foreach ($svc in (Get-CimInstance Win32_Service -ErrorAction SilentlyContinue)) {
            $pn = [Environment]::ExpandEnvironmentVariables([string]$svc.PathName)
            $exe = $null
            if ($pn -match '^\s*"([^"]+\.exe)"') { $exe = $Matches[1] }
            elseif ($pn -match '^\s*([A-Za-z]:\\.+?\.exe)') { $exe = $Matches[1] }
            if ($exe -and $exe -notlike "$env:SystemRoot*" -and -not (Test-Path -LiteralPath $exe)) {
                Add-Row '服务残留' "$($svc.DisplayName) ($($svc.Name))  —  $exe" '' 0 '服务程序已不存在，需管理员删除' $false 'Service' $svc.Name
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

    # 注册表 Software 键残留: 已卸软件在 HKCU/HKLM\SOFTWARE 下留的键
    Set-Status '正在扫描注册表 Software 键残留……'
    $regWhitelist = @('microsoft','windows','classes','policies','clients','registeredapplications',
                      'wow6432node','odbc','intel','nvidia','amd','lenovo','realtek','google','mozilla',
                      'adobe','autodesk','jetbrains','unity','unrealengine','valve','steam','tencent',
                      'netease','kingsoft','baidu','alibaba','bytedance','bilibili','docker','vmware',
                      'oracle','java','python','nodejs','github','discord','spotify','zoom','slack',
                      'notion','obsidian','everything','powertoys','obs-studio','vlc','potplayer',
                      'telegram','epic games','riot games','ubisoft','gog.com','rockstar games',
                      'mihoyo','hoyoverse','synaptics','elan','killer','mediatek','qualcomm','broadcom',
                      'dolby','nahimic','directx','openal','vulkan','dotnet','microsoft.net')
    foreach ($baseKey in @('HKCU:\SOFTWARE','HKLM:\SOFTWARE','HKLM:\SOFTWARE\WOW6432Node')) {
        foreach ($sub in (Get-ChildItem -Path $baseKey -ErrorAction SilentlyContinue)) {
            $leaf = Split-Path $sub.Name -Leaf
            if ($regWhitelist -contains $leaf.ToLowerInvariant()) { continue }
            if (Test-NameMatchesInstalled $leaf $tokens) {
                foreach ($sub2 in (Get-ChildItem -Path $sub.PSPath -ErrorAction SilentlyContinue)) {
                    $leaf2 = Split-Path $sub2.Name -Leaf
                    if ($regWhitelist -contains $leaf2.ToLowerInvariant()) { continue }
                    if (-not (Test-NameMatchesInstalled $leaf2 $tokens)) {
                        Add-Row '注册表残留' $sub2.Name '' 0 '仅推测：厂商键还在，但产品键对不上已装程序；便携/游戏/授权设置也可能这样，只删确切知道已卸载的' $false 'Registry' $sub2.PSPath
                    }
                }
                continue
            }
            Add-Row '注册表残留' $sub.Name '' 0 '仅推测：对不上已装程序的注册表键；便携/游戏/授权设置也可能这样，只删确切知道已卸载的，删前自动备份' $false 'Registry' $sub.PSPath
        }
    }
    # App Paths 残留: 指向已不存在 exe
    foreach ($apBase in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths',
                          'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths')) {
        foreach ($sub in (Get-ChildItem -Path $apBase -ErrorAction SilentlyContinue)) {
            $def = (Get-ItemProperty -Path $sub.PSPath -ErrorAction SilentlyContinue).'(default)'
            if ($def) {
                $exePath = [Environment]::ExpandEnvironmentVariables(([string]$def).Trim(' ', '"'))
                if ($exePath -match '^[A-Za-z]:\\' -and -not (Test-Path -LiteralPath $exePath)) {
                    Add-Row '注册表残留' $sub.Name '' 0 "App Paths 指向已不存在的程序: $exePath" $false 'Registry' $sub.PSPath
                }
            }
        }
    }
    # 防火墙规则残留: 直接读注册表, 快很多
    Set-Status '正在扫描防火墙规则残留……'
    try {
        $fwKey = 'HKLM:\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\FirewallRules'
        $fwProps = Get-ItemProperty -Path $fwKey -ErrorAction SilentlyContinue
        foreach ($prop in $fwProps.PSObject.Properties) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
            if ($prop.Name -like 'PS*') { continue }
            $val = [string]$prop.Value
            if ($val -match '\|App=([^|]+)\|') {
                $prog = [Environment]::ExpandEnvironmentVariables($Matches[1])
                $drvOk = $false; try { $drvOk = [IO.DriveInfo]::new($prog.Substring(0,2)).IsReady } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

                if ($drvOk -and $prog -match '^[A-Za-z]:\\' -and -not (Test-Path -LiteralPath $prog)) {
                    $dispName = $prop.Name
                    if ($val -match '\|Name=([^|]+)\|') { $dispName = $Matches[1] }
                    Add-Row '防火墙残留' "$dispName  —  $prog" '' 0 '防火墙规则指向已不存在的程序' $false 'FirewallRule' $prop.Name
                }
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }

    # 图标/NativeMessaging 扫描在部分电脑会卡住，v52 起跳过这两项保平安
    # 右键菜单与文件关联残留 + COM 组件残留
    Set-Status '正在跳过右键菜单/COM（防卡）……'
    if (-not (Get-PSDrive -Name HKCR -ErrorAction SilentlyContinue)) {
        New-PSDrive -Name HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT | Out-Null
    }
    function Get-ExeFromCommand([string]$cmd) {
        if (-not $cmd) { return $null }
        $c = [Environment]::ExpandEnvironmentVariables($cmd)
        if ($c -match '^\s*"([^"]+\.(exe|dll))"') { return $Matches[1] }
        if ($c -match '^\s*([A-Za-z]:\\.+?\.(exe|dll))') { return $Matches[1] }
        return $null
    }
    function Test-SystemPath([string]$path) {
        return ($path -like "$env:SystemRoot\System32\*" -or $path -like "$env:SystemRoot\SysWOW64\*" -or
                $path -like "$env:SystemRoot\WinSxS\*" -or $path -like "$env:SystemRoot\servicing\*")
    }
    # 右键菜单枚举在部分电脑会卡住，v52 起跳过保平安
    # COM/CLSID 与文件关联枚举在部分电脑会卡住，v52 起跳过保平安
    # MSI 孤儿包: Windows\Installer 里没被任何已装产品引用的 msi/msp
    Set-Status '正在扫描 MSI 孤儿安装包……'
    try {
        $referenced = @{}
        # v38: 递归收集 UserData 下所有指向 Installer\*.msi/.msp 的字符串值,
        # 覆盖 Products\InstallProperties\LocalPackage 与 Patches 等补丁引用位置。
        $msiStack = New-Object System.Collections.Generic.Stack[object]
        $msiStack.Push(@{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UserData'; Depth = 0 })
        $msiSeen = 0
        while ($msiStack.Count -gt 0 -and $msiSeen -lt 20000) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
            $curKey = $msiStack.Pop(); $msiSeen++
            try {
                $props = Get-ItemProperty -Path $curKey.Path -ErrorAction SilentlyContinue
                if ($props) {
                    foreach ($prop in $props.PSObject.Properties) {
                        if ($prop.Value -is [string] -and $prop.Value -match '(?i)\\Installer\\[^\\]+\.(msi|msp)$') {
                            $referenced[([string]$prop.Value).ToLowerInvariant()] = $true
                        } elseif ($prop.Value -is [string[]]) {
                            foreach ($v in $prop.Value) {
                                if ($v -match '(?i)\\Installer\\[^\\]+\.(msi|msp)$') { $referenced[$v.ToLowerInvariant()] = $true }
                            }
                        }
                    }
                }
            } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
            if ($curKey.Depth -lt 6) {
                foreach ($subKey in (Get-ChildItem -Path $curKey.Path -ErrorAction SilentlyContinue)) {
                    $msiStack.Push(@{ Path = $subKey.PSPath; Depth = $curKey.Depth + 1 })
                }
            }
        }
        $installerDir = Join-Path $env:SystemRoot 'Installer'
        foreach ($f in (Get-ChildItem -LiteralPath $installerDir -File -Force -ErrorAction SilentlyContinue |
                        Where-Object { $_.Extension -in @('.msi','.msp') })) {
            if (-not $referenced.ContainsKey($f.FullName.ToLowerInvariant()) -and $f.Length -ge 1MB) {
                Add-Row 'MSI孤儿包' $f.FullName $f.FullName ([long]$f.Length) '推测：没被已装产品/补丁引用（已递归查 UserData）；非管理员可能读不到其它用户引用，别批量勾，先进隔离区留几个月' $false 'ResidueFolder' ''
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # 旧驱动包: 同一驱动多个版本, 旧的列出来
    Set-Status '正在扫描旧驱动包……'
    try {
        $drivers = @()
        $cur = @{}
        foreach ($line in (& pnputil.exe /enum-drivers 2>$null)) {
            if ($line -match '^\s*([^:]+):\s*(.+)$') {
                $k = $Matches[1].Trim(); $v = $Matches[2].Trim()
                if ($k -match 'Published Name|已发布名称') {
                    if ($cur.Count -gt 0) { $drivers += $cur }
                    $cur = @{ Published = $v }
                } elseif ($k -match 'Original Name|原始名称') { $cur.Original = $v }
                elseif ($k -match 'Provider Name|提供程序名称') { $cur.Provider = $v }
                elseif ($k -match 'Driver Version|驱动程序版本') { $cur.Version = $v }
                elseif ($k -match 'Class Name|类名称') { $cur.Class = $v }
            }
        }
        if ($cur.Count -gt 0) { $drivers += $cur }
        foreach ($group in ($drivers | Where-Object { $_.Original } | Group-Object { "$($_.Original)|$($_.Provider)|$($_.Class)" })) {
            if ($group.Count -le 1) { continue }
            # v38: Version 形如 '08/12/2024 31.0.15.1234', 按日期再按版本号排序, 不用字符串排序
            $sortedDrv = $group.Group | Sort-Object @{ Expression = {
                $d = [DateTime]::MinValue
                if ($_.Version -match '(\d{1,2}/\d{1,2}/\d{4})') { [void][DateTime]::TryParse($Matches[1], [ref]$d) }
                $d } }, @{ Expression = {
                $v = [version]'0.0'
                if ($_.Version -match '(\d+(\.\d+){1,3})\s*$') { try { $v = [version]$Matches[1] } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } } }
                $v } } -Descending
            foreach ($old in ($sortedDrv | Select-Object -Skip 1)) {
                Add-Row '旧驱动包' "$($old.Original) $($old.Version)  —  $($old.Published)" '' 0 "同一驱动有更新版本，旧包可删（$($old.Provider) / $($old.Class)）；删除前自动导出备份到隔离区；同名驱动可能对应不同硬件，逐项确认" $false 'DriverPackage' $old.Published
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # PATH 环境变量残留
    foreach ($scope in @('User','Machine')) {
        $pathVal = [Environment]::GetEnvironmentVariable('Path', $scope)
        if (-not $pathVal) { continue }
        foreach ($entry in ($pathVal -split ';')) {
            $e = $entry.Trim()
            if (-not $e) { continue }
            $expanded = [Environment]::ExpandEnvironmentVariables($e)
            if ($expanded -match '^[A-Za-z]:\\' -and -not (Test-Path -LiteralPath $expanded)) {
                Add-Row '环境变量残留' "PATH($scope): $e" '' 0 'PATH 指向已不存在的目录' $false 'PathEntry' "$scope|$e"
            }
        }
    }
    # 字体残留: Fonts 文件夹里没注册的字体文件
    try {
        $registered = @{}
        foreach ($fontKey in @('HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts',
                               'HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts')) {
            $fontReg = Get-ItemProperty -Path $fontKey -ErrorAction SilentlyContinue
            if (-not $fontReg) { continue }
            foreach ($prop in $fontReg.PSObject.Properties) {
                if ($prop.Value -is [string]) { $registered[([IO.Path]::GetFileName([string]$prop.Value)).ToLowerInvariant()] = $true }
            }
        }
        $fontsDir = Join-Path $env:SystemRoot 'Fonts'
        foreach ($f in (Get-ChildItem -LiteralPath $fontsDir -File -Force -ErrorAction SilentlyContinue |
                        Where-Object { $_.Extension.ToLowerInvariant() -in @('.ttf','.otf','.ttc','.fon') })) {
            if (-not $registered.ContainsKey($f.Name.ToLowerInvariant())) {
                Add-Row '字体残留' $f.FullName $f.FullName ([long]$f.Length) '没在注册表登记的字体文件' $false 'ResidueFolder' ''
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }


    # Prefetch 孤儿: 程序已不存在的预读取文件
    Set-Status '正在扫描 Prefetch/幽灵设备/空文件夹等……'
    try {
        $pfDir = Join-Path $env:SystemRoot 'Prefetch'
        foreach ($pf in (Get-ChildItem -LiteralPath $pfDir -Filter '*.pf' -File -Force -ErrorAction SilentlyContinue)) {
            if ($pf.Name -match '^(.+?)-[0-9A-F]{8}\.pf$') {
                $exeName = $Matches[1]
                if (-not (Test-NameMatchesInstalled ([IO.Path]::GetFileNameWithoutExtension($exeName)) $tokens)) {
                    Add-Row 'Prefetch残留' $pf.FullName $pf.FullName ([long]$pf.Length) "对应程序 $exeName 对不上已装程序" $false 'ResidueFolder' ''
                }
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # 幽灵设备: 已断开/已移除硬件的设备实例
    try {
        $devs = @(); $curDev = @{}
        foreach ($line in (& pnputil.exe /enum-devices /disconnected 2>$null)) {
            if ($line -match '^\s*([^:]+):\s*(.+)$') {
                $k = $Matches[1].Trim(); $v = $Matches[2].Trim()
                if ($k -match 'Instance ID|实例 ID') {
                    if ($curDev.Count -gt 0) { $devs += $curDev }
                    $curDev = @{ Id = $v }
                } elseif ($k -match 'Device Description|设备描述') { $curDev.Desc = $v }
                elseif ($k -match 'Class Name|类名称') { $curDev.Class = $v }
            }
        }
        if ($curDev.Count -gt 0) { $devs += $curDev }
        foreach ($d in $devs) {
            if ($d.Id -and $d.Desc) {
                Add-Row '幽灵设备' "$($d.Desc)  —  $($d.Id)" '' 0 "已断开的设备实例（$($d.Class)），删了下次插上会重装驱动" $false 'DeviceRemove' $d.Id
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # IFEO 调试器劫持残留 / AppInit_DLLs
    try {
        $ifeo = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options'
        foreach ($sub in (Get-ChildItem -Path $ifeo -ErrorAction SilentlyContinue)) {
            $dbg = (Get-ItemProperty -Path $sub.PSPath -Name Debugger -ErrorAction SilentlyContinue).Debugger
            if ($dbg) {
                $dbgExe = $null
                $dbgText = [Environment]::ExpandEnvironmentVariables([string]$dbg)
                if ($dbgText -match '^\s*"([^"]+\.exe)"') { $dbgExe = $Matches[1] }
                elseif ($dbgText -match '^\s*([A-Za-z]:\\.+?\.exe)') { $dbgExe = $Matches[1] }
                # v38: 调试器程序还在的多半是合法重定向(如 Notepad++), 不报; 只报指向已不存在程序的
                if ($dbgExe -and -not (Test-Path -LiteralPath $dbgExe)) {
                    Add-Row '劫持残留' "$($sub.Name) Debugger=$dbg" '' 0 'IFEO 调试器指向已不存在的程序' $false 'RegistryValue' "$($sub.PSPath)|Debugger"
                }
            }
        }
        $winKey = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows'
        $appInit = (Get-ItemProperty -Path $winKey -Name AppInit_DLLs -ErrorAction SilentlyContinue).AppInit_DLLs
        if ($appInit -and ([string]$appInit).Trim()) {
            $missingDll = @(); $totalDll = 0
            foreach ($dllName in (([string]$appInit) -split '[,;\s]+' | Where-Object { $_ })) {
                $totalDll++
                $dllPath = [Environment]::ExpandEnvironmentVariables($dllName.Trim(' ', '"'))
                if ($dllPath -notmatch '^[A-Za-z]:\\') { $dllPath = Join-Path $env:SystemRoot "System32\$dllPath" }
                if (-not (Test-Path -LiteralPath $dllPath)) { $missingDll += $dllName }
            }
            # v52: 只有全部 DLL 都不存在才报; 只要有一个还在, 整值删除会误伤它, 直接跳过
            if ($totalDll -gt 0 -and $missingDll.Count -eq $totalDll) {
                Add-Row '劫持残留' "AppInit_DLLs=$appInit" '' 0 "全局注入 DLL 已不存在: $($missingDll -join ', ')；确认来源再清" $false 'RegistryValue' "$winKey|AppInit_DLLs"
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # VS Code 旧版扩展残留: 同一扩展多个版本留旧的
    try {
        $extRoot = Join-Path $env:USERPROFILE '.vscode\extensions'
        $extGroups = @{}
        foreach ($dir in (Get-ChildItem -LiteralPath $extRoot -Directory -Force -ErrorAction SilentlyContinue)) {
            if ($dir.Name -match '^(.+)-([0-9]+\.[0-9]+\.[0-9]+.*)$') {
                $key = $Matches[1]
                if (-not $extGroups.ContainsKey($key)) { $extGroups[$key] = @() }
                $extGroups[$key] += @{ Dir = $dir; Version = $Matches[2] }
            }
        }
        foreach ($key in $extGroups.Keys) {
            if ($extGroups[$key].Count -le 1) { continue }
            $sortedExt = $extGroups[$key] | Sort-Object { try { [version]($_.Version -replace '[^0-9.].*$','') } catch { [version]'0.0' } } -Descending
            foreach ($old in ($sortedExt | Select-Object -Skip 1)) {
                Add-Row '卸载残留' $old.Dir.FullName $old.Dir.FullName (Get-PathSize $old.Dir.FullName $null) 'VS Code 旧版扩展' $false 'ResidueFolder' ''
            }
        }
    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    # 空文件夹 + 失效链接(AppData/ProgramData 深处)
    $emptyCount = 0
    foreach ($baseDir in @($env:APPDATA, $env:LOCALAPPDATA, $env:ProgramData)) {
        $stack = New-Object System.Collections.Generic.Stack[object]
        $stack.Push(@{ Path = $baseDir; Depth = 0 })
        while ($stack.Count -gt 0 -and $emptyCount -lt 100) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
            $cur = $stack.Pop()
            foreach ($child in (Get-ChildItem -LiteralPath $cur.Path -Directory -Force -ErrorAction SilentlyContinue)) {
                if ($child.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                    try {
                        $target = $child.Target
                        if ($target -and -not (Test-Path -LiteralPath ([string]$target))) {
                            Add-Row '失效链接' $child.FullName $child.FullName 0 "链接指向已不存在的 $target" $false 'ResidueFolder' ''
                            $emptyCount++
                        }
                    } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
                    continue
                }
                $hasAny = $null -ne (Get-ChildItem -LiteralPath $child.FullName -Force -ErrorAction SilentlyContinue | Select-Object -First 1)
                if (-not $hasAny -and $cur.Depth -ge 1) {
                    Add-Row '空文件夹' $child.FullName $child.FullName 0 '空文件夹，多半是卸载残留' $false 'ResidueFolder' ''
                    $emptyCount++
                } elseif ($cur.Depth -lt 4) {
                    $stack.Push(@{ Path = $child.FullName; Depth = $cur.Depth + 1 })
                }
            }
        }
    }

    Set-ScanButtons $true
    $truncNote = if ($script:ResidueTruncated -gt 0) { "低置信残留太多，还有 $($script:ResidueTruncated) 项没列出（多半是误报），高/中置信已全列。" } else { '' }
    Set-Status "残留扫描完成。$truncNote 残留默认都不勾选，逐项看路径确认后再勾；文件类先进隔离区，注册表/任务/服务/防火墙/驱动删除前先备份，备份失败自动取消。"
}


# ---------- 电脑异常修复检测(v54): 学联想电脑管家异常修复的覆盖面自研实现 ----------
# 只检测+给大白话建议, 绝不自动改系统; 行 Action=None 永不预勾、一键不碰。
# 提速: 服务/卸载清单/进程只查一次批量分发, CIM 只取需要的字段, 不逐项全量查询。
function Scan-System([string]$cat = 'All') {
    # v72 分类扫描: All=全面体检; Game/Dll/Runtime/Optimize/Slow/Sound 只出该类行
    $catNames = @{ All='全面检测'; Game='游戏异常修复'; Dll='DLL修复'; Runtime='运行库修复'; Optimize='系统优化'; Slow='电脑卡慢优化'; Sound='电脑声音' }
    if (-not $catNames.ContainsKey($cat)) { $cat = 'All' }
    $script:SysCatKey = 'Optimize'; $script:SysCatName = '系统优化'
    Set-ScanButtons $false
    $script:CancelScan = $false
    Remove-RowsByType @('系统检测')
    $sys32 = Join-Path $env:SystemRoot 'System32'
    $syswow = Join-Path $env:SystemRoot 'SysWOW64'
    $script:SysTotal = 0; $script:SysBad = 0; $script:SysWarn = 0; $script:SysOk = 0
    function Set-SysCat([string]$k, [string]$n) { $script:SysCatKey = $k; $script:SysCatName = $n }
    function Add-Sys([string]$name, [string]$mark, [string]$note, [string]$fix = '') {
        Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }  # v0.08 每一行都查取消, 点停止立刻停检测
        if ($cat -ne 'All' -and $script:SysCatKey -ne $cat) { return }  # v72 分类扫描只出本类
        $name = "【$($script:SysCatName)】$name"
        $script:SysTotal++
        if ($mark -eq '异常') { $script:SysBad++ } elseif ($mark -eq '注意') { $script:SysWarn++ } else { $script:SysOk++ }
        $fixNote = if ($fix) { ' 勾选后点「修复已勾选异常」在软件内处理。' } else { '' }
        if (($script:SysTotal % 10) -eq 0) { Set-Status "电脑异常修复检测中……已查 $($script:SysTotal) 项（异常 $($script:SysBad)、注意 $($script:SysWarn)、正常 $($script:SysOk)），异常排最前。" }  # v66 进度实时
        if ($fix) { Add-Row '系统检测' $name '' 0 "【$mark】$note$fixNote" $false 'SysFix' $fix }
        else { Add-Row '系统检测' $name '' 0 "【$mark】$note" $false 'None' '' }
    }
    function Has-Dll([string]$dll) {
        return (Test-Path -LiteralPath (Join-Path $sys32 $dll)) -or (Test-Path -LiteralPath (Join-Path $syswow $dll))
    }
    # ---- v68 并行预取: 慢查询全部同时跑(RunspacePool 6线程, 每项限时8秒), 后面分类只取缓存 ----
    # 超时项 State=Timeout, 分类里降级报注意跳过, 不误报异常、不卡死; 查询报错 State=Error 按原版空结果语义处理。
    Set-Status '电脑异常修复检测(1/9)：并行预取服务/声卡/打印机/网卡/显卡/磁盘/事件日志等慢查询（每项限时8秒）……'; Pump-UI
    $prefetchJobs = @(
        @{ Key = 'Services'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($s in (Get-Service -ErrorAction SilentlyContinue)) { $list.Add(@{ Name = [string]$s.Name; DisplayName = [string]$s.DisplayName; Status = [string]$s.Status; StartType = [string]$s.StartType }) }
$list.ToArray()
'@ },
        @{ Key = 'UninstallApps'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*')) {
    foreach ($app in (Get-ItemProperty -Path $k -ErrorAction SilentlyContinue)) {
        $list.Add(@{ DisplayName = [string]$app.DisplayName; DisplayVersion = [string]$app.DisplayVersion; Publisher = [string]$app.Publisher; EstimatedSize = $app.EstimatedSize; UninstallString = [string]$app.UninstallString; InstallLocation = [string]$app.InstallLocation; DisplayIcon = [string]$app.DisplayIcon; InstallDate = [string]$app.InstallDate })
    }
}
$list.ToArray()
'@ },
        @{ Key = 'SoundDevices'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($d in (Get-CimInstance Win32_PnPEntity -Filter "PNPClass='MEDIA'" -Property Name,Status,ConfigManagerErrorCode,PNPDeviceID,Manufacturer -ErrorAction SilentlyContinue)) {
    $drvVer = ''; $drvProv = ''; $drvDate = ''
    try {
        foreach ($prop in (Get-PnpDeviceProperty -InstanceId $d.PNPDeviceID -ErrorAction Stop)) {
            if ($prop.KeyName -eq 'DEVPKEY_Device_DriverVersion') { $drvVer = [string]$prop.Data }
            elseif ($prop.KeyName -eq 'DEVPKEY_Device_DriverProvider') { $drvProv = [string]$prop.Data }
            elseif ($prop.KeyName -eq 'DEVPKEY_Device_DriverDate' -and $prop.Data) { try { $drvDate = ([DateTime]$prop.Data).ToString('yyyy-MM-dd') } catch { $drvDate = [string]$prop.Data } }
        }
    } catch { }
    $list.Add(@{ Name = [string]$d.Name; Status = [string]$d.Status; ErrorCode = [int]$d.ConfigManagerErrorCode; Manufacturer = [string]$d.Manufacturer; DriverVersion = $drvVer; DriverProvider = $drvProv; DriverDateText = $drvDate })
}
if ($list.Count -eq 0) {
    foreach ($d in (Get-CimInstance Win32_SoundDevice -Property Name,Status -ErrorAction SilentlyContinue)) { $list.Add(@{ Name = [string]$d.Name; Status = [string]$d.Status; ErrorCode = 0; Manufacturer = ''; DriverVersion = ''; DriverProvider = ''; DriverDateText = '' }) }
}
$list.ToArray()
'@ },
        @{ Key = 'AudioEndpoints'; Script = @'
try { @(Get-PnpDevice -Class AudioEndpoint -Status OK -ErrorAction Stop | ForEach-Object { [string]$_.FriendlyName }) } catch { @() }
'@ },
        @{ Key = 'Printers'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($p in (Get-Printer -ErrorAction Stop)) {
    $jobs = 0
    try { $jobs = @(Get-PrintJob -PrinterName $p.Name -ErrorAction Stop).Count } catch { $jobs = 0 }
    $list.Add(@{ Name = [string]$p.Name; Default = [bool]$p.Default; PrinterStatus = [string]$p.PrinterStatus; Jobs = [int]$jobs })
}
$list.ToArray()
'@ },
        @{ Key = 'NetAdapters'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($a in (Get-NetAdapter -ErrorAction SilentlyContinue | Where-Object { $_.Status -eq 'Up' })) { $list.Add(@{ Name = [string]$a.Name; InterfaceDescription = [string]$a.InterfaceDescription; LinkSpeed = [string]$a.LinkSpeed }) }
$list.ToArray()
'@ },
        @{ Key = 'Gateways'; Script = @'
@(Get-NetIPConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPv4Address } | ForEach-Object { $_.IPv4DefaultGateway.NextHop } | Where-Object { $_ } | ForEach-Object { [string]$_ })
'@ },
        @{ Key = 'DnsServers'; Script = @'
@(Get-DnsClientServerAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | ForEach-Object { $_.ServerAddresses } | Where-Object { $_ } | Select-Object -Unique | ForEach-Object { [string]$_ })
'@ },
        @{ Key = 'Gpus'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($g in (Get-CimInstance Win32_VideoController -Property Name,DriverVersion,DriverDate,Status -ErrorAction SilentlyContinue)) {
    $dateText = ''
    try {
        if ($g.DriverDate -is [DateTime]) { $dateText = $g.DriverDate.ToString('yyyy-MM-dd') }
        elseif ($g.DriverDate -and ([string]$g.DriverDate).Length -ge 8) { $ds = [string]$g.DriverDate; $dateText = $ds.Substring(0,4) + '-' + $ds.Substring(4,2) + '-' + $ds.Substring(6,2) }
    } catch { $dateText = '' }
    $list.Add(@{ Name = [string]$g.Name; DriverVersion = [string]$g.DriverVersion; DriverDateText = $dateText; Status = [string]$g.Status })
}
$list.ToArray()
'@ },
        @{ Key = 'XboxApp'; Script = @'
$null -ne (Get-AppxPackage -Name 'Microsoft.GamingApp' -ErrorAction SilentlyContinue)
'@ },
        @{ Key = 'LogicalDisks'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($d in (Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -Property DeviceID,FreeSpace,Size -ErrorAction SilentlyContinue)) { $list.Add(@{ DeviceID = [string]$d.DeviceID; FreeSpace = [long]$d.FreeSpace; Size = [long]$d.Size }) }
$list.ToArray()
'@ },
        @{ Key = 'PhysicalDisks'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($pd in (Get-PhysicalDisk -ErrorAction Stop)) { $list.Add(@{ FriendlyName = [string]$pd.FriendlyName; MediaType = [string]$pd.MediaType; HealthStatus = [string]$pd.HealthStatus }) }
$list.ToArray()
'@ },
        @{ Key = 'OsMemory'; Script = @'
$os = Get-CimInstance Win32_OperatingSystem -Property TotalVisibleMemorySize,FreePhysicalMemory -ErrorAction SilentlyContinue
if ($os) { @{ TotalVisibleMemorySize = [long]$os.TotalVisibleMemorySize; FreePhysicalMemory = [long]$os.FreePhysicalMemory } } else { $null }
'@ },
        @{ Key = 'Processes'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($p in (Get-Process -ErrorAction SilentlyContinue)) { try { $ticks = [long]0; try { if ($p.StartTime) { $ticks = [long]$p.StartTime.Ticks } } catch { }; $list.Add(@{ Id = [int]$p.Id; ProcessName = [string]$p.ProcessName; WorkingSet64 = [long]$p.WorkingSet64; StartTimeTicks = $ticks }) } catch { } }
$list.ToArray()
'@ },
        @{ Key = 'CpuLoad'; Script = @'
try { (Get-CimInstance Win32_Processor -Property LoadPercentage -ErrorAction Stop | Measure-Object -Property LoadPercentage -Average).Average } catch { $null }
'@ },
        @{ Key = 'PowerPlan'; Script = @'
try {
    $plan = Get-CimInstance -Namespace 'root\cimv2\power' -ClassName Win32_PowerPlan -Filter 'IsActive=True' -Property ElementName -ErrorAction Stop | Select-Object -First 1
    if ($plan) { [string]$plan.ElementName } else { $null }
} catch { $null }
'@ },
        @{ Key = 'PageAuto'; Script = @'
(Get-CimInstance Win32_ComputerSystem -Property AutomaticManagedPagefile -ErrorAction SilentlyContinue).AutomaticManagedPagefile
'@ },
        @{ Key = 'RestorePoints'; Script = @'
@(Get-ComputerRestorePoint -ErrorAction Stop).Count
'@ },
        @{ Key = 'WinEvents'; Script = @'
$ev = @(Get-WinEvent -FilterHashtable @{ LogName='System'; Level=2; StartTime=(Get-Date).AddDays(-7) } -MaxEvents 200 -ErrorAction Stop)
$mm = @($ev | Where-Object { $_.ProviderName -eq 'Service Control Manager' -and $_.Message -match 'Multimedia Class Scheduler|MMCSS' }).Count
$dc = @($ev | Where-Object { $_.ProviderName -eq 'Microsoft-Windows-DistributedCOM' -and $_.Message -match 'B41DB860-64E4-11D2-9906-E49FADC173CA' }).Count
@{ Count = [int]$ev.Count; MmcssCount = [int]$mm; DcomCount = [int]$dc }
'@ },
        @{ Key = 'BadDevices'; Script = @'
$list = New-Object System.Collections.Generic.List[object]
foreach ($bd in (Get-CimInstance Win32_PnPEntity -Filter 'ConfigManagerErrorCode <> 0' -Property Name,ConfigManagerErrorCode,Status -ErrorAction SilentlyContinue)) { $list.Add(@{ Name = [string]$bd.Name; ConfigManagerErrorCode = $bd.ConfigManagerErrorCode; Status = [string]$bd.Status }) }
$list.ToArray()
'@ }
    )
    if ($cat -ne 'All') {
        $catKeys = @{
            Game = @('Services','UninstallApps','Gpus','XboxApp')
            Dll = @('Services','WinEvents','BadDevices')
            Runtime = @('UninstallApps')
            Optimize = @('Services','Printers','NetAdapters','Gateways','DnsServers','PowerPlan','PageAuto','RestorePoints')
            Slow = @('LogicalDisks','PhysicalDisks','OsMemory','Processes','CpuLoad')
            Sound = @('Services','SoundDevices','AudioEndpoints','BadDevices')
        }
        $wantKeys = $catKeys[$cat]
        if ($wantKeys) { $prefetchJobs = @($prefetchJobs | Where-Object { $wantKeys -contains $_.Key }) }
    }
    $prefetch = Invoke-ParallelPrefetch $prefetchJobs 8 6 "系统修复检测·$($catNames[$cat])（并行预取）"
    function Prefetch-Data([string]$key) {
        $e = $prefetch[$key]
        if (-not $e -or $e.State -ne 'Ok') { return $null }
        $d = $e.Data
        # v82 出口统一规范化: 泛型 List 转 object[] 再给调用方, 调用方 @() 包普通数组安全;
        # 哈希表/布尔/字符串等单值原样返回(OsMemory/XboxApp 等)
        if ($d -is [System.Collections.IList] -and $d -isnot [array] -and $d -isnot [string]) {
            try { return ,$d.ToArray() } catch { return $d }
        }
        return $d
    }
    function Prefetch-TimedOut([string]$key) {
        $e = $prefetch[$key]
        return ($e -and $e.State -eq 'Timeout')
    }
    # 预取结果同时写共享缓存, 后面的残留弱证据/已装软件/内存进程等扫描直接共用
    foreach ($shareKey in @('Services','UninstallApps','Processes')) {
        $shareData = Prefetch-Data $shareKey
        if ($null -ne $shareData) { Set-SharedCacheEntry $shareKey @($shareData) }
    }
    $svcTimeout = Prefetch-TimedOut 'Services'
    $uninstallTimeout = Prefetch-TimedOut 'UninstallApps'
    $svcMap = @{}
    $svcData = Prefetch-Data 'Services'
    if ($null -ne $svcData) { foreach ($s in @($svcData)) { $svcMap[$s.Name] = $s } }
    $uninstallNames = New-Object System.Collections.Generic.List[string]
    $uninstallData = Prefetch-Data 'UninstallApps'
    if ($null -ne $uninstallData) {
        foreach ($app in @($uninstallData)) {
            if ($app.DisplayName) { $uninstallNames.Add([string]$app.DisplayName) }
        }
    }
    function Find-App([string]$pattern) {
        return @($uninstallNames | Where-Object { $_ -match $pattern })
    }
    function Svc-Row([string]$svcName, [string]$label, [string]$fixHint, [string]$startType = 'Automatic') {
        if ($svcTimeout) { Add-Sys "$label 服务" '注意' "服务清单查询超过8秒未返回，$svcName 状态没判断（不代表服务坏了），重跑检测再看。"; return $false }
        $s = $svcMap[$svcName]
        if (-not $s) { Add-Sys "$label 服务" '注意' "没查到 $svcName 服务。$fixHint"; return $false }
        if ($s.Status -eq 'Running') { Add-Sys "$label 服务" '正常' "$svcName 正在运行（启动类型 $($s.StartType)）。"; return $true }
        Add-Sys "$label 服务" '异常' "$svcName 状态是 $($s.Status)，正常应该是 Running。$fixHint" "FixService:$svcName`:$startType"; return $false
    }

    # ---- 1. 运行库 / DLL ----
    Set-SysCat 'Runtime' '运行库修复'
    try {
        Set-Status '电脑异常修复检测(2/9)：运行库和 DLL……'; Pump-UI
        $vcTable = @(
            @{ V = '2005'; Dll = $null;            Must = $false },
            @{ V = '2008'; Dll = $null;            Must = $false },
            @{ V = '2010'; Dll = 'msvcp100.dll';   Must = $false },
            @{ V = '2012'; Dll = 'msvcp110.dll';   Must = $false },
            @{ V = '2013'; Dll = 'msvcp120.dll';   Must = $false },
            @{ V = '2015-2022'; Dll = 'msvcp140.dll'; Must = $true }
        )
        foreach ($vc in $vcTable) {
            foreach ($arch in @('x86','x64')) {
                $pat = if ($vc.V -eq '2015-2022') { "Visual C\+\+ (2015|2017|2019|2022).*$arch" } else { "Visual C\+\+ $($vc.V).*$arch" }
                $found = @(Find-App $pat)
                $dllOk = $true
                if ($vc.Dll) {
                    $dllDir = if ($arch -eq 'x64') { $sys32 } else { $syswow }
                    $dllOk = Test-Path -LiteralPath (Join-Path $dllDir $vc.Dll)
                }
                $label = "VC++ $($vc.V) $arch 运行库"
                if ($uninstallTimeout) {
                    Add-Sys $label '注意' '已装软件清单查询超过8秒未返回，这一版装没装没判断（不代表没装），重跑检测再看。'
                } elseif ($found.Count -gt 0 -and $dllOk) {
                    Add-Sys $label '正常' "已装：$($found[0])$(if ($vc.Dll) { "，关键 DLL $($vc.Dll) 在" })。"
                } elseif ($found.Count -gt 0 -and -not $dllOk) {
                    Add-Sys $label '异常' "卸载记录里有 $($found[0])，但关键 DLL $($vc.Dll) 不见了，等于装坏了。勾选后软件内静默重装 VC++ $($vc.V) $arch，不要网上下载单个 DLL。" "FixVcRedist:$($vc.V):$arch"
                } elseif ($vc.Must) {
                    Add-Sys $label '异常' "没装。绝大多数游戏和软件都要它，报缺 msvcp140/vcruntime140 就是这个。勾选后软件内静默装 VC++ 2015-2022 $arch，不要下载单个 DLL。" "FixVcRedist:$($vc.V):$arch"
                } else {
                    Add-Sys $label '注意' "没装。不是必需的，老游戏/老软件报缺 DLL 时再勾选软件内静默补装 VC++ $($vc.V) $arch。" "FixVcRedist:$($vc.V):$arch"
                }
            }
        }
        $rel = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
        if ($rel) { Add-Sys '.NET Framework 4.x' '正常' "已装（Release $rel）。" }
        else { Add-Sys '.NET Framework 4.x' '异常' '没查到。很多软件打不开、报错就是缺它，勾选后软件内下载微软官方包静默装 .NET Framework 4.8，不跳浏览器。' 'FixDotNetFx48' }
        $net35 = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v3.5' -ErrorAction SilentlyContinue).Install
        if ($net35 -eq 1) { Add-Sys '.NET Framework 3.5' '正常' '已启用，老游戏老软件能跑。' }
        else { Add-Sys '.NET Framework 3.5' '注意' '未启用。老游戏/老软件需要时勾选，软件内用 DISM 直接启用 .NET Framework 3.5。' 'FixNet35' }
        $dotnetDirs = @(Get-ChildItem -LiteralPath (Join-Path $env:ProgramFiles 'dotnet\shared\Microsoft.NETCore.App') -Directory -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
        if ($dotnetDirs.Count -gt 0) { Add-Sys '.NET Runtime（新版）' '正常' "已装版本：$($dotnetDirs -join '、')。" }
        else { Add-Sys '.NET Runtime（新版）' '注意' '没查到。新软件提示要 .NET 时勾选，软件内 winget 静默装 .NET 8 Runtime，不跳浏览器。' 'FixWinget:Microsoft.DotNet.Runtime.8:.NET 8 Runtime' }
        Set-SysCat 'Dll' 'DLL修复'
        $dxTable = @(
            @{ N = 'DirectX 11 核心（d3d11/dxgi）'; Dlls = @('d3d11.dll','dxgi.dll'); Must = $true },
            @{ N = 'DirectX 9 老游戏组件（d3dx9_43）'; Dlls = @('d3dx9_43.dll'); Must = $false },
            @{ N = '着色器编译器（d3dcompiler_47）'; Dlls = @('d3dcompiler_47.dll'); Must = $false },
            @{ N = '手柄组件 XInput（xinput1_3/1_4）'; Dlls = @('xinput1_3.dll','xinput1_4.dll'); Must = $false },
            @{ N = '游戏音频 XAudio2'; Dlls = @('xaudio2_9.dll','xaudio2_7.dll'); Must = $false }
        )
        foreach ($dx in $dxTable) {
            $missing = @($dx.Dlls | Where-Object { -not (Has-Dll $_) })
            if ($missing.Count -eq 0) { Add-Sys $dx.N '正常' "关键 DLL 都在（$($dx.Dlls -join '、')）。" }
            elseif ($dx.Must) { Add-Sys $dx.N '异常' "缺 $($missing -join '、')，这是系统核心组件，缺了多半系统文件损坏。可勾选跑系统文件检查修复，不要下载单个 DLL。" 'FixSfc' }
            else { Add-Sys $dx.N '注意' "缺 $($missing -join '、')。老游戏报缺 DLL 时勾选，软件内 winget 静默装微软 DirectX（2010）补齐，不要下载单个 DLL。" 'FixWinget:Microsoft.DirectX:DirectX End-User Runtime' }
        }
        # v72 DLL专项: 核心/UCRT/媒体基础分组查缺, 缺了走官方修复不下单个DLL
        $coreDlls = @('kernel32.dll','user32.dll','gdi32.dll','advapi32.dll','shell32.dll','ole32.dll','combase.dll','rpcrt4.dll','sechost.dll','msvcrt.dll')
        $coreMissing = @($coreDlls | Where-Object { -not (Test-Path -LiteralPath (Join-Path $sys32 $_)) })
        if ($coreMissing.Count -eq 0) { Add-Sys '系统核心 DLL' '正常' "核心文件都在（$($coreDlls -join '、')）。" }
        else { Add-Sys '系统核心 DLL' '异常' "缺 $($coreMissing -join '、')，这是 Windows 本体文件，缺了多半系统损坏。勾选跑官方 sfc+DISM 补回，补不回就装齐更新重启、再不行用微软官方镜像修复安装；不要网上下载单个 DLL。" 'FixSfc' }
        $ucrtMissing = @(@('ucrtbase.dll','api-ms-win-crt-runtime-l1-1-0.dll') | Where-Object { -not (Has-Dll $_) })
        if ($ucrtMissing.Count -eq 0) { Add-Sys 'UCRT 通用运行库 DLL' '正常' 'ucrtbase 在，新版软件/游戏能跑。' }
        else { Add-Sys 'UCRT 通用运行库 DLL' '异常' "缺 $($ucrtMissing -join '、')，报 api-ms-win-crt 缺失就是它。勾选软件内静默重装 VC++ 2015-2022 x64 补齐，不要下载单个 DLL。" 'FixVcRedist:2015-2022:x64' }
        $mfMissing = @(@('mfplat.dll','mf.dll','mfreadwrite.dll') | Where-Object { -not (Has-Dll $_) })
        if ($mfMissing.Count -eq 0) { Add-Sys '媒体基础 DLL（音视频播放）' '正常' 'mfplat 等都在，浏览器/播放器解码正常。' }
        else { Add-Sys '媒体基础 DLL（音视频播放）' '注意' "缺 $($mfMissing -join '、')，视频没声音/播放器报错可能卡在这。勾选软件内 DISM 启用媒体播放功能补齐，不要下载单个 DLL。" 'FixMediaFeature' }
        Set-SysCat 'Game' '游戏异常修复'
        if (Has-Dll 'OpenAL32.dll') { Add-Sys 'OpenAL 游戏音频' '正常' '已装。' }
        else { Add-Sys 'OpenAL 游戏音频' '注意' '未装。部分老游戏没声音/报缺 OpenAL32.dll 时勾选软件内 winget 静默装 OpenAL。' 'FixWinget:OpenAL.OpenAL:OpenAL' }
        $xna = $null -ne (Get-ChildItem -LiteralPath (Join-Path $env:SystemRoot 'Microsoft.NET\assembly\GAC_32') -Directory -Filter 'Microsoft.Xna.Framework*' -ErrorAction SilentlyContinue | Select-Object -First 1)
        if ($xna) { Add-Sys 'XNA 游戏框架' '正常' '已装。' }
        else { Add-Sys 'XNA 游戏框架' '注意' '未装。少数老游戏需要时勾选软件内 winget 静默装 XNA Framework 4.0。' 'FixWinget:Microsoft.XNARedist:XNA Framework Redistributable 4.0' }
        $physx = @(Find-App 'PhysX')
        if ($physx.Count -gt 0 -or (Has-Dll 'PhysXLoader.dll')) { Add-Sys 'NVIDIA PhysX 物理引擎' '正常' "已装$(if ($physx.Count -gt 0) { '：' + $physx[0] })。" }
        elseif ($uninstallTimeout) { Add-Sys 'NVIDIA PhysX 物理引擎' '注意' '已装软件清单查询超时，装没装没判断，重跑检测再看。' }
        else { Add-Sys 'NVIDIA PhysX 物理引擎' '注意' '没查到。老游戏报缺 PhysX 时勾选软件内 winget 静默装 PhysX。' 'FixWinget:Nvidia.PhysX:NVIDIA PhysX System Software' }
        Set-SysCat 'Runtime' '运行库修复'
        $desktopDirs = @(Get-ChildItem -LiteralPath (Join-Path $env:ProgramFiles 'dotnet\shared\Microsoft.WindowsDesktop.App') -Directory -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
        if ($desktopDirs.Count -gt 0) { Add-Sys '.NET 桌面运行时' '正常' "已装版本：$($desktopDirs -join '、')，WPF/WinForms 新软件能跑。" }
        else { Add-Sys '.NET 桌面运行时' '注意' '没查到。新版桌面软件提示要 .NET Desktop Runtime 时勾选，软件内 winget 静默装 .NET 8 桌面运行时。' 'FixWinget:Microsoft.DotNet.DesktopRuntime.8:.NET 8 桌面运行时' }
        $java = @(Find-App '^Java|Java\(TM\)|JDK|JRE')
        if ($java.Count -gt 0) { Add-Sys 'Java 运行环境' '正常' "已装：$($java[0])。不用 Java 的软件可不管它，装了记得保持更新。" }
        else { Add-Sys 'Java 运行环境' '正常' '未装。没软件需要就不用装，少一个攻击面。' }
    } catch { Add-Sys '运行库检测' '注意' "这一类没查完：$($_.Exception.Message)，不影响其它检测。" }

    # ---- 2. 电脑声音 ----
    Set-SysCat 'Sound' '电脑声音'
    try {
        Set-Status '电脑异常修复检测(3/9)：声音和打印机……'; Pump-UI
        $soundBad = 0
        if (-not (Svc-Row 'RpcSs' '远程过程调用 RPC（音频依赖）' '它停了音频服务也起不来，先启动它。')) { $soundBad++ }
        if (-not (Svc-Row 'AudioEndpointBuilder' '音频端点' '它停了输出设备列表会空。')) { $soundBad++ }
        if (-not (Svc-Row 'Audiosrv' 'Windows 音频' '没声音先看它是不是停了。')) { $soundBad++ }
        $soundDevs = @(); $sdData = Prefetch-Data 'SoundDevices'; if ($null -ne $sdData) { $soundDevs = @($sdData) }
        if (Prefetch-TimedOut 'SoundDevices') { Add-Sys '声卡设备' '注意' '声卡查询超过8秒未返回，已跳过（不代表声卡坏了），其它检测继续。没声音去设备管理器看黄色感叹号。' 'FixAudioDriver' }
        elseif ($soundDevs.Count -eq 0) { $soundBad++; Add-Sys '声卡设备' '异常' '没查到任何声卡。勾选一键声音修复会重启音频服务并重扫设备；仍没有就去联想官网按机型重装声卡驱动。' 'FixAudioAll' }
        foreach ($d in $soundDevs) {
            $drvText = ''
            if ($d.DriverVersion) { $drvText = "驱动 $($d.DriverVersion)" }
            if ($d.DriverProvider) { $drvText += "（$($d.DriverProvider)$(if ($d.DriverDateText) { '，' + $d.DriverDateText })）" }
            if (-not $drvText) { $drvText = '驱动版本没读到' }
            if ([int]$d.ErrorCode -ne 0 -or $d.Status -ne 'OK') {
                $soundBad++
                Add-Sys "声卡驱动：$($d.Name)" '异常' "设备状态 $($d.Status)，错误代码 $($d.ErrorCode)，$drvText。勾选修复会重启音频服务链+重扫设备；驱动仍异常会打开 Windows 可选更新引导装官方驱动，也可去联想官网按机型下 Realtek/Nahimic。别用驱动精灵，别下单个 DLL。" 'FixAudioDriver'
            } elseif ($d.DriverProvider -match 'Microsoft' -and $d.Name -match 'Realtek') {
                Add-Sys "声卡驱动：$($d.Name)" '注意' "现在用的是微软通用驱动（$drvText），能出声但音效/耳机识别可能不全。勾选修复会引导去 Windows 可选更新/联想官网装原厂驱动，不乱下。" 'FixAudioDriver'
            } else {
                Add-Sys "声卡驱动：$($d.Name)" '正常' "设备状态正常，$drvText。没声音先确认右下角喇叭输出设备选对、没静音。"
            }
        }
        $endpoints = @(); $epData = Prefetch-Data 'AudioEndpoints'; if ($null -ne $epData) { $endpoints = @($epData) }
        if (Prefetch-TimedOut 'AudioEndpoints') { Add-Sys '播放/录制设备' '注意' '音频设备查询超过8秒未返回，已跳过（不代表没声音），其它检测继续。' 'OpenDeviceMgr' }
        elseif ($endpoints.Count -gt 0) { Add-Sys '播放/录制设备' '正常' "可用设备 $($endpoints.Count) 个：$($endpoints -join '、')。没声音先在右下角喇叭里确认输出设备选对。" }
        else { $soundBad++; Add-Sys '播放/录制设备' '异常' '没列出可用播放/录制设备，多半音频服务或声卡驱动异常。勾选一键声音修复重启音频服务链并重扫设备。' 'FixAudioAll' }
        $micConsent = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone' -ErrorAction SilentlyContinue).Value
        if ($micConsent -eq 'Deny') { Add-Sys '麦克风权限' '注意' '系统麦克风总开关是关的，通话/录音会没声音。' 'FixMic' }
        else { Add-Sys '麦克风权限' '正常' '系统麦克风权限开着，通话没声音再查单个应用的权限。' }
        if ($soundBad -gt 0) { Add-Sys '电脑声音一键修复' '异常' "声音类发现 $soundBad 项异常。勾选这一项一次修：按顺序重启音频服务链（RPC→音频端点→Windows 音频）、重扫声卡设备；驱动仍报错就打开 Windows 可选更新引导装官方驱动。修前会建还原点。" 'FixAudioAll' }
        else { Add-Sys '电脑声音一键修复' '正常' '声音类没发现异常。偶发没声音/设备消失时勾选这一项，重启音频服务链并重扫设备，一般就回来。' 'FixAudioRestart' }
    } catch { Add-Sys '声音检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 3. 打印机 ----
    Set-SysCat 'Optimize' '系统优化'
    try {
        [void](Svc-Row 'Spooler' '打印后台处理' '打不了印先到 services.msc 把它设为自动并启动。')
        $printers = @(); $prData = Prefetch-Data 'Printers'; if ($null -ne $prData) { $printers = @($prData) }
        if (Prefetch-TimedOut 'Printers') { Add-Sys '打印机' '注意' '打印机查询超过8秒未返回，已跳过（不代表打印机坏了），其它检测继续。打不了印看设置-蓝牙和设备-打印机和扫描仪。' }
        elseif ($printers.Count -eq 0) { Add-Sys '打印机' '正常' '没装打印机。不打印就不用管，要打印在设置-蓝牙和设备-打印机和扫描仪里添加。' }
        $totalJobs = 0
        foreach ($p in $printers) {
            $jobs = [int]$p.Jobs
            $totalJobs += $jobs
            $defText = if ($p.Default) { '，默认打印机' } else { '' }
            if ($p.PrinterStatus -eq 'Normal' -or $p.PrinterStatus -eq 0) {
                Add-Sys "打印机：$($p.Name)" '正常' "状态正常$defText，排队任务 $jobs 个。"
            } else {
                Add-Sys "打印机：$($p.Name)" '注意' "状态 $($p.PrinterStatus)$defText，排队任务 $jobs 个。打不了先看是否脱机/缺纸，可勾选清理卡住的任务再打。" 'FixPrintJobs'
            }
        }
        if ($totalJobs -gt 0) { Add-Sys '打印队列' '注意' "一共卡着 $totalJobs 个打印任务。可勾选一键清理全部卡住的任务再重新打。" 'FixPrintJobs' }
    } catch { Add-Sys '打印机检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 4. 网络异常 ----
    Set-SysCat 'Optimize' '系统优化'
    try {
        Set-Status '电脑异常修复检测(4/9)：网络……'; Pump-UI
        $adapters = @(); $naData = Prefetch-Data 'NetAdapters'; if ($null -ne $naData) { $adapters = @($naData) }
        if (Prefetch-TimedOut 'NetAdapters') { Add-Sys '网卡' '注意' '网卡查询超过8秒未返回，已跳过（不代表断网），其它检测继续。' 'OpenDeviceMgr' }
        elseif ($adapters.Count -eq 0) { Add-Sys '网卡' '异常' '没有处于连接状态的网卡。查网线/WiFi 是否连上，设备管理器里网卡有没有感叹号。' 'OpenDeviceMgr' }
        foreach ($a in $adapters) {
            Add-Sys "网卡：$($a.Name)" '正常' "$($a.InterfaceDescription)，速率 $($a.LinkSpeed)。网络急救时可勾选重启这块网卡（会断网几秒）。" "RestartAdapter:$($a.Name)"
        }
        $gateways = @(); $gwData = Prefetch-Data 'Gateways'; if ($null -ne $gwData) { $gateways = @($gwData) }
        if (Prefetch-TimedOut 'Gateways') { Add-Sys '默认网关' '注意' '网关/IP配置查询超过8秒未返回，已跳过（不代表上不了网），其它检测继续；也可勾选刷新 DNS 缓存试试。' 'FixDnsFlush' }
        elseif ($gateways.Count -eq 0) { Add-Sys '默认网关' '注意' '没拿到网关地址，上不了网多半卡在这。重启路由器，或断开重连 WiFi；也可勾选刷新 DNS 缓存试试。' 'FixDnsFlush' }
        foreach ($gw in $gateways) {
            $pingOk = $false
            try { & ping.exe -n 1 -w 800 $gw | Out-Null; $pingOk = ($LASTEXITCODE -eq 0) } catch { $pingOk = $false }  # v66 ping限时800ms, 不卡检测
            if ($pingOk) { Add-Sys "网关连通性（$gw）" '正常' '能 ping 通路由器，本地网络通。' }
            else { Add-Sys "网关连通性（$gw）" '注意' 'ping 不通路由器（也可能是路由器禁 ping）。上不了网先重启路由器和电脑网卡，也可勾选刷新 DNS 缓存。' 'FixDnsFlush' }
        }
        $dnsServers = @(); $dnsData = Prefetch-Data 'DnsServers'; if ($null -ne $dnsData) { $dnsServers = @($dnsData) }
        if (Prefetch-TimedOut 'DnsServers') { Add-Sys 'DNS 服务器' '注意' 'DNS 查询超过8秒未返回，已跳过（不代表 DNS 坏了），其它检测继续；也可勾选刷新 DNS 缓存。' 'FixDnsFlush' }
        elseif ($dnsServers.Count -gt 0) { Add-Sys 'DNS 服务器' '正常' "当前 DNS：$($dnsServers -join '、')。网页打不开但 QQ 能上可勾选刷新 DNS 缓存（不改 DNS 服务器）。" 'FixDnsFlush' }
        else { Add-Sys 'DNS 服务器' '注意' '没查到 DNS。网页打不开时在网卡设置里手动填 223.5.5.5，也可先勾选刷新 DNS 缓存。' 'FixDnsFlush' }
        $proxyEnable = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction SilentlyContinue).ProxyEnable
        $proxyServer = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction SilentlyContinue).ProxyServer
        $tunAdapter = @($adapters | Where-Object { $_.Name -match 'TUN|Wintun|FlClash|Clash|Meta' -or $_.InterfaceDescription -match 'Wintun|TUN|Clash' })
        $proxyText = if ($proxyEnable -eq 1) { "系统代理开着（$proxyServer）" } else { '系统代理关着' }
        $tunText = if (Prefetch-TimedOut 'NetAdapters') { '网卡查询超时，TUN 未判断' } elseif ($tunAdapter.Count -gt 0) { "检测到 TUN 虚拟网卡（$($tunAdapter[0].Name)），代理软件在接管流量" } else { '没检测到 TUN 虚拟网卡' }
        Add-Sys '代理/TUN 现状' '正常' "$proxyText；$tunText。只报现状，本工具不动代理设置。上不了网先看代理软件节点是否正常；勾选可打开系统代理设置页。" 'OpenUrl:ms-settings:network-proxy'
    } catch { Add-Sys '网络检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 5. 游戏必备 ----
    Set-SysCat 'Game' '游戏异常修复'
    try {
        Set-Status '电脑异常修复检测(5/9)：游戏组件和显卡……'; Pump-UI
        $gpus = @(); $gpuData = Prefetch-Data 'Gpus'; if ($null -ne $gpuData) { $gpus = @($gpuData) }
        if (Prefetch-TimedOut 'Gpus') { Add-Sys '显卡' '注意' '显卡查询超过8秒未返回，已跳过（不代表显卡坏了），其它检测继续。' 'OpenDeviceMgr' }
        foreach ($g in $gpus) {
            $dateText = if ($g.DriverDateText) { '，驱动日期 ' + $g.DriverDateText } else { '' }
            if ($g.Status -eq 'OK') { Add-Sys "显卡：$($g.Name)" '正常' "驱动版本 $($g.DriverVersion)$dateText。更新驱动去 NVIDIA/联想官网，别用驱动精灵类软件。" }
            else { Add-Sys "显卡：$($g.Name)" '异常' "设备状态 $($g.Status)，驱动 $($g.DriverVersion)$dateText。去官网重装显卡驱动。" 'OpenDeviceMgr' }
        }
        if (Test-Path -LiteralPath (Join-Path $sys32 'GameInput.dll')) { Add-Sys 'GameInput 手柄组件' '正常' '在，手柄输入正常。' }
        else { Add-Sys 'GameInput 手柄组件' '注意' '没查到。手柄异常时勾选软件内 winget 静默装 GameInput。' 'FixWinget:Microsoft.GameInput:GameInput 手柄组件' }
        if (Prefetch-TimedOut 'XboxApp') { Add-Sys 'Xbox 应用' '注意' 'Xbox 应用查询超过8秒未返回，已跳过，其它检测继续。' }
        elseif (Prefetch-Data 'XboxApp') { Add-Sys 'Xbox 应用' '正常' '已装，PC Game Pass 能用。' }
        else { Add-Sys 'Xbox 应用' '正常' '未装。不玩 Xbox/PC Game Pass 就不用装。' }
        $gameMode = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\GameBar' -ErrorAction SilentlyContinue).AllowAutoGameMode
        if ($gameMode -eq 1) { Add-Sys 'Windows 游戏模式' '正常' '开着，玩游戏时系统会优先给游戏资源。' }
        elseif ($gameMode -eq 0) { Add-Sys 'Windows 游戏模式' '注意' '关着。打开游戏模式帧数更稳。' 'FixGameMode' }
        else { Add-Sys 'Windows 游戏模式' '正常' '默认状态（没手动改过），一般不用管。' }
        foreach ($g2 in $gpus) {
            $drvAgeDays = $null
            try { if ($g2.DriverDateText) { $drvAgeDays = [int]((Get-Date) - [DateTime]::ParseExact($g2.DriverDateText, 'yyyy-MM-dd', $null)).TotalDays } } catch { $drvAgeDays = $null }
            if ($null -ne $drvAgeDays -and $drvAgeDays -gt 365 -and $g2.Name -match 'NVIDIA|RTX|GTX') {
                Add-Sys "显卡驱动新旧：$($g2.Name)" '注意' "驱动日期 $($g2.DriverDateText)，一年多没更新了，新游戏可能掉帧/报错。去 NVIDIA 官网或联想官网更新，别用驱动精灵。勾选修复会在程序内自动装 Windows 官方驱动更新，不用手动开设备管理器。" 'FixDriverUpdateAll'
            }
        }
        $gameSvc = $svcMap['GamingServices']
        if ($gameSvc) { Add-Sys '游戏服务 GamingServices' '正常' "服务在（$($gameSvc.Status)/$($gameSvc.StartType)），不用游戏时停着是正常的。" }
        else { Add-Sys '游戏服务 GamingServices' '注意' '没查到游戏服务，Xbox/PC Game Pass 游戏可能装不上。装 Xbox 应用会自动带上它。' }
        $dvrOn = (Get-ItemProperty -Path 'HKCU:\System\GameConfigStore' -ErrorAction SilentlyContinue).GameDVR_Enabled
        $capOn = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR' -ErrorAction SilentlyContinue).AppCaptureEnabled
        if ($dvrOn -eq 1 -or $capOn -eq 1) { Add-Sys '后台游戏录制 GameDVR' '注意' '后台录制开着，会吃一点帧数。不用录屏就勾选关掉，帧数更稳（可在设置-游戏里开回）。' 'FixGameDvr' }
        else { Add-Sys '后台游戏录制 GameDVR' '正常' '后台录制关着，不抢游戏性能。' }
        $hags = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -ErrorAction SilentlyContinue).HwSchMode
        if ($hags -eq 2) { Add-Sys '硬件加速 GPU 调度' '正常' '开着，RTX 4060 能吃到这份性能。' }
        elseif ($hags -eq 1) { Add-Sys '硬件加速 GPU 调度' '注意' '关着。打开后重启生效。' 'FixHags' }
        else { Add-Sys '硬件加速 GPU 调度' '正常' '默认状态，RTX 4060 一般默认开，不用管。' }
    } catch { Add-Sys '游戏组件检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 6. 电脑卡慢 ----
    Set-SysCat 'Slow' '电脑卡慢优化'
    try {
        Set-Status '电脑异常修复检测(6/9)：卡慢因素……'; Pump-UI
        $disks = @(); $diskData = Prefetch-Data 'LogicalDisks'; if ($null -ne $diskData) { $disks = @($diskData) }
        if (Prefetch-TimedOut 'LogicalDisks') { Add-Sys '磁盘剩余空间' '注意' '磁盘查询超过8秒未返回，已跳过，其它检测继续。' }
        foreach ($d in $disks) {
            $freeGB = [Math]::Round($d.FreeSpace / 1GB, 1)
            $totalGB = [Math]::Round($d.Size / 1GB, 0)
            $freePct = if ($d.Size -gt 0) { [Math]::Round($d.FreeSpace * 100 / $d.Size, 0) } else { 0 }
            if ($d.DeviceID -eq $env:SystemDrive -and $freeGB -lt 20) {
                Add-Sys "$($d.DeviceID) 盘剩余空间" '异常' "只剩 ${freeGB}GB / ${totalGB}GB（${freePct}%），系统盘低于 20GB 会明显卡、更新也会失败。先一键清理缓存，再看隔离区要不要彻底删；勾选可打开系统磁盘清理。" 'OpenCleanMgr'
            } elseif ($freePct -lt 10) {
                Add-Sys "$($d.DeviceID) 盘剩余空间" '注意' "剩 ${freeGB}GB / ${totalGB}GB（${freePct}%），快满了，删点大文件或挪到别的盘；勾选可打开系统磁盘清理。" 'OpenCleanMgr'
            } else {
                Add-Sys "$($d.DeviceID) 盘剩余空间" '正常' "剩 ${freeGB}GB / ${totalGB}GB（${freePct}%），够用。"
            }
        }
        $phys = @(); $physData = Prefetch-Data 'PhysicalDisks'; if ($null -ne $physData) { $phys = @($physData) }
        if (Prefetch-TimedOut 'PhysicalDisks') {
            Add-Sys '硬盘健康' '注意' '硬盘健康查询超过8秒未返回，已跳过（不代表硬盘有问题），其它检测继续，卡顿明显时用厂商工具查。'
        } elseif ($phys.Count -eq 0) {
            Add-Sys '硬盘健康' '注意' '这台机器没查到硬盘健康状态（SMART），不代表硬盘有问题，卡顿明显时用厂商工具查。'
        } else {
            foreach ($pd in $phys) {
                $hsText = switch ([string]$pd.HealthStatus) { '0' { 'Healthy' } 'Healthy' { 'Healthy' } '1' { 'Warning' } 'Warning' { 'Warning' } '2' { 'Unhealthy' } 'Unhealthy' { 'Unhealthy' } default { [string]$pd.HealthStatus } }
                if ($hsText -eq 'Healthy') { Add-Sys "硬盘健康：$($pd.FriendlyName)" '正常' "$($pd.MediaType) 硬盘，健康状态 Healthy（正常）。" }
                else { Add-Sys "硬盘健康：$($pd.FriendlyName)" '异常' "健康状态 $hsText。勾选修复会在程序内深查 SMART 可靠性计数并对系统盘做在线扫描，结果直接报给你，不用你手动开设备管理器；真有坏道先备份重要文件。" 'FixDiskHealth' }
            }
        }
        $os = Prefetch-Data 'OsMemory'
        $memTotal = if ($os) { [Math]::Round($os.TotalVisibleMemorySize / 1MB, 1) } else { 0 }
        $memFree = if ($os) { [Math]::Round($os.FreePhysicalMemory / 1MB, 1) } else { 0 }
        $memUsePct = if ($memTotal -gt 0) { [Math]::Round(($memTotal - $memFree) * 100 / $memTotal, 0) } else { 0 }
        if (Prefetch-TimedOut 'OsMemory' -or $memTotal -le 0) { Add-Sys '内存占用' '注意' '内存查询未返回或超时，已跳过（不代表内存有问题），其它检测继续；勾选可打开任务管理器。' 'OpenTaskMgr' }
        elseif ($memFree -lt 1 -and $memTotal -gt 0) { Add-Sys '内存占用' '异常' "共 ${memTotal}GB，可用只剩 ${memFree}GB（已用 ${memUsePct}%），会卡。关掉占内存的软件，或重启一次；勾选可打开任务管理器。" 'OpenTaskMgr' }
        elseif ($memUsePct -gt 85) { Add-Sys '内存占用' '注意' "共 ${memTotal}GB，可用 ${memFree}GB（已用 ${memUsePct}%），偏高。看下面占内存前几名的进程；勾选可打开任务管理器。" 'OpenTaskMgr' }
        else { Add-Sys '内存占用' '正常' "共 ${memTotal}GB，可用 ${memFree}GB（已用 ${memUsePct}%），健康。" }
        $procs = @(); $procData = Prefetch-Data 'Processes'; if ($null -ne $procData) { $procs = @($procData) }
        if (Prefetch-TimedOut 'Processes') {
            Add-Sys '当前进程与占内存大户' '注意' '进程查询超过8秒未返回，已跳过，其它检测继续；勾选可打开任务管理器。' 'OpenTaskMgr'
        } else {
            $topMem = @($procs | Sort-Object { $_.WorkingSet64 } -Descending | Select-Object -First 5 | ForEach-Object { "$($_.ProcessName) $([Math]::Round($_.WorkingSet64/1MB,0))MB" })
            Add-Sys '当前进程与占内存大户' '正常' "共 $($procs.Count) 个进程。占内存前五：$($topMem -join '、')。不认识的大户先别乱杀，截图问小鱼。"
        }
        $cpuLoad = Prefetch-Data 'CpuLoad'
        if (Prefetch-TimedOut 'CpuLoad') { Add-Sys 'CPU 当前占用' '注意' 'CPU 查询超过8秒未返回，已跳过，其它检测继续；勾选可打开任务管理器。' 'OpenTaskMgr' }
        elseif ($null -ne $cpuLoad) {
            if ($cpuLoad -gt 85) { Add-Sys 'CPU 当前占用' '注意' "现在 $cpuLoad%，偏高。等后台任务跑完；勾选可打开任务管理器看谁在吃 CPU。" 'OpenTaskMgr' }
            else { Add-Sys 'CPU 当前占用' '正常' "现在 $cpuLoad%，正常。" }
        }
        $startupNames = New-Object System.Collections.Generic.List[string]
        foreach ($rk in @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run','HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run')) {
            $props = Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue
            if ($props) { foreach ($p in $props.PSObject.Properties) { if ($p.Name -notlike 'PS*') { $startupNames.Add($p.Name) } } }
        }
        foreach ($sf in @((Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Startup'), (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Startup'))) {
            foreach ($f in (Get-ChildItem -LiteralPath $sf -File -Force -ErrorAction SilentlyContinue)) {
                if ($f.Name -ne 'desktop.ini') { $startupNames.Add($f.BaseName) }
            }
        }
        if ($startupNames.Count -gt 15) { Add-Sys '开机启动项' '注意' "共 $($startupNames.Count) 个偏多，开机会慢：$($startupNames -join '、')。点本工具「开机加速」可逐项禁用（可恢复）。" 'OpenUrl:ms-settings:startupapps' }
        else { Add-Sys '开机启动项' '正常' "共 $($startupNames.Count) 个：$($startupNames -join '、')。" }
        $dumps = @(Get-ChildItem -LiteralPath (Join-Path $env:SystemRoot 'Minidump') -File -ErrorAction SilentlyContinue)
        $bigDump = Get-Item -LiteralPath (Join-Path $env:SystemRoot 'MEMORY.DMP') -Force -ErrorAction SilentlyContinue
        if ($dumps.Count -gt 0 -or $bigDump) {
            $latest = if ($dumps.Count -gt 0) { ($dumps | Sort-Object LastWriteTime -Descending | Select-Object -First 1).LastWriteTime.ToString('yyyy-MM-dd') } else { '无小转储' }
            Add-Sys '蓝屏记录' '注意' "蓝屏小转储 $($dumps.Count) 个（最近 $latest）$(if ($bigDump) { '，还有大转储 MEMORY.DMP ' + (Format-Size $bigDump.Length) })。偶尔一次不用慌，频繁蓝屏查显卡驱动和内存。"
        } else { Add-Sys '蓝屏记录' '正常' '没有蓝屏转储，系统稳。' }
        if ($cat -eq 'All' -or $cat -eq 'Slow') { try {
            $bootEv = Get-WinEvent -LogName 'Microsoft-Windows-Diagnostics-Performance/Operational' -FilterXPath '*[System[(EventID=100)]]' -MaxEvents 1 -ErrorAction Stop
            $bootMs = $null
            if ($bootEv.Message -match '(?:Boot Duration|启动持续时间)[^0-9]*([0-9]+)\s*ms') { $bootMs = [int]$Matches[1] }
            if ($bootMs) {
                $bootSec = [Math]::Round($bootMs / 1000, 0)
                if ($bootSec -gt 120) { Add-Sys '最近开机耗时' '注意' "上次开机约 $bootSec 秒偏慢。先看上面开机启动项，再点「开机加速」逐项禁用（可恢复）。" 'OpenUrl:ms-settings:startupapps' }
                else { Add-Sys '最近开机耗时' '正常' "上次开机约 $bootSec 秒，正常。" }
            }
        } catch { } }
        $rebootPending = (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
        if ($rebootPending) { Add-Sys '待重启更新' '注意' '有更新等重启。重启一次能解决不少卡慢和异常，找个空闲时间重启；勾选可打开 Windows 更新页。' 'OpenUrl:ms-settings:windowsupdate' }
        else { Add-Sys '待重启更新' '正常' '没有等重启的更新。' }
    } catch { Add-Sys '卡慢检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 7. 系统优化现状 ----
    Set-SysCat 'Optimize' '系统优化'
    try {
        $winVer = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue
        if ($winVer) { Add-Sys '系统版本' '正常' "$($winVer.ProductName) $($winVer.DisplayVersion)（内部版本 $($winVer.CurrentBuild).$($winVer.UBR)）。系统文件老报错先装齐 Windows 更新再跑 DLL 修复。" }
        $vfx = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' -ErrorAction SilentlyContinue).VisualFXSetting
        if ($vfx -eq 2) { Add-Sys '视觉效果' '正常' '已调为性能优先，动画最少、最跟手。' }
        elseif ($vfx -eq 3) { Add-Sys '视觉效果' '正常' '自定义视觉效果，按你现在的设置走，不动它。' }
        else { Add-Sys '视觉效果' '正常' '默认外观优先，好看。觉得窗口动画拖沓可在设置-辅助功能-视觉效果里关动画，本工具不自动改外观。' }
        Set-Status '电脑异常修复检测(7/9)：系统优化现状……'; Pump-UI
        $hiber = Get-Item -LiteralPath (Join-Path $env:SystemDrive 'hiberfil.sys') -Force -ErrorAction SilentlyContinue
        if ($hiber) { Add-Sys '休眠文件' '正常' "休眠开着，休眠文件 $(Format-Size $hiber.Length)。不用休眠可管理员运行 powercfg /h off 省空间，本工具不自动改。" }
        else { Add-Sys '休眠文件' '正常' '休眠已关闭，不占 C 盘空间。' }
        $fastBoot = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -ErrorAction SilentlyContinue).HiberbootEnabled
        if ($fastBoot -eq 1) { Add-Sys '快速启动' '正常' '开着，开机快。驱动/更新出怪问题时可关掉试试。' }
        elseif ($fastBoot -eq 0) { Add-Sys '快速启动' '正常' '关着，每次都是完整启动，稍慢但干净。想开可勾选修复（需休眠开启才生效）。' 'FixFastBoot' }
        else { Add-Sys '快速启动' '正常' '默认状态，不用管。' }
        $sense = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy' -ErrorAction SilentlyContinue).'01'
        if ($sense -eq 1) { Add-Sys '存储感知' '正常' '开着，系统会自动清临时文件。' }
        elseif ($sense -eq 0) { Add-Sys '存储感知' '注意' '关着。打开后临时文件自动清，省心。' 'FixStorageSense' }
        else { Add-Sys '存储感知' '正常' '默认状态，不用管。' }
        $planName = Prefetch-Data 'PowerPlan'
        if (Prefetch-TimedOut 'PowerPlan') { Add-Sys '电源计划' '注意' '电源计划查询超过8秒未返回，已跳过，其它检测继续。' }
        elseif ($planName) { Add-Sys '电源计划' '正常' "当前：$planName。打游戏卡顿时切到高性能/拯救者野兽模式。" }
        $pageAuto = Prefetch-Data 'PageAuto'
        if (Prefetch-TimedOut 'PageAuto' -or $null -eq $pageAuto) { Add-Sys '虚拟内存' '注意' '虚拟内存设置查询未返回或超时，已跳过（没判断是不是手动设置），重跑检测再看。' }
        elseif ($pageAuto) { Add-Sys '虚拟内存' '正常' '系统自动管理，推荐就这样，别手动改小。' }
        else { Add-Sys '虚拟内存' '注意' '手动设置的。设太小会报内存不足，建议改回系统自动管理（重启生效）。' 'FixPageAuto' }
        $rpCount = Prefetch-Data 'RestorePoints'
        if (Prefetch-TimedOut 'RestorePoints') { Add-Sys '系统还原点' '注意' '还原点查询超过8秒未返回，已跳过（不代表没有还原点），其它检测继续。勾选修复可直接建一个。' 'FixRestorePoint' }
        elseif ($null -eq $rpCount) { Add-Sys '系统还原点' '注意' '没查到还原点（可能系统保护关着）。勾选修复会尝试打开系统保护并建还原点。' 'FixRestorePoint' }
        elseif ([int]$rpCount -gt 0) { Add-Sys '系统还原点' '正常' "有 $rpCount 个还原点。装驱动/大更新前本工具的「创建系统还原点」按钮也能手动建。" }
        else { Add-Sys '系统还原点' '注意' '一个还原点都没有。勾选修复可直接建一个，系统出事能退回去。' 'FixRestorePoint' }
        Add-Sys '图标/缩略图缓存' '正常' '桌面图标错乱/缩略图不显示时，勾选修复可重建图标缓存（桌面会闪一下）。' 'FixIconCache'
        [void](Svc-Row 'wuauserv' 'Windows 更新' '更新服务停了收不到安全补丁。' 'Manual')
        $auOptions = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update' -ErrorAction SilentlyContinue).AUOptions
        if ($auOptions -eq 1) { Add-Sys 'Windows 自动更新' '注意' '自动更新被关了。安全补丁不装风险大，勾选修复可恢复自动更新。' 'FixAutoUpdate' }
        else { Add-Sys 'Windows 自动更新' '正常' '自动更新开着（默认），补丁会自己装。' }
    } catch { Add-Sys '优化现状检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 8. 系统异常: 关键服务 / 驱动异常设备 / 事件日志 ----
    Set-SysCat 'Optimize' '系统优化'
    try {
        Set-Status '电脑异常修复检测(8/9)：关键服务和异常设备……'; Pump-UI
        [void](Svc-Row 'WinDefend' 'Windows Defender 防毒' '防毒服务停了很危险。装了火绒等第三方杀毒时它会自动让位，那种情况不用管。')
        [void](Svc-Row 'MpsSvc' 'Windows 防火墙' '防火墙停了电脑裸奔，到 services.msc 设为自动并启动。')
        [void](Svc-Row 'WSearch' 'Windows 搜索索引' '它停了搜文件会很慢。' 'AutomaticDelayedStart')
        [void](Svc-Row 'BITS' '后台传输 BITS' '它停了 Windows 更新下载会卡。' 'Manual')
        [void](Svc-Row 'Dhcp' 'DHCP 自动获取 IP' '它停了拿不到 IP 上不了网，到 services.msc 设为自动并启动。')
        [void](Svc-Row 'Dnscache' 'DNS 客户端缓存' '它停了网页解析会出问题，到 services.msc 设为自动并启动。')
        # v68 事件日志在并行预取里查一次, worker 内直接算好 MMCSS/DCOM/总数, 不把200条大消息搬回来
        $evData = Prefetch-Data 'WinEvents'
        $evTimeout = Prefetch-TimedOut 'WinEvents'
        $evCount = if ($evData) { [int]$evData.Count } else { 0 }
        $evMmcssCount = if ($evData) { [int]$evData.MmcssCount } else { 0 }
        $evDcomCount = if ($evData) { [int]$evData.DcomCount } else { 0 }
        Set-SysCat 'Dll' 'DLL修复'
        # v63: 事件日志两项专项检测(MMCSS文件找不到 / Camera Frame Server DCOM报错)
        try {
            $mmDll = Join-Path $sys32 'mmcss.dll'
            $mmSvc = $svcMap['MMCSS']
            $mmReg = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\MMCSS' -ErrorAction SilentlyContinue
            $mmParam = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\MMCSS\Parameters' -ErrorAction SilentlyContinue
            $mmEvents = $evMmcssCount
            $mmEventText = if ($evTimeout) { '事件日志查询超时，同类错误未统计' } else { "近7天同类错误约 $mmEvents 条" }
            if (-not (Test-Path -LiteralPath $mmDll)) {
                Add-Sys '多媒体调度服务 MMCSS' '异常' "系统文件 mmcss.dll 不见了（$mmDll），所以事件日志反复报「Multimedia Class Scheduler 服务文件找不到」，$mmEventText。勾选修复会先备份注册表，再跑官方 sfc+DISM 把文件补回，最后恢复服务注册并启动；不要网上下载单个 DLL。" 'FixMmcss'
            } elseif (-not $mmSvc -or -not $mmReg) {
                Add-Sys '多媒体调度服务 MMCSS' '异常' "mmcss.dll 在，但 MMCSS 服务注册丢了，$mmEventText。勾选修复会先备份注册表，再恢复官方服务注册（svchost -k netsvcs + mmcss.dll）并启动。" 'FixMmcss'
            } elseif ($mmSvc.Status -ne 'Running') {
                Add-Sys '多媒体调度服务 MMCSS' '异常' "mmcss.dll 在，但服务状态是 $($mmSvc.Status)（启动类型 $($mmSvc.StartType)），$mmEventText。勾选修复会先备份注册表，核对 ImagePath/ServiceDll 后设为自动并启动。" 'FixMmcss'
            } elseif ($mmParam -and $mmParam.ServiceDll -and ([string]$mmParam.ServiceDll -notmatch 'mmcss\.dll')) {
                Add-Sys '多媒体调度服务 MMCSS' '注意' "服务在运行，但注册表 ServiceDll 指向 $($mmParam.ServiceDll)，不是官方 mmcss.dll。勾选修复会先备份注册表再恢复官方指向。" 'FixMmcss'
            } else {
                Add-Sys '多媒体调度服务 MMCSS' '正常' "mmcss.dll 在，服务正在运行，$mmEventText。"
            }
        } catch { Add-Sys '多媒体调度服务 MMCSS' '注意' "这一项没查完：$($_.Exception.Message)。勾选修复会备份注册表后核对服务与文件。" 'FixMmcss' }
        try {
            $camSvc = $svcMap['FrameServer']; $camMon = $svcMap['FrameServerMonitor']
            $camDll = Join-Path $sys32 'FrameServer.dll'
            $dcomEvents = $evDcomCount
            $dcomEventText = if ($evTimeout) { '事件日志查询超时，DCOM 错误未统计' } else { "近7天 DCOM {B41DB860} 错误约 $dcomEvents 条" }
            $aclNote = 'DCOM 注册表权限只读检查：未改动'
            try {
                $clsidPath = 'HKLM:\SOFTWARE\Classes\CLSID\{B41DB860-64E4-11D2-9906-E49FADC173CA}'
                if (Test-Path -LiteralPath $clsidPath) { $null = Get-Acl -LiteralPath $clsidPath -ErrorAction Stop; $aclNote = 'DCOM 注册表权限只读检查：可读，未改动权限' }
                else { $aclNote = 'DCOM 注册表权限只读检查：CLSID 键没查到，未改动权限' }
            } catch { $aclNote = "DCOM 注册表权限只读检查：读不到（$($_.Exception.Message)），未改动权限" }
            $camState = if ($camSvc) { "$($camSvc.Status)/$($camSvc.StartType)" } else { '没查到服务' }
            $monState = if ($camMon) { "$($camMon.Status)/$($camMon.StartType)" } else { '无监控服务' }
            if (-not (Test-Path -LiteralPath $camDll)) {
                Add-Sys '摄像头帧服务 Camera/DCOM' '异常' "FrameServer.dll 不见了（$camDll），服务状态 $camState，监控 $monState，$dcomEventText。$aclNote。勾选修复会备份相关注册表、跑官方 sfc+DISM 补文件，再重启摄像头服务；不要下载单个 DLL。" 'FixCameraDcom'
            } elseif (-not $camSvc -or $camSvc.StartType -eq 'Disabled' -or $dcomEvents -gt 0) {
                Add-Sys '摄像头帧服务 Camera/DCOM' '注意' "服务状态 $camState，监控 $monState，$dcomEventText（摄像头没在用时它停着是正常的，手动启动即可）。$aclNote。勾选修复会备份相关注册表、恢复手动启动并重启 FrameServer/Monitor，不改 DCOM 权限。" 'FixCameraDcom'
            } else {
                Add-Sys '摄像头帧服务 Camera/DCOM' '正常' "服务状态 $camState，监控 $monState，$dcomEventText。$aclNote。"
            }
        } catch { Add-Sys '摄像头帧服务 Camera/DCOM' '注意' "这一项没查完：$($_.Exception.Message)。勾选修复只重启服务并只读核对权限，不硬改 DCOM。" 'FixCameraDcom' }
        $badDevs = @(); $bdData = Prefetch-Data 'BadDevices'; if ($null -ne $bdData) { $badDevs = @($bdData) }  # v66 服务端过滤 + v68 并行预取
        if (Prefetch-TimedOut 'BadDevices') { Add-Sys '驱动异常设备' '注意' '异常设备查询超过8秒未返回，已跳过（不代表驱动有问题），其它检测继续。去设备管理器看黄色感叹号。' 'OpenDeviceMgr' }
        elseif ($badDevs.Count -eq 0) { Add-Sys '驱动异常设备' '正常' '设备管理器里没有报错的设备，驱动都正常。' }
        foreach ($bd in ($badDevs | Select-Object -First 10)) {
            Add-Sys "异常设备：$($bd.Name)" '异常' "驱动错误代码 $($bd.ConfigManagerErrorCode)。设备管理器里右键更新驱动，或去联想官网按机型下对应驱动。代码 28=没装驱动，10=设备无法启动，43=设备被系统停用。" 'OpenDeviceMgr'
        }
        if ($badDevs.Count -gt 10) { Add-Sys '异常设备（其余）' '异常' "还有 $($badDevs.Count - 10) 个异常设备没列完，去设备管理器看黄色感叹号。" 'OpenDeviceMgr' }
        if ($evTimeout) { Add-Sys '系统事件日志（近7天错误）' '注意' '事件日志查询超过8秒未返回，已跳过（不代表系统有问题），其它检测继续。勾选修复可导出最近错误到桌面，发给小鱼看。' 'FixEventLog' }
        elseif ($evCount -eq 0) { Add-Sys '系统事件日志（近7天错误）' '正常' '近 7 天系统日志没有错误记录，稳。' }
        elseif ($evCount -ge 50) { Add-Sys '系统事件日志（近7天错误）' '注意' "近 7 天系统错误至少 $evCount 条（最多数前 200）。勾选修复可导出最近错误到桌面，发给小鱼看。" 'FixEventLog' }
        else { Add-Sys '系统事件日志（近7天错误）' '正常' "近 7 天系统错误 $evCount 条，少量错误很常见，电脑用着没事就不用管。" }
        # v66 去掉签名驱动全量枚举(纯信息正常行, CIM最慢一档); 驱动状态已由显卡/声卡/异常设备覆盖
        Add-Sys '系统文件完整性' '正常' '怀疑系统文件损坏（老报错/功能缺失）时，勾选本行点修复，会先快速检查组件状态、按需跑 SFC/DISM（不再每次全跑），卡住自动跳过，输出存日志。' 'FixSfc'
    } catch { Add-Sys '系统异常检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    # ---- 9. 常用软件抽查 ----
    Set-SysCat 'Optimize' '系统优化'
    try {
        Set-Status '电脑异常修复检测(9/9)：常用软件抽查……'; Pump-UI
        $browserProg = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\Shell\Associations\UrlAssociations\http\UserChoice' -ErrorAction SilentlyContinue).ProgId
        $browserName = switch -Regex ([string]$browserProg) {
            'Chrome' { 'Chrome' } 'MSEdge' { 'Edge' } 'Firefox' { 'Firefox' } '360' { '360浏览器' } default { if ($browserProg) { $browserProg } else { '没查到' } }
        }
        Add-Sys '默认浏览器' '正常' "当前默认：$browserName。被流氓软件改了默认浏览器时在设置-应用-默认应用里改回来。"
        $office = @(Find-App 'Microsoft (Office|365)|Office 家庭|Office 专业')
        if ($office.Count -gt 0) { Add-Sys 'Office 办公软件' '正常' "已装：$($office[0])。" }
        else { Add-Sys 'Office 办公软件' '正常' '没查到 Office。不用就不用装，要用去微软官网/联想应用商店装正版。' }
        Set-SysCat 'Game' '游戏异常修复'
        $steam = @(Find-App '^Steam$')
        if ($steam.Count -gt 0) { Add-Sys 'Steam' '正常' '已装。游戏报缺 DLL 先装上面运行库，再在 Steam 里验证游戏文件完整性。' }
        Set-SysCat 'Optimize' '系统优化'
        $wechat = @(Find-App '微信|WeChat')
        if ($wechat.Count -gt 0) { Add-Sys '微信电脑版' '正常' "已装：$($wechat[0])。微信卡顿时清它的缓存（本工具只扫缓存里有），别删聊天记录目录。" }
    } catch { Add-Sys '常用软件检测' '注意' "这一类没查完：$($_.Exception.Message)。" }

    Set-ScanButtons $true
    Set-Status "系统修复·$($catNames[$cat])检测完成：共 $($script:SysTotal) 项，异常 $($script:SysBad) 项、注意 $($script:SysWarn) 项、正常 $($script:SysOk) 项。异常排最前，勾选后点「修复已勾选异常」；双击一行看完整说明。$(if ($cat -ne 'All') { '这是分类检测，健康分以全面检测为准。' })"
}

# ---------- 深度扫描: 递归挖到底 ----------
function Scan-Deep {
    Set-ScanButtons $false
    $script:SizeCache = @{}
    Remove-RowsByType @('深度扫描', '占用大户', '大文件')
    $script:CancelScan = $false
    $cacheNames = @('cache','caches','code cache','gpucache','cacheddata','shadercache','dxcache','glcache',
                    'webcache','htmlcache','mediacache','deriveddatacache','.cache','cachestorage',
                    'temp','tmp','crashdumps','dumps','thumbnailcache','thumbcache')
    $logNames = @('logs','log')
    $skipPath = '(?i)\\(Windows|System32|SysWOW64|WinSxS|Installer|DriverStore|servicing|System Volume Information|\$Recycle\.Bin|Recovery|WindowsApps|Microsoft Office|Windows Defender|Windows Kits|Reference Assemblies|\.git|WeChat Files|db_storage)(\\|$)'
    $roots = @($env:APPDATA, $env:LOCALAPPDATA,
               (Join-Path $env:USERPROFILE 'AppData\LocalLow'),
               $env:ProgramData, $env:USERPROFILE,
               ${env:ProgramFiles}, ${env:ProgramFiles(x86)})
    $usersRoot = Join-Path $env:SystemDrive 'Users'
    foreach ($u in (Get-ChildItem -LiteralPath $usersRoot -Directory -Force -ErrorAction SilentlyContinue)) {
        if ($u.Name -in @('Public','Default','Default User','All Users')) { continue }
        if ($u.FullName -eq $env:USERPROFILE) { continue }
        $roots += (Join-Path $u.FullName 'AppData\Local')
        $roots += (Join-Path $u.FullName 'AppData\Roaming')
    }
    # 其它固定盘根目录也扫一层已知垃圾
    foreach ($drv in (Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
        if ($drv.Root -and $drv.Root -ne $env:SystemDrive + '\') { $roots += $drv.Root }
    }
    $foundCount = 0; $dirCount = 0
    $fileGroups = @{}
    foreach ($root in $roots) {
        if ($script:CancelScan) { break }
        if (-not $root -or -not (Test-Path -LiteralPath $root)) { continue }
        $stack = New-Object System.Collections.Generic.Stack[object]
        $stack.Push(@{ Path = $root; Depth = 0 })
        while ($stack.Count -gt 0) {
            Pump-UI; if ($script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
            if ($script:CancelScan) { break }
            $cur = $stack.Pop()
            $dirCount++
            if ($dirCount % 50 -eq 0) {
                Set-Status "深度扫描中……已看 $dirCount 个文件夹，找到 $foundCount 项。当前：$($cur.Path)"
            }
            $children = @(Get-ChildItem -LiteralPath $cur.Path -Directory -Force -ErrorAction SilentlyContinue)
            foreach ($child in $children) {
                if ($child.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
                $full = $child.FullName
                if ($full -match $skipPath) { continue }
                $lname = $child.Name.ToLowerInvariant()
                $isCache = $cacheNames -contains $lname
                $isLog = $logNames -contains $lname
                if ($isCache -or $isLog) {
                    $size = Get-PathSize $full $null
                    $min = if ($isLog) { 20MB } else { 5MB }
                    if ($size -ge $min) {
                        Add-Row '深度扫描' $full $full $size $(if ($isLog) { '深处挖到的日志文件夹' } else { '深处挖到的缓存文件夹，确认后再勾' }) $false 'CacheFolder' ''
                        $foundCount++
                    }
                    continue
                }
                if ($lname -eq 'node_modules') {
                    $size = Get-PathSize $full $null
                    if ($size -ge 100MB) {
                        Add-Row '深度扫描' $full $full $size '开发依赖，删了项目要重新装包' $false 'ResidueFolder' ''
                        $foundCount++
                    }
                    continue
                }
                if ($cur.Depth -lt 8) { $stack.Push(@{ Path = $full; Depth = $cur.Depth + 1 }) }
            }
            # 散落的垃圾文件按文件夹分组: tmp/dmp/bak/chk/old/Thumbs.db/旧log
            foreach ($f in (Get-ChildItem -LiteralPath $cur.Path -File -Force -ErrorAction SilentlyContinue)) {
                $ext = $f.Extension.ToLowerInvariant()
                $isJunk = $ext -in @('.tmp','.temp','.dmp','.bak','.chk','.old') -or $f.Name -eq 'Thumbs.db' -or
                          ($ext -eq '.log' -and $f.LastWriteTime -lt (Get-Date).AddDays(-30))
                if (-not $isJunk) { continue }
                if (-not $fileGroups.ContainsKey($cur.Path)) { $fileGroups[$cur.Path] = [long]0 }
                $fileGroups[$cur.Path] += [long]$f.Length
            }
        }
    }
    foreach ($folder in $fileGroups.Keys) {
        if ($fileGroups[$folder] -ge 10MB) {
            Add-Row '深度扫描' "散落垃圾文件 — $folder" $folder ([long]$fileGroups[$folder]) 'tmp/dmp/bak/旧log 等' $false 'DeepFiles' '*.tmp,*.temp,*.dmp,*.bak,*.chk,*.old,Thumbs.db'
            $foundCount++
        }
    }
    # 占用大户提示: C 盘和 AppData 顶层大文件夹(只提示, 不直接删)
    Set-Status '正在统计占用大户……'
    foreach ($baseDir in @($env:SystemDrive + '\', $env:LOCALAPPDATA, $env:APPDATA, $env:ProgramData)) {
        foreach ($dir in (Get-ChildItem -LiteralPath $baseDir -Directory -Force -ErrorAction SilentlyContinue)) {
            if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
            $size = Get-PathSize $dir.FullName $null
            if ($size -ge 2GB) {
                Add-Row '占用大户' $dir.FullName $dir.FullName $size '只提示占用，不能直接删，看清是什么再处理' $false 'None' ''
            }
        }
    }
    # 大文件与旧安装包: 下载/桌面/文档/图片/视频
    Set-Status '正在找大文件和旧安装包……'
    $bigFiles = @()
    foreach ($folderName in @('Downloads','Desktop','Documents','Pictures','Videos')) {
        $bf = Join-Path $env:USERPROFILE $folderName
        if (-not (Test-Path -LiteralPath $bf)) { continue }
        foreach ($f in (Get-ChildItem -LiteralPath $bf -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue)) {
            $isInstaller = $f.Extension.ToLowerInvariant() -in @('.exe','.msi','.zip','.rar','.7z','.iso','.img')
            if ($f.Length -ge 200MB -or ($isInstaller -and $f.Length -ge 50MB -and $f.LastWriteTime -lt (Get-Date).AddDays(-90))) {
                $bigFiles += $f
            }
        }
    }
    foreach ($f in ($bigFiles | Sort-Object Length -Descending | Select-Object -First 100)) {
        $note = if ($f.Extension.ToLowerInvariant() -in @('.vhdx','.vhd','.vmdk')) { '虚拟磁盘，千万别直接删' } else { '大文件/旧安装包，确认不要了再勾' }
        $act = if ($f.Extension.ToLowerInvariant() -in @('.vhdx','.vhd','.vmdk')) { 'None' } else { 'ResidueFolder' }
        Add-Row '大文件' $f.FullName $f.FullName ([long]$f.Length) $note $false $act ''
        $foundCount++
    }
    # WSL/Docker 虚拟磁盘占用提示
    foreach ($vhdx in (Get-ChildItem -LiteralPath $env:LOCALAPPDATA -Filter '*.vhdx' -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue)) {
        if ($vhdx.Length -ge 1GB) {
            Add-Row '系统占用' "虚拟磁盘 $($vhdx.Name)" $vhdx.FullName ([long]$vhdx.Length) 'WSL/Docker 的盘，别删；要瘦身得压缩' $false 'None' ''
        }
    }
    Set-ScanButtons $true
    if ($script:CancelScan) {
        Set-Status "深度扫描已停止：看了 $dirCount 个文件夹，找到 $foundCount 项。"
    } else {
        Set-Status "深度扫描完成：看了 $dirCount 个文件夹，挖到 $foundCount 项。深度项默认都不勾选，确认后再勾。"
    }
}

# 系统自带磁盘清理: 处理 WinSxS/驱动包/更新清理等不能手删的
function Run-CleanMgr {
    if (-not (Test-IsAdmin)) {
        [void](Show-MsgBox @('系统磁盘清理需要管理员权限，请先点「管理员重启」。', '小鱼电脑清理'))
        return
    }
    $r = Show-MsgBox @(
        "将调用 Windows 自带磁盘清理，处理更新清理、驱动包、传递优化、临时文件等不能手删的系统项。`n可能要跑几分钟，期间别关机。继续吗？",
        '系统磁盘清理', 'YesNo', 'Question')
    if ($r -ne 'Yes') { return }
    # v38: 不再默认勾 Device Driver Packages / Update Cleanup / Upgrade Discarded Files /
    # Memory Dump 等, 避免删旧驱动包、Windows.old 回退与诊断转储; 需要时用系统自带界面手动选。
    $cats = @('Active Setup Temp Folders','BranchCache','D3D Shader Cache','Delivery Optimization Files',
              'Diagnostic Data Viewer database files','Downloaded Program Files',
              'Internet Cache Files','Old ChkDsk Files',
              'Setup Log Files',
              'Temporary Files','Temporary Setup Files','Thumbnail Cache',
              'Windows Defender','Windows Error Reporting Archive Files',
              'Windows Error Reporting Files','Windows Error Reporting Queue Files',
              'Windows Error Reporting Temp Files','Windows Upgrade Log Files')
    $rootKey = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches'
    foreach ($cat in $cats) {
        $k = Join-Path $rootKey $cat
        if (Test-Path -LiteralPath $k) {
            Set-ItemProperty -Path $k -Name 'StateFlags4242' -Value 2 -Type DWord -ErrorAction SilentlyContinue
        }
    }
    Set-Status '系统磁盘清理运行中，可能要几分钟……'
    Start-Process cleanmgr.exe -ArgumentList '/sagerun:4242'
    Set-Status '系统磁盘清理已在后台运行，跑完它自己会关。可以过几分钟再点「扫描全部」看还剩多少。'
    Write-Log '运行系统磁盘清理 cleanmgr sagerun:4242'
}

function Remove-CacheContents([string]$path) {
    # 只删目标目录内容; 跳过 junction/符号链接子项, 不穿透到链接目标
    $skippedLinks = 0
    $isTempDir = ($path -match '(?i)\\(temp|tmp)$' -or $path -eq $env:TEMP)
    foreach ($child in (Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue)) {
        if ($child.Attributes -band [IO.FileAttributes]::ReparsePoint) { $skippedLinks++; continue }
        # v40: 缓存目录里混着草稿/素材子目录时硬跳过(剪映/CapCut的drafts/materials/imports是工程不是缓存)
        if ($child.PSIsContainer -and $child.Name -in @('drafts','Drafts','materials','imports','projects','草稿','素材','effect','music','onlineMaterial','artistEffect','template','AITextTemplate','local_models','agencycache','recordings','recording','录制','录制文件','incomplete','partial','未完成','sync','同步','ownership')) { continue }
        # v38 存储感知式年龄门槛: 临时目录只删 1 天前未动的, 避免删正在安装/运行的程序临时文件
        if ($isTempDir -and $child.LastWriteTime -gt (Get-Date).AddDays(-1)) { continue }
        Remove-SafeItem $child.FullName
    }
    return $skippedLinks
}

# ---------- 清理 ----------
function Clean-Selected {
    if (Test-AnyScan) { Set-Status '正在扫描，等扫描跑完或点右上角「停止」全停后再清理，防边扫边删撞车。'; return }
    if ($script:UpdateBusy) { Set-Status '正在检查/下载更新，等更新跑完再清理，防替换文件时撞车。'; return }
    $sysChecked = New-Object System.Collections.ArrayList  # v84 ArrayList 逐项 Add, 禁 @($list.CheckedItems|Where) 混类型转换
    for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) { $cit = $list.CheckedItems[$cn]; if ($cit.Tag -and $cit.Tag.Action -eq 'SysFix') { [void]$sysChecked.Add($cit) } }
    if ($sysChecked.Count -gt 0) {
        foreach ($i in $sysChecked) { $i.Checked = $false }
        [void](Show-MsgBox @('勾选里有检测/修复类项目，它们不走删除，已自动取消勾选。要修它们请重新勾选后点「修复已勾选异常」。', '小鱼电脑清理'))
    }
    $dupChecked = New-Object System.Collections.ArrayList
    for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) { $cit = $list.CheckedItems[$cn]; if ($cit.Tag -and $cit.Tag.Type -eq '重复文件') { [void]$dupChecked.Add($cit) } }
    foreach ($grp in ($dupChecked | Group-Object { $_.Tag.Extra })) {
        $totalInGroup = 0
        for ($cn = 0; $cn -lt $list.Items.Count; $cn++) { $cit = $list.Items[$cn]; if ($cit.Tag -and $cit.Tag.Type -eq '重复文件' -and $cit.Tag.Extra -eq $grp.Name) { $totalInGroup++ } }
        if ($grp.Count -ge $totalInGroup -and $totalInGroup -gt 0) {
            $grp.Group[0].Checked = $false
            [void](Show-MsgBox @('重复文件有一组全勾了，已自动留下一份不删，每组至少留一份。', '小鱼电脑清理'))
        }
    }
    $checked = New-Object System.Collections.ArrayList
    for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) { [void]$checked.Add($list.CheckedItems[$cn]) }
    if ($checked.Count -eq 0) {
        [void](Show-MsgBox @('还没有勾选任何项目。先扫描，再勾选要清理的。', '小鱼电脑清理'))
        return
    }
    $appMap = @{ chrome='Chrome'; msedge='Edge'; firefox='Firefox'; WeChat='微信'; xwechat='微信';
                 QQ='QQ'; DingTalk='钉钉'; Feishu='飞书'; Lark='飞书'; wps='WPS'; et='WPS'; wpp='WPS';
                 steam='Steam'; EpicGamesLauncher='Epic'; Discord='Discord'; Spotify='Spotify';
                 Code='VS Code'; nvcontainer='NVIDIA'; Quark='夸克浏览器'; UCBrowser='UC浏览器'; JianyingPro='剪映'; CapCut='CapCut'; WXWork='企业微信'; BaiduNetdisk='百度网盘'; Arc='Arc浏览器'; zen='Zen浏览器'; floorp='Floorp浏览器'; brave='Brave浏览器'; vivaldi='Vivaldi浏览器'; opera='Opera浏览器'; Telegram='Telegram'; Slack='Slack'; WeMeet='腾讯会议'; Photoshop='Photoshop'; Canva='Canva'; IDM='IDM下载器'; vlc='VLC' }
    $running = @()
    foreach ($pn in $appMap.Keys) {
        if (Get-Process -Name $pn -ErrorAction SilentlyContinue) {
            if ($running -notcontains $appMap[$pn]) { $running += $appMap[$pn] }
        }
    }
    if ($running.Count -gt 0) {
        $wr = Show-MsgBox @(
            "检测到这些软件正在运行：$($running -join '、')。`n它们的缓存正被占用，会删不掉。建议先关掉它们再清理。`n`n点「确定」照样清理（删不掉的会跳过），点「取消」先去关软件。",
            '有软件正在运行', 'OKCancel', 'Warning')
        if ($wr -ne 'OK') { return }
    }
    $total = [long]0
    foreach ($i in $checked) { $total += [long]$i.Tag.Size }
    $msg = "确定清理已勾选的 $($checked.Count) 项（约 $(Format-Size $total)）吗？`n`n" +
           "· 缓存/回收站：直接删除`n" +
           $(if ($chkPermanent.Checked) { "· 卸载残留：永久删除，不可恢复！`n" }
             else { "· 卸载残留：移入隔离区 $script:QuarantineRoot，可恢复`n" }) +
           "· 注册表残留：先导出 .reg 备份到隔离区，再删除"
    $hasResidue = $false
    foreach ($cit in $checked) { if ($cit.Tag.Type -notin @('缓存垃圾','推荐清理','微信QQ专清') -or $cit.Tag.HighRisk) { $hasResidue = $true; break } }
    if ($hasResidue -and -not (Test-IsAdmin)) {
        $rp2 = Show-MsgBox @(
            '这次包含残留/注册表等推测项。普通模式建不了系统还原点，误判恢复更麻烦。建议点「取消」先管理员重启建还原点；点「确定」仍继续清理。',
            '小鱼电脑清理', 'OKCancel', 'Warning')
        if ($rp2 -ne 'OK') { return }
    }
    if ($hasResidue -and (Test-IsAdmin)) {
        $rp = Show-MsgBox @(
            '这次包含残留/注册表清理。先创建一个系统还原点更保险（可能要一两分钟）。点「是」创建，点「否」直接清理，点「取消」不清理。',
            '小鱼电脑清理', 'YesNoCancel', 'Question')
        if ($rp -eq 'Cancel') { return }
        if ($rp -eq 'Yes') {
            Set-Status '正在创建系统还原点……'
            try {
                Enable-ComputerRestore -Drive $env:SystemDrive -Confirm:$false -ErrorAction SilentlyContinue
                Invoke-CheckpointWithPump 'XiaoyuCleaner 清理前'
                Set-Status '还原点创建完成，开始清理……'
            } catch {
                $rpc = Show-MsgBox @("还原点创建失败：$($_.Exception.Message)`n`n没有还原点兜底，还继续清理吗？", '还原点失败', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
                if ($rpc -ne 'Yes') { Set-Status '已取消清理。'; return }
            }
        }
    }
    $itemLines = New-Object System.Collections.ArrayList
    for ($cn = 0; $cn -lt [Math]::Min(20, $checked.Count); $cn++) { [void]$itemLines.Add('· ' + [string]$checked[$cn].SubItems[2].Text) }
    $msg += "`n`n待处理项目（前 $($itemLines.Count) 项）：`n" + ($itemLines -join "`n")
    if ($checked.Count -gt 20) { $msg += "`n……共 $($checked.Count) 项" }
    $r = Show-MsgBox @($msg, '确认清理', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    if (-not (Test-QuarantineSafe)) { [void](Show-MsgBox @('隔离区根目录是链接或不可信，已拒绝清理（防残留/备份落到别处）。请先手动检查 ' + $script:QuarantineRoot, '隔离区异常')); return }
    $script:CancelScan = $false; $script:SharedState.Cancel = $false
    $script:BusyDestructive = $true
    Set-ScanButtons $false
    $stamp = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)
    $quarantine = Join-Path $script:QuarantineRoot $stamp
    $done = New-Object System.Collections.Generic.List[object]
    $freed = [long]0; $failed = 0; $failDetails = New-Object System.Collections.Generic.List[string]  # v68 泛型List不用数组+=
    $cancelledClean = $false
    try {
    foreach ($item in $checked) {
        if ($script:CancelScan -or $script:SharedState.Cancel) { $cancelledClean = $true; break }
        Set-Status "正在清理：$($item.SubItems[2].Text)……"
        Pump-UI
        $tag = $item.Tag
        Set-Status "正在清理: $($item.SubItems[2].Text)"
        try {
            switch ($tag.Action) {
                'CacheFolder' {
                    if (-not $tag.Path) { throw '路径为空，已跳过保平安' }
                    if (Test-ProtectedPath $tag.Path) { throw '受保护路径，已跳过' }
                    if (Test-DangerousPath $tag.Path) { throw '系统关键目录，已跳过保平安' }
                    if ($tag.Path -like '*\System32\winevt\Logs') { throw '事件日志整项已禁用：不会清空全部日志（含安全日志）' }
                    $targetItem = Get-Item -LiteralPath $tag.Path -Force -ErrorAction Stop
                    if (($targetItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -or (Test-AncestorReparse $tag.Path)) { throw '目标或祖先是链接/联接，已跳过保平安' }
                    $stopSvcs = @()
                    if ($tag.Path -like '*DeliveryOptimization*') { $stopSvcs = @('dosvc') }
                    elseif ($tag.Path -like '*SoftwareDistribution*') { $stopSvcs = @('wuauserv','bits') }
                    elseif ($tag.Path -like '*FontCache*') { $stopSvcs = @('FontCache') }
                    elseif ($tag.Path -like '*\Microsoft\Search\Data*') { $stopSvcs = @('WSearch') }
                    $stopped = @()
                    foreach ($sn in $stopSvcs) {
                        try {
                            $svcObj = Get-Service -Name $sn -ErrorAction Stop
                            if ($svcObj.Status -eq 'Running') { Stop-Service -Name $sn -Force -Confirm:$false -ErrorAction Stop; $stopped += $sn }
                        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
                    }
                    try {
                        for ($try = 1; $try -le 2; $try++) {
                            [void](Remove-CacheContents $tag.Path)
                            if ((Get-PathSize $tag.Path $null -NoCache) -le 0) { break }
                            Start-Sleep -Milliseconds 400
                        }
                    } finally {
                        foreach ($sn in $stopped) { try { Start-Service -Name $sn -ErrorAction SilentlyContinue } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } } }
                    }
                    $remain = Get-PathSize $tag.Path $null -NoCache
                    # v38: 不再自动 takeown/icacls 抢权限改 ACL(不可还原)。删不掉就如实报失败。
                    $freed += [Math]::Max([long]0, [long]$tag.Size - $remain)
                    if ($remain -gt 5MB -and $remain -gt ([long]$tag.Size * 0.2)) {
                        throw "还有 $(Format-Size $remain) 没删掉，多半被正在运行的软件或系统服务占用，或没管理员权限（System32/系统目录缓存要管理员）；关掉对应软件、管理员重启或重启电脑后再清"
                    }
                    $done.Add($item)
                }
                'CacheFiles' {
                    if ($tag.Extra -match '[\\/]' -or $tag.Extra -match '\.\.' -or $tag.Extra -eq '*') { throw '缓存文件名不合法，已跳过保平安' }
                    if ((Test-IsReparsePoint $tag.Path) -or (Test-AncestorReparse $tag.Path)) { throw '目标或祖先是链接文件夹，已跳过保平安' }
                    $isPsRootTemp = ($tag.Path -match '^[A-Za-z]:\\$' -and $tag.Extra -eq 'Photoshop Temp*')
                    if ((Test-ProtectedPath $tag.Path) -and -not $isPsRootTemp) { throw '受保护路径，已跳过' }
                    if (Test-DangerousPath $tag.Path) { throw '系统关键目录，已跳过保平安' }
                    $isExplorerCache = ($tag.Extra -like 'thumbcache*' -or $tag.Extra -like 'iconcache*')
                    if ($isExplorerCache) {
                        # 缩略图/图标缓存被资源管理器锁着, 先关它删完再打开(桌面会闪一下)
                        Stop-Process -Name explorer -Force -Confirm:$false -ErrorAction SilentlyContinue
                        Start-Sleep -Milliseconds 600
                    }
                    try {
                        $literalFile = if ($tag.Extra) { Join-Path $tag.Path $tag.Extra } else { $null }
                        if ($literalFile -and (Test-Path -LiteralPath $literalFile -PathType Leaf)) {
                            # 文件名含 [ ] 等通配字符时按字面路径删, 不当 Filter 用
                            Remove-Item -LiteralPath $literalFile -Force -Confirm:$false -ErrorAction SilentlyContinue
                        } else {
                            Get-ChildItem -LiteralPath $tag.Path -Filter $tag.Extra -File -Force -ErrorAction SilentlyContinue |
                                Remove-Item -Force -Confirm:$false -ErrorAction SilentlyContinue
                        }
                    } finally {
                        if ($isExplorerCache -and -not (Get-Process -Name explorer -ErrorAction SilentlyContinue)) {
                            Start-Process explorer.exe
                        }
                    }
                    $remain = Get-PathSize $tag.Path $tag.Extra -NoCache
                    $freed += [Math]::Max([long]0, [long]$tag.Size - $remain)
                    if ($remain -gt 5MB -and $remain -gt ([long]$tag.Size * 0.2)) {
                        throw "还有 $(Format-Size $remain) 没删掉，多半被占用或没权限"
                    }
                    $done.Add($item)
                }
                'RecycleBin' {
                    Clear-RecycleBin -Force -Confirm:$false -ErrorAction Stop
                    $freed += [long]$tag.Size
                    $done.Add($item)
                }
                'ResidueFolder' {
                    if (Test-ProtectedPath $tag.Path) { throw '受保护路径，已跳过' }
                    if (Test-DangerousPath $tag.Path) { throw '系统关键目录，已跳过保平安' }
                    if ((Test-IsReparsePoint $tag.Path) -or (Test-AncestorReparse $tag.Path)) { throw '这是链接文件夹或祖先是链接，移动/删除会动到指向的真实目录，已跳过保平安' }
                    if ($chkPermanent.Checked) {
                        Remove-SafeItem $tag.Path
                        if (Test-Path -LiteralPath $tag.Path) { throw '永久删除没删干净，可能被占用' }
                        $freed += [long]$tag.Size
                        Write-Log "永久删除残留: $($tag.Path)"
                    } else {
                        if (-not (Test-Path -LiteralPath $quarantine)) {
                            New-Item -ItemType Directory -Path $quarantine -Force | Out-Null
                        }
                        $destName = ($tag.Path -replace '[:\\]', '_')
                        if ($destName.Length -gt 120) { $destName = $destName.Substring(0, 120) }
                        $sha = [Security.Cryptography.SHA256]::Create()
                        $hashBytes = $sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($tag.Path.ToLowerInvariant()))
                        $hashSuffix = ([BitConverter]::ToString($hashBytes) -replace '-', '').Substring(0, 8).ToLowerInvariant()
                        $dest = Join-Path $quarantine ($destName + '__' + $hashSuffix)
                        $destTry = 0
                        while (Test-Path -LiteralPath $dest) { $destTry++; $dest = Join-Path $quarantine ($destName + '__' + $hashSuffix + '_' + $destTry) }
                        try {
                            Move-Item -LiteralPath $tag.Path -Destination $dest -Force -Confirm:$false -ErrorAction Stop
                        } catch {
                            # v38: 不再 takeown/icacls 抢权限改 ACL。被锁就排队重启移动(需管理员), 否则如实失败。
                            try {
                                if (-not (Test-IsAdmin)) { throw '文件被占用或没权限：关掉对应软件，或管理员重启后再清' }
                                Move-Item -LiteralPath $tag.Path -Destination $dest -Force -Confirm:$false -ErrorAction Stop
                            } catch {
                                if (-not (Test-IsAdmin)) { throw '文件被占用或没权限：关掉对应软件，或管理员重启后再清' }
                                # 还被锁着: 排队到重启时移动到隔离区
                                $smKey = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager'
                                $existing = @((Get-ItemProperty -Path $smKey -Name PendingFileRenameOperations -ErrorAction SilentlyContinue).PendingFileRenameOperations | Where-Object { $_ })
                                $existing += "\??\$($tag.Path)"
                                $existing += "\??\$dest"
                                Set-ItemProperty -Path $smKey -Name PendingFileRenameOperations -Value $existing -Type MultiString -ErrorAction Stop
                                $item.SubItems[4].Text = '被锁住了，已排队：重启电脑后会自动移入隔离区'
                                Write-Log "残留排队重启移动: $($tag.Path) -> $dest"
                            }
                        }
                        Add-Content -LiteralPath (Join-Path $quarantine '恢复说明.txt') -Encoding UTF8 `
                            -Value "原位置: $($tag.Path)`r`n隔离位置: $dest`r`n恢复方法: 把隔离位置的文件/文件夹移回原位置并改回原名。确认没问题后可删除整个隔离区释放空间。`r`n"
                        Write-Log "残留移入隔离区: $($tag.Path) -> $dest"
                    }
                    $done.Add($item)
                }
                'Registry' {
                    $keyPathCheck = $tag.Extra -replace '^Microsoft\.PowerShell\.Core\\Registry::', ''
                    $keyPathCheck = $keyPathCheck -replace '^HKCU:', 'HKEY_CURRENT_USER' -replace '^HKLM:', 'HKEY_LOCAL_MACHINE' -replace '^HKCR:', 'HKEY_CLASSES_ROOT'
                    $allowedReg = @(
                        '^HKEY_(LOCAL_MACHINE|CURRENT_USER)\\SOFTWARE\\(WOW6432Node\\)?Microsoft\\Windows\\CurrentVersion\\(Uninstall|App Paths)\\.+',
                        '^HKEY_(LOCAL_MACHINE|CURRENT_USER)\\SOFTWARE\\(WOW6432Node\\)?[^\\]+(\\[^\\]+)?$',
                        '^HKEY_CLASSES_ROOT\\CLSID\\\{.+\}$',
                        '^HKEY_CLASSES_ROOT\\[^\\]+\\(shellex|shell)\\.+',
                        '^HKEY_CLASSES_ROOT\\[^\\]+$'
                    )
                    $regOk = $false
                    foreach ($pat in $allowedReg) { if ($keyPathCheck -match $pat) { $regOk = $true; break } }
                    if ($keyPathCheck -match '\\SOFTWARE\\(WOW6432Node\\)?(Microsoft|Windows|Classes|Policies|Clients|RegisteredApplications|ODBC|Intel|NVIDIA|AMD|Lenovo|Realtek|Google|Mozilla|Adobe|Autodesk|JetBrains|Unity|Valve|Steam|Tencent|NetEase|Kingsoft|Baidu|Alibaba|ByteDance|Bilibili|Docker|VMware|Oracle|Java|Python|Nodejs|GitHub|Discord|Spotify|Zoom|Slack|Notion|Obsidian|Everything|PowerToys)(\\|$)') { $regOk = $false }
                    if ($keyPathCheck -match '^HKEY_CURRENT_USER\\Software\\(Classes\\Local Settings\\Software\\Microsoft\\Windows\\Shell\\MuiCache|Microsoft\\Windows\\CurrentVersion\\Explorer\\(UserAssist|RecentDocs|RunMRU))$') { $regOk = $true }
                    if ($keyPathCheck -match '^HKEY_(CURRENT_USER|LOCAL_MACHINE)\\Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\(MyComputer|Desktop)\\NameSpace\\[^\\]+$') { $regOk = $true }
                    if ($keyPathCheck -match '^HKEY_(CURRENT_USER|LOCAL_MACHINE)\\Software\\(Google\\Chrome|Microsoft\\Edge)\\NativeMessagingHosts\\[^\\]+$') { $regOk = $true }
                    if ($keyPathCheck -match '^HKEY_CLASSES_ROOT\\(CLSID|Interface|TypeLib|AppID|Wow6432Node)$') { $regOk = $false }
                    # v52: SOFTWARE 本身/WOW6432Node 本身/HKCR 系统外壳叶, 名单再宽也不许删
                    if ($keyPathCheck -match '^HKEY_(LOCAL_MACHINE|CURRENT_USER)\\SOFTWARE(\\WOW6432Node)?$') { $regOk = $false }
                    if ($keyPathCheck -match '^HKEY_CLASSES_ROOT\\(\*|Directory|Drive|Folder|DesktopBackground|AllFilesystemObjects|Background|Unknown|lnkfile|exefile|dllfile|batfile|cmdfile|comfile|piffile|scrfile|regfile)$') { $regOk = $false }
                    if ($keyPathCheck -match '(^|\\)\.\.(\\|$)' -or $keyPathCheck -match '^HKEY_CLASSES_ROOT\\\.[^\\]+$' -or $keyPathCheck -match '^HKEY_CLASSES_ROOT\\(http|https|ftp|file|mailto|ms-[^\\]+)$') { $regOk = $false }
                    if (-not $regOk) { throw '注册表位置不在安全名单内，已跳过保平安' }
                    if (-not (Test-Path -LiteralPath $quarantine)) {
                        New-Item -ItemType Directory -Path $quarantine -Force | Out-Null
                    }
                    $keyPath = $tag.Extra -replace '^Microsoft\.PowerShell\.Core\\Registry::', ''
                    $keyPath = $keyPath -replace '^HKCU:', 'HKEY_CURRENT_USER' -replace '^HKLM:', 'HKEY_LOCAL_MACHINE' -replace '^HKCR:', 'HKEY_CLASSES_ROOT'
                    $backup = Join-Path $quarantine ((($keyPath -replace '[\\:]', '_') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)) + '.reg')
                    & reg.exe export $keyPath $backup /y | Out-Null
                    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $backup) -or (Get-Item -LiteralPath $backup).Length -eq 0) {
                        throw '注册表备份失败，已取消删除保平安'
                    }
                    Remove-Item -LiteralPath $tag.Extra -Recurse -Force -Confirm:$false -ErrorAction Stop
                    Write-Log "删除注册表残留(已备份 $backup): $keyPath"
                    $done.Add($item)
                }

                'DeepFiles' {
                    if ((Test-IsReparsePoint $tag.Path) -or (Test-AncestorReparse $tag.Path)) { throw '这是链接文件夹，删里面等于删指向的真实目录，已跳过保平安' }
                    if (Test-ProtectedPath $tag.Path) { throw '受保护路径，已跳过' }
                    if (Test-DangerousPath $tag.Path) { throw '系统关键目录，已跳过保平安' }
                    $before = Get-PathSize $tag.Path $null -NoCache
                    foreach ($pat in ($tag.Extra -split ',')) {
                        if ($pat -notin @('*.tmp','*.temp','*.dmp','*.bak','*.chk','*.old','Thumbs.db')) { continue }
                        Get-ChildItem -LiteralPath $tag.Path -Filter $pat -File -Force -ErrorAction SilentlyContinue |
                            Remove-Item -Force -Confirm:$false -ErrorAction SilentlyContinue
                    }
                    Get-ChildItem -LiteralPath $tag.Path -Filter '*.log' -File -Force -ErrorAction SilentlyContinue |
                        Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-30) } |
                        Remove-Item -Force -Confirm:$false -ErrorAction SilentlyContinue
                    $freed += [Math]::Max([long]0, $before - (Get-PathSize $tag.Path $null -NoCache))
                    $done.Add($item)
                }
                'HibernateOff' {
                    if (-not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    & powercfg.exe /hibernate off
                    if ($LASTEXITCODE -ne 0) { throw '关闭休眠失败' }
                    $freed += [long]$tag.Size
                    $done.Add($item)
                }
                'None' {
                    throw '这一项只是提示占用，不能直接删'
                }
                default { throw "不认识的清理动作 $($tag.Action)，已跳过保平安" }
                'FirewallRule' {
                    if ([string]$tag.Extra -match '[*?]') { throw '防火墙规则名含通配符，已跳过保平安' }
                    if (-not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $fwBackup = Join-Path $quarantine ('firewall-rules-backup-' + (Get-Date -Format 'HHmmssfff') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8) + '.reg')  # v87 唯一名不覆盖
                    & reg.exe export 'HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\FirewallRules' $fwBackup /y | Out-Null
                    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $fwBackup) -or (Get-Item -LiteralPath $fwBackup).Length -eq 0) {
                        throw '防火墙规则备份失败，已取消删除保平安'
                    }
                    Remove-NetFirewallRule -Name $tag.Extra -Confirm:$false -ErrorAction Stop
                    Write-Log "删除防火墙残留规则: $($tag.Extra)"
                    $done.Add($item)
                }
                'DriverPackage' {
                    if ([string]$tag.Extra -notmatch '^oem\d+\.inf$') { throw '驱动包名不合法，已跳过保平安' }
                    if (-not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $drvBackupDir = Join-Path $quarantine ('driver-' + ($tag.Extra -replace '[^A-Za-z0-9_.-]', '_'))
                    New-Item -ItemType Directory -Path $drvBackupDir -Force | Out-Null
                    & pnputil.exe /export-driver $tag.Extra $drvBackupDir | Out-Null
                    if ($LASTEXITCODE -ne 0 -or -not (Get-ChildItem -LiteralPath $drvBackupDir -File -Recurse -Attributes !ReparsePoint -ErrorAction SilentlyContinue | Select-Object -First 1)) {
                        throw "驱动包备份导出失败，已取消删除保平安: $($tag.Extra)"
                    }
                    Write-Log "旧驱动包已备份到 $drvBackupDir"
                    & pnputil.exe /delete-driver $tag.Extra | Out-Null
                    if ($LASTEXITCODE -ne 0) { throw "驱动包删除失败（可能正在使用）: $($tag.Extra)" }
                    Write-Log "删除旧驱动包: $($tag.Extra)"
                    $done.Add($item)
                }
                'PathEntry' {
                    $parts = $tag.Extra -split '\|', 2
                    $scope = $parts[0]; $entry = $parts[1]
                    if ($scope -notin @('Machine','User') -or -not $entry) { throw 'PATH 参数不合法，已跳过保平安' }
                    if ($scope -eq 'Machine' -and -not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    $oldPath = [Environment]::GetEnvironmentVariable('Path', $scope)
                    Write-Log "PATH($scope) 修改前已备份到隔离区（原值只存备份文件，不进日志）"
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $pathBackup = Join-Path $quarantine ("PATH-$scope-backup-" + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8) + '.txt')
                    Set-Content -LiteralPath $pathBackup -Value $oldPath -Encoding UTF8 -ErrorAction Stop
                    if (-not (Test-Path -LiteralPath $pathBackup) -or ($oldPath -and (Get-Item -LiteralPath $pathBackup).Length -eq 0)) {
                        throw 'PATH 备份失败，已取消修改保平安'
                    }
                    $newPath = (($oldPath -split ';') | Where-Object { $_.Trim().Trim('"').TrimEnd('\') -ne $entry.Trim().Trim('"').TrimEnd('\') }) -join ';'
                    # 直接写注册表并保留原值类型(REG_EXPAND_SZ 不被降级成 REG_SZ)
                    $envKeyPath = if ($scope -eq 'Machine') { 'SYSTEM\CurrentControlSet\Control\Session Manager\Environment' } else { 'Environment' }
                    $envRoot = if ($scope -eq 'Machine') { [Microsoft.Win32.Registry]::LocalMachine } else { [Microsoft.Win32.Registry]::CurrentUser }
                    $envKey = $envRoot.OpenSubKey($envKeyPath, $true)
                    try {
                        $kind = $envKey.GetValueKind('Path')
                        $envKey.SetValue('Path', $newPath, $kind)
                    } finally { $envKey.Close() }
                    $done.Add($item)
                }
                'DeviceRemove' {
                    if ([string]$tag.Extra -notmatch '^[A-Za-z0-9_\\&\-\.\{\}]+$') { throw '设备实例ID不合法，已跳过保平安' }
                    if (-not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    & pnputil.exe /remove-device $tag.Extra | Out-Null
                    if ($LASTEXITCODE -ne 0) { throw "幽灵设备删除失败: $($tag.Extra)" }
                    Write-Log "删除幽灵设备: $($tag.Extra)"
                    $done.Add($item)
                }
                'RegistryValue' {
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $parts = $tag.Extra -split '\|', 2
                    # v52 白名单: 只许删 Run 开机项任意值 / IFEO 子键的 Debugger / Windows 的 AppInit_DLLs, 其余一律拒绝
                    $rvKey = $parts[0] -replace '^Microsoft\.PowerShell\.Core\\Registry::', ''
                    $rvKey = $rvKey -replace '^HKCU:', 'HKEY_CURRENT_USER' -replace '^HKLM:', 'HKEY_LOCAL_MACHINE' -replace '^HKCR:', 'HKEY_CLASSES_ROOT'
                    $rvOk = ($rvKey -match '^HKEY_(CURRENT_USER|LOCAL_MACHINE)\\Software\\(WOW6432Node\\)?Microsoft\\Windows\\CurrentVersion\\Run$') -or
                            ($rvKey -match '^HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion\\Image File Execution Options\\[^\\]+$' -and $parts[1] -eq 'Debugger') -or
                            ($rvKey -eq 'HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows' -and $parts[1] -eq 'AppInit_DLLs')
                    if ($parts[1] -match '[*?\[\]]') { throw '注册表值名含通配符，已跳过保平安' }
                    if (-not $rvOk) { throw '注册表值位置不在安全名单内，已跳过保平安' }
                    if ($rvKey -match '\\Run$') {
                        $rvNow = (Get-ItemProperty -Path $parts[0] -Name $parts[1] -ErrorAction SilentlyContinue).($parts[1])
                        if ($rvNow) {
                            $rvExe = $null
                            if ([string]$rvNow -match '^\s*"([^"]+\.exe)"') { $rvExe = $Matches[1] }
                            elseif ([string]$rvNow -match '^\s*([A-Za-z]:\\.+?\.exe)') { $rvExe = $Matches[1] }
                            if ($rvExe -and (Test-Path -LiteralPath ([Environment]::ExpandEnvironmentVariables($rvExe)))) { throw '复查发现开机项程序还在，已取消删除保平安' }
                        }
                    }
                    $keyPath = $parts[0] -replace '^Microsoft\.PowerShell\.Core\\Registry::', ''
                    $keyPath = $keyPath -replace '^HKCU:', 'HKEY_CURRENT_USER' -replace '^HKLM:', 'HKEY_LOCAL_MACHINE' -replace '^HKCR:', 'HKEY_CLASSES_ROOT'
                    $backup = Join-Path $quarantine ((($keyPath -replace '[\\:]', '_') + '-' + ($parts[1] -replace '[^A-Za-z0-9_.-]', '_') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)) + '.reg')  # v87 同键多值逐个备份不覆盖
                    & reg.exe export $keyPath $backup /y | Out-Null
                    if (-not (Test-Path -LiteralPath $backup) -or (Get-Item -LiteralPath $backup).Length -eq 0) {
                        throw '注册表备份失败，已取消删除保平安'
                    }
                    Remove-ItemProperty -LiteralPath $parts[0] -Name $parts[1] -Force -Confirm:$false -ErrorAction Stop
                    Write-Log "删除开机启动残留(已备份): $($parts[1])"
                    $done.Add($item)
                }
                'ScheduledTask' {
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $parts = $tag.Extra -split '\|', 2
                    if ($parts[0] -like '\Microsoft\*') { throw '微软系统计划任务，已跳过保平安' }  # v52 删除前复查
                    $taskNow = Get-ScheduledTask -TaskPath $parts[0] -TaskName $parts[1] -ErrorAction SilentlyContinue
                    if (-not $taskNow) { throw '计划任务已不存在，跳过' }
                    foreach ($actNow in $taskNow.Actions) {
                        if ($actNow.Execute) {
                            $exeNow = [Environment]::ExpandEnvironmentVariables(([string]$actNow.Execute).Trim(' ', '"'))
                            if ($exeNow -match '^[A-Za-z]:\\' -and (Test-Path -LiteralPath $exeNow)) { throw '复查发现计划任务程序还在，已取消删除保平安' }
                        }
                    }
                    $xml = Export-ScheduledTask -TaskPath $parts[0] -TaskName $parts[1] -ErrorAction SilentlyContinue
                    if (-not $xml) { throw '计划任务 XML 备份失败，已取消删除保平安' }
                    $taskFileName = (($parts[0] + $parts[1]) -replace '[\\/:*?"<>|]', '_') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8) + '.xml'
                    $taskBackup = Join-Path $quarantine $taskFileName
                    Set-Content -LiteralPath $taskBackup -Value $xml -Encoding UTF8 -ErrorAction Stop
                    if (-not (Test-Path -LiteralPath $taskBackup) -or (Get-Item -LiteralPath $taskBackup).Length -eq 0) {
                        throw '计划任务备份文件写入失败，已取消删除保平安'
                    }
                    Unregister-ScheduledTask -TaskPath $parts[0] -TaskName $parts[1] -Confirm:$false -ErrorAction Stop
                    Write-Log "删除计划任务残留(已备份): $($parts[0])$($parts[1])"
                    $done.Add($item)
                }
                'Service' {
                    if (-not (Test-IsAdmin)) { throw '需要管理员权限，请点「管理员重启」后再清' }
                    if ([string]$tag.Extra -notmatch '^[A-Za-z0-9_.\- ]+$') { throw '服务名不合法，已跳过保平安' }  # v52 防查询注入
                    $svcCheck = Get-CimInstance Win32_Service -Filter "Name='$($tag.Extra)'" -ErrorAction SilentlyContinue
                    if ($svcCheck) {
                        $pnCheck = [Environment]::ExpandEnvironmentVariables([string]$svcCheck.PathName)
                        $exeCheck = $null
                        if ($pnCheck -match '^\s*"([^"]+\.exe)"') { $exeCheck = $Matches[1] }
                        elseif ($pnCheck -match '^\s*([A-Za-z]:\\.+?\.exe)') { $exeCheck = $Matches[1] }
                        if ($exeCheck -and (Test-Path -LiteralPath $exeCheck)) {
                            throw '复查发现服务程序还在，已取消删除保平安'
                        }
                        if ($exeCheck -and $exeCheck -like "$env:SystemRoot*") {
                            throw '系统服务，已取消删除保平安'
                        }
                    }
                    if (-not (Test-Path -LiteralPath $quarantine)) { New-Item -ItemType Directory -Path $quarantine -Force | Out-Null }
                    $svcBackup = Join-Path $quarantine ($tag.Extra + '-service-' + [Guid]::NewGuid().ToString('N').Substring(0,8) + '.txt')
                    & sc.exe qc $tag.Extra | Set-Content -LiteralPath $svcBackup -Encoding UTF8
                    if ($LASTEXITCODE -ne 0) { throw '服务配置备份失败，已取消删除保平安' }
                    $svcRegBackup = Join-Path $quarantine ($tag.Extra + '-service-' + [Guid]::NewGuid().ToString('N').Substring(0,8) + '.reg')
                    & reg.exe export "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\$($tag.Extra)" $svcRegBackup /y | Out-Null
                    if (-not (Test-Path -LiteralPath $svcBackup) -or (Get-Item -LiteralPath $svcBackup).Length -eq 0 -or
                        -not (Test-Path -LiteralPath $svcRegBackup) -or (Get-Item -LiteralPath $svcRegBackup).Length -eq 0) {
                        throw '服务配置备份失败，已取消删除保平安'
                    }
                    & sc.exe stop $tag.Extra | Out-Null
                    & sc.exe delete $tag.Extra | Out-Null
                    if ($LASTEXITCODE -ne 0) { throw "删除服务失败，代码 $LASTEXITCODE" }
                    Write-Log "删除服务残留: $($tag.Extra)"
                    $done.Add($item)
                }
            }
        } catch {
            if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { $cancelledClean = $true; break }
            $failed++
            $reason = $_.Exception.Message
            if ($reason -match 'Access.*denied|Unauthorized|拒绝访问|权限') {
                $reason = '没权限：点「管理员重启」后再清'
            } elseif ($reason -match 'being used by another process|in use|占用|无法访问') {
                $reason = '文件被占用：关掉对应软件后再清'
            }
            $item.SubItems[4].Text = "删除失败：$reason"
            $failDetails.Add("· $($item.SubItems[2].Text)`n  $reason")
            $item.Checked = $false
            Write-Log "清理失败: $($item.SubItems[2].Text) - $($_.Exception.Message)"
        }
    }
    } finally { $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false; Set-ScanButtons $true }  # v70 忙锁finally: 异常也不锁死导航
    $list.BeginUpdate()  # v68 整批移除不逐行重绘
    try {
        foreach ($i in $done) {
            if ($i.Tag.Path) { $script:SeenRows.Remove(($i.Tag.Path + '|' + $i.Tag.Action + '|' + $i.Tag.Extra).ToLowerInvariant()) }
            $list.Items.Remove($i)
        }
    } finally { $list.EndUpdate() }
    $script:SizeCache = @{}
    Update-EmptyHint
    $note = if ($chkPermanent.Checked) { '' } else { ' 残留已进隔离区，确认电脑正常后删掉隔离区即可真正释放空间。' }
    if ($cancelledClean) { $note = ' 已按停止要求中断，剩余项目未处理。' + $note }
    $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false
    Set-ScanButtons $true
    Set-Status ("清理完成：成功 {0} 项，失败/跳过 {1} 项，实际释放约 {2}。{3}" -f $done.Count, $failed, (Format-Size $freed), $note)
    Write-Log "清理完成 成功=$($done.Count) 失败=$failed 释放=$freed"
    if ($failed -gt 0) {
        $detailText = ($failDetails | Select-Object -First 12) -join "`n"
        if ($failDetails.Count -gt 12) { $detailText += "`n……还有 $($failDetails.Count - 12) 项，详见日志" }
        [void](Show-MsgBox @(
            "有 $failed 项没删掉，原因如下：`n`n$detailText`n`n这些多半是被正在运行的软件或系统服务占用，关掉对应软件、或重启电脑后再清一次就行，不用担心。",
            '有几项没删掉', 'OK', 'Information'))
    }
}


# ---------- 后台扫描: 不卡窗口, v0.08 多个不同扫描并行不互锁 ----------
$script:RowQueue = New-Object 'System.Collections.Concurrent.ConcurrentQueue[object]'
$script:SharedState = [hashtable]::Synchronized(@{ Cancel = $false })
$script:ScanTimer = New-Object System.Windows.Forms.Timer
$script:ScanTimer.Interval = 60
$script:LastSortAt = [DateTime]::MinValue
$script:SortPending = $false
$script:ScanJobs = @{}   # JobId -> @{ Call; Label; PS; Runspace; After; StartedAt }
$script:PendingAfterScan = $null
$script:LastScanActivity = $null
function Get-ScanLabel([string]$call) {
    if ($call -match "Scan-System 'All'") { return '全面检测' }
    if ($call -match 'Scan-System') { return '分类检测' }
    if ($call -match 'Scan-Cache; Scan-Residue; Scan-Deep') { return '全面扫描' }
    $map = @{ 'Scan-Cache'='缓存扫描'; 'Scan-Residue'='残留扫描'; 'Scan-Deep'='深度扫描'; 'Scan-Startup'='开机加速检测'; 'Scan-Privacy'='隐私扫描'; 'Scan-BigFilesByType'='大文件筛选'; 'Scan-BigFiles'='大文件扫描'; 'Scan-Software'='已装软件检测'; 'Scan-Duplicates'='重复文件扫描'; 'Scan-Empty'='空文件扫描'; 'Scan-DiskMap'='磁盘分析'; 'Scan-Memory'='内存进程检测'; 'Scan-Battery'='电池健康检测'; 'Scan-ContextMenu'='右键菜单检测'; 'Scan-Tasks'='计划任务检测'; 'Scan-PrivacyHardening'='隐私加固检测'; 'Scan-DriverPackages'='旧驱动包检测'; 'Scan-Appx'='预装应用检测'; 'Scan-Hosts'='Hosts检测'; 'Scan-PowerPlans'='电源计划检测'; 'Scan-DiskClean'='磁盘瘦身检测'; 'Scan-GameMove'='游戏搬家检测'; 'Scan-SoftwareMove'='软件搬家检测'; 'Scan-Fragment'='碎片检测'; 'Scan-BigDupSpecial'='大重复文件扫描'; 'Scan-WeChatQq'='微信QQ扫描'; 'Scan-Hardware'='硬件检测'; 'Scan-DriverBackup'='驱动备份检测'; 'Scan-GameBoost'='游戏加速检测'; 'Scan-Defender'='病毒扫描检测'; 'Scan-Network'='网络检测'; 'Scan-Bsod'='蓝屏解析'; 'Scan-EyeCare'='护眼检测'; 'Scan-Firmware'='固件检测'; 'Scan-InstalledUpdates'='已装更新检测'; 'Scan-NetworkFix'='断网修复检测' }
    foreach ($k in $map.Keys) { if ($call -match [regex]::Escape($k)) { return $map[$k] } }
    return '扫描'
}
function Test-AnyScan { return ($script:ScanJobs -and $script:ScanJobs.Count -gt 0) }
function Stop-AllScansForce {
    # 异步强制停: BeginStop 不冻界面(旧版同步Stop卡在系统查询上窗口假死, 取消按钮更点不动)
    foreach ($jobId in @($script:ScanJobs.Keys)) {
        $job = $script:ScanJobs[$jobId]
        try { if ($job.PS) { [void]$job.PS.BeginStop($null, $null) } } catch { }
    }
    $script:ScanJobs.Clear()
    $script:PendingAfterScan = $null
    $stale = $null
    while ($script:RowQueue.TryDequeue([ref]$stale)) { }
    $script:ScanTimer.Stop()
    $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $false
    Set-ScanButtons $true
    Set-Status '扫描已强制停止。已扫出的结果还在列表里，红色不建议删的别勾。'
}
$script:ScanTimer.Add_Tick({
  try {
    $msgs = New-Object System.Collections.Generic.List[object]
    $msg = $null
    # v0.08 每批最多250条就让出界面: 旧版一批2000条+全量排序堵住消息泵, 检测时取消按钮点不动
    while ($msgs.Count -lt 250 -and $script:RowQueue.TryDequeue([ref]$msg)) {
        $msgs.Add($msg)
    }
    if ($msgs.Count -eq 0) {
        if ((Test-AnyScan) -and $script:LastScanActivity -and ((Get-Date) - $script:LastScanActivity).TotalSeconds -gt 120) {
            $lblStatus.Text = '扫描超过 2 分钟没新进展，可能卡在系统查询。点右上角「停止」可停全部扫描。'
            $script:LastScanActivity = Get-Date
        }
        if ($script:SortPending -and (([DateTime]::UtcNow - $script:LastSortAt).TotalMilliseconds -ge 800)) {
            $script:SortPending = $false
            Sort-Rows
            try { if ($list.Items.Count -gt 0) { $list.TopItem = $list.Items[0] } } catch { }
        }
        if (-not (Test-AnyScan)) { $script:ScanTimer.Stop() }
        return
    }
    $script:LastScanActivity = Get-Date
    $latestStatus = $null
    $rowMsgs = New-Object System.Collections.Generic.List[object]
    $doneJobs = New-Object System.Collections.Generic.List[object]
    $hasBadRow = $false
    foreach ($m in $msgs) {
        switch ($m.Kind) {
            'Status' { $latestStatus = $m.Text }
            'Row' { $rowMsgs.Add($m); if ($m.Note -match '【异常】') { $hasBadRow = $true } }
            'RemoveTypes' { $rowMsgs.Add($m) }
            'Done' { $doneJobs.Add($m) }
        }
    }
    if ($latestStatus) { $lblStatus.Text = $latestStatus }
    $systemRunning = $false
    foreach ($job in $script:ScanJobs.Values) { if ($job.Call -like 'Scan-System*') { $systemRunning = $true; break } }
    if ($rowMsgs.Count -gt 0) {
        $topIndex = -1
        try { if ($list.TopItem) { $topIndex = $list.TopItem.Index } } catch { }
        $list.BeginUpdate()
        try {
            foreach ($m in $rowMsgs) {
                if ($m.Kind -eq 'Row') {
                    Add-Row $m.Type $m.Name $m.Path ([long]$m.Size) $m.Note ([bool]$m.Checked) $m.Action ([string]$m.Extra)
                } elseif ($m.Kind -eq 'RemoveTypes') {
                    Remove-RowsByType ([string[]]$m.Types)
                }
            }
        } finally { $list.EndUpdate() }
        if ($systemRunning) {
            $sinceSort = ([DateTime]::UtcNow - $script:LastSortAt).TotalMilliseconds
            $sortGap = if ($list.Items.Count -gt 1000) { 1500 } else { 800 }
            if ($hasBadRow -or $sinceSort -ge $sortGap) {
                Sort-Rows
                try { if ($list.Items.Count -gt 0) { $list.TopItem = $list.Items[0] } } catch { }
            } else {
                $script:SortPending = $true
            }
        }
        Update-EmptyHint
        if (-not $systemRunning -and $topIndex -ge 0 -and $topIndex -lt $list.Items.Count) {
            try { $list.TopItem = $list.Items[$topIndex] } catch { }
        }
    }
    foreach ($done in $doneJobs) {
        $job = $null
        if ($done.JobId -and $script:ScanJobs.ContainsKey([string]$done.JobId)) {
            $job = $script:ScanJobs[[string]$done.JobId]
            $script:ScanJobs.Remove([string]$done.JobId)
        }
        if ($job) {
            try { if ($job.PS) { $job.PS.Dispose() } } catch { }
            try { if ($job.Runspace) { $job.Runspace.Close(); $job.Runspace.Dispose() } } catch { }
            if ($job.After) {
                if ([string]$done.State -eq 'Completed') { $script:PendingAfterScan = $job.After }
                else { Set-Status '扫描已停止或出错，不自动清理已扫出的部分结果。' }
            }
            if ($job.Call -like 'Scan-System*') {
                Sort-Rows
                if (-not $script:SysScanCat -or $script:SysScanCat -eq 'All') { Update-StatCards }
                Update-EmptyHint
                Show-Page 'Repair'
                try { if ($list.Items.Count -gt 0) { $list.TopItem = $list.Items[0]; $list.EnsureVisible(0) } } catch { }
            } else {
                Update-StatCards
                Update-EmptyHint
                if ($script:ListCard -and $script:ListCard.Visible) {
                    Layout-ListCard; $script:ListCard.BringToFront()
                    try { if ($list.Items.Count -gt 0) { $list.TopItem = $list.Items[0] } } catch { }
                }
            }
        }
    }
    if ($doneJobs.Count -gt 0) {
        if (Test-AnyScan) {
            Set-ScanButtons $false
            $names = @($script:ScanJobs.Values | ForEach-Object { $_.Label }) -join '、'
            Set-Status "一个扫描已完成，还有 $($script:ScanJobs.Count) 个在并行跑：$names。可以继续点别的扫描，也可以点右上角「停止」全停。"
        } else {
            $script:ScanTimer.Stop()
            $script:CancelScan = $false; $script:SharedState.Cancel = $false
            Set-ScanButtons $true
            if ($script:PendingAfterScan) {
                $cb = $script:PendingAfterScan
                $script:PendingAfterScan = $null
                & $cb
            }
        }
    }
  } catch {
    if ($_.Exception.Message -ne 'XIAOYU_USER_CANCEL') {
        try { Write-Log ("ScanTimer 异常已兜底: " + $_.Exception.ToString()) } catch { }
        try { $lblStatus.Text = '扫描收尾时有个小错误，已记日志，列表结果还在。' } catch { }
    }
    if (-not (Test-AnyScan)) {
        try { $script:ScanTimer.Stop() } catch { }
        try { Set-ScanButtons $true } catch { }
    }
  }
})

function Start-BackgroundScan([string]$call, [scriptblock]$after) {
    if ($script:UpdateBusy) { Set-Status '正在检查/下载更新，等更新跑完再扫描，防替换文件时撞车。'; return }
    if ($script:BusyDestructive) { Set-Status '正在清理/修复/更新，等它跑完再扫描。'; return }
    if ((Test-AnyScan) -and $script:SharedState.Cancel) { Set-Status '正在停止全部扫描，等停完再点扫描。'; return }
    # v0.08 并行不互锁: 不同扫描可同时跑; 只有同一种扫描重复点、或行类型重叠会互相清行时才拦
    $newTokens = @([regex]::Matches($call, 'Scan-[A-Za-z]+') | ForEach-Object { $_.Value })
    $overlap = @{
        'Scan-Cache' = @('Scan-Privacy'); 'Scan-Privacy' = @('Scan-Cache')
        'Scan-Residue' = @('Scan-Empty','Scan-DriverPackages'); 'Scan-Empty' = @('Scan-Residue')
        'Scan-DriverPackages' = @('Scan-Residue')
        'Scan-Deep' = @('Scan-BigFiles'); 'Scan-BigFiles' = @('Scan-Deep')
    }
    foreach ($job in $script:ScanJobs.Values) {
        $runTokens = @([regex]::Matches([string]$job.Call, 'Scan-[A-Za-z]+') | ForEach-Object { $_.Value })
        foreach ($nt in $newTokens) {
            if ($runTokens -contains $nt -or ($overlap.ContainsKey($nt) -and @($overlap[$nt] | Where-Object { $runTokens -contains $_ }).Count -gt 0)) {
                Set-Status "「$($job.Label)」已经在跑了，不重复扫同一种；可以点别的扫描并行跑，或点右上角「停止」全停。"
                return
            }
        }
    }
    if (-not (Test-AnyScan)) {
        $stale = $null
        while ($script:RowQueue.TryDequeue([ref]$stale)) { }
        $script:SharedState.Cancel = $false; $script:CancelScan = $false
    }
    $script:LastScanActivity = Get-Date
    $jobId = [Guid]::NewGuid().ToString('N')
    $label = Get-ScanLabel $call
    # v68: 函数文本只拼一次缓存复用; 轻修复并行只在界面线程用, 不进后台
    if (-not $script:BgFuncText) {
        Set-Status '正在准备扫描引擎（第一次稍等几秒）……'; Pump-UI
        $exclude = @('Pump-UI','New-Button','Set-ScanButtons','Set-Status','Add-Row','Remove-RowsByType','Run-CleanMgr','Clean-Selected','Start-BackgroundScan','Sort-Rows','Get-Recommendation','Get-Consequence','Test-HighRiskRow','Remove-CacheContents','Invoke-LightFixesParallel','Get-ScanLabel','Test-AnyScan','Stop-AllScansForce')
        $funcText = New-Object System.Text.StringBuilder
        foreach ($fn in (Get-ChildItem function:)) {
            if ($exclude -contains $fn.Name) { continue }
            [void]$funcText.AppendLine("function $($fn.Name) {")
            [void]$funcText.AppendLine($fn.ScriptBlock.ToString())
            [void]$funcText.AppendLine('}')
        }
        $script:BgFuncText = $funcText.ToString()
    }
    $bgScript = @"
`$script:RowQueue = `$RowQueue
`$script:SharedState = `$SharedState
`$script:IgnorePaths = `$IgnorePathsCopy
`$script:CachedTokens = `$CachedTokensCopy
`$script:CachedWeakTokens = `$WeakTokensCopy
`$script:SharedCache = `$SharedCacheCopy
`$script:SeenRows = @{}
`$script:SizeCache = @{}
`$script:CancelScan = `$false
`$script:LastPump = [DateTime]::MinValue
`$ConfirmPreference = 'None'
`$script:QuarantineRoot = Join-Path `$env:USERPROFILE 'XiaoyuCleanerQuarantine'
`$script:LogFile = Join-Path `$env:USERPROFILE 'XiaoyuCleaner.log'
`$script:StartupBackupFile = Join-Path `$env:USERPROFILE 'XiaoyuCleaner-startup-backup.txt'
function Pump-UI { if (`$script:SharedState.Cancel) { `$script:CancelScan = `$true } }
`$script:LastBgStatus = [DateTime]::MinValue
function Set-Status([string]`$msg) {
    `$now = [DateTime]::UtcNow
    if ((`$now - `$script:LastBgStatus).TotalMilliseconds -ge 300 -or `$msg -match '完成|失败|停止|出错|读完|找完|列完|扫完|体检完') {
        `$script:LastBgStatus = `$now
        `$script:RowQueue.Enqueue(@{ Kind = 'Status'; Text = ('[' + (Get-Date -Format 'HH:mm:ss') + '] 【' + `$ScanLabel + '】' + `$msg) })
    }
    Pump-UI
    if (`$script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
}
function Add-Row([string]`$type, [string]`$name, [string]`$path, [long]`$size,
                 [string]`$note, [bool]`$checked, [string]`$action, [string]`$extra) {
    Pump-UI; if (`$script:CancelScan) { throw 'XIAOYU_USER_CANCEL' }
    if (`$path -and `$script:IgnorePaths.ContainsKey(`$path.ToLowerInvariant())) { return }
    if (`$path) {
        `$rowKey = (`$path + '|' + `$action + '|' + `$extra).ToLowerInvariant()
        if (`$script:SeenRows.ContainsKey(`$rowKey)) { return }
        `$script:SeenRows[`$rowKey] = `$true
    }
    `$script:RowQueue.Enqueue(@{ Kind = 'Row'; Type = `$type; Name = `$name; Path = `$path;
        Size = `$size; Note = `$note; Checked = `$checked; Action = `$action; Extra = `$extra })
}
function Remove-RowsByType([string[]]`$types) {
    `$script:RowQueue.Enqueue(@{ Kind = 'RemoveTypes'; Types = `$types })
}
function Set-ScanButtons([bool]`$enabled) {}
function Sort-Rows {}  # 后台扫描调Sort-Rows给空桩, 界面收尾真排序
$($script:BgFuncText)
`$script:ScanState = 'Completed'
try {
    $call
} catch {
    if (`$_.Exception.Message -eq 'XIAOYU_USER_CANCEL') {
        `$script:ScanState = 'Cancelled'
        `$script:RowQueue.Enqueue(@{ Kind = 'Status'; Text = ('【' + `$ScanLabel + '】已停止。已扫出的结果还在列表里，红色不建议删的别勾。') })
    } else {
        `$script:ScanState = 'Error'
        `$script:RowQueue.Enqueue(@{ Kind = 'Status'; Text = ('【' + `$ScanLabel + '】扫描出错：' + `$_.Exception.Message + '（第 ' + `$_.InvocationInfo.ScriptLineNumber + ' 行）') })
    }
} finally {
    `$script:RowQueue.Enqueue(@{ Kind = 'Done'; State = `$script:ScanState; JobId = `$ScanJobId })
}
"@
    $rs = [runspacefactory]::CreateRunspace()
    $rs.ApartmentState = 'STA'
    $rs.ThreadOptions = 'ReuseThread'
    $rs.Open()
    $rs.SessionStateProxy.SetVariable('RowQueue', $script:RowQueue)
    $rs.SessionStateProxy.SetVariable('SharedState', $script:SharedState)
    $rs.SessionStateProxy.SetVariable('IgnorePathsCopy', $script:IgnorePaths)
    $rs.SessionStateProxy.SetVariable('CachedTokensCopy', $script:CachedTokens)
    $rs.SessionStateProxy.SetVariable('WeakTokensCopy', $script:CachedWeakTokens)
    $rs.SessionStateProxy.SetVariable('SharedCacheCopy', $script:SharedCache)
    $rs.SessionStateProxy.SetVariable('ScanJobId', $jobId)
    $rs.SessionStateProxy.SetVariable('ScanLabel', $label)
    $ps = [powershell]::Create()
    $ps.Runspace = $rs
    [void]$ps.AddScript($bgScript)
    $script:ScanJobs[$jobId] = @{ Call = $call; Label = $label; PS = $ps; Runspace = $rs; After = $after; StartedAt = Get-Date }
    [void]$ps.BeginInvoke()
    Set-ScanButtons $false
    $script:ScanTimer.Start()
    if ($script:ScanJobs.Count -gt 1) {
        Set-Status "「$label」已加入并行扫描，现在共 $($script:ScanJobs.Count) 个同时跑。可以继续点别的扫描，点右上角「停止」全停。"
    } else {
        Set-Status "「$label」在后台跑，窗口可以随便拖动；想同时扫别的直接点别的扫描按钮，点右上角「停止」取消。"
    }
    Pump-UI
}

# ---------- v55 同类功能: 开机加速/隐私/大文件/软件卸载/重复/空文件/磁盘分析/内存/电池/右键菜单/计划任务 ----------
function ConvertTo-B64([string]$text) { return [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($text)) }
function ConvertFrom-B64([string]$b64) { return [Text.Encoding]::Unicode.GetString([Convert]::FromBase64String($b64)) }
$script:StartupBackupFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-startup-backup.txt'

function Scan-Startup {
    Set-ScanButtons $false; Remove-RowsByType @('开机启动')
    Set-Status '正在读取开机启动项……'; Pump-UI
    $dangerPat = '火绒|Hips|Defender|杀毒|Security|输入法|IME|ctfmon|驱动|Driver|Hotkey|Nahimic|Tobii|Realtek|NVIDIA|Intel'
    foreach ($rk in @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run','HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run')) {
        $props = Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue
        if (-not $props) { continue }
        foreach ($prop in $props.PSObject.Properties) {
            if ($prop.Name -like 'PS*') { continue }
            $cmd = [string]$prop.Value
            $pub = ''
            if ($cmd -match '"([^"]+\.exe)"' -or $cmd -match '^([^\s]+\.exe)') {
                try { $pub = [System.Diagnostics.FileVersionInfo]::GetVersionInfo($Matches[1]).CompanyName } catch { $pub = '' }
            }
            $warn = if (($prop.Name + $cmd) -match $dangerPat) { '【警告】杀毒/输入法/驱动类，禁用可能影响安全或硬件，慎勾。' } else { '' }
            $suggest = if ($warn) { '建议开启。' } elseif ($cmd -match 'update|Update|云|Sync|Tray|Helper') { '建议可禁用（更新器/托盘类，开机不用常驻）。' } else { '建议按需：常用就留，不常用可禁用。' }
            $impact = if ($cmd -match 'update|Update|云|Sync') { '影响：中' } else { '影响：低-中' }
            $extra = 'StartupDisable:' + (ConvertTo-B64 ($rk + "`t" + $prop.Name + "`t" + $cmd))
            Add-Row '开机启动' $prop.Name '' 0 "已启用。$suggest 发布者：$pub。$impact。命令：$cmd $warn 勾选后点修复按钮禁用（先备份记录，可恢复）。" $false 'SysFix' $extra
        }
    }
    foreach ($sf in @((Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Startup'), (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Startup'))) {
        foreach ($f in (Get-ChildItem -LiteralPath $sf -File -Force -ErrorAction SilentlyContinue)) {
            if ($f.Name -eq 'desktop.ini') { continue }
            $extra = 'StartupDisableFile:' + (ConvertTo-B64 $f.FullName)
            Add-Row '开机启动' $f.BaseName '' 0 "已启用（启动文件夹快捷方式）。勾选后点修复按钮禁用（移到备份区，可恢复）。路径：$($f.FullName)" $false 'SysFix' $extra
        }
    }
    if (Test-Path -LiteralPath $script:StartupBackupFile) {
        foreach ($line in (Get-Content -LiteralPath $script:StartupBackupFile -ErrorAction SilentlyContinue)) {
            if (-not $line.Trim()) { continue }
            $parts = $line -split "`t", 3
            if ($parts.Count -eq 3) {
                $extra = 'StartupEnable:' + (ConvertTo-B64 $line)
                Add-Row '开机启动' $parts[1] '' 0 "已禁用（本工具备份记录）。勾选后点修复按钮恢复启用。原命令：$($parts[2])" $false 'SysFix' $extra
            }
        }
    }
    Set-ScanButtons $true
    Set-Status '开机启动项读完。勾选要禁用的点「修复已勾选异常」，禁用前自动备份，可随时恢复。红色警告类慎勾。'
}

function Scan-Privacy {
    Set-ScanButtons $false; Remove-RowsByType @('隐私痕迹')
    Set-Status '正在扫描隐私痕迹……'; Pump-UI
    $recent = Join-Path $env:APPDATA 'Microsoft\Windows\Recent'
    if (Test-Path -LiteralPath $recent) {
        Add-Row '隐私痕迹' '最近打开的文件记录' $recent (Get-PathSize $recent $null) '清掉资源管理器/任务栏的最近文件列表，不删文件本身。' $false 'CacheFolder' ''
    }
    Add-Row '隐私痕迹' '运行框历史（Win+R）' '' 0 '清掉运行框输入历史。勾选后点修复按钮处理。' $false 'SysFix' 'FixRunHistory'
    Add-Row '隐私痕迹' '剪贴板内容' '' 0 '清空当前剪贴板（复制过的密码/文字）。勾选后点修复按钮处理。' $false 'SysFix' 'FixClipboard'
    $browsers = @(
        @{ N = 'Edge'; P = (Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\Default') },
        @{ N = 'Chrome'; P = (Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data\Default') }
    )
    foreach ($b in $browsers) {
        $hist = Join-Path $b.P 'History'
        if (Test-Path -LiteralPath $hist) {
            Add-Row '隐私痕迹' "$($b.N) 浏览历史" $b.P (Get-Item -LiteralPath $hist -Force).Length '删历史记录文件（先关浏览器）。不碰保存的密码（Login Data 绝不清）。' $false 'CacheFiles' 'History'
        }
        $cookie = Join-Path $b.P 'Network\Cookies'
        if (Test-Path -LiteralPath $cookie) {
            Add-Row '隐私痕迹' "$($b.N) Cookie" (Join-Path $b.P 'Network') (Get-Item -LiteralPath $cookie -Force).Length '清 Cookie 会让网站退出登录，默认不勾，确认再清。不碰保存的密码。' $false 'CacheFiles' 'Cookies'
        }
    }
    Set-ScanButtons $true
    Set-Status '隐私痕迹扫完。默认全不勾，自己挑要清的；保存的密码本工具绝不清。'
}

function Scan-BigFiles {
    Set-ScanButtons $false; Remove-RowsByType @('大文件')
    Set-Status '正在找大文件（桌面/下载/文档/图片/视频）……'; Pump-UI
    $dirs = @('Desktop','Downloads','Documents','Pictures','Videos') | ForEach-Object { Join-Path $env:USERPROFILE $_ }
    $files = @()
    foreach ($d in $dirs) {
        if (-not (Test-Path -LiteralPath $d)) { continue }
        $files += @(Get-ChildItem -LiteralPath $d -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 100MB })
        Pump-UI
    }
    foreach ($f in ($files | Sort-Object Length -Descending | Select-Object -First 50)) {
        Add-Row '大文件' $f.FullName $f.FullName ([long]$f.Length) "大文件（$($f.LastWriteTime.ToString('yyyy-MM-dd')) 修改）。只列不自动删，勾选删除会先进隔离区可恢复。" $false 'ResidueFolder' ''
    }
    Set-ScanButtons $true
    Set-Status "大文件找完：100MB 以上共 $($files.Count) 个，列出最大的 50 个。勾选删除先进隔离区。"
}

function Scan-Software {
    Set-ScanButtons $false; Remove-RowsByType @('已装软件')
    Set-Status '正在读取已装软件列表……'; Pump-UI
    $seen = @{}
    # v68: 卸载清单走共享缓存(与系统检测共用同一份, 30秒内不重读注册表)
    foreach ($app in @(Get-CachedUninstallApps 30)) {
        if (-not $app.DisplayName -or -not $app.UninstallString) { continue }
        if ($seen.ContainsKey($app.DisplayName)) { continue }
        $seen[$app.DisplayName] = $true
        $size = if ($app.EstimatedSize) { [long]$app.EstimatedSize * 1KB } else { 0 }
        $extra = 'UninstallApp:' + (ConvertTo-B64 ([string]$app.UninstallString))
        $dateText = ''
        try {
            if ($app.InstallDate -match '^(\d{4})(\d{2})(\d{2})$') {
                $instDate = [DateTime]::ParseExact($app.InstallDate, 'yyyyMMdd', $null)
                $dateText = "安装于 $($instDate.ToString('yyyy-MM-dd'))。"
                if (((Get-Date) - $instDate).TotalDays -gt 730) { $dateText += '两年多没更新记录，不用就考虑卸载（先确认还在不用）。' }
            }
        } catch { }
        Add-Row '已装软件' ([string]$app.DisplayName) '' $size "版本 $($app.DisplayVersion)，发布者 $($app.Publisher)。$dateText 勾选后点修复按钮调官方卸载程序；卸完建议点「只扫卸载残留」清理残留。" $false 'SysFix' $extra
    }
    Set-ScanButtons $true
    Set-Status "已装软件共 $($seen.Count) 个。勾选要卸的点应用按钮，走官方卸载程序，本工具不强删。"
}

function Scan-Duplicates {
    Set-ScanButtons $false; Remove-RowsByType @('重复文件')
    Set-Status '正在找重复文件（先按大小分组，再算哈希）……'; Pump-UI
    $dirs = @('Desktop','Downloads','Documents','Pictures','Videos') | ForEach-Object { Join-Path $env:USERPROFILE $_ }
    $files = @()
    foreach ($d in $dirs) {
        if (Test-Path -LiteralPath $d) {
            $files += @(Get-ChildItem -LiteralPath $d -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 1MB })
        }
        Pump-UI
    }
    $groups = 0; $dupCount = 0
    foreach ($sizeGroup in ($files | Group-Object Length | Where-Object { $_.Count -gt 1 })) {
        $byHash = @{}
        foreach ($f in $sizeGroup.Group) {
            try { $h = (Get-FileHash -LiteralPath $f.FullName -Algorithm MD5 -ErrorAction Stop).Hash } catch { continue }
            if (-not $byHash.ContainsKey($h)) { $byHash[$h] = @() }
            $byHash[$h] += $f
            Pump-UI
        }
        foreach ($h in $byHash.Keys) {
            $members = $byHash[$h]
            if ($members.Count -lt 2) { continue }
            $groups++
            foreach ($f in $members) {
                $dupCount++
                Add-Row '重复文件' $f.FullName $f.FullName ([long]$f.Length) "重复组 $groups（共 $($members.Count) 份，内容完全一样）。每组至少留一份别勾，勾选删除先进隔离区。" $false 'ResidueFolder' $h
            }
        }
    }
    Set-ScanButtons $true
    Set-Status "重复文件找完：$groups 组、$dupCount 份。每组至少留一份，全勾会被拦下。"
}

function Scan-Empty {
    Set-ScanButtons $false; Remove-RowsByType @('空文件','空文件夹')
    Set-Status '正在找空文件和空文件夹……'; Pump-UI
    $dirs = @('Desktop','Downloads','Documents','Pictures','Videos') | ForEach-Object { Join-Path $env:USERPROFILE $_ }
    $count = 0
    foreach ($d in $dirs) {
        if (-not (Test-Path -LiteralPath $d)) { continue }
        foreach ($f in (Get-ChildItem -LiteralPath $d -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -eq 0 })) {
            Add-Row '空文件' $f.FullName $f.FullName 0 '0 字节空文件，勾选删除先进隔离区。' $false 'ResidueFolder' ''
            $count++
        }
        foreach ($dir in (Get-ChildItem -LiteralPath $d -Directory -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue)) {
            if (@(Get-ChildItem -LiteralPath $dir.FullName -Force -ErrorAction SilentlyContinue).Count -eq 0) {
                Add-Row '空文件夹' $dir.FullName $dir.FullName 0 '空文件夹，勾选删除先进隔离区。' $false 'ResidueFolder' ''
                $count++
            }
        }
        Pump-UI
    }
    Set-ScanButtons $true
    Set-Status "空文件/空文件夹共 $count 个（桌面/下载/文档/图片/视频范围）。"
}

function Scan-DiskMap {
    Set-ScanButtons $false; Remove-RowsByType @('磁盘分析')
    Set-Status '正在分析各文件夹占用（可能要一会儿）……'; Pump-UI
    $roots = @($env:USERPROFILE, (Join-Path $env:SystemDrive 'Program Files'), (Join-Path $env:SystemDrive 'Program Files (x86)'))
    $rows = @()
    foreach ($root in $roots) {
        if (-not (Test-Path -LiteralPath $root)) { continue }
        foreach ($dir in (Get-ChildItem -LiteralPath $root -Directory -Force -ErrorAction SilentlyContinue)) {
            $size = Get-PathSize $dir.FullName $null
            if ($size -gt 100MB) { $rows += @{ Path = $dir.FullName; Size = [long]$size } }
            Pump-UI
        }
    }
    $max = ($rows | Measure-Object -Property Size -Maximum).Maximum
    foreach ($r in ($rows | Sort-Object Size -Descending | Select-Object -First 30)) {
        $barLen = if ($max -gt 0) { [Math]::Max(1, [int](30 * $r.Size / $max)) } else { 1 }
        $bar = '█' * $barLen
        Add-Row '磁盘分析' $r.Path '' $r.Size "$bar 占用 $(Format-Size $r.Size)。只看排行不删除，想清去对应功能里勾。" $false 'None' ''
    }
    Set-ScanButtons $true
    Set-Status '磁盘空间分析完成，占用最大的文件夹排在前面（条越长占越多）。'
}

function Scan-Memory {
    Set-ScanButtons $false; Remove-RowsByType @('内存进程')
    Set-Status '正在列占内存的进程……'; Pump-UI
    $protected = @('System','Registry','smss','csrss','wininit','winlogon','services','lsass','svchost','dwm','explorer','MsMpEng','HipsDaemon','HipsTray','fontdrvhost','Memory Compression','Secure System','Idle')
    foreach ($proc in (@(Get-CachedProcesses 10) | Sort-Object { $_.WorkingSet64 } -Descending | Select-Object -First 30)) {  # v68 进程共享缓存(10秒内与检测/弱证据共用)
        $isProtected = $protected -contains $proc.ProcessName
        if ($isProtected) {
            Add-Row '内存进程' "$($proc.ProcessName) (PID $($proc.Id))" '' ([long]$proc.WorkingSet64) '系统/杀毒关键进程，禁止结束，勾了也不会动它。' $false 'None' ''
        } else {
            $ticks = [long]0; try { if ($proc.StartTimeTicks) { $ticks = [long]$proc.StartTimeTicks } elseif ($proc.StartTime) { $ticks = [long]$proc.StartTime.Ticks } } catch { }; $extra = "KillProcess:$($proc.Id):$($proc.ProcessName):$ticks"
            Add-Row '内存进程' "$($proc.ProcessName) (PID $($proc.Id))" '' ([long]$proc.WorkingSet64) '勾选后点修复按钮结束这个进程释放内存。没保存的内容会丢，先确认。' $false 'SysFix' $extra
        }
    }
    Set-ScanButtons $true
    Set-Status '占内存进程列完。系统/杀毒进程禁勾，结束前先保存好东西。'
}

function Scan-Battery {
    Set-ScanButtons $false; Remove-RowsByType @('电池健康')
    Set-Status '正在读电池健康……'; Pump-UI
    try {
        $batt = Get-CimInstance -Namespace 'root\wmi' -ClassName BatteryStaticData -ErrorAction Stop | Select-Object -First 1
        $full = Get-CimInstance -Namespace 'root\wmi' -ClassName BatteryFullChargedCapacity -ErrorAction Stop | Select-Object -First 1
        $status = Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($batt -and $full -and $batt.DesignedCapacity -gt 0) {
            $wear = [Math]::Round((1 - $full.FullChargedCapacity / $batt.DesignedCapacity) * 100, 1)
            $mark = if ($wear -gt 30) { '电池损耗偏高，续航明显变短时考虑换电池（联想售后）。' } elseif ($wear -gt 15) { '有一定损耗，正常使用范围。' } else { '损耗很小，电池健康。' }
            Add-Row '电池健康' '电池损耗' '' 0 "设计容量 $($batt.DesignedCapacity) mWh，满充容量 $($full.FullChargedCapacity) mWh，损耗 $wear%。$mark 当前电量 $($status.EstimatedChargeRemaining)%。" $false 'None' ''
        } else {
            Add-Row '电池健康' '电池' '' 0 '没读到电池容量数据（台式机或驱动不支持）。' $false 'None' ''
        }
    } catch {
        Add-Row '电池健康' '电池' '' 0 "没读到电池数据：$($_.Exception.Message)" $false 'None' ''
    }
    Set-ScanButtons $true
    Set-Status '电池健康读完。'
}

function Scan-ContextMenu {
    Set-ScanButtons $false; Remove-RowsByType @('右键菜单')
    Set-Status '正在列右键菜单项……'; Pump-UI
    $count = 0
    foreach ($base in @('HKCU:\Software\Classes\*\shell','HKLM:\SOFTWARE\Classes\*\shell','HKCU:\Software\Classes\Directory\shell','HKLM:\SOFTWARE\Classes\Directory\shell','HKCU:\Software\Classes\Directory\Background\shell','HKLM:\SOFTWARE\Classes\Directory\Background\shell')) {
        foreach ($key in (Get-ChildItem -Path $base -ErrorAction SilentlyContinue)) {
            $cmd = (Get-ItemProperty -Path (Join-Path $key.PSPath 'command') -ErrorAction SilentlyContinue).'(default)'
            $label = (Get-ItemProperty -Path $key.PSPath -ErrorAction SilentlyContinue).'(default)'
            if (-not $label) { $label = $key.PSChildName }
            Add-Row '右键菜单' ([string]$label) '' 0 "位置：$base。命令：$cmd 只列不改，要删去注册表对应位置（先备份）或卸载对应软件。" $false 'None' ''
            $count++
        }
    }
    Set-ScanButtons $true
    Set-Status "右键菜单项共 $count 个，只列不改，避免误删系统菜单。"
}

function Scan-Tasks {
    Set-ScanButtons $false; Remove-RowsByType @('计划任务')
    Set-Status '正在列第三方计划任务……'; Pump-UI
    $count = 0
    foreach ($task in (@(Get-CachedScheduledTasks 45) | Where-Object { $_.TaskPath -notlike '\Microsoft\*' })) {  # v68 计划任务共享缓存
        $state = $task.State
        if ($state -eq 'Disabled') {
            $extra = 'TaskEnable:' + (ConvertTo-B64 ($task.TaskPath + "`t" + $task.TaskName))
            Add-Row '计划任务' ($task.TaskPath + $task.TaskName) '' 0 '已禁用。勾选后点修复按钮恢复启用。' $false 'SysFix' $extra
        } else {
            $extra = 'TaskDisable:' + (ConvertTo-B64 ($task.TaskPath + "`t" + $task.TaskName))
            Add-Row '计划任务' ($task.TaskPath + $task.TaskName) '' 0 "状态 $state。勾选后点修复按钮禁用（可恢复，不删除）。" $false 'SysFix' $extra
        }
        $count++
    }
    Set-ScanButtons $true
    Set-Status "第三方计划任务共 $count 个（微软自带的不列）。禁用可恢复。"
}

# ---------- v55 再挖: 隐私加固/组件清理/旧驱动包/预装应用/Hosts/电源计划 ----------
function Scan-PrivacyHardening {
    Set-ScanButtons $false; Remove-RowsByType @('隐私加固')
    Set-Status '正在读隐私开关现状……'; Pump-UI
    $items = @(
        @{ N = '关闭遥测（诊断数据）'; Code = 'Telemetry'; K = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; V = 'AllowTelemetry'; Off = 1; Note = '把诊断数据降到最低档。改前备份原值，可恢复。' },
        @{ N = '关闭活动历史'; Code = 'ActivityHistory'; K = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; V = 'PublishUserActivities'; Off = 0; Note = '不再记录打开过的文件/应用时间线。改前备份，可恢复。' },
        @{ N = '关闭位置追踪'; Code = 'Location'; K = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}'; V = 'Value'; Off = 'Deny'; Note = '应用拿不到位置。改前备份，可恢复。' },
        @{ N = '关闭广告 ID'; Code = 'AdId'; K = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo'; V = 'Enabled'; Off = 0; Note = '应用不能用广告 ID 跟踪你。改前备份，可恢复。' },
        @{ N = '关闭开始菜单推荐'; Code = 'StartRecommend'; K = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; V = 'Start_IrisRecommendations'; Off = 0; Note = '开始菜单不再推推荐内容。改前备份，可恢复。' },
        @{ N = '关闭小部件新闻'; Code = 'Widgets'; K = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; V = 'TaskbarDa'; Off = 0; Note = '任务栏天气/新闻小部件关掉。改前备份，可恢复。' }
    )
    foreach ($it in $items) {
        $cur = (Get-ItemProperty -Path $it.K -ErrorAction SilentlyContinue).($it.V)
        $state = if ([string]$cur -eq [string]$it.Off) { '当前已是关闭/最低档，不用再改。' } else { "当前值：$cur。" }
        Add-Row '隐私加固' $it.N '' 0 "$state $($it.Note) 勾选后点修复按钮生效。" $false 'SysFix' ('FixPrivacy:' + $it.Code)
    }
    Set-ScanButtons $true
    Set-Status '隐私加固开关列完，逐项勾选，改前自动备份注册表原值到日志旁的备份文件。'
}
function Scan-DriverPackages {
    Set-ScanButtons $false; Remove-RowsByType @('旧驱动包')
    Set-Status '正在列驱动包（需要管理员，慢一点）……'; Pump-UI
    try {
        $drivers = @(Get-WindowsDriver -Online -ErrorAction Stop | Where-Object { $_.Driver -like 'oem*.inf' })
        foreach ($d in ($drivers | Sort-Object Date)) {
            $dateText = try { ([DateTime]$d.Date).ToString('yyyy-MM-dd') } catch { [string]$d.Date }
            if ($d.BootCritical) {
                Add-Row '旧驱动包' "$($d.Driver) $($d.ProviderName)" '' 0 "版本 $($d.Version)，日期 $dateText。启动关键驱动，禁止删除。" $false 'None' ''
            } else {
                Add-Row '旧驱动包' "$($d.Driver) $($d.ProviderName) $($d.ClassName)" '' 0 "版本 $($d.Version)，日期 $dateText。勾选后点修复按钮用 pnputil 删除；正在用的驱动别删，不确定先留着。" $false 'SysFix' ('DeleteDriver:' + $d.Driver)
            }
        }
        Set-Status "驱动包共 $($drivers.Count) 个。启动关键的禁勾，其余逐项确认再删。"
    } catch {
        Add-Row '旧驱动包' '驱动包列表' '' 0 "没读到（多半要管理员权限）：$($_.Exception.Message) 先点「管理员重启」再来。" $false 'None' ''
        Set-Status '驱动包没读到，先管理员重启。'
    }
    Set-ScanButtons $true
}
function Scan-Appx {
    Set-ScanButtons $false; Remove-RowsByType @('预装应用')
    Set-Status '正在列预装应用……'; Pump-UI
    $protectedPat = 'Microsoft\.Windows\.|Microsoft\.NET|Microsoft\.VCLibs|Microsoft\.UI\.Xaml|Microsoft\.Services\.Store|Microsoft\.StorePurchaseApp|Microsoft\.WindowsStore|Microsoft\.DesktopAppInstaller|Microsoft\.SecHealthUI|Microsoft\.Windows\.SecHealthUI|Microsoft\.Xbox|Microsoft\.Gaming|Microsoft\.WindowsTerminal|Microsoft\.Paint|Microsoft\.WindowsNotepad|Microsoft\.WindowsCalculator|Microsoft\.ScreenSketch|Microsoft\.WindowsCamera|Microsoft\.Windows.Photos|Microsoft\.StartMenuExperienceHost|Microsoft\.ShellExperienceHost|Microsoft\.Windows.Search|Microsoft\.WidgetsPlatformRuntime|Microsoft\.WebExperience|Microsoft\.WindowsAppRuntime|Microsoft\.Windows\.Shell'
    $count = 0
    foreach ($app in (@(Get-CachedAppx 60) | Sort-Object { $_.Name })) {  # v68 Appx共享缓存
        if ($app.IsFramework -or $app.Name -match $protectedPat) {
            Add-Row '预装应用' $app.Name '' 0 "系统关键/框架应用，禁止卸载。版本 $($app.Version)。" $false 'None' ''
        } else {
            $extra = 'RemoveAppx:' + (ConvertTo-B64 $app.PackageFullName)
            Add-Row '预装应用' $app.Name '' 0 "版本 $($app.Version)。勾选后点修复按钮卸载（可在微软商店装回）。" $false 'SysFix' $extra
            $count++
        }
    }
    Set-ScanButtons $true
    Set-Status "预装应用列完，可卸载 $count 个，系统关键的禁勾。"
}
function Scan-Hosts {
    Set-ScanButtons $false; Remove-RowsByType @('Hosts')
    $hostsPath = Join-Path $env:SystemRoot 'System32\drivers\etc\hosts'
    Set-Status '正在读 Hosts 文件……'; Pump-UI
    foreach ($line in (Get-Content -LiteralPath $hostsPath -ErrorAction SilentlyContinue)) {
        $t = $line.Trim()
        if (-not $t -or $t.StartsWith('#')) { continue }
        Add-Row 'Hosts' $t '' 0 'Hosts 里的一条映射。只看不改；不认识的映射可能是软件/劫持加的，截图问小鱼。' $false 'None' ''
    }
    Add-Row 'Hosts' '打开 Hosts 文件' '' 0 '勾选后点修复按钮用记事本打开（改它需要管理员）。' $false 'SysFix' 'OpenHosts'
    Set-ScanButtons $true
    Set-Status 'Hosts 读完，只列不改。'
}
function Scan-PowerPlans {
    Set-ScanButtons $false; Remove-RowsByType @('电源计划')
    Set-Status '正在读电源计划……'; Pump-UI
    $out = powercfg /list 2>$null
    foreach ($line in $out) {
        if ($line -match '([0-9a-fA-F-]{36})\s+\((.+?)\)(\s+\*)?') {
            $guid = $Matches[1]; $name = $Matches[2]; $active = if ($Matches[3]) { '当前正在用。' } else { '' }
            Add-Row '电源计划' $name '' 0 "$active 勾选后点修复按钮切换。笔记本高性能/卓越性能更耗电、更热，插电打游戏再用。" $false 'SysFix' ('PowerPlan:' + $guid)
        }
    }
    Add-Row '电源计划' '卓越性能（添加）' '' 0 '列表里没有卓越性能时勾选添加并切换。笔记本耗电发热明显，插电用。' $false 'SysFix' 'FixUltimatePlan'
    Set-ScanButtons $true
    Set-Status '电源计划列完，勾选切换。'
}

function Scan-InstalledUpdates {
    Set-ScanButtons $false; Remove-RowsByType @('已装更新')
    Set-Status '正在读取已装更新（只看不卸）……'; Pump-UI
    $count = 0
    try {
        $hotfixes = Get-HotFix -ErrorAction Stop | Sort-Object InstalledOn -Descending
        foreach ($hf in $hotfixes) {
            $count++
            if ($count -gt 60) { break }
            $when = try { ([DateTime]$hf.InstalledOn).ToString('yyyy-MM-dd') } catch { [string]$hf.InstalledOn }
            Add-Row '已装更新' "$($hf.HotFixID) $($hf.Description)" '' 0 "安装于 $when，由 $($hf.InstalledBy) 安装。只读清单：卸载更新去设置-Windows更新-更新历史记录，别乱卸安全补丁；组件清理后旧更新就卸不了了。" $false 'None' ''
            Pump-UI
        }
    } catch {
        Add-Row '已装更新' '已装更新读取失败' '' 0 "没读到：$($_.Exception.Message)。去设置-Windows更新-更新历史记录看。" $false 'None' ''
    }
    try {
        $needReboot = (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending') -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')
        Add-Row '已装更新' '待重启状态' '' 0 $(if ($needReboot) { '有更新等重启，重启一次再继续修系统/装驱动。' } else { '没有待重启更新。' }) $false 'None' ''
    } catch { }
    Set-ScanButtons $true
    Set-Status "已装更新列完（最近 $([Math]::Min($count,60)) 条）。只看不卸，卸补丁去系统设置。"
}
function Scan-BigFilesByType {
    Set-ScanButtons $false; Remove-RowsByType @('大文件筛选')
    Set-Status '正在按类型找大文件（视频/安装包/压缩包/图片，50MB以上）……'; Pump-UI
    $extMap = @{ '.mp4'='视频'; '.mkv'='视频'; '.avi'='视频'; '.mov'='视频'; '.wmv'='视频'; '.exe'='安装包'; '.msi'='安装包'; '.iso'='镜像'; '.img'='镜像'; '.zip'='压缩包'; '.rar'='压缩包'; '.7z'='压缩包'; '.tar'='压缩包'; '.gz'='压缩包'; '.jpg'='图片'; '.jpeg'='图片'; '.png'='图片'; '.psd'='图片'; '.raw'='图片' }
    $files = New-Object System.Collections.ArrayList
    foreach ($dname in @('Desktop','Downloads','Documents','Pictures','Videos')) {
        $d = Join-Path $env:USERPROFILE $dname
        if (-not (Test-Path -LiteralPath $d)) { continue }
        foreach ($f in (Get-ChildItem -LiteralPath $d -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue)) {
            if ($f.Length -gt 50MB -and $extMap.ContainsKey($f.Extension.ToLowerInvariant())) { [void]$files.Add($f) }
        }
        Pump-UI
    }
    $shown = 0
    foreach ($f in ($files | Sort-Object Length -Descending | Select-Object -First 50)) {
        $kind = $extMap[$f.Extension.ToLowerInvariant()]
        Add-Row '大文件筛选' $f.FullName $f.FullName ([long]$f.Length) "$kind，$($f.LastWriteTime.ToString('yyyy-MM-dd')) 修改。安装包装完多半可删；视频/图片先确认有备份。勾选删除先进隔离区可恢复。" $false 'ResidueFolder' ''
        $shown++
    }
    Set-ScanButtons $true
    Set-Status "大文件筛选完：50MB以上共 $($files.Count) 个，列出最大的 $shown 个。勾选删除先进隔离区。"
}
function Scan-NetworkFix {
    Set-ScanButtons $false; Remove-RowsByType @('断网修复')
    Set-Status '正在诊断网络（网卡/DNS/网关/代理）……'; Pump-UI
    try {
        foreach ($ad in (Get-NetAdapter -ErrorAction Stop)) {
            if ($ad.Status -eq 'Up') {
                Add-Row '断网修复' "网卡：$($ad.Name)" '' 0 "$($ad.InterfaceDescription)，速率 $($ad.LinkSpeed)，状态正常。断网时可勾选重启这张网卡（断网几秒）。" $false 'SysFix' ('RestartAdapter:' + $ad.Name)
            } elseif ($ad.Status -ne 'Not Present') {
                Add-Row '断网修复' "网卡：$($ad.Name)" '' 0 "$($ad.InterfaceDescription)，状态 $($ad.Status)。被禁用就去设置-网络里启用；勾选可尝试重启网卡。" $false 'SysFix' ('RestartAdapter:' + $ad.Name)
            }
        }
    } catch {
        Add-Row '断网修复' '网卡读取失败' '' 0 "没读到网卡：$($_.Exception.Message)" $false 'None' ''
    }
    try {
        $dnsList = New-Object System.Collections.ArrayList
        foreach ($cfg in (Get-DnsClientServerAddress -AddressFamily IPv4 -ErrorAction Stop)) {
            foreach ($addr in $cfg.ServerAddresses) { if ($addr -and -not $dnsList.Contains($addr)) { [void]$dnsList.Add($addr) } }
        }
        $dnsText = if ($dnsList.Count -gt 0) { ($dnsList -join '、') } else { '没查到' }
        Add-Row '断网修复' 'DNS 服务器' '' 0 "当前 DNS：$dnsText。网页打不开但聊天软件能上，勾选刷新 DNS 缓存（不改 DNS 服务器）。" $false 'SysFix' 'FixDnsFlush'
    } catch {
        Add-Row '断网修复' '刷新 DNS 缓存' '' 0 '网页打不开但聊天软件能上时勾这个，不改 DNS 服务器。' $false 'SysFix' 'FixDnsFlush'
    }
    try {
        $proxy = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction Stop)
        $proxyText = if ($proxy.ProxyEnable -eq 1) { "系统代理开着：$($proxy.ProxyServer)。代理软件没开/节点挂了就会全网打不开，先关代理或换节点再试。" } else { '系统代理没开。' }
        Add-Row '断网修复' '系统代理状态' '' 0 $proxyText $false 'None' ''
    } catch { }
    Add-Row '断网修复' 'Winsock 重置（最后手段）' '' 0 '网络协议栈重置：前面都试过还上不了网再勾，要管理员，修完必须重启电脑；重置后代理软件可能要重开虚拟网卡。默认不勾。' $false 'SysFix' 'FixWinsockReset'
    Set-ScanButtons $true
    Set-Status '网络诊断完：先看代理和网卡，再勾 DNS 刷新；Winsock 重置是最后手段，要重启。'
}

function Invoke-ComponentCleanup {
    if (Test-AnyScan) { Set-Status '正在扫描，等扫描跑完或点右上角「停止」全停后再做组件清理。'; return @{ Ok = $false; Msg = '正在扫描，没跑组件清理' } }
    $r = Show-MsgBox @(
        'WinSxS 组件清理会删除被新补丁替代的旧组件，释放 C 盘空间，但之后不能卸载已装的更新。可能跑十几分钟。确定继续吗？',
        '组件清理', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return @{ Ok = $false; Msg = '已取消组件清理，没跑 DISM，不算修复成功' } }
    if (-not (Test-IsAdmin)) {
        [void](Show-MsgBox @('组件清理需要管理员权限，请先点「管理员重启」。', '组件清理'))
        return @{ Ok = $false; Msg = '组件清理需要管理员权限，没跑 DISM，不算修复成功' }
    }
    $before = (Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'" -Property FreeSpace).FreeSpace
    $log = Join-Path $env:USERPROFILE ('XiaoyuCleaner-components-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
    $wasBusy = [bool]$script:BusyDestructive  # v87 在修复批里被调用时不抢忙锁/不提前恢复按钮
    $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $true; Set-ScanButtons $false
    Set-Status '正在跑 WinSxS 组件清理（可能十几分钟，别关机）……'
    # v0.06 实时进度+停滞检测: 百分比5分钟没涨自动跳过, 硬上限20分钟, 不再无限卡
    try {
        $compCode = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\DISM.exe') @('/Online','/Cleanup-Image','/StartComponentCleanup') 'WinSxS 组件清理（DISM）' $log '' 1200 'Auto' 300
    } catch {
        $skipMsg = [string]$_.Exception.Message
        Set-Status $skipMsg
        [void](Show-MsgBox @($skipMsg, '组件清理'))
        return @{ Ok = $false; Msg = $skipMsg }
    } finally {
        if (-not $wasBusy) { Set-ScanButtons $true; $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false }
    }
    if ($compCode -ne 0 -and $compCode -ne 3010) { Set-Status "组件清理没成功（DISM 退出码 $compCode），日志在 $log。"; [void](Show-MsgBox @("组件清理没成功（DISM 退出码 $compCode），日志在 $log。", '组件清理')); return @{ Ok = $false; Msg = "组件清理没成功（DISM 退出码 $compCode），日志在 $log" } }
    $after = (Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'" -Property FreeSpace).FreeSpace
    $freed = [Math]::Max([long]0, [long]$after - [long]$before)
    Write-Log "WinSxS 组件清理完成 释放约 $freed 日志 $log"
    Set-Status "组件清理完成，C 盘释放约 $(Format-Size $freed)，日志在 $log。"
    [void](Show-MsgBox @("组件清理完成，C 盘释放约 $(Format-Size $freed)。", '组件清理'))
    return @{ Ok = $true; Msg = "WinSxS 组件清理完成，C 盘释放约 $(Format-Size $freed)，日志在 $log" }
}


# ---------- v73 磁盘瘦身: 照 Legion Zone/联想管家截图全挖 ----------
function Get-MoveDestDrive([long]$needBytes) {
    $sys = $env:SystemDrive.TrimEnd('\').ToUpperInvariant()
    $best = $null; $bestFree = [long]0
    foreach ($d in [IO.DriveInfo]::GetDrives()) {
        try {
            if ($d.DriveType -ne [IO.DriveType]::Fixed -or -not $d.IsReady) { continue }
            if ($d.Name.TrimEnd('\').ToUpperInvariant() -eq $sys) { continue }
            if ($d.AvailableFreeSpace -gt ($needBytes + 1GB) -and $d.AvailableFreeSpace -gt $bestFree) { $best = $d.Name; $bestFree = $d.AvailableFreeSpace }
        } catch { }
    }
    return $best
}
function Get-DirStats([string]$path) {
    [long]$size = 0; [long]$count = 0
    $stack = New-Object System.Collections.Generic.Stack[string]
    $stack.Push($path)
    while ($stack.Count -gt 0) {
        $cur = $stack.Pop()
        try {
            $di = New-Object IO.DirectoryInfo($cur)
            foreach ($fi in $di.EnumerateFiles()) { try { $size += [long]$fi.Length; $count++ } catch { } }
            foreach ($sub in $di.EnumerateDirectories()) {
                try { if ($sub.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue } } catch { continue }
                $stack.Push($sub.FullName)
            }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
        Pump-UI
    }
    return @{ Size = $size; Count = $count }
}
function Test-NestedReparse([string]$path) {
    $stack = New-Object System.Collections.Generic.Stack[string]
    $stack.Push($path)
    while ($stack.Count -gt 0) {
        $cur = $stack.Pop()
        try {
            $di = New-Object IO.DirectoryInfo($cur)
            foreach ($sub in $di.EnumerateDirectories()) {
                try {
                    if ($sub.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $true }
                    $stack.Push($sub.FullName)
                } catch { }
            }
            foreach ($fi in $di.EnumerateFiles()) {
                try { if ($fi.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $true } } catch { }
            }
        } catch { if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { throw } }
    }
    return $false
}
function Add-MoveRow([string]$type, [string]$name, [string]$path, [string]$category, [string]$note) {
    if (-not (Test-Path -LiteralPath $path)) { return [long]0 }
    $size = Get-PathSize $path $null
    $last = try { (Get-Item -LiteralPath $path -Force).LastWriteTime.ToString('yyyy/M/d') } catch { '' }
    if (Test-IsReparsePoint $path) {
        Add-Row $type $name $path $size "已经是联接（多半搬过了），不用再搬。路径：$path" $false 'None' ''
        return [long]0
    }
    $destDrive = Get-MoveDestDrive $size
    $destText = if ($destDrive) { "搬到 $($destDrive)小鱼搬家\$category\，原位置留联接，软件照常打开，最后使用 $last。路径：$path" } else { "没找到空间够的其它固定盘（要比 $(Format-Size $size) 再多 1GB），先腾地方。路径：$path" }
    $extra = 'MoveJunction:' + (ConvertTo-B64 ($path + "`t" + $category))
    Add-Row $type $name $path $size "$note $destText 勾选后点「应用已勾选」搬家，搬前先关对应软件，复制校验通过才切换，有备份记录可回滚。" $false 'SysFix' $extra
    return [long]$size
}
function Scan-DiskClean {
    Set-ScanButtons $false
    Remove-RowsByType @('磁盘瘦身','推荐清理','需确认清理','不常用应用')
    Set-Status '正在按 Legion Zone 分类扫 C 盘（推荐/需确认/不常用应用）……'; Pump-UI
    foreach ($d in [IO.DriveInfo]::GetDrives()) {
        try {
            if ($d.DriveType -ne [IO.DriveType]::Fixed -or -not $d.IsReady) { continue }
            $used = $d.TotalSize - $d.AvailableFreeSpace
            Add-Row '磁盘瘦身' "$($d.Name.TrimEnd('\')) 盘" '' ([long]$d.AvailableFreeSpace) "已用 $(Format-Size $used) / 共 $(Format-Size $d.TotalSize)，剩 $(Format-Size $d.AvailableFreeSpace)。只看不删。" $false 'None' ''
        } catch { }
    }
    $targets = @(
        @{ Cat='推荐清理'; N='日志文件'; P=(Join-Path $env:SystemRoot 'Logs'); Checked=$false; Note='Windows 日志，排查问题时有用，确认不用再勾' },
        @{ Cat='推荐清理'; N='Edge 浏览器缓存'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\Edge\User Data\*\Cache'); Checked=$true; Note='不删书签/密码/历史' },
        @{ Cat='推荐清理'; N='安装包残留（下载目录 exe 总量）'; P=(Join-Path $env:USERPROFILE 'Downloads'); Filter='*.exe'; Checked=$false; Note='只提示大小，下载目录里有资料，逐个核对别整清'; Act='None' },
        @{ Cat='推荐清理'; N='临时文件'; P=$env:TEMP; Checked=$true; Note='用户临时文件，占用中的会跳过' },
        @{ Cat='推荐清理'; N='WeGame 缓存'; P=(Join-Path $env:LOCALAPPDATA 'Tencent\WeGame\Cache'); Checked=$false; Note='先关 WeGame，只清页面缓存' },
        @{ Cat='推荐清理'; N='系统文件（传递优化缓存）'; P=(Join-Path $env:ProgramData 'Microsoft\Windows\DeliveryOptimization\Cache'); Checked=$false; Note='更新共享缓存，需管理员' },
        @{ Cat='推荐清理'; N='系统更新缓存'; P=(Join-Path $env:SystemRoot 'SoftwareDistribution\Download'); Checked=$false; Note='更新进行中勿清，需管理员' },
        @{ Cat='推荐清理'; N='系统补丁（升级残留）'; P=(Join-Path $env:SystemDrive '$Windows.~BT'); Checked=$false; Note='系统升级残留' },
        @{ Cat='推荐清理'; N='IE 缓存'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\INetCache'); Checked=$true; Note='可安全清理' },
        @{ Cat='推荐清理'; N='NVIDIA 缓存'; P=(Join-Path $env:LOCALAPPDATA 'NVIDIA\DXCache'); Checked=$false; Note='着色器缓存，游戏首次启动重新编译' },
        @{ Cat='推荐清理'; N='系统缓存（缩略图）'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'); Filter='thumbcache*.db'; Checked=$true; Note='清理后自动重建，桌面闪一下' },
        @{ Cat='推荐清理'; N='缩略图缓存'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'); Filter='iconcache*.db'; Checked=$true; Note='图标缓存，清理后自动重建' },
        @{ Cat='推荐清理'; N='微信缓存'; P=(Join-Path $env:USERPROFILE 'Documents\xwechat_files\*\cache'); Checked=$false; Note='先关微信，只清缓存不动聊天记录' },
        @{ Cat='推荐清理'; N='Steam 缓存'; P=(Join-Path $env:LOCALAPPDATA 'Steam\htmlcache'); Checked=$false; Note='先关 Steam，页面缓存可重建' },
        @{ Cat='推荐清理'; N='Windows 防御扫描历史'; P=(Join-Path $env:ProgramData 'Microsoft\Windows Defender\Scans\History'); Checked=$false; Note='杀毒扫描记录' },
        @{ Cat='推荐清理'; N='OneDrive 日志'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive\logs'); Checked=$true; Note='只清日志，不碰同步文件' },
        @{ Cat='推荐清理'; N='DirectX 缓存'; P=(Join-Path $env:LOCALAPPDATA 'D3DSCache'); Checked=$false; Note='游戏首次启动重新编译' },
        @{ Cat='推荐清理'; N='系统错误报告'; P=(Join-Path $env:ProgramData 'Microsoft\Windows\WER\ReportArchive'); Checked=$false; Note='诊断数据，排查问题时别清' },
        @{ Cat='需确认清理'; N='转移虚拟内存（pagefile.sys）'; P=(Join-Path $env:SystemDrive 'pagefile.sys'); Checked=$false; Note='只提示：虚拟内存别手动删/搬，要改去系统设置改分页文件位置，改错会蓝屏'; Act='None' },
        @{ Cat='需确认清理'; N='系统文件（旧系统 Windows.old）'; P=(Join-Path $env:SystemDrive 'Windows.old'); Checked=$false; Note='删了不能回退旧系统，确认新系统没问题再勾，进隔离区'; Act='ResidueFolder' },
        @{ Cat='需确认清理'; N='驱动残留（DriverStore）'; P=(Join-Path $env:SystemRoot 'System32\DriverStore'); Checked=$false; Note='只提示：驱动仓库别整删，去工具箱「旧驱动包」逐个删旧版'; Act='None' },
        @{ Cat='需确认清理'; N='微软产品（更新下载）'; P=(Join-Path $env:SystemRoot 'SoftwareDistribution\Download'); Checked=$false; Note='与推荐项同目录，重复不叠加；更新进行中勿清' },
        @{ Cat='需确认清理'; N='日志文件（安装日志 Panther）'; P=(Join-Path $env:SystemRoot 'Panther'); Checked=$false; Note='系统安装/升级日志' },
        @{ Cat='需确认清理'; N='系统冗余组件（WinSxS）'; P=(Join-Path $env:SystemRoot 'WinSxS'); Checked=$false; Note='勾选后点应用按钮走官方 DISM 组件清理，不整删 WinSxS'; Act='SysFix'; Extra='FixComponentCleanup'; SkipSize=$true },
        @{ Cat='需确认清理'; N='MS Office 缓存'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\Office\16.0\OfficeFileCache'); Checked=$false; Note='只提示：Office 文档缓存可能有未同步文档，去 Office 里清'; Act='None' },
        @{ Cat='需确认清理'; N='WeGame 数据'; P=(Join-Path $env:APPDATA 'Tencent\WeGame'); Checked=$false; Note='只提示：这是登录/数据目录别删，想腾地方用游戏搬家'; Act='None' },
        @{ Cat='需确认清理'; N='应用宝/腾讯数据提示'; P=(Join-Path $env:APPDATA 'Tencent'); Checked=$false; Note='只提示：腾讯各软件数据都在这，别整删，去微信/QQ专清只清缓存'; Act='None'; SkipSize=$true }
    )
    [long]$recTotal = 0; [long]$confirmTotal = 0; [long]$checkedTotal = 0
    foreach ($t in $targets) {
        $paths = @()
        if ($t.P -like '*`**') { $paths = @(Get-ChildItem -Path $t.P -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }) }
        elseif (Test-Path -LiteralPath $t.P) { $paths = @($t.P) }
        foreach ($p in $paths) {
            $size = if ($t.SkipSize) { [long]0 } elseif ($t.Filter) { Get-PathSize $p $t.Filter } else { Get-PathSize $p $null }
            if ($size -le 0 -and -not $t.SkipSize -and $t.Act -ne 'SysFix') { continue }
            $act = if ($t.Act) { $t.Act } elseif ($t.Filter) { 'CacheFiles' } else { 'CacheFolder' }
            $extra = if ($t.Extra) { $t.Extra } elseif ($t.Filter) { $t.Filter } else { '' }
            Add-Row $t.Cat $t.N $p ([long]$size) "$($t.Note)。路径：$p" ([bool]$t.Checked) $act $extra
            if ($t.Cat -eq '推荐清理') { $recTotal += [long]$size; if ($t.Checked) { $checkedTotal += [long]$size } } else { $confirmTotal += [long]$size }
            Pump-UI
        }
    }
    $unused = @(
        @{ Pat='PowerAutomate'; N='Power Automate'; Del=$true }, @{ Pat='Whiteboard'; N='Microsoft Whiteboard'; Del=$true },
        @{ Pat='ScreenSketch'; N='截图工具'; Del=$true }, @{ Pat='Windows\.Photos|Microsoft\.Photos'; N='照片查看器'; Del=$true },
        @{ Pat='Microsoft\.Paint'; N='画图'; Del=$true }, @{ Pat='GamingApp|XboxApp'; N='XBOX'; Del=$true },
        @{ Pat='OutlookForWindows'; N='Outlook'; Del=$true }, @{ Pat='Solitaire'; N='Solitaire & Casual'; Del=$true },
        @{ Pat='ZuneMusic'; N='媒体播放器'; Del=$true }, @{ Pat='ZuneVideo'; N='Movies & TV'; Del=$true },
        @{ Pat='BingWeather'; N='天气'; Del=$true }, @{ Pat='WindowsAlarms'; N='时钟'; Del=$true },
        @{ Pat='WindowsCamera'; N='相机'; Del=$true }, @{ Pat='XboxIdentityProvider'; N='Xbox Identity'; Del=$false },
        @{ Pat='MixedReality'; N='Microsoft Reality'; Del=$true }, @{ Pat='MSTeams|MicrosoftTeams'; N='Microsoft Teams'; Del=$true },
        @{ Pat='XboxGameOverlay'; N='Xbox Game Bar'; Del=$false }, @{ Pat='Journal'; N='Journal'; Del=$true },
        @{ Pat='WindowsMaps'; N='Maps'; Del=$true }, @{ Pat='SoundRecorder'; N='录音机'; Del=$true }
    )
    $appCount = 0; [long]$appTotal = 0
    $appxList = @(Get-CachedAppx 60)
    foreach ($u in $unused) {
        $app = $appxList | Where-Object { $_.Name -match $u.Pat } | Select-Object -First 1
        if (-not $app) { continue }
        [long]$size = 0
        try {
            $pkg = Get-AppxPackage -Name $app.Name -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($pkg -and $pkg.InstallLocation -and (Test-Path -LiteralPath $pkg.InstallLocation)) { $size = Get-PathSize $pkg.InstallLocation $null }
        } catch { }
        if ($u.Del) {
            $extra = 'RemoveAppx:' + (ConvertTo-B64 $app.PackageFullName)
            Add-Row '不常用应用' $u.N '' $size "不常用系统应用，版本 $($app.Version)。勾选后点应用按钮卸载，可在微软商店装回。" $false 'SysFix' $extra
        } else {
            Add-Row '不常用应用' $u.N '' $size "系统依赖组件（登录/Game Bar 要用），只提示不卸载。版本 $($app.Version)。" $false 'None' ''
        }
        $appCount++; $appTotal += $size; Pump-UI
    }
    Sort-Rows
    Set-ScanButtons $true
    Set-Status "C盘清理分类扫完：推荐清理约 $(Format-Size $recTotal)（已勾安全项约 $(Format-Size $checkedTotal)），需确认约 $(Format-Size $confirmTotal)，不常用应用 $appCount 个约 $(Format-Size $appTotal)。点一键瘦身删已勾选，需确认和不常用逐项勾。"
}
function Scan-GameMove {
    Set-ScanButtons $false; Remove-RowsByType @('游戏搬家')
    Set-Status '正在找 C 盘可搬家的游戏……'; Pump-UI
    [long]$total = 0; $seen = @{}
    $known = @(
        @{ N='WeGame'; P=(Join-Path $env:APPDATA 'Tencent\WeGame') },
        @{ N='Steam 数据'; P=(Join-Path $env:LOCALAPPDATA 'Steam') },
        @{ N='Epic 启动器数据'; P=(Join-Path $env:LOCALAPPDATA 'EpicGamesLauncher') },
        @{ N='Battle.net 数据'; P=(Join-Path $env:ProgramData 'Battle.net') },
        @{ N='Riot 数据'; P=(Join-Path $env:LOCALAPPDATA 'Riot Games') }
    )
    foreach ($k in $known) {
        if ($seen.ContainsKey($k.P.ToLowerInvariant())) { continue }
        $seen[$k.P.ToLowerInvariant()] = $true
        $total += Add-MoveRow '游戏搬家' $k.N $k.P '游戏' '游戏平台数据。'
    }
    foreach ($steamRoot in @((Join-Path ${env:ProgramFiles(x86)} 'Steam\steamapps\common'), (Join-Path $env:ProgramFiles 'Steam\steamapps\common'), (Join-Path $env:SystemDrive 'Games'))) {
        if (-not (Test-Path -LiteralPath $steamRoot)) { continue }
        foreach ($g in @(Get-ChildItem -LiteralPath $steamRoot -Directory -Force -ErrorAction SilentlyContinue)) {
            if ($seen.ContainsKey($g.FullName.ToLowerInvariant())) { continue }
            $size = Get-PathSize $g.FullName $null
            if ($size -lt 500MB) { continue }
            $seen[$g.FullName.ToLowerInvariant()] = $true
            $total += Add-MoveRow '游戏搬家' $g.Name $g.FullName '游戏' 'Steam/C盘游戏本体。'
            Pump-UI
        }
    }
    foreach ($app in @(Get-CachedUninstallApps 30)) {
        if (-not $app.InstallLocation -or $app.DisplayName -notmatch 'Steam|WeGame|Epic|Riot|Battle\.net|Ubisoft|GOG|EA app|Origin') { continue }
        $loc = ([string]$app.InstallLocation).TrimEnd('\')
        if ($loc -notlike "$env:SystemDrive\*" -or $seen.ContainsKey($loc.ToLowerInvariant())) { continue }
        $seen[$loc.ToLowerInvariant()] = $true
        $total += Add-MoveRow '游戏搬家' ([string]$app.DisplayName) $loc '游戏' '游戏平台安装目录，搬前关平台并退出登录状态确认。'
    }
    Sort-Rows; Set-ScanButtons $true
    Set-Status "游戏搬家扫完：可搬约 $(Format-Size $total)。勾选后点应用按钮，复制校验后原位置留联接，游戏照常启动。"
}
function Scan-SoftwareMove {
    Set-ScanButtons $false; Remove-RowsByType @('软件搬家','大文件搬家')
    Set-Status '正在找 C 盘可搬家的软件和大文件……'; Pump-UI
    [long]$total = 0; $seen = @{}
    $known = @(
        @{ N='微信数据 xwechat'; P=(Join-Path $env:USERPROFILE 'Documents\xwechat_files'); Note='微信聊天数据目录，搬前彻底关微信；只搬家不删除，聊天记录跟着走。' },
        @{ N='QQ 数据'; P=(Join-Path $env:APPDATA 'Tencent\QQ'); Note='QQ 数据目录，搬前关 QQ。' },
        @{ N='WeGame'; P=(Join-Path $env:APPDATA 'Tencent\WeGame'); Note='WeGame 数据目录，搬前关 WeGame。' },
        @{ N='OneDrive 程序'; P=(Join-Path $env:LOCALAPPDATA 'Microsoft\OneDrive'); Note='OneDrive 程序目录（不是同步文件夹），搬前退出 OneDrive。' },
        @{ N='联想应用商店'; P=(Join-Path ${env:ProgramFiles(x86)} 'Lenovo\leapstore'); Note='Program Files 软件，搬家要管理员，更新可能受影响，慎勾。' }
    )
    foreach ($k in $known) {
        $seen[$k.P.ToLowerInvariant()] = $true
        $total += Add-MoveRow '软件搬家' $k.N $k.P '软件' $k.Note
    }
    $excludePat = 'Microsoft|Windows|Office|Edge|WebView|Defender|NVIDIA|PhysX|Driver|火绒|Security|Legion Zone|Lenovo Vantage|联想电脑管家|Visual C\+\+|\.NET|Java'
    $cands = @()
    foreach ($app in @(Get-CachedUninstallApps 30)) {
        if (-not $app.InstallLocation -or -not $app.DisplayName) { continue }
        if ($app.DisplayName -match $excludePat) { continue }
        $loc = ([string]$app.InstallLocation).TrimEnd('\')
        if ($loc -notlike "$env:SystemDrive\*" -or $seen.ContainsKey($loc.ToLowerInvariant())) { continue }
        if (-not (Test-Path -LiteralPath $loc)) { continue }
        $est = if ($app.EstimatedSize) { [long]$app.EstimatedSize * 1KB } else { [long]0 }
        if ($est -lt 200MB) { continue }
        $seen[$loc.ToLowerInvariant()] = $true
        $cands += @{ N=[string]$app.DisplayName; P=$loc; Est=$est }
    }
    foreach ($c in ($cands | Sort-Object Est -Descending | Select-Object -First 15)) {
        $total += Add-MoveRow '软件搬家' $c.N $c.P '软件' '软件安装目录，搬前关软件；Program Files 里的要管理员，更新/服务可能受影响，慎勾。'
        Pump-UI
    }
    foreach ($app in @(Get-CachedUninstallApps 30)) {
        if ($app.DisplayName -match 'WebView|Java|PhysX|FrameView' -and $app.InstallLocation) {
            $loc = ([string]$app.InstallLocation).TrimEnd('\')
            if ((Test-Path -LiteralPath $loc) -and -not $seen.ContainsKey($loc.ToLowerInvariant())) {
                $seen[$loc.ToLowerInvariant()] = $true
                Add-Row '软件搬家' ([string]$app.DisplayName) $loc (Get-PathSize $loc $null) '共享运行库/驱动组件，只提示不搬家，搬了别的软件会找不到它。' $false 'None' ''
            }
        }
    }
    [long]$bigTotal = 0; $bigFiles = @()
    foreach ($d in @('Desktop','Downloads','Documents','Pictures','Videos')) {
        $dir = Join-Path $env:USERPROFILE $d
        if (Test-Path -LiteralPath $dir) {
            $bigFiles += @(Get-ChildItem -LiteralPath $dir -File -Recurse -Attributes !ReparsePoint -Force -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 500MB })
        }
        Pump-UI
    }
    foreach ($f in ($bigFiles | Sort-Object Length -Descending | Select-Object -First 20)) {
        $extra = 'MoveFile:' + (ConvertTo-B64 $f.FullName)
        Add-Row '大文件搬家' $f.Name $f.FullName ([long]$f.Length) "大文件（$($f.LastWriteTime.ToString('yyyy/M/d')) 修改）。勾选后点应用按钮搬到其它盘小鱼搬家\大文件，复制哈希校验通过才删源文件。路径：$($f.FullName)" $false 'SysFix' $extra
        $bigTotal += [long]$f.Length
    }
    Sort-Rows; Set-ScanButtons $true
    Set-Status "软件/大文件搬家扫完：软件可搬约 $(Format-Size $total)，大文件可搬约 $(Format-Size $bigTotal)。逐项勾，搬前关对应软件。"
}
function Scan-Fragment {
    Set-ScanButtons $false; Remove-RowsByType @('碎片清理')
    Set-Status '正在看每块盘是 SSD 还是机械盘……'; Pump-UI
    $count = 0
    foreach ($vol in @(Get-Volume -ErrorAction SilentlyContinue | Where-Object { $_.DriveLetter -and $_.DriveType -eq 'Fixed' })) {
        $letter = [string]$vol.DriveLetter
        $media = '未知'
        try {
            $part = Get-Partition -DriveLetter $letter -ErrorAction Stop
            $disk = Get-Disk -Number $part.DiskNumber -ErrorAction Stop
            $media = [string]$disk.MediaType
            if ($media -eq 'Unspecified' -or -not $media) {
                $phys = Get-PhysicalDisk -ErrorAction SilentlyContinue | Where-Object { $_.FriendlyName -eq $disk.FriendlyName } | Select-Object -First 1
                if ($phys) { $media = [string]$phys.MediaType }
            }
        } catch { }
        $freeText = "剩 $(Format-Size ([long]$vol.SizeRemaining)) / 共 $(Format-Size ([long]$vol.Size))"
        if ($media -eq 'SSD') {
            Add-Row '碎片清理' "$letter 盘（SSD）" '' ([long]$vol.SizeRemaining) "$freeText。SSD 绝不做碎片整理，只做 TRIM 回收，勾选后点应用按钮执行（要管理员，几分钟）。" $false 'SysFix' "FixTrim:$letter"
        } elseif ($media -eq 'HDD') {
            Add-Row '碎片清理' "$letter 盘（机械盘）" '' ([long]$vol.SizeRemaining) "$freeText。机械盘可做碎片整理，勾选后点应用按钮执行（要管理员，可能很久，期间别关机）。" $false 'SysFix' "FixDefrag:$letter"
        } else {
            Add-Row '碎片清理' "$letter 盘（介质未知）" '' ([long]$vol.SizeRemaining) "$freeText。没确认是 SSD 还是机械盘，只提示不整理，避免 SSD 被误整理。" $false 'None' ''
        }
        $count++; Pump-UI
    }
    if ($count -eq 0) { Add-Row '碎片清理' '磁盘' '' 0 '没读到固定磁盘信息。' $false 'None' '' }
    Set-ScanButtons $true
    Set-Status '碎片清理看完：SSD 只 TRIM，机械盘才整理，未知介质不动。勾选后点应用按钮。'
}
function Scan-BigDupSpecial {
    Scan-BigFiles
    Scan-Duplicates
    Set-Status '大文件/重复文件专清扫完：大文件和重复组都在列表里，重复每组至少留一份，勾选删除先进隔离区。'
}
function Scan-WeChatQq {
    Set-ScanButtons $false; Remove-RowsByType @('微信QQ专清','聊天数据提示')
    Set-Status '正在扫微信/QQ 缓存（只清缓存，不碰聊天记录）……'; Pump-UI
    $patterns = @(
        @{ N='微信缓存'; P=(Join-Path $env:USERPROFILE 'Documents\xwechat_files\*\cache') },
        @{ N='微信临时文件'; P=(Join-Path $env:USERPROFILE 'Documents\xwechat_files\*\temp') },
        @{ N='微信小程序缓存'; P=(Join-Path $env:APPDATA 'Tencent\xwechat\*\cache') },
        @{ N='微信聊天缓存'; P=(Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Cache') },
        @{ N='微信临时文件'; P=(Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Temp') },
        @{ N='QQ 临时文件'; P=(Join-Path $env:APPDATA 'Tencent\QQ\Temp') },
        @{ N='QQ 网页缓存'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\AppWebCache') },
        @{ N='QQ 缓存'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\nt_qq\nt_data\Cache') },
        @{ N='QQ 临时文件'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\nt_qq\nt_data\Temp') },
        @{ N='QQ 界面缓存'; P=(Join-Path $env:LOCALAPPDATA 'Tencent\QQ\User Data\*\Cache') }
    )
    [long]$total = 0; $n = 0
    foreach ($pat in $patterns) {
        foreach ($dir in @(Get-ChildItem -Path $pat.P -Directory -Force -ErrorAction SilentlyContinue)) {
            if (Test-IsReparsePoint $dir.FullName) { continue }
            $size = Get-PathSize $dir.FullName $null
            if ($size -le 0) { continue }
            Add-Row '微信QQ专清' $pat.N $dir.FullName ([long]$size) "只清缓存/临时文件，不删聊天记录和收发文件。先关微信/QQ再清。路径：$($dir.FullName)" $false 'CacheFolder' ''
            $total += [long]$size; $n++; Pump-UI
        }
    }
    $dataHints = @(
        @{ N='微信聊天数据（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\xwechat_files\*') },
        @{ N='微信聊天图片（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Image') },
        @{ N='微信聊天文件（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\File') },
        @{ N='微信聊天视频（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\WeChat Files\*\FileStorage\Video') },
        @{ N='QQ 接收文件（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\FileRecv') },
        @{ N='QQ 聊天文件（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\nt_qq\nt_data\File') },
        @{ N='QQ 聊天图片（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\nt_qq\nt_data\Pic') },
        @{ N='QQ 聊天视频（只提示）'; P=(Join-Path $env:USERPROFILE 'Documents\Tencent Files\*\nt_qq\nt_data\Video') }
    )
    foreach ($h in $dataHints) {
        foreach ($dir in @(Get-ChildItem -Path $h.P -Directory -Force -ErrorAction SilentlyContinue)) {
            $size = Get-PathSize $dir.FullName $null
            if ($size -le 0) { continue }
            Add-Row '聊天数据提示' $h.N $dir.FullName ([long]$size) "这是聊天记录/收发文件原件，只看占用不删除。要腾地方用软件搬家整目录搬走，或在微信/QQ里自己清。路径：$($dir.FullName)" $false 'None' ''
            Pump-UI
        }
    }
    Sort-Rows; Set-ScanButtons $true
    Set-Status "微信/QQ专清扫完：可清缓存 $n 处约 $(Format-Size $total)，聊天数据只提示不删。勾缓存项点一键瘦身删。"
}


# ---------- v73 A级深挖: 硬件监控/驱动备份回滚/游戏加速/Defender/网络/蓝屏/护眼/固件只读 ----------
function Scan-Hardware {
    Set-ScanButtons $false; Remove-RowsByType @('硬件监控')
    Set-Status '正在读硬件监控（温度/占用/电池）……'; Pump-UI
    try {
        $cs = Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue
        $bios = Get-CimInstance Win32_BIOS -ErrorAction SilentlyContinue
        $board = Get-CimInstance Win32_BaseBoard -ErrorAction SilentlyContinue
        if ($cs) { Add-Row '硬件监控' '机型' '' 0 "$($cs.Manufacturer) $($cs.Model)，主板 $($board.Product)，BIOS $($bios.SMBIOSBIOSVersion)（$($bios.ReleaseDate)）。" $false 'None' '' }
        $cpu = Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cpu) {
            $load = $cpu.LoadPercentage
            try { $load = [Math]::Round((Get-Counter '\Processor(_Total)\% Processor Time' -ErrorAction Stop).CounterSamples[0].CookedValue,0) } catch { }
            Add-Row '硬件监控' 'CPU' '' 0 "$($cpu.Name)，$($cpu.NumberOfCores) 核 $($cpu.NumberOfLogicalProcessors) 线程，当前占用约 $load%，主频 $($cpu.CurrentClockSpeed)/$($cpu.MaxClockSpeed) MHz。" $false 'None' ''
        }
        $cpuTemp = $null
        try {
            $tz = Get-CimInstance -Namespace 'root\wmi' -ClassName MSAcpi_ThermalZoneTemperature -ErrorAction Stop | Select-Object -First 1
            if ($tz) { $cpuTemp = [Math]::Round($tz.CurrentTemperature / 10 - 273.15, 0) }
        } catch { }
        if ($null -ne $cpuTemp -and $cpuTemp -gt 0 -and $cpuTemp -lt 130) {
            Add-Row '硬件监控' 'CPU 温度（ACPI）' '' 0 "约 $cpuTemp°C。ACPI 读数常不准，只看趋势；准确温度去 Legion Zone 看。" $false 'None' ''
        } else {
            Add-Row '硬件监控' 'CPU 温度' '' 0 '这台机器 ACPI 没给出可信温度，不编数；去 Legion Zone 看实时温度。' $false 'None' ''
        }
        $smi = Get-Command nvidia-smi.exe -ErrorAction SilentlyContinue
        if (-not $smi) { $smiPath = Join-Path $env:SystemRoot 'System32\nvidia-smi.exe'; if (Test-Path -LiteralPath $smiPath) { $smi = @{ Source = $smiPath } } }
        if ($smi) {
            try {
                $out = & $smi.Source '--query-gpu=name,temperature.gpu,utilization.gpu,memory.used,memory.total,power.draw,clocks.sm' '--format=csv,noheader,nounits' 2>$null | Select-Object -First 1
                if ($out) {
                    $f = $out -split ',\s*'
                    Add-Row '硬件监控' 'GPU（nvidia-smi）' '' 0 "$($f[0])，温度 $($f[1])°C，占用 $($f[2])%，显存 $($f[3])/$($f[4]) MB，功耗 $($f[5]) W，核心频率 $($f[6]) MHz。" $false 'None' ''
                }
            } catch { }
        } else {
            foreach ($g in @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)) {
                Add-Row '硬件监控' '显卡' '' 0 "$($g.Name)，驱动 $($g.DriverVersion)，刷新率 $($g.CurrentRefreshRate) Hz。没找到 nvidia-smi，温度读不到。" $false 'None' ''
            }
        }
        if ($cs) {
            $totalGB = [Math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
            $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
            $freeGB = if ($os) { [Math]::Round($os.FreePhysicalMemory / 1MB, 1) } else { 0 }
            Add-Row '硬件监控' '内存' '' 0 "共 $totalGB GB，空闲约 $freeGB GB，已用约 $([Math]::Round($totalGB-$freeGB,1)) GB。" $false 'None' ''
            foreach ($m in @(Get-CimInstance Win32_PhysicalMemory -ErrorAction SilentlyContinue)) {
                Add-Row '硬件监控' '内存条' '' ([long]$m.Capacity) "$($m.Manufacturer) $([Math]::Round($m.Capacity/1GB,0)) GB，频率 $($m.Speed) MHz，插槽 $($m.DeviceLocator)。" $false 'None' ''
            }
        }
        foreach ($d in [IO.DriveInfo]::GetDrives()) {
            try {
                if ($d.DriveType -ne [IO.DriveType]::Fixed -or -not $d.IsReady) { continue }
                Add-Row '硬件监控' "$($d.Name.TrimEnd('\')) 盘" '' ([long]$d.AvailableFreeSpace) "剩 $(Format-Size $d.AvailableFreeSpace) / 共 $(Format-Size $d.TotalSize)，文件系统 $($d.DriveFormat)。" $false 'None' ''
            } catch { }
        }
        try {
            $batt = Get-CimInstance -Namespace 'root\wmi' -ClassName BatteryStaticData -ErrorAction Stop | Select-Object -First 1
            $full = Get-CimInstance -Namespace 'root\wmi' -ClassName BatteryFullChargedCapacity -ErrorAction Stop | Select-Object -First 1
            $cycle = $null
            try { $cycle = (Get-CimInstance -Namespace 'root\wmi' -ClassName BatteryCycleCount -ErrorAction Stop | Select-Object -First 1).CycleCount } catch { }
            if ($batt -and $full -and $batt.DesignedCapacity -gt 0) {
                $wear = [Math]::Round((1 - $full.FullChargedCapacity / $batt.DesignedCapacity) * 100, 1)
                Add-Row '硬件监控' '电池' '' 0 "设计 $($batt.DesignedCapacity) mWh，满充 $($full.FullChargedCapacity) mWh，损耗 $wear%$(if ($null -ne $cycle) { "，循环 $cycle 次" })。养护/快充模式在固件状态里看。" $false 'None' ''
            }
        } catch { }
        $up = (Get-Date) - (Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue).LastBootUpTime
        Add-Row '硬件监控' '风扇转速 / 开机时长' '' 0 "风扇转速是联想 EC 私有接口，读不到不编数，去 Legion Zone 看。本次已开机 $([Math]::Floor($up.TotalHours)) 小时 $($up.Minutes) 分钟。" $false 'None' ''
    } catch {
        Add-Row '硬件监控' '硬件监控' '' 0 "读取出错：$($_.Exception.Message)" $false 'None' ''
    }
    Set-ScanButtons $true; Set-Status '硬件监控读完。温度/风扇读不到的如实标了，不编数。'
}
function Scan-DriverBackup {
    Set-ScanButtons $false; Remove-RowsByType @('驱动备份')
    Set-Status '正在看驱动备份和异常设备……'; Pump-UI
    $backupRoot = Join-Path $env:USERPROFILE 'XiaoyuCleanerDriverBackup'
    Add-Row '驱动备份' '备份全部驱动' '' 0 "勾选后点应用按钮，用 pnputil 把全部第三方驱动导出到 $backupRoot\时间戳（要管理员，几分钟）。换驱动/重装前先备份。" $false 'SysFix' 'FixDriverBackupAll'
    if (Test-Path -LiteralPath $backupRoot) {
        foreach ($dir in @(Get-ChildItem -LiteralPath $backupRoot -Directory -Force -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)) {
            $infCount = @(Get-ChildItem -LiteralPath $dir.FullName -Filter '*.inf' -File -Recurse -Attributes !ReparsePoint -ErrorAction SilentlyContinue).Count
            $extra = 'FixDriverRestore:' + (ConvertTo-B64 $dir.FullName)
            Add-Row '驱动备份' "回滚备份 $($dir.Name)" $dir.FullName (Get-PathSize $dir.FullName $null) "里面 $infCount 个驱动包。勾选后点应用按钮用 pnputil 装回这批驱动（要管理员，会覆盖当前驱动，慎勾）。" $false 'SysFix' $extra
        }
    }
    try {
        foreach ($dev in @(Get-PnpDevice -ErrorAction Stop | Where-Object { $_.Status -ne 'OK' -and $_.Status -ne 'Unknown' } | Select-Object -First 20)) {
            Add-Row '驱动备份' "异常设备：$($dev.FriendlyName)" '' 0 "状态 $($dev.Status)，类别 $($dev.Class)。勾选修复会在程序内自动装 Windows 官方驱动更新并重扫设备，不用手动开设备管理器。" $false 'SysFix' 'FixDriverUpdateAll'
        }
    } catch { }
    Add-Row '驱动备份' 'Windows 可选更新（驱动）' '' 0 '勾选打开 Windows 更新看可选驱动；或点系统修复页「全部自动更新」程序内自动装官方驱动。原厂匹配驱动去联想官网按机型下，别用驱动精灵。' $false 'SysFix' 'OpenUrl:ms-settings:windowsupdate'
    Set-ScanButtons $true; Set-Status '驱动备份看完：先备份再换驱动，出事能回滚。'
}
function Scan-GameBoost {
    Set-ScanButtons $false; Remove-RowsByType @('游戏加速')
    Set-Status '正在列游戏加速可选项（逐个勾，不自动关）……'; Pump-UI
    $protected = @('System','Registry','smss','csrss','wininit','winlogon','services','lsass','svchost','dwm','explorer','MsMpEng','HipsDaemon','HipsTray','fontdrvhost','Memory Compression','Secure System','Idle','LegionZone','LenovoPcManager')
    foreach ($proc in (@(Get-CachedProcesses 10) | Where-Object { $protected -notcontains $_.ProcessName } | Sort-Object { $_.WorkingSet64 } -Descending | Select-Object -First 15)) {
        $ticks = [long]0; try { if ($proc.StartTimeTicks) { $ticks = [long]$proc.StartTimeTicks } elseif ($proc.StartTime) { $ticks = [long]$proc.StartTime.Ticks } } catch { }; $extra = "KillProcess:$($proc.Id):$($proc.ProcessName):$ticks"
        Add-Row '游戏加速' "关后台：$($proc.ProcessName) (PID $($proc.Id))" '' ([long]$proc.WorkingSet64) '占内存大户。勾选后点应用按钮结束它释放内存，没保存的内容会丢，逐个确认别乱关游戏本身。' $false 'SysFix' $extra
    }
    Add-Row '游戏加速' '切高性能电源计划' '' 0 '打游戏插电用，帧率更稳但更热更耗电。玩完勾下面平衡计划切回。' $false 'SysFix' 'PowerPlan:8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
    Add-Row '游戏加速' '切回平衡电源计划' '' 0 '日常用这个，省电安静。' $false 'SysFix' 'PowerPlan:381b4222-f694-41f0-9685-ff5bb260df2e'
    Add-Row '游戏加速' '打开游戏模式' '' 0 'Windows 游戏模式，减少后台打扰，可在设置关回。' $false 'SysFix' 'FixGameMode'
    Add-Row '游戏加速' '关后台游戏录制' '' 0 '关 GameDVR 后台录制，少占一点性能，可在设置-游戏里开回。' $false 'SysFix' 'FixGameDvr'
    Set-ScanButtons $true; Set-Status '游戏加速列完：关后台逐个勾，电源计划玩完记得切回平衡。性能模式（安静/均衡/野兽）去 Legion Zone 切。'
}
function Scan-Defender {
    Set-ScanButtons $false; Remove-RowsByType @('病毒扫描')
    Set-Status '正在读 Defender 状态……'; Pump-UI
    try {
        $st = Get-MpComputerStatus -ErrorAction Stop
        Add-Row '病毒扫描' 'Defender 状态' '' 0 "运行模式 $($st.AMRunningMode)，实时防护 $($st.RealTimeProtectionEnabled)，病毒库版本 $($st.AntivirusSignatureVersion)（$($st.AntivirusSignatureLastUpdated)），上次快速扫描 $($st.QuickScanEndTime)，上次全盘 $($st.FullScanEndTime)。装了火绒时 Defender 多半被动让位，扫描以火绒为准。" $false 'None' ''
    } catch {
        Add-Row '病毒扫描' 'Defender 状态' '' 0 "没读到 Defender 状态（可能被火绒接管）：$($_.Exception.Message)" $false 'None' ''
    }
    Add-Row '病毒扫描' 'Defender 快速扫描' '' 0 '用微软官方引擎扫常见藏毒位置，几分钟。勾选后点应用按钮。' $false 'SysFix' 'FixDefenderQuick'
    Add-Row '病毒扫描' 'Defender 全盘扫描' '' 0 '扫全部文件，可能一小时以上，插电再跑。勾选后点应用按钮。' $false 'SysFix' 'FixDefenderFull'
    Add-Row '病毒扫描' '更新病毒库' '' 0 '先更新病毒库再扫描更准。' $false 'SysFix' 'FixDefenderUpdate'
    try {
        foreach ($th in @(Get-MpThreatDetection -ErrorAction Stop | Sort-Object InitialDetectionTime -Descending | Select-Object -First 10)) {
            Add-Row '病毒扫描' "威胁记录 $($th.ThreatID)" '' 0 "时间 $($th.InitialDetectionTime)，资源 $($th.Resources -join '；')。只看记录，处理去 Windows 安全中心。" $false 'None' ''
        }
    } catch { }
    Set-ScanButtons $true; Set-Status 'Defender 看完。不自建杀毒引擎，调用官方扫描；火绒在时以火绒为准。'
}
function Scan-Network {
    Set-ScanButtons $false; Remove-RowsByType @('网络测速')
    Set-Status '正在看网卡、连接占用……'; Pump-UI
    try {
        foreach ($ad in @(Get-NetAdapter -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' })) {
            $statText = ''
            try {
                $ns = Get-NetAdapterStatistics -Name $ad.Name -ErrorAction Stop
                $statText = "累计接收 $(Format-Size ([long]$ns.ReceivedBytes))，发送 $(Format-Size ([long]$ns.SentBytes))。"
            } catch { }
            Add-Row '网络测速' "网卡：$($ad.Name)" '' 0 "$($ad.InterfaceDescription)，速率 $($ad.LinkSpeed)。$statText" $false 'None' ''
        }
    } catch { }
    try {
        $conns = @(Get-NetTCPConnection -State Established -ErrorAction Stop)
        foreach ($grp in ($conns | Group-Object OwningProcess | Sort-Object Count -Descending | Select-Object -First 15)) {
            $pname = try { (Get-Process -Id ([int]$grp.Name) -ErrorAction Stop).ProcessName } catch { "PID $($grp.Name)" }
            Add-Row '网络测速' "连接占用：$pname" '' 0 "当前 $($grp.Count) 条已建立连接。连接多不等于流量大，看着眼生再查。" $false 'None' ''
        }
    } catch { }
    Add-Row '网络测速' '宽带测速（下载约25MB）' '' 0 '勾选后点应用按钮，用 Cloudflare 测速点下约 25MB 算下载速度，会用一点流量，代理开着测的是代理速度。' $false 'SysFix' 'FixNetSpeed'
    Add-Row '网络测速' '刷新 DNS 缓存' '' 0 '网页打不开但 QQ 能上时勾这个，不改 DNS 服务器。' $false 'SysFix' 'FixDnsFlush'
    Set-ScanButtons $true; Set-Status '网络看完：测速勾选后点应用按钮，占用看连接数排行。'
}
function Scan-Bsod {
    Set-ScanButtons $false; Remove-RowsByType @('蓝屏解析')
    Set-Status '正在解析蓝屏记录……'; Pump-UI
    $dumpDir = Join-Path $env:SystemRoot 'Minidump'
    $dumps = @()
    if (Test-Path -LiteralPath $dumpDir) { $dumps = @(Get-ChildItem -LiteralPath $dumpDir -Filter '*.dmp' -File -Force -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending) }
    if ($dumps.Count -eq 0) {
        Add-Row '蓝屏解析' '蓝屏转储' '' 0 '没找到 minidump，近期没蓝屏或转储被清过。' $false 'None' ''
    }
    foreach ($d in ($dumps | Select-Object -First 10)) {
        $suspects = ''
        try {
            $bytes = [IO.File]::ReadAllBytes($d.FullName)
            $ascii = [Text.Encoding]::ASCII.GetString($bytes)
            $sysNames = [regex]::Matches($ascii, '[A-Za-z0-9_\-]{3,40}\.sys') | ForEach-Object { $_.Value.ToLowerInvariant() } |
                Where-Object { $_ -notin @('ntoskrnl.exe.sys') } | Group-Object | Sort-Object Count -Descending | Select-Object -First 5
            if ($sysNames) { $suspects = '转储里出现较多的驱动：' + (($sysNames | ForEach-Object { "$($_.Name)×$($_.Count)" }) -join '、') + '（只是线索，不等于它就是元凶）。' }
        } catch { }
        Add-Row '蓝屏解析' "蓝屏转储 $($d.Name)" $d.FullName ([long]$d.Length) "时间 $($d.LastWriteTime.ToString('yyyy-MM-dd HH:mm'))。$suspects 完整解析要 WinDbg，先看下面错误码和最近装的驱动/更新。" $false 'None' ''
        Pump-UI
    }
    try {
        $events = @(Get-WinEvent -FilterHashtable @{ LogName='System'; Id=1001; ProviderName='Microsoft-Windows-WER-SystemErrorReporting' } -MaxEvents 5 -ErrorAction Stop)
        foreach ($ev in $events) {
            $msg = ($ev.Message -replace '\s+', ' ')
            if ($msg.Length -gt 300) { $msg = $msg.Substring(0,300) + '…' }
            Add-Row '蓝屏解析' "蓝屏事件 $($ev.TimeCreated.ToString('yyyy-MM-dd HH:mm'))" '' 0 $msg $false 'None' ''
        }
    } catch { }
    $memDump = Join-Path $env:SystemRoot 'MEMORY.DMP'
    if (Test-Path -LiteralPath $memDump) {
        Add-Row '蓝屏解析' '大转储 MEMORY.DMP' $memDump ([long](Get-Item -LiteralPath $memDump -Force).Length) '蓝屏大转储，只提示不删，排查完去垃圾清理勾。' $false 'None' ''
    }
    Add-Row '蓝屏解析' '导出近7天系统错误' '' 0 '勾选后点应用按钮，导出到桌面文本，截图发小鱼一起看。' $false 'SysFix' 'FixEventLog'
    Set-ScanButtons $true; Set-Status '蓝屏解析看完：错误码+疑似驱动只是线索，别急着删驱动，先备份。'
}
function Scan-EyeCare {
    Set-ScanButtons $false; Remove-RowsByType @('护眼')
    Set-Status '正在看护眼开关……'; Pump-UI
    $bright = $null
    try { $bright = (Get-CimInstance -Namespace 'root\wmi' -ClassName WmiMonitorBrightness -ErrorAction Stop | Select-Object -First 1).CurrentBrightness } catch { }
    Add-Row '护眼' '当前亮度' '' 0 $(if ($null -ne $bright) { "屏幕亮度 $bright%。晚上建议 50% 以下。" } else { '没读到亮度（外接显示器多半读不到），用显示器按键调。' }) $false 'None' ''
    Add-Row '护眼' '亮度调到 50%' '' 0 '勾选后点应用按钮调笔记本屏幕亮度。' $false 'SysFix' 'FixBrightness:50'
    Add-Row '护眼' '亮度调到 80%' '' 0 '白天看不清时调回。' $false 'SysFix' 'FixBrightness:80'
    $appsLight = (Get-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize' -ErrorAction SilentlyContinue).AppsUseLightTheme
    Add-Row '护眼' '应用深色模式' '' 0 "当前应用主题：$(if ($appsLight -eq 0) { '深色' } else { '浅色' })。勾选后点应用按钮切深色，护眼不刺眼。" $false 'SysFix' 'FixDarkMode:0'
    Add-Row '护眼' '应用浅色模式' '' 0 '切回浅色。' $false 'SysFix' 'FixDarkMode:1'
    Add-Row '护眼' '夜间模式（防蓝光）设置' '' 0 '勾选打开系统夜间模式设置，色温和定时在那调（注册表硬改容易失效，走官方入口）。' $false 'SysFix' 'OpenUrl:ms-settings:nightlight'
    Set-ScanButtons $true; Set-Status '护眼看完：亮度/深色直接勾，夜间模式走系统设置。'
}
function Scan-Firmware {
    Set-ScanButtons $false; Remove-RowsByType @('固件状态')
    Set-Status '正在只读看固件状态（不改任何设置）……'; Pump-UI
    try {
        $cs = Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue
        $bios = Get-CimInstance Win32_BIOS -ErrorAction SilentlyContinue
        Add-Row '固件状态' '机型/BIOS' '' 0 "$($cs.Manufacturer) $($cs.Model)，BIOS $($bios.SMBIOSBIOSVersion)。刷 BIOS 绝不代劳，去联想官网。" $false 'None' ''
        $planOut = powercfg /getactivescheme 2>$null
        Add-Row '固件状态' '当前电源计划' '' 0 "$(($planOut -join ' ').Trim())。性能模式（安静/均衡/野兽 Fn+Q）是固件控制，只读不到可信值，去 Legion Zone 看和切，我们不抢控制。" $false 'None' ''
        $gpus = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)
        $gpuNames = ($gpus | ForEach-Object { "$($_.Name) $($_.CurrentRefreshRate)Hz" }) -join '；'
        $modeText = if ($gpus.Count -ge 2) { '核显+独显都在，多半混合模式' } else { '只看到一张显卡，可能是独显直连或核显模式' }
        Add-Row '固件状态' '显卡模式（推测）' '' 0 "$gpuNames。$modeText，准确模式和切换去 Legion Zone（部分切换要重启），我们只读不写。" $false 'None' ''
        $found = @()
        foreach ($cls in @('LENOVO_GAMEZONE_DATA','Lenovo_BiosSetting','LENOVO_BATTERY_DATA')) {
            try {
                $obj = Get-CimInstance -Namespace 'root\WMI' -ClassName $cls -ErrorAction Stop | Select-Object -First 1
                if ($obj) {
                    $props = @($obj.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS|InstanceName|Active' } | Select-Object -First 8 | ForEach-Object { "$($_.Name)=$($_.Value)" })
                    if ($props) { $found += "$cls：$($props -join '，')" }
                }
            } catch { }
        }
        if ($found) {
            Add-Row '固件状态' '联想 WMI 只读数据' '' 0 (($found -join '；') + '。只读显示，不写固件。') $false 'None' ''
        } else {
            Add-Row '固件状态' '联想 WMI' '' 0 '没读到联想私有 WMI 数据（接口未暴露或需官方服务），性能/充电模式去 Legion Zone 看，我们不硬碰固件。' $false 'None' ''
        }
        Add-Row '固件状态' '充电养护/快充' '' 0 '养护阈值和快充是固件控制，只读显示不了可信状态，去 Legion Zone/联想管家看和改。电池健康去硬件监控看。' $false 'None' ''
        Add-Row '固件状态' 'Always-on USB / Fn锁 / Win键锁' '' 0 '固件开关，只读不改，去 Legion Zone 或 BIOS 改。' $false 'None' ''
    } catch {
        Add-Row '固件状态' '固件状态' '' 0 "读取出错：$($_.Exception.Message)" $false 'None' ''
    }
    Set-ScanButtons $true; Set-Status '固件状态只读看完，没改任何固件设置。'
}

# ---------- v55 修复引擎 ----------
function Get-FixDescription([string]$code) {
    switch -Regex ($code) {
        '^FixService:(.+):(.+)$' { return "启动服务 $($Matches[1]) 并设为 $($Matches[2])（可逆：服务管理器里能改回）" }
        '^FixVcRedist:(.+):(x86|x64)$' { return "软件内静默安装 VC++ $($Matches[1]) $($Matches[2]) 运行库（winget，2015-2022 无 winget 时下微软官方包静默装，不跳浏览器）" }
        '^FixWinget:([^:]+):(.+)$' { return "软件内 winget 静默安装 $($Matches[2])（不跳浏览器）" }
        '^FixDotNetFx48$' { return '软件内下载微软官方包静默安装 .NET Framework 4.8（校验微软签名，不跳浏览器）' }
        '^FixNet35$' { return '软件内 DISM 启用 .NET Framework 3.5（可能要联网下组件，不重启）' }
        '^OpenUrl:' { return '打开系统设置页（不跳浏览器、不自动安装）' }
        '^FixDiskHealth$' { return '程序内深查硬盘 SMART 可靠性计数+系统盘在线扫描，结果直接报（只读扫描，不改数据）' }
        '^FixDriverUpdateAll$' { return '程序内自动装 Windows 官方驱动更新（含可选驱动）并重扫设备，不打开设备管理器' }
        '^OpenCleanMgr$' { return '打开系统磁盘清理' }
        '^OpenTaskMgr$' { return '打开任务管理器' }
        '^FixRestorePoint$' { return '创建系统还原点（占一点空间，系统出事能退回）' }
        '^FixPrintJobs$' { return '清理卡住的打印任务（队列里的文档会被取消）' }
        '^FixDnsFlush$' { return '刷新 DNS 缓存（不改 DNS 服务器，网页解析重新来）' }
        '^FixWinsockReset$' { return '重置 Winsock 网络协议栈（要管理员，修完必须重启；代理软件可能要重开虚拟网卡）' }
        '^FixStorageSense$' { return '打开存储感知（系统自动清临时文件，可在设置关回）' }
        '^FixGameMode$' { return '打开 Windows 游戏模式（可在设置关回）' }
        '^FixHags$' { return '打开硬件加速 GPU 调度（重启生效，可在设置关回）' }
        '^FixFastBoot$' { return '打开快速启动（需休眠开启才生效）' }
        '^FixPageAuto$' { return '虚拟内存改回系统自动管理（重启生效）' }
        '^FixAutoUpdate$' { return '恢复 Windows 自动更新' }
        '^FixMic$' { return '打开系统麦克风权限' }
        '^FixAudioRestart$' { return '按顺序重启音频服务链（音频端点→Windows 音频）并重扫声卡设备（声音会断几秒）' }
        '^FixAudioDriver$' { return '重启音频服务链+重扫声卡；驱动仍异常打开 Windows 可选更新引导装官方声卡驱动（不乱下驱动、不下单个 DLL）' }
        '^FixAudioAll$' { return '电脑声音一键修复：重启音频服务链+重扫声卡设备，驱动仍异常引导官方驱动（声音会断几秒）' }
        '^FixMediaFeature$' { return '软件内 DISM 启用媒体播放功能，补齐 mfplat 等媒体基础 DLL（可能联网下组件）' }
        '^FixGameDvr$' { return '关闭后台游戏录制 GameDVR（可在设置-游戏里开回）' }
        '^FixIconCache$' { return '重建图标/缩略图缓存（桌面闪一下）' }
        '^FixEventLog$' { return '导出近7天系统错误到桌面文本（只导出不改系统）' }
        '^FixSfc$' { return '智能系统文件修复：先 DISM 快速检查，按需跑 SFC/RestoreHealth（不再每次全跑；进度停滞自动跳过记失败，输出存日志，不要关机）' }
        '^FixMmcss$' { return '备份 MMCSS 注册表；缺 mmcss.dll 先跑智能系统文件修复补回，再恢复服务注册并启动（修不了给官方步骤）' }
        '^FixCameraDcom$' { return '备份摄像头/DCOM 相关注册表；缺文件跑智能系统文件修复，恢复手动启动并重启 FrameServer/Monitor；DCOM 权限只读核对不硬改' }
        '^RestartAdapter:(.+)$' { return "重启网卡 $($Matches[1])（断网几秒）" }
        '^StartupDisable' { return '禁用这个开机启动项（先备份记录，可恢复）' }
        '^StartupEnable' { return '恢复启用这个开机启动项' }
        '^UninstallApp:' { return '调官方卸载程序卸载这个软件（按它自己的流程走）' }
        '^KillProcess:' { return '结束这个进程释放内存（没保存的内容会丢）' }
        '^TaskDisable:' { return '禁用这个计划任务（可恢复）' }
        '^TaskEnable:' { return '恢复启用这个计划任务' }
        '^FixRunHistory$' { return '清运行框历史' }
        '^FixClipboard$' { return '清空剪贴板' }
        '^FixPrivacy:' { return '改这个隐私开关（改前备份注册表原值，可恢复）' }
        '^DeleteDriver:' { return '用 pnputil 删除这个驱动包（正在用的别删）' }
        '^RemoveAppx:' { return '卸载这个预装应用（可在微软商店装回）' }
        '^OpenHosts$' { return '用记事本打开 Hosts 文件' }
        '^PowerPlan:' { return '切换到这个电源计划（笔记本注意耗电发热）' }
        '^FixUltimatePlan$' { return '添加并切换卓越性能计划（耗电发热，插电用）' }
        '^MoveJunction:' { return '把这个目录复制到其它盘小鱼搬家，校验通过后原位置留联接（junction），软件照常打开；有备份记录可回滚，搬前先关对应软件' }
        '^MoveFile:' { return '把这个大文件复制到其它盘小鱼搬家\大文件，哈希校验通过才删源文件' }
        '^FixTrim:([A-Z])$' { return "对 $($Matches[1]) 盘 SSD 只做 TRIM 回收（绝不碎片整理，要管理员）" }
        '^FixDefrag:([A-Z])$' { return "对 $($Matches[1]) 盘机械盘做碎片整理（要管理员，可能很久，别关机）" }
        '^FixComponentCleanup$' { return '官方 DISM 组件清理 WinSxS 冗余组件（可能十几分钟，之后不能卸载已装更新）' }
        '^FixDriverBackupAll$' { return 'pnputil 导出全部第三方驱动到备份目录（要管理员）' }
        '^FixDriverRestore:' { return 'pnputil 装回这批备份驱动（要管理员，会覆盖当前驱动）' }
        '^FixDefenderQuick$' { return 'Defender 官方引擎快速扫描' }
        '^FixDefenderFull$' { return 'Defender 官方引擎全盘扫描（可能一小时以上）' }
        '^FixDefenderUpdate$' { return '更新 Defender 病毒库' }
        '^FixNetSpeed$' { return '下载约25MB测宽带下载速度（用一点流量）' }
        '^FixBrightness:(\d+)$' { return "笔记本屏幕亮度调到 $($Matches[1])%" }
        '^FixDarkMode:(0|1)$' { return $(if ($Matches[1] -eq '0') { '应用切深色模式' } else { '应用切浅色模式' }) }
        default { return $code }
    }
}

# ---------- v66 软件内静默安装(winget优先, 官方包兜底, 不跳浏览器) ----------
function Get-WingetExe {
    $cmd = Get-Command winget.exe -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $p = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
    if (Test-Path -LiteralPath $p) { return $p }
    return $null
}
function Invoke-WingetInstall([string]$id, [string]$label) {
    $winget = Get-WingetExe
    if (-not $winget) { throw "这台电脑没找到 winget（应用安装程序），软件内装不了 $label。去微软商店装/更新「应用安装程序」后再点修复，或让小鱼给你官方包直装。" }
    Set-Status "正在软件内静默安装 $label（winget 下载中，可能几分钟，别关窗口）……"; Pump-UI
    $log = Join-Path $env:TEMP ('XiaoyuCleaner-winget-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
    $args = @('install','--source','winget','--id',$id,'--exact','--silent','--accept-package-agreements','--accept-source-agreements','--disable-interactivity')
    # v68 实时进度(百分比/已用时间/最新一行); 30分钟超时只停 winget 这一个进程
    $code = Invoke-ProcessWithProgress $winget $args "winget 安装 $label" $log ($log + '.err') 1800 'UTF8'
    Write-Log "winget install $id 退出码 $code 日志 $log"
    if ($code -eq 0 -or $code -eq 3010) { return "$label 已在软件内静默装好$(if ($code -eq 3010) { '（重启后完全生效）' })" }
    $tail = ''
    try { $tail = ((Get-Content -LiteralPath $log -Tail 3 -ErrorAction SilentlyContinue) -join ' ') } catch { }
    throw "winget 装 $label 失败（退出码 $code）。多半是网络/代理挡了下载，或包源暂时不可用，换个网络重试。日志在 $log。$tail"
}
function Install-OfficialPackage([string]$url, [string]$label, [string[]]$silentArgs) {
    Set-Status "正在软件内下载微软官方包：$label（可能几分钟）……"; Pump-UI
    $pkgName = [IO.Path]::GetFileName(([Uri]$url).AbsolutePath)
    if (-not $pkgName -or $pkgName -notmatch '\.exe$') { $pkgName = ($pkgName + '.exe') }  # v87 fwlink无扩展名: 没.exe静默安装起不来
    $file = Join-Path $env:TEMP ('XiaoyuCleaner-' + [Guid]::NewGuid().ToString('N') + '-' + $pkgName)
    [void](Invoke-DownloadWithProgress $url $file "下载微软官方包 $label" 600 $null 0 (512MB))
    if (-not (Test-Path -LiteralPath $file) -or (Get-Item -LiteralPath $file).Length -lt 1MB) { throw "$label 官方包下载不完整，没安装。检查网络/代理后重试。" }
    $sig = Get-AuthenticodeSignature -LiteralPath $file -ErrorAction SilentlyContinue
    if (-not $sig -or $sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'CN=Microsoft (Corporation|Windows)') { throw "$label 安装包签名校验没过（不是微软有效签名），已拒绝安装，文件在 $file。" }
    Set-Status "正在静默安装 $label……"; Pump-UI
    # v68 实时进度: 官方包安装器多半无百分比输出, 显示已用时间+最新一行; 30分钟超时只停安装器这一个进程
    $installLog = Join-Path $env:TEMP ('XiaoyuCleaner-install-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
    $installCode = Invoke-ProcessWithProgress $file $silentArgs "静默安装 $label" $installLog '' 1800 'UTF8'
    if ($installCode -eq 0 -or $installCode -eq 3010) { return "$label 已在软件内静默装好$(if ($installCode -eq 3010) { '（重启后完全生效）' })" }
    throw "$label 静默安装失败（退出码 $installCode）。重启后再试，或先装齐 Windows 更新。日志在 $installLog。"
}
function Invoke-OneFix([string]$code) {
    switch -Regex ($code) {
        '^FixService:(.+):(.+)$' {
            $svcName = $Matches[1]; $startType = $Matches[2]
            try { Set-Service -Name $svcName -StartupType $startType -ErrorAction Stop } catch { }
            try {
                Start-Service -Name $svcName -ErrorAction Stop
            } catch {
                $hint = ''
                if ($svcName -eq 'WinDefend' -and (Get-Service -Name 'HipsDaemon' -ErrorAction SilentlyContinue)) {
                    $hint = '检测到火绒在运行，Defender 多半是被火绒接管让位了，这种情况不用管，不是故障。'
                }
                throw "服务 $svcName 启动失败：$($_.Exception.Message) $hint"
            }
            $now = Get-Service -Name $svcName -ErrorAction SilentlyContinue
            if ($now.Status -ne 'Running') { throw "服务 $svcName 还是 $($now.Status)，可能被第三方软件接管或策略禁用，没强行改注册表。" }
            return "服务 $svcName 已启动（$startType）"
        }
        '^FixVcRedist:(.+):(x86|x64)$' {
            $ver = $Matches[1]; $arch = $Matches[2]
            $id = if ($ver -eq '2015-2022') { "Microsoft.VCRedist.2015+.$arch" } else { "Microsoft.VCRedist.$ver.$arch" }
            if (Get-WingetExe) { return Invoke-WingetInstall $id "VC++ $ver $arch 运行库" }
            if ($ver -eq '2015-2022') { return Install-OfficialPackage "https://aka.ms/vs/17/release/vc_redist.$arch.exe" "VC++ 2015-2022 $arch 运行库" @('/install','/quiet','/norestart') }
            throw "没找到 winget，VC++ $ver $arch 没法软件内静默装。去微软商店装/更新「应用安装程序」后再点修复。"
        }
        '^FixWinget:([^:]+):(.+)$' { return Invoke-WingetInstall $Matches[1] $Matches[2] }
        '^FixDotNetFx48$' { return Install-OfficialPackage 'https://go.microsoft.com/fwlink/?linkid=2088631' '.NET Framework 4.8' @('/q','/norestart') }
        '^FixNet35$' {
            if (-not (Test-IsAdmin)) { throw '启用 .NET Framework 3.5 需要管理员权限，请先点「管理员重启」' }
            Set-Status '正在软件内启用 .NET Framework 3.5（DISM，可能联网下组件）……'; Pump-UI
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-net35-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            # v0.06 DISM 停滞5分钟自动跳过, 硬上限15分钟
            $net35Code = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\DISM.exe') @('/Online','/Enable-Feature','/FeatureName:NetFx3','/All','/NoRestart') 'DISM 启用 .NET Framework 3.5' $log '' 900 'Auto' 300
            if ($net35Code -eq 0 -or $net35Code -eq 3010) { return ".NET Framework 3.5 已启用$(if ($net35Code -eq 3010) { '（重启后完全生效）' })" }
            throw "启用 .NET Framework 3.5 失败（退出码 $net35Code），多半是 Windows 更新源被代理/策略挡了。日志在 $log。"
        }
        '^OpenUrl:(ms-settings:[A-Za-z0-9:._/-]*)$' { Start-Process $Matches[1]; return '已打开系统设置页' }
        '^FixDiskHealth$' {
            Set-Status '正在程序内深查硬盘健康（SMART 可靠性计数+系统盘在线扫描）……'; Pump-UI
            $parts = @()
            try {
                foreach ($pd in @(Get-PhysicalDisk -ErrorAction Stop)) {
                    $hs = switch ([string]$pd.HealthStatus) { '0' { 'Healthy' } '1' { 'Warning' } '2' { 'Unhealthy' } default { [string]$pd.HealthStatus } }
                    $parts += "$($pd.FriendlyName)：$hs"
                    try { $rc = $pd | Get-StorageReliabilityCounter -ErrorAction Stop; $parts += "温度 $($rc.Temperature)℃，通电 $($rc.PowerOnHours) 小时，读错误 $($rc.ReadErrorsTotal)，写错误 $($rc.WriteErrorsTotal)，磨损 $($rc.Wear)%" } catch { }
                }
            } catch { $parts += "SMART 查询失败：$($_.Exception.Message)" }
            try {
                $chkLog = Join-Path $env:TEMP ('XiaoyuCleaner-chkdsk-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
                $chkCode = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\chkdsk.exe') @($env:SystemDrive,'/scan') '系统盘在线扫描' $chkLog '' 1800 'Auto' 300
                $parts += "系统盘在线扫描退出码 $chkCode$(if ($chkCode -eq 0) { '（没发现文件系统错误）' })，日志 $chkLog"
            } catch { $parts += "系统盘扫描没跑成：$($_.Exception.Message)" }
            return ($parts -join '；')
        }
        '^FixDriverUpdateAll$' {
            Set-Status '正在程序内自动装 Windows 官方驱动更新（含可选驱动，可能几分钟）……'; Pump-UI
            $drvResult = (Invoke-WuaAutoUpdate 'Driver' 'Windows 驱动更新').Text
            try { & pnputil.exe /scan-devices | Out-Null } catch { }
            return $drvResult
        }
        '^OpenCleanMgr$' { Run-CleanMgr; return '已打开系统磁盘清理' }
        '^OpenTaskMgr$' { Start-Process 'taskmgr.exe'; return '已打开任务管理器' }
        '^FixRestorePoint$' {
            if (-not (Test-IsAdmin)) { throw '创建还原点需要管理员权限，请先点「管理员重启」' }
            Enable-ComputerRestore -Drive $env:SystemDrive -Confirm:$false -ErrorAction SilentlyContinue
            Invoke-CheckpointWithPump 'XiaoyuCleaner 修复前创建'
            return '系统还原点创建完成'
        }
        '^FixPrintJobs$' {
            $removed = 0
            foreach ($printer in (Get-Printer -ErrorAction SilentlyContinue)) {
                foreach ($job in (Get-PrintJob -PrinterName $printer.Name -ErrorAction SilentlyContinue)) {
                    try { Remove-PrintJob -PrinterName $printer.Name -ID $job.Id -Confirm:$false -ErrorAction Stop; $removed++ } catch { }
                }
            }
            if ($removed -eq 0) {
                try { Restart-Service -Name 'Spooler' -Force -Confirm:$false -ErrorAction Stop; return '没找到可取消的任务，已重启打印服务' }
                catch { throw "清理打印任务失败：$($_.Exception.Message)" }
            }
            return "已清理 $removed 个卡住的打印任务"
        }
        '^FixDnsFlush$' {
            $dnsErr = ''
            try { Clear-DnsClientCache -ErrorAction Stop } catch { $dnsErr = $_.Exception.Message }
            $dnsOut = & ipconfig.exe /flushdns 2>&1
            if ($LASTEXITCODE -ne 0) { throw "DNS 缓存刷新失败（ipconfig 退出码 $LASTEXITCODE）：$(($dnsOut | Out-String).Trim()) $dnsErr" }
            return 'DNS 缓存已刷新（ipconfig 退出码 0）'
        }
        '^FixWinsockReset$' {
            if (-not (Test-IsAdmin)) { throw 'Winsock 重置需要管理员权限，请先管理员重启再修。' }
            $out = & netsh.exe winsock reset 2>&1
            if ($LASTEXITCODE -ne 0) { throw "Winsock 重置失败（netsh 退出码 $LASTEXITCODE）：$(($out | Out-String).Trim() -replace '\s+', ' ')" }
            return ('Winsock 已重置（netsh 退出码 0），必须重启电脑才生效。' + (($out | Out-String).Trim() -replace '\s+', ' '))
        }
        '^FixStorageSense$' {
            $k = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy'
            if (-not (Test-Path $k)) { New-Item -Path $k -Force | Out-Null }
            Set-ItemProperty -Path $k -Name '01' -Value 1 -ErrorAction Stop
            return '存储感知已打开'
        }
        '^FixGameMode$' {
            Set-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\GameBar' -Name 'AllowAutoGameMode' -Value 1 -ErrorAction Stop
            Set-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\GameBar' -Name 'AutoGameModeEnabled' -Value 1 -ErrorAction SilentlyContinue
            return '游戏模式已打开'
        }
        '^FixHags$' {
            Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode' -Value 2 -ErrorAction Stop
            return 'GPU 调度已打开，重启后生效'
        }
        '^FixFastBoot$' {
            Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' -Name 'HiberbootEnabled' -Value 1 -ErrorAction Stop
            return '快速启动已打开（休眠关着时不生效）'
        }
        '^FixPageAuto$' {
            $cs = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
            Set-CimInstance -InputObject $cs -Property @{ AutomaticManagedPagefile = $true } -ErrorAction Stop | Out-Null
            return '虚拟内存已改回自动管理，重启生效'
        }
        '^FixAutoUpdate$' {
            Remove-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update' -Name 'AUOptions' -ErrorAction SilentlyContinue
            return '自动更新已恢复默认'
        }
        '^FixMic$' {
            Set-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\microphone' -Name 'Value' -Value 'Allow' -ErrorAction Stop
            return '麦克风权限已打开'
        }
        '^FixIconCache$' {
            $expDir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Explorer'
            Get-ChildItem -LiteralPath $expDir -Filter 'thumbcache*.db' -File -Force -ErrorAction SilentlyContinue | Remove-Item -Force -Confirm:$false -ErrorAction SilentlyContinue
            Get-ChildItem -LiteralPath $expDir -Filter 'iconcache*.db' -File -Force -ErrorAction SilentlyContinue | Remove-Item -Force -Confirm:$false -ErrorAction SilentlyContinue
            try { Start-Process 'ie4uinit.exe' -ArgumentList '-show' -ErrorAction SilentlyContinue } catch { }
            return '图标/缩略图缓存已清理，会自动重建'
        }
        '^FixEventLog$' {
            $out = Join-Path ([Environment]::GetFolderPath('Desktop')) ('XiaoyuCleaner-事件错误-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt')
            $events = @(Get-WinEvent -FilterHashtable @{ LogName = 'System'; Level = 2; StartTime = (Get-Date).AddDays(-7) } -MaxEvents 50 -ErrorAction Stop)
            $lines = $events | ForEach-Object { "$($_.TimeCreated) [$($_.ProviderName)] $($_.Message)" }
            Set-Content -LiteralPath $out -Value $lines -Encoding UTF8
            Start-Process notepad.exe -ArgumentList ('"' + $out + '"')
            return "已导出 $($events.Count) 条错误到桌面"
        }
        '^FixSfc$' {
            if (-not (Test-IsAdmin)) { throw '系统文件检查需要管理员权限，请先点「管理员重启」' }
            # v0.06 同一修复批只跑一次: MMCSS/摄像头/完整性多行共用结果, 不重复全跑卡死的 DISM
            if ($script:SfcFixCache -and $script:CurrentRepairBatch -gt 0 -and [int]$script:SfcFixCache.Batch -eq [int]$script:CurrentRepairBatch) {
                if ($script:SfcFixCache.Ok) { return ([string]$script:SfcFixCache.Msg + '（本轮已跑过，没重复跑）') }
                throw ([string]$script:SfcFixCache.Msg + '（本轮已试过并跳过，没重复跑卡死的这一步；重启后新一轮可再试）')
            }
            $log = Join-Path $env:USERPROFILE ('XiaoyuCleaner-sfc-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $checkLog = $log + '.check'
            $dismLog = $log + '.dism'
            $notes = New-Object System.Collections.Generic.List[string]
            try {
                # 第一步只快速检查组件状态(3分钟硬上限/2分钟无输出跳过), 不一上来 RestoreHealth 长跑
                $checkState = 'unknown'
                Set-Status '正在快速检查系统组件状态（DISM CheckHealth，通常很快）……'; Pump-UI
                try {
                    $checkCode = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\DISM.exe') @('/Online','/Cleanup-Image','/CheckHealth') 'DISM 快速检查组件状态' $checkLog '' 180 'Auto' 120
                    $checkText = [string]$script:LastProcessOutputTail
                    if ($checkText -match 'No component store corruption detected|未检测到组件存储损坏|没有检测到[^。]*损坏|组件存储[^。]*未损坏') { $checkState = 'healthy' }
                    elseif ($checkText -match 'component store is repairable|组件存储可修复|可以修复组件存储') { $checkState = 'repairable' }
                    elseif ($checkText -match 'not repairable|不可修复|无法修复组件存储') { $checkState = 'notrepairable' }
                    else { $notes.Add("DISM 快速检查没给出明确结论（退出码 $checkCode），先只跑 SFC，不直接上 RestoreHealth 长跑") }
                } catch {
                    $notes.Add('DISM 快速检查超时/失败已跳过，先只跑 SFC，不直接上 RestoreHealth 长跑：' + [string]$_.Exception.Message)
                }
                $dismExe = Join-Path $env:SystemRoot 'System32\DISM.exe'
                $sfcExe = Join-Path $env:SystemRoot 'System32\sfc.exe'
                if ($checkState -eq 'repairable') {
                    Set-Status '组件存储可修复，正在跑 DISM RestoreHealth（进度4分钟没动自动跳过）……'; Pump-UI
                    $dismCode = Invoke-ProcessWithProgress $dismExe @('/Online','/Cleanup-Image','/RestoreHealth') 'DISM 修复映像 RestoreHealth' $dismLog '' 900 'Auto' 240
                    if ($dismCode -ne 0) { throw "DISM RestoreHealth 没成功（退出码 $dismCode），日志在 $dismLog。先装齐 Windows 更新并重启，仍失败点系统修复页「一键系统修复更新」走微软就地修复升级。" }
                    $notes.Add('DISM RestoreHealth 已完成')
                } elseif ($checkState -eq 'healthy') {
                    $notes.Add('组件存储未报损坏，跳过 DISM RestoreHealth 长跑')
                } elseif ($checkState -eq 'notrepairable') {
                    $notes.Add('组件存储报告不可修复，不硬跑 RestoreHealth')
                }
                Set-Status '正在跑 SFC 系统文件检查（进度4分钟没动自动跳过）……'; Pump-UI
                $sfcCode = Invoke-ProcessWithProgress $sfcExe @('/scannow') '系统文件检查 SFC' $log '' 900 'Auto' 240
                $sfcText = [string]$script:LastProcessOutputTail
                $sfcUnable = ($sfcText -match 'unable to fix some|无法修复其中某些|未能修复某些|有些文件无法修复')
                if ($sfcUnable -and $checkState -ne 'repairable' -and $checkState -ne 'notrepairable') {
                    # 只有 SFC 明确修不了才按需上 RestoreHealth, 且带停滞跳过; DISM 后只复查一次 SFC
                    $notes.Add('SFC 明确有文件修不了，按需补跑 DISM RestoreHealth')
                    Set-Status 'SFC 有文件修不了，正在按需跑 DISM RestoreHealth（进度4分钟没动自动跳过）……'; Pump-UI
                    $dismCode2 = Invoke-ProcessWithProgress $dismExe @('/Online','/Cleanup-Image','/RestoreHealth') 'DISM 修复映像 RestoreHealth' $dismLog '' 900 'Auto' 240
                    if ($dismCode2 -ne 0) { throw "SFC 修不了且 DISM RestoreHealth 没成功（退出码 $dismCode2），日志在 $log 和 $dismLog。先装齐 Windows 更新并重启，仍失败点系统修复页「一键系统修复更新」走微软就地修复升级。" }
                    $notes.Add('DISM RestoreHealth 已完成，正在复查 SFC')
                    $sfcCode = Invoke-ProcessWithProgress $sfcExe @('/scannow') '系统文件检查 SFC（DISM后复查）' $log '' 900 'Auto' 240
                    $sfcText = [string]$script:LastProcessOutputTail
                    $sfcUnable = ($sfcText -match 'unable to fix some|无法修复其中某些|未能修复某些|有些文件无法修复')
                }
                if ($sfcCode -ne 0 -or $sfcUnable) {
                    throw "系统文件检查没完全成功（SFC 退出码 $sfcCode$(if ($sfcUnable) { '，仍有文件修不了' })）。$($notes -join '；')。日志在 $log、$checkLog$(if (Test-Path -LiteralPath $dismLog) { ' 和 ' + $dismLog })。先装齐 Windows 更新并重启，仍失败点系统修复页「一键系统修复更新」走微软就地修复升级，不要连续反复跑。"
                }
                if ($sfcText -match 'did not find any integrity violations|未找到任何完整性冲突|没有发现完整性') { $notes.Add('SFC 未发现完整性问题') }
                elseif ($sfcText -match 'successfully repaired|成功修复了损坏|已成功修复') { $notes.Add('SFC 已修复损坏文件') }
                else { $notes.Add('SFC 已跑完') }
                $msg = "智能系统文件修复完成：$($notes -join '；')。日志在 $log 和 $checkLog$(if (Test-Path -LiteralPath $dismLog) { ' 和 ' + $dismLog })"
                $script:SfcFixCache = @{ Batch = [int]$script:CurrentRepairBatch; Ok = $true; Msg = $msg }
                return $msg
            } catch {
                $failMsg = [string]$_.Exception.Message
                $script:SfcFixCache = @{ Batch = [int]$script:CurrentRepairBatch; Ok = $false; Msg = $failMsg }
                throw $failMsg
            }
        }
        '^FixMmcss$' {
            if (-not (Test-IsAdmin)) { throw '修复 MMCSS 需要管理员权限，请先点「管理员重启」' }
            $backupDir = Join-Path $env:USERPROFILE 'XiaoyuCleaner-backup'
            if (-not (Test-Path -LiteralPath $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
            $stamp = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)  # v87 备份名唯一, 同秒重跑不覆盖
            $regBak = Join-Path $backupDir "MMCSS-$stamp.reg"
            $svchostBak = Join-Path $backupDir "Svchost-$stamp.reg"
            & reg.exe export 'HKLM\SYSTEM\CurrentControlSet\Services\MMCSS' $regBak /y 2>$null | Out-Null
            if (-not (Test-Path -LiteralPath $regBak)) { Set-Content -LiteralPath ($regBak + '.txt') -Value '修复前 MMCSS 服务注册表键不存在' -Encoding UTF8; $regBak = $regBak + '.txt' }
            & reg.exe export 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost' $svchostBak /y 2>$null | Out-Null
            $mmDll = Join-Path $env:SystemRoot 'System32\mmcss.dll'
            if (-not (Test-Path -LiteralPath $mmDll)) {
                Set-Status 'mmcss.dll 缺失，先跑智能系统文件修复补回（按需跑、卡住自动跳过）……'; Pump-UI
                [void](Invoke-OneFix 'FixSfc')
                if (-not (Test-Path -LiteralPath $mmDll)) { throw "智能系统文件修复后 mmcss.dll 仍缺失，没硬改。官方步骤：管理员终端依次跑 DISM /Online /Cleanup-Image /RestoreHealth 和 sfc /scannow，装齐 Windows 更新后重启；仍缺就点系统修复页「一键系统修复更新」走微软就地修复升级补回（保留文件应用）。注册表备份在 $regBak，不要网上下载单个 DLL。" }
            }
            $svcKey = 'HKLM:\SYSTEM\CurrentControlSet\Services\MMCSS'
            if (-not (Test-Path -LiteralPath $svcKey)) {
                & sc.exe create MMCSS binPath= '%SystemRoot%\System32\svchost.exe -k netsvcs' type= share start= auto obj= LocalSystem DisplayName= 'Multimedia Class Scheduler' | Out-Null
                if (-not (Test-Path -LiteralPath $svcKey)) { New-Item -Path $svcKey -Force | Out-Null }
            }
            New-ItemProperty -Path $svcKey -Name 'ImagePath' -Value '%SystemRoot%\System32\svchost.exe -k netsvcs' -PropertyType ExpandString -Force | Out-Null
            New-ItemProperty -Path $svcKey -Name 'Type' -Value 32 -PropertyType DWord -Force | Out-Null
            New-ItemProperty -Path $svcKey -Name 'Start' -Value 2 -PropertyType DWord -Force | Out-Null
            New-ItemProperty -Path $svcKey -Name 'ErrorControl' -Value 1 -PropertyType DWord -Force | Out-Null
            New-ItemProperty -Path $svcKey -Name 'ObjectName' -Value 'LocalSystem' -PropertyType String -Force | Out-Null
            New-ItemProperty -Path $svcKey -Name 'DisplayName' -Value 'Multimedia Class Scheduler' -PropertyType String -Force | Out-Null
            $paramKey = Join-Path $svcKey 'Parameters'
            if (-not (Test-Path -LiteralPath $paramKey)) { New-Item -Path $paramKey -Force | Out-Null }
            New-ItemProperty -Path $paramKey -Name 'ServiceDll' -Value '%SystemRoot%\System32\mmcss.dll' -PropertyType ExpandString -Force | Out-Null
            New-ItemProperty -Path $paramKey -Name 'ServiceDllUnloadOnStop' -Value 1 -PropertyType DWord -Force | Out-Null
            try {
                $svchostKey = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Svchost'
                $netsvcs = @((Get-ItemProperty -Path $svchostKey -Name 'netsvcs' -ErrorAction Stop).netsvcs)
                if ($netsvcs -notcontains 'MMCSS') { New-ItemProperty -Path $svchostKey -Name 'netsvcs' -Value @($netsvcs + 'MMCSS') -PropertyType MultiString -Force | Out-Null }
            } catch { }
            try { Set-Service -Name 'MMCSS' -StartupType Automatic -ErrorAction Stop } catch { }
            try { Start-Service -Name 'MMCSS' -ErrorAction Stop } catch { throw "MMCSS 注册已恢复但启动失败：$($_.Exception.Message)。注册表备份在 $regBak。官方步骤：重启后再看，仍失败跑 DISM/sfc 并装齐 Windows 更新，不要下载单个 DLL。" }
            $now = Get-Service -Name 'MMCSS' -ErrorAction SilentlyContinue
            if (-not $now -or $now.Status -ne 'Running') { throw "MMCSS 还是 $($now.Status)，注册表备份在 $regBak。重启后复检，仍不行点「一键系统修复更新」走微软就地修复升级。" }
            return "MMCSS 已恢复并启动，注册表备份在 $regBak"
        }
        '^FixCameraDcom$' {
            if (-not (Test-IsAdmin)) { throw '修复摄像头帧服务需要管理员权限，请先点「管理员重启」' }
            $backupDir = Join-Path $env:USERPROFILE 'XiaoyuCleaner-backup'
            if (-not (Test-Path -LiteralPath $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
            $stamp = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)  # v87 备份名唯一, 同秒重跑不覆盖
            foreach ($rk in @(@('HKLM\SYSTEM\CurrentControlSet\Services\FrameServer',"FrameServer-$stamp.reg"),@('HKLM\SYSTEM\CurrentControlSet\Services\FrameServerMonitor',"FrameServerMonitor-$stamp.reg"),@('HKLM\SOFTWARE\Classes\CLSID\{B41DB860-64E4-11D2-9906-E49FADC173CA}',"CameraDcomClsid-$stamp.reg"))) {
                & reg.exe export $rk[0] (Join-Path $backupDir $rk[1]) /y 2>$null | Out-Null
            }
            $aclNote = 'DCOM 权限只读核对：未改动'
            try { $null = Get-Acl -LiteralPath 'HKLM:\SOFTWARE\Classes\CLSID\{B41DB860-64E4-11D2-9906-E49FADC173CA}' -ErrorAction Stop; $aclNote = 'DCOM 权限只读核对：可读，未改动' } catch { $aclNote = "DCOM 权限只读核对：读不到（$($_.Exception.Message)），未硬改权限" }
            $camDll = Join-Path $env:SystemRoot 'System32\FrameServer.dll'
            if (-not (Test-Path -LiteralPath $camDll)) {
                Set-Status 'FrameServer.dll 缺失，先跑智能系统文件修复补回（按需跑、卡住自动跳过）……'; Pump-UI
                [void](Invoke-OneFix 'FixSfc')
                if (-not (Test-Path -LiteralPath $camDll)) { throw "智能系统文件修复后 FrameServer.dll 仍缺失，没硬改 DCOM。官方步骤：装齐 Windows 更新、重装摄像头驱动（联想官网按机型），或点系统修复页「一键系统修复更新」走微软就地修复升级后重启。备份在 $backupDir，不要下载单个 DLL。" }
            }
            foreach ($sn in @('FrameServerMonitor','FrameServer')) {
                $sv = Get-Service -Name $sn -ErrorAction SilentlyContinue
                if ($sv) {
                    if ($sv.StartType -eq 'Disabled') { try { Set-Service -Name $sn -StartupType Manual -ErrorAction Stop } catch { } }
                    if ($sv.Status -eq 'Running') { try { Stop-Service -Name $sn -Force -Confirm:$false -ErrorAction Stop } catch { } }
                }
            }
            $started = @()
            foreach ($sn in @('FrameServer','FrameServerMonitor')) {
                $sv = Get-Service -Name $sn -ErrorAction SilentlyContinue
                if ($sv) {
                    try { Start-Service -Name $sn -ErrorAction Stop; $started += $sn } catch { throw "摄像头服务 $sn 启动失败：$($_.Exception.Message)。$aclNote。备份在 $backupDir。官方步骤：services.msc 里把 Windows Camera Frame Server 设手动并启动；设置-隐私-相机确认权限；联想官网重装摄像头驱动；装齐 Windows 更新后重启。DCOM 权限不要照网帖乱改。" }
                }
            }
            if ($started.Count -eq 0) { throw "没查到 FrameServer 服务，没硬改。官方步骤：装齐 Windows 更新并重启，联想官网重装摄像头驱动，仍不行跑 DISM/sfc。备份在 $backupDir。" }
            return "摄像头帧服务已重启（$($started -join '、')），$aclNote，备份在 $backupDir"
        }
        '^FixGameDvr$' {
            if (-not (Test-Path 'HKCU:\System\GameConfigStore')) { New-Item -Path 'HKCU:\System\GameConfigStore' -Force | Out-Null }
            Set-ItemProperty -Path 'HKCU:\System\GameConfigStore' -Name 'GameDVR_Enabled' -Value 0 -ErrorAction Stop
            $dvrKey = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR'
            if (-not (Test-Path $dvrKey)) { New-Item -Path $dvrKey -Force | Out-Null }
            Set-ItemProperty -Path $dvrKey -Name 'AppCaptureEnabled' -Value 0 -ErrorAction Stop
            return '后台游戏录制已关闭，帧数更稳（设置-游戏里可开回）'
        }
        '^FixMediaFeature$' {
            if (-not (Test-IsAdmin)) { throw '启用媒体播放功能需要管理员权限，请先点「管理员重启」' }
            Set-Status '正在软件内启用媒体播放功能（DISM 补 mfplat 等 DLL，可能联网下组件）……'; Pump-UI
            $mfLog = Join-Path $env:TEMP ('XiaoyuCleaner-media-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $mfCode = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\DISM.exe') @('/Online','/Enable-Feature','/FeatureName:MediaPlayback','/All','/NoRestart') 'DISM 启用媒体播放功能' $mfLog '' 900 'Auto' 300
            if ($mfCode -eq 0 -or $mfCode -eq 3010) { return "媒体播放功能已启用，媒体基础 DLL 已补齐$(if ($mfCode -eq 3010) { '（重启后完全生效）' })" }
            throw "启用媒体播放功能失败（退出码 $mfCode），多半是 Windows 更新源被代理/策略挡了。日志在 $mfLog。"
        }
        '^FixAudioRestart$' {
            if (-not (Test-IsAdmin)) { throw '重启音频服务需要管理员权限，请先点「管理员重启」' }
            Set-Status '正在重启音频服务链（声音会断几秒）……'; Pump-UI
            foreach ($sn in @('AudioEndpointBuilder','Audiosrv')) {
                try { Set-Service -Name $sn -StartupType Automatic -ErrorAction Stop } catch { }
            }
            try { Stop-Service -Name 'Audiosrv' -Force -Confirm:$false -ErrorAction Stop } catch { }
            try { Stop-Service -Name 'AudioEndpointBuilder' -Force -Confirm:$false -ErrorAction Stop } catch { }
            Start-Service -Name 'AudioEndpointBuilder' -ErrorAction Stop
            Start-Service -Name 'Audiosrv' -ErrorAction Stop
            $auNow = Get-Service -Name 'Audiosrv' -ErrorAction SilentlyContinue
            if (-not $auNow -or $auNow.Status -ne 'Running') { throw "Windows 音频服务还是 $($auNow.Status)。官方步骤：services.msc 里确认 RPC/音频端点/Windows 音频都是自动并已启动；装齐 Windows 更新后重启；仍不行去联想官网重装声卡驱动。" }
            try { & (Join-Path $env:SystemRoot 'System32\pnputil.exe') /scan-devices | Out-Null } catch { }
            return '音频服务链已重启并重扫声卡设备，看右下角喇叭输出设备选对没'
        }
        '^(FixAudioDriver|FixAudioAll)$' {
            [void](Invoke-OneFix 'FixAudioRestart')
            Start-Sleep -Seconds 2
            $badAudio = @(Get-CimInstance Win32_PnPEntity -Filter "PNPClass='MEDIA' AND ConfigManagerErrorCode <> 0" -Property Name,ConfigManagerErrorCode -ErrorAction SilentlyContinue)
            $endpointsNow = @()
            try { $endpointsNow = @(Get-PnpDevice -Class AudioEndpoint -Status OK -ErrorAction Stop) } catch { $endpointsNow = @() }
            if ($badAudio.Count -eq 0 -and $endpointsNow.Count -gt 0) {
                return "声音已恢复：音频服务在跑，可用播放/录制设备 $($endpointsNow.Count) 个，声卡驱动无报错"
            }
            try { Start-Process 'ms-settings:windowsupdate-optionalupdates' } catch { try { Start-Process 'devmgmt.msc' } catch { } }
            $badText = if ($badAudio.Count -gt 0) { ($badAudio | ForEach-Object { "$($_.Name)（错误代码 $($_.ConfigManagerErrorCode)）" }) -join '、' } else { '声卡无报错但没列出播放设备' }
            throw "音频服务已重启、设备已重扫，但驱动仍异常：$badText。已打开 Windows 可选更新，在里面装声卡/Realtek 官方驱动；没有就去联想官网按机型下声卡驱动（Realtek/Nahimic 一套装），装完重启再复检。不要用驱动精灵，不要下载单个 DLL。"
        }
        '^RestartAdapter:(.+)$' {
            $adapterName = $Matches[1]
            if ($adapterName -match '[*?]') { throw '网卡名含通配符，已拒绝' }
            Disable-NetAdapter -Name $adapterName -Confirm:$false -ErrorAction Stop
            try { Start-Sleep -Seconds 2 } finally { Enable-NetAdapter -Name $adapterName -Confirm:$false -ErrorAction Stop }
            return "网卡 $adapterName 已重启"
        }
        '^StartupDisable:(.+)$' {
            $line = ConvertFrom-B64 $Matches[1]
            $parts = $line -split "`t", 3
            if ($parts[0] -notmatch '^HK(CU|LM):\\Software\\(WOW6432Node\\)?Microsoft\\Windows\\CurrentVersion\\Run(Once)?$') { throw '启动项位置不在 Run 名单内，已拒绝' }
            if ($parts[1] -match '[*?\[\]]') { throw '启动项名含通配符，已拒绝' }
            Add-Content -LiteralPath $script:StartupBackupFile -Value $line -Encoding UTF8
            Remove-ItemProperty -LiteralPath $parts[0] -Name $parts[1] -Confirm:$false -ErrorAction Stop
            return "已禁用开机启动 $($parts[1])（已备份，可恢复）"
        }
        '^StartupDisableFile:(.+)$' {
            $path = ConvertFrom-B64 $Matches[1]
            $backupDir = Join-Path $script:QuarantineRoot 'StartupBackup'
            if (-not (Test-Path -LiteralPath $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
            Move-Item -LiteralPath $path -Destination $backupDir -Force -Confirm:$false -ErrorAction Stop
            return "已禁用开机启动快捷方式（移到 $backupDir，可恢复）"
        }
        '^StartupEnable:(.+)$' {
            $line = ConvertFrom-B64 $Matches[1]
            $parts = $line -split "`t", 3
            if ($parts[0] -notmatch '^HK(CU|LM):\\Software\\(WOW6432Node\\)?Microsoft\\Windows\\CurrentVersion\\Run(Once)?$') { throw '启动项位置不在 Run 名单内，已拒绝恢复' }
            Set-ItemProperty -LiteralPath $parts[0] -Name $parts[1] -Value $parts[2] -ErrorAction Stop
            $remain = @(Get-Content -LiteralPath $script:StartupBackupFile -ErrorAction SilentlyContinue | Where-Object { $_ -ne $line })
            Set-Content -LiteralPath $script:StartupBackupFile -Value $remain -Encoding UTF8
            return "已恢复开机启动 $($parts[1])"
        }
        '^UninstallApp:(.+)$' {
            $cmd = ConvertFrom-B64 $Matches[1]
            $uc = Show-MsgBox @("将以当前权限运行注册表里的卸载命令：`n`n$cmd`n`n不是这个软件的官方卸载程序就点「否」。继续吗？", '确认卸载命令', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($uc -ne 'Yes') { throw '已取消卸载' }
            Start-Process -FilePath (Join-Path $env:SystemRoot 'System32\cmd.exe') -ArgumentList '/c', $cmd
            return '已调起官方卸载程序，按它的窗口走完；卸完点「只扫卸载残留」清理残留'
        }
        '^KillProcess:(\d+):([^:]+)(?::(\d*))?$' {  # v87 尾巴可空(旧行/读不到启动时间), 仍验PID+进程名
            $pidToKill = [int]$Matches[1]; $expectName = $Matches[2]; $expectTicks = $Matches[3]
            $procNow = Get-Process -Id $pidToKill -ErrorAction SilentlyContinue
            if (-not $procNow) { return "进程 $expectName 已经不在了" }
            if ($procNow.ProcessName -ne $expectName) { throw "PID $pidToKill 现在是 $($procNow.ProcessName)，不是扫描时的 $expectName（PID 被复用），已拒绝结束" }
            if ($expectTicks -and [long]$expectTicks -gt 0) {
                try { if ($procNow.StartTime.Ticks -ne [long]$expectTicks) { throw "进程 $expectName 启动时间对不上（可能是新进程），已拒绝结束" } } catch { if ($_.Exception.Message -match '拒绝') { throw } }
            }
            if ($expectName -match '^(System|Registry|smss|csrss|wininit|winlogon|services|lsass|svchost|dwm|explorer|MsMpEng|SecurityHealthService)$') { throw "系统关键进程 $expectName 已拒绝结束" }
            Stop-Process -Id $pidToKill -Force -Confirm:$false -ErrorAction Stop
            return "已结束进程 $expectName"
        }
        '^TaskDisable:(.+)$' {
            $parts = (ConvertFrom-B64 $Matches[1]) -split "`t", 2
            Disable-ScheduledTask -TaskPath $parts[0] -TaskName $parts[1] -Confirm:$false -ErrorAction Stop | Out-Null
            return "已禁用计划任务 $($parts[1])（可恢复）"
        }
        '^TaskEnable:(.+)$' {
            $parts = (ConvertFrom-B64 $Matches[1]) -split "`t", 2
            Enable-ScheduledTask -TaskPath $parts[0] -TaskName $parts[1] -Confirm:$false -ErrorAction Stop | Out-Null
            return "已恢复计划任务 $($parts[1])"
        }
        '^FixRunHistory$' {
            Remove-Item -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU' -Recurse -Force -Confirm:$false -ErrorAction SilentlyContinue
            return '运行框历史已清'
        }
        '^FixClipboard$' {
            try { [System.Windows.Forms.Clipboard]::Clear() } catch { Set-Clipboard -Value '' -ErrorAction SilentlyContinue }
            return '剪贴板已清空'
        }
        '^FixPrivacy:(.+)$' {
            $map = @{
                Telemetry = @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection','AllowTelemetry',1)
                ActivityHistory = @('HKLM:\SOFTWARE\Policies\Microsoft\Windows\System','PublishUserActivities',0)
                Location = @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}','Value','Deny')
                AdId = @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo','Enabled',0)
                StartRecommend = @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced','Start_IrisRecommendations',0)
                Widgets = @('HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced','TaskbarDa',0)
            }
            $def = $map[$Matches[1]]
            if (-not $def) { throw '不认识的隐私开关' }
            $old = (Get-ItemProperty -Path $def[0] -ErrorAction SilentlyContinue).($def[1])
            $backupFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-privacy-backup.txt'
            Add-Content -LiteralPath $backupFile -Value ("{0} {1}\{2} 原值={3}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $def[0], $def[1], $old) -Encoding UTF8
            if (-not (Test-Path $def[0])) { New-Item -Path $def[0] -Force | Out-Null }
            Set-ItemProperty -Path $def[0] -Name $def[1] -Value $def[2] -ErrorAction Stop
            if ($Matches[1] -eq 'ActivityHistory') {
                Set-ItemProperty -Path $def[0] -Name 'UploadUserActivities' -Value 0 -ErrorAction SilentlyContinue
            }
            return "隐私开关已改（原值备份在 $backupFile）"
        }
        '^DeleteDriver:(oem\d+\.inf)$' {
            $inf = $Matches[1]
            if (-not (Test-IsAdmin)) { throw '删除驱动包需要管理员权限，请先点「管理员重启」' }
            if (-not (Test-QuarantineSafe)) { throw '隔离区根目录是链接或不可信，已拒绝（防备份落到别处）' }
            $drvDir = Join-Path $script:QuarantineRoot ('driver-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8))
            New-Item -ItemType Directory -Path $drvDir -Force | Out-Null
            $pnputil = Join-Path $env:SystemRoot 'System32\pnputil.exe'
            & $pnputil /export-driver $inf $drvDir | Out-Null
            if ($LASTEXITCODE -ne 0 -or -not (Get-ChildItem -LiteralPath $drvDir -File -Recurse -Attributes !ReparsePoint -ErrorAction SilentlyContinue | Select-Object -First 1)) { throw "驱动包 $inf 备份失败，已拒绝删除" }
            $out = & $pnputil /delete-driver $inf 2>&1
            if ($LASTEXITCODE -ne 0) { throw "删除驱动包 $inf 失败（可能正在使用，已保留备份在 $drvDir）：$($out -join ' ')" }
            return "驱动包 $inf 已删除（备份在 $drvDir，正在用的驱动不会被强卸）"
        }
        '^RemoveAppx:(.+)$' {
            $pkg = ConvertFrom-B64 $Matches[1]
            Remove-AppxPackage -Package $pkg -Confirm:$false -ErrorAction Stop
            return '预装应用已卸载（可在微软商店装回）'
        }
        '^OpenHosts$' {
            Start-Process notepad.exe -ArgumentList ('"' + (Join-Path $env:SystemRoot 'System32\drivers\etc\hosts') + '"')
            return '已打开 Hosts 文件'
        }
        '^PowerPlan:([0-9a-fA-F-]{36})$' {
            powercfg /setactive $Matches[1] | Out-Null
            if ($LASTEXITCODE -ne 0) { throw '切换电源计划失败' }
            return '电源计划已切换'
        }
        '^FixUltimatePlan$' {
            $out = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>&1
            $guid = $null
            if (($out -join ' ') -match '([0-9a-fA-F-]{36})') { $guid = $Matches[1] }
            if ($guid) { powercfg /setactive $guid | Out-Null }
            return '卓越性能计划已添加并切换（插电用，耗电发热）'
        }

        '^MoveJunction:(.+)$' {
            $parts = (ConvertFrom-B64 $Matches[1]) -split "`t", 2
            $srcPath = $parts[0].TrimEnd('\'); $category = if ($parts[1] -in @('游戏','软件')) { $parts[1] } else { '软件' }
            if (-not (Test-Path -LiteralPath $srcPath -PathType Container)) { throw "要搬的目录不存在了：$srcPath" }
            if (Test-ProtectedPath $srcPath) { throw '受保护目录，已拒绝搬家' }
            if (Test-DangerousPath $srcPath) { throw '系统关键/登录态目录，已拒绝搬家' }
            if (Test-IsReparsePoint $srcPath) { throw '已经是联接了，不用再搬' }
            if (Test-AncestorReparse $srcPath) { throw '祖先目录是联接，已拒绝搬家保平安' }
            if ($srcPath -notlike "$env:SystemDrive\*") { throw '只搬 C 盘目录到其它盘' }
            if (($srcPath -like "$env:ProgramFiles\*" -or $srcPath -like "${env:ProgramFiles(x86)}\*") -and -not (Test-IsAdmin)) { throw 'Program Files 里的软件搬家要管理员权限，请先点「管理员重启」' }
            if (Test-NestedReparse $srcPath) { throw '目录里面有联接/符号链接，整搬会丢链接，已拒绝；先手动处理里面的链接' }
            $runningNames = @()
            foreach ($proc in @(Get-Process -ErrorAction SilentlyContinue)) {
                try {
                    if ($proc.Path -and $proc.Path.StartsWith($srcPath + '\', [StringComparison]::OrdinalIgnoreCase)) { $runningNames += $proc.ProcessName }
                } catch { }
            }
            $knownProc = @{ 'xwechat|WeChat Files'=@('WeChat','xwechat'); 'Tencent\\QQ'=@('QQ'); 'WeGame'=@('WeGame'); 'Steam'=@('steam'); 'OneDrive'=@('OneDrive') }
            foreach ($kp in $knownProc.Keys) {
                if ($srcPath -match $kp) {
                    foreach ($pn in $knownProc[$kp]) { if (Get-Process -Name $pn -ErrorAction SilentlyContinue) { $runningNames += $pn } }
                }
            }
            if ($runningNames.Count -gt 0) { throw "对应软件还在运行（$(($runningNames | Select-Object -Unique) -join '、')），先彻底关掉再搬，免得文件被锁搬一半" }
            $srcStats = Get-DirStats $srcPath
            $destDrive = Get-MoveDestDrive ([long]$srcStats.Size)
            if (-not $destDrive) { throw "没找到空间够的其它固定盘（要比 $(Format-Size ([long]$srcStats.Size)) 再多 1GB）" }
            $leaf = [IO.Path]::GetFileName($srcPath) -replace '[\\/:*?"<>|]', '_'
            $destParent = Join-Path $destDrive "小鱼搬家\$category"
            $destPath = Join-Path $destParent $leaf
            $stamp = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)  # v87 备份名唯一, 同秒重跑不覆盖
            if (Test-Path -LiteralPath $destPath) { $destPath = $destPath + '-' + $stamp }
            if ($destPath.StartsWith($srcPath + '\', [StringComparison]::OrdinalIgnoreCase)) { throw '目标在源目录里面，已拒绝' }
            $confirm = Show-MsgBox @(
                "确定搬家吗？`n`n从：$srcPath`n到：$destPath`n大小约 $(Format-Size ([long]$srcStats.Size))，共 $($srcStats.Count) 个文件。`n`n先复制并校验，校验通过才把原位置换成联接，软件照常打开。备份记录写到 XiaoyuCleaner-move-backup.txt，可回滚。搬前确认对应软件已关。", '确认搬家', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($confirm -ne 'Yes') { throw '已取消搬家' }
            if (-not (Test-Path -LiteralPath $destParent)) { New-Item -ItemType Directory -Path $destParent -Force | Out-Null }
            if (Test-AncestorReparse $destParent) { throw '目标父目录是联接，已拒绝保平安' }
            $backupFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-move-backup.txt'
            Add-Content -LiteralPath $backupFile -Encoding UTF8 -Value ("{0} 搬家开始 源={1} 目标={2} 大小={3} 文件数={4} 回滚: 关软件后删原位置联接(只删联接本身), 再把目标目录移回原位置改回原名" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $srcPath, $destPath, $srcStats.Size, $srcStats.Count)
            $robolog = Join-Path $env:TEMP ('XiaoyuCleaner-robocopy-' + $stamp + '.log')
            $robo = Join-Path $env:SystemRoot 'System32\robocopy.exe'
            $roboCode = Invoke-ProcessWithProgress $robo @($srcPath, $destPath, '/E', '/COPY:DAT', '/DCOPY:DAT', '/R:1', '/W:1', '/XJ', '/NP', '/NFL', '/NDL') "搬家复制 $leaf" $robolog '' 0 'Auto'
            if ($roboCode -ge 8) { throw "复制失败（robocopy 退出码 $roboCode），源目录没动，目标副本在 $destPath 可手动删。日志在 $robolog" }
            $destStats = Get-DirStats $destPath
            if ($destStats.Count -ne $srcStats.Count -or $destStats.Size -ne $srcStats.Size) {
                throw "校验对不上（源 $($srcStats.Count) 个/$(Format-Size ([long]$srcStats.Size))，目标 $($destStats.Count) 个/$(Format-Size ([long]$destStats.Size))），源目录没动，已取消切换。目标副本在 $destPath"
            }
            $oldPath = $srcPath + '.__xiaoyu_old_' + $stamp
            Rename-Item -LiteralPath $srcPath -NewName ([IO.Path]::GetFileName($oldPath)) -Force -Confirm:$false -ErrorAction Stop
            try {
                New-Item -ItemType Junction -Path $srcPath -Target $destPath -ErrorAction Stop | Out-Null
                $link = Get-Item -LiteralPath $srcPath -Force -ErrorAction Stop
                if ($link.LinkType -ne 'Junction') { throw '联接创建后校验失败' }
            } catch {
                try { if (Test-Path -LiteralPath $srcPath) { [IO.Directory]::Delete($srcPath, $false) } } catch { }
                Rename-Item -LiteralPath $oldPath -NewName ([IO.Path]::GetFileName($srcPath)) -Force -Confirm:$false -ErrorAction SilentlyContinue
                throw "联接创建失败，已把原目录改回原名：$($_.Exception.Message)"
            }
            $remainNote = ''
            try {
                Remove-SafeItem $oldPath
                if (Test-Path -LiteralPath $oldPath) { $remainNote = "旧副本还剩 $(Format-Size (Get-PathSize $oldPath $null -NoCache)) 没删掉（被占用），确认软件能正常打开后手动删 $oldPath 才真腾地方。" }
            } catch { $remainNote = "旧副本没删掉（$($_.Exception.Message)），确认软件正常后手动删 $oldPath。" }
            Add-Content -LiteralPath $backupFile -Encoding UTF8 -Value ("{0} 搬家完成 源={1} 目标={2}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $srcPath, $destPath)
            Write-Log "搬家完成 $srcPath -> $destPath"
            return "已搬到 $destPath，原位置是联接，软件照常打开。$remainNote 备份记录在 $backupFile"
        }
        '^MoveFile:(.+)$' {
            $srcFile = ConvertFrom-B64 $Matches[1]
            if (-not (Test-Path -LiteralPath $srcFile -PathType Leaf)) { throw "要搬的文件不存在了：$srcFile" }
            if (Test-ProtectedPath $srcFile) { throw '受保护文件，已拒绝搬家' }
            if ((Test-IsReparsePoint $srcFile) -or (Test-AncestorReparse $srcFile)) { throw '这是链接文件或祖先是链接，已拒绝搬家' }
            $fileInfo = Get-Item -LiteralPath $srcFile -Force
            $destDrive = Get-MoveDestDrive ([long]$fileInfo.Length)
            if (-not $destDrive) { throw '没找到空间够的其它固定盘' }
            $destParent = Join-Path $destDrive '小鱼搬家\大文件'
            $destFile = Join-Path $destParent $fileInfo.Name
            if (Test-Path -LiteralPath $destFile) { $destFile = Join-Path $destParent ($fileInfo.BaseName + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + $fileInfo.Extension) }
            $confirm = Show-MsgBox @(
                "确定搬这个大文件吗？`n`n从：$srcFile`n到：$destFile`n大小 $(Format-Size ([long]$fileInfo.Length))。复制并哈希校验通过才删源文件。", '确认搬家', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($confirm -ne 'Yes') { throw '已取消搬家' }
            if (-not (Test-Path -LiteralPath $destParent)) { New-Item -ItemType Directory -Path $destParent -Force | Out-Null }
            if (Test-AncestorReparse $destParent) { throw '目标父目录是联接，已拒绝保平安' }
            $backupFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-move-backup.txt'
            Add-Content -LiteralPath $backupFile -Encoding UTF8 -Value ("{0} 大文件搬家 源={1} 目标={2} 大小={3}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $srcFile, $destFile, $fileInfo.Length)
            Set-Status "正在复制大文件 $($fileInfo.Name)……"; Pump-UI
            Copy-Item -LiteralPath $srcFile -Destination $destFile -Force -Confirm:$false -ErrorAction Stop
            $srcHash = (Get-FileHash -LiteralPath $srcFile -Algorithm SHA256 -ErrorAction Stop).Hash
            $destHash = (Get-FileHash -LiteralPath $destFile -Algorithm SHA256 -ErrorAction Stop).Hash
            if ($srcHash -ne $destHash) { throw "哈希校验对不上，源文件没删，目标副本在 $destFile" }
            Remove-Item -LiteralPath $srcFile -Force -Confirm:$false -ErrorAction Stop
            Write-Log "大文件搬家 $srcFile -> $destFile"
            return "已搬到 $destFile，哈希校验通过，源文件已删。备份记录在 $backupFile"
        }
        '^FixTrim:([A-Z])$' {
            $letter = $Matches[1]
            if (-not (Test-IsAdmin)) { throw 'TRIM 需要管理员权限，请先点「管理员重启」' }
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-trim-' + $letter + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $code = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\defrag.exe') @("$letter`:", '/L', '/U', '/V') "$letter 盘 SSD TRIM" $log '' 0 'Auto'
            if ($code -ne 0) { throw "TRIM 没成功（退出码 $code），日志在 $log" }
            return "$letter 盘 SSD TRIM 完成（没做碎片整理）"
        }
        '^FixDefrag:([A-Z])$' {
            $letter = $Matches[1]
            if (-not (Test-IsAdmin)) { throw '碎片整理需要管理员权限，请先点「管理员重启」' }
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-defrag-' + $letter + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $code = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\defrag.exe') @("$letter`:", '/U', '/V') "$letter 盘碎片整理" $log '' 0 'Auto'
            if ($code -ne 0) { throw "碎片整理没成功（退出码 $code），日志在 $log" }
            return "$letter 盘碎片整理完成"
        }
        '^FixComponentCleanup$' {
            $compRes = Invoke-ComponentCleanup
            if ($compRes -is [array]) { $compRes = $compRes[$compRes.Count - 1] }
            if (-not $compRes -or -not $compRes.Ok) { throw $(if ($compRes -and $compRes.Msg) { [string]$compRes.Msg } else { '组件清理没完成，不算修复成功' }) }
            return [string]$compRes.Msg
        }

        '^FixDriverBackupAll$' {
            if (-not (Test-IsAdmin)) { throw '备份驱动要管理员权限，请先点「管理员重启」' }
            $dest = Join-Path $env:USERPROFILE ('XiaoyuCleanerDriverBackup\' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8))
            New-Item -ItemType Directory -Path $dest -Force | Out-Null
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-driverbackup-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $code = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\pnputil.exe') @('/export-driver','*',$dest) '备份全部驱动' $log '' 1800 'Auto'
            $infCount = @(Get-ChildItem -LiteralPath $dest -Filter '*.inf' -File -Recurse -Attributes !ReparsePoint -ErrorAction SilentlyContinue).Count
            if ($infCount -eq 0) { throw "驱动备份没导出任何驱动包（pnputil 退出码 $code），日志在 $log" }
            Set-Content -LiteralPath (Join-Path $dest '回滚说明.txt') -Encoding UTF8 -Value "回滚方法: 小鱼清理-硬件监控-驱动备份/回滚, 勾选这个备份点应用; 或管理员终端 pnputil /add-driver `"$dest\*.inf`" /subdirs /install"
            Write-Log "驱动备份完成 $dest 共 $infCount 个包"
            return "驱动已备份到 $dest，共 $infCount 个驱动包"
        }
        '^FixDriverRestore:(.+)$' {
            $srcDir = ConvertFrom-B64 $Matches[1]
            $backupRoot = Join-Path $env:USERPROFILE 'XiaoyuCleanerDriverBackup'
            if (-not $srcDir.StartsWith($backupRoot + '\', [StringComparison]::OrdinalIgnoreCase)) { throw '只能回滚小鱼备份目录里的驱动，已拒绝' }
            if (-not (Test-Path -LiteralPath $srcDir)) { throw '备份目录不存在了' }
            if (-not (Test-IsAdmin)) { throw '回滚驱动要管理员权限，请先点「管理员重启」' }
            $confirm = Show-MsgBox @(
                "确定装回这批备份驱动吗？`n`n$srcDir`n`n会覆盖当前驱动，装错可能黑屏/没声音。先确认这是这台机器的备份。", '确认回滚驱动', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($confirm -ne 'Yes') { throw '已取消回滚' }
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-driverrestore-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $code = Invoke-ProcessWithProgress (Join-Path $env:SystemRoot 'System32\pnputil.exe') @('/add-driver',(Join-Path $srcDir '*.inf'),'/subdirs','/install') '回滚驱动' $log '' 1800 'Auto'
            if ($code -ne 0 -and $code -ne 3010) { throw "驱动回滚没完全成功（pnputil 退出码 $code），日志在 $log，重启后再看设备状态" }
            return "备份驱动已装回$(if ($code -eq 3010) { '，重启后完全生效' })"
        }
        '^FixDefender(Quick|Full)$' {
            $scanType = if ($Matches[1] -eq 'Quick') { '1' } else { '2' }
            $label = if ($Matches[1] -eq 'Quick') { 'Defender 快速扫描' } else { 'Defender 全盘扫描' }
            $mp = $null
            $platformDir = Join-Path $env:ProgramData 'Microsoft\Windows Defender\Platform'
            if (Test-Path -LiteralPath $platformDir) {
                $mp = Get-ChildItem -LiteralPath $platformDir -Directory -Force -ErrorAction SilentlyContinue | Sort-Object Name -Descending |
                    ForEach-Object { Join-Path $_.FullName 'MpCmdRun.exe' } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
            }
            if (-not $mp) { $fallback = Join-Path $env:ProgramFiles 'Windows Defender\MpCmdRun.exe'; if (Test-Path -LiteralPath $fallback) { $mp = $fallback } }
            if (-not $mp) { throw '没找到 Defender 扫描程序 MpCmdRun.exe，可能被火绒接管，用火绒扫' }
            $log = Join-Path $env:TEMP ('XiaoyuCleaner-defender-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.log')
            $timeout = if ($scanType -eq '1') { 3600 } else { 0 }
            $code = Invoke-ProcessWithProgress $mp @('-Scan','-ScanType',$scanType) $label $log '' $timeout 'Auto'
            if ($code -eq 0) { return "$label 完成，没发现威胁（以 Windows 安全中心为准）" }
            if ($code -eq 2) { return "$label 完成，发现威胁并已处理，去 Windows 安全中心看详情" }
            throw "$label 没成功（退出码 $code），可能 Defender 被火绒接管让位，用火绒扫。日志在 $log"
        }
        '^FixDefenderUpdate$' {
            try { [void](Invoke-BackgroundWithPump { Update-MpSignature -ErrorAction Stop } '正在更新 Defender 病毒库' 600); return 'Defender 病毒库已更新' }
            catch { throw "病毒库更新失败（可能被火绒接管或网络问题）：$($_.Exception.Message)" }
        }
        '^FixNetSpeed$' {
            $tmp = Join-Path $env:TEMP ('XiaoyuCleaner-speedtest-' + [Guid]::NewGuid().ToString('N') + '.bin')
            try {
                Set-Status '正在测速：下载约 25MB……'; Pump-UI
                $sw = [Diagnostics.Stopwatch]::StartNew()
                # v0.02 测速改curl子进程+进度泵: 以前Invoke-WebRequest在界面线程同步下120秒, 窗口假死最小化回不来
                $curl = Join-Path $env:SystemRoot 'System32\curl.exe'
                if (-not (Test-Path -LiteralPath $curl)) { throw '系统自带 curl.exe 不存在，测速跳过（不影响其它修复）' }
                $speedLog = $tmp + '.log'
                $curlCode = Invoke-ProcessWithProgress $curl @('-L','--max-time','120','-o',$tmp,'https://speed.cloudflare.com/__down?bytes=25000000') '下载测速' $speedLog '' 130 'UTF8'
                if ($curlCode -ne 0) { throw "测速下载失败（curl 退出码 $curlCode），网络或代理问题，稍后再试" }
                $sw.Stop()
                $bytes = (Get-Item -LiteralPath $tmp).Length
                $mbps = [Math]::Round(($bytes * 8) / $sw.Elapsed.TotalSeconds / 1MB, 1)
                return "下载测速约 $mbps Mbps（$([Math]::Round($bytes/1MB,1)) MB 用了 $([Math]::Round($sw.Elapsed.TotalSeconds,1)) 秒，代理开着测的是代理速度）"
            } finally {
                Remove-Item -LiteralPath $tmp -Force -Confirm:$false -ErrorAction SilentlyContinue
            }
        }
        '^FixBrightness:(\d+)$' {
            $level = [int]$Matches[1]
            try {
                $methods = Get-CimInstance -Namespace 'root\wmi' -ClassName WmiMonitorBrightnessMethods -ErrorAction Stop | Select-Object -First 1
                Invoke-CimMethod -InputObject $methods -MethodName WmiSetBrightness -Arguments @{ Timeout = [uint32]1; Brightness = [byte]$level } -ErrorAction Stop | Out-Null
                return "亮度已调到 $level%"
            } catch { throw "亮度调不了（外接显示器或驱动不支持）：$($_.Exception.Message)" }
        }
        '^FixDarkMode:(0|1)$' {
            $val = [int]$Matches[1]
            $key = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize'
            if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
            Set-ItemProperty -Path $key -Name 'AppsUseLightTheme' -Value $val -ErrorAction Stop
            Set-ItemProperty -Path $key -Name 'SystemUsesLightTheme' -Value $val -ErrorAction SilentlyContinue
            return $(if ($val -eq 0) { '已切深色模式（部分应用要重开才生效）' } else { '已切浅色模式' })
        }
        default { throw "不认识的修复动作：$code" }
    }
}
# ---------- v68 轻修复并行: 只并行明确安全、互不依赖的子集, 重修复保持串行 ----------
# 并行白名单(服务启动/DNS/注册表开关/计划任务启停/电源计划): 不碰 UI、不写共享备份文件、不互相依赖。
# 不并行: SFC/DISM/winget/官方包/还原点/MMCSS/摄像头(重修复串行); 隐私/开机启动(写同一备份文件);
# 打印任务(可能重启 Spooler 与服务修复相撞); 网卡重启/DNS 顺序敏感项中的网卡; 剪贴板(需 STA);
# 打开页面/卸载/删驱动/卸 Appx/结束进程(要用户看着走)。Invoke-OneFix 本体原样带进 worker, 逻辑不复制不漂移。
function Invoke-LightFixesParallel($codes) {
    if (-not $codes -or $codes.Count -lt 2) { return $null }
    $fixText = "function Invoke-OneFix {`n" + (Get-Command Invoke-OneFix).ScriptBlock.ToString() + "`n}`n" +
               "function ConvertFrom-B64 {`n" + (Get-Command ConvertFrom-B64).ScriptBlock.ToString() + "`n}`n" +
               "function ConvertTo-B64 {`n" + (Get-Command ConvertTo-B64).ScriptBlock.ToString() + "`n}"
    $worker = @'
param($code, $fixText)
$ConfirmPreference = 'None'
$script:QuarantineRoot = Join-Path $env:USERPROFILE 'XiaoyuCleanerQuarantine'
$script:LogFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner.log'
$script:StartupBackupFile = Join-Path $env:USERPROFILE 'XiaoyuCleaner-startup-backup.txt'
function Set-Status([string]$m) { }
function Pump-UI { }
function Write-Log([string]$m) { }
function Test-IsAdmin { return $false }
try {
    . ([scriptblock]::Create($fixText))
    $msg = Invoke-OneFix $code
    @{ Ok = $true; Msg = [string]$msg }
} catch {
    @{ Ok = $false; Msg = [string]$_.Exception.Message }
}
'@
    $pool = $null
    try {
        $pool = [runspacefactory]::CreateRunspacePool(1, [Math]::Min(4, $codes.Count))
        $pool.ApartmentState = 'MTA'
        $pool.Open()
    } catch { return $null }
    $pending = New-Object System.Collections.Generic.List[object]
    $results = @{}
    for ($i = 0; $i -lt $codes.Count; $i++) {
        # v81 单项启动失败只记这一项, 不中断整池
        try {
            $ps = [powershell]::Create()
            $ps.RunspacePool = $pool
            [void]$ps.AddScript($worker).AddArgument([string]$codes[$i]).AddArgument($fixText)
            $pending.Add(@{ Index = $i; PS = $ps; Handle = $ps.BeginInvoke() })
        } catch {
            $results[$i] = @{ Ok = $false; Msg = ('并行修复启动失败：' + [string]$_.Exception.Message) }
        }
    }
    $startedAt = [DateTime]::UtcNow
    $deadline = $startedAt.AddSeconds(90)
    $lastReport = [DateTime]::MinValue
    $timedOutAny = $false
    while ($pending.Count -gt 0) {
        try { Pump-UI } catch { }
        $now = [DateTime]::UtcNow
        for ($i = $pending.Count - 1; $i -ge 0; $i--) {
            $p = $pending[$i]
            if ($p.Handle.IsCompleted) {
                try {
                    $out = @($p.PS.EndInvoke($p.Handle))
                    $r = if ($out.Count -gt 0) { $out[0] } else { $null }
                    if ($r -and $r.PSObject -and $r.PSObject.BaseObject -is [hashtable]) { $r = $r.PSObject.BaseObject }
                    if ($r) { $results[$p.Index] = @{ Ok = [bool]$r.Ok; Msg = [string]$r.Msg } }
                    else { $results[$p.Index] = @{ Ok = $false; Msg = '并行修复没返回结果，请复检确认状态。' } }
                } catch {
                    $results[$p.Index] = @{ Ok = $false; Msg = [string]$_.Exception.Message }
                }
                try { $p.PS.Dispose() } catch { }
                $pending.RemoveAt($i)
            } elseif ($now -ge $deadline) {
                $results[$p.Index] = @{ Ok = $false; Msg = '并行修复超过90秒未返回，已请求停止这一项（可能仍在后台收尾），请复检确认状态。' }
                $timedOutAny = $true
                try { [void]$p.PS.BeginStop($null, $null) } catch { }
                $pending.RemoveAt($i)
            }
        }
        if ($pending.Count -gt 0) {
            if (($now - $lastReport).TotalMilliseconds -ge 1000) {
                $lastReport = $now
                $elapsed = $now - $startedAt
                $elapsedText = '{0:00}:{1:00}' -f [int]$elapsed.TotalMinutes, $elapsed.Seconds
                try {
                    $doneN = $codes.Count - $pending.Count
                    $lightPct = if ($codes.Count -gt 0) { [int][Math]::Round($doneN * 100.0 / $codes.Count) } else { 0 }
                    $overallPct = $lightPct
                    try {
                        if ($script:RepairTotal -and [int]$script:RepairTotal -gt 0) {
                            $overallPct = [int][Math]::Round((([int]$script:RepairDone) + $doneN) * 100.0 / [int]$script:RepairTotal)
                        }
                    } catch { }
                    Set-ProgressPercent $overallPct "$overallPct%"
                    Set-Status "修复总进度 $overallPct% · 并行修复轻修复中：已完成 $doneN/$($codes.Count) 项 · 已用 $elapsedText（服务/开关/DNS类互不依赖，重修复随后逐项串行）……"
                } catch { }
            }
            Start-Sleep -Milliseconds 50
        }
    }
    if (-not $timedOutAny) {
        try { $pool.Close(); $pool.Dispose() } catch { }
    }
    return $results
}

function Invoke-OneClickRepair {
    # v79 一键勾选修复: 勾选全部可修复的系统检测项(异常+注意, Action=SysFix 且有修复代码),
    # 其余行取消勾选防误修; 之后走 Invoke-SysRepair 原流程(确认弹窗列项+还原点+逐项修复+复检)
    try {
        $fixable = New-Object System.Collections.ArrayList  # v84 ArrayList 逐项 Add, 禁 @($list.Items|Where) 混类型转换
        $guidanceSkipped = 0
        for ($fn = 0; $fn -lt $list.Items.Count; $fn++) {
            $fit = $list.Items[$fn]
            try {
                if (-not $fit.Tag -or $fit.Tag.Type -ne '系统检测' -or $fit.Tag.Action -ne 'SysFix' -or -not $fit.Tag.Extra) { continue }
                # v87 只勾异常(Rank0)+注意(Rank1), 正常(Rank2)有修复代码也不勾; 说明列标记再核一遍防Rank漂移
                $noteText = ''; try { if ($fit.SubItems.Count -gt 4) { $noteText = [string]$fit.SubItems[4].Text } } catch { }
                $isBadWarn = ($fit.Tag.Rank -eq 0 -or $fit.Tag.Rank -eq 1) -and ($noteText -match '【异常】|【注意】')
                if (-not $isBadWarn) { continue }
                if ([string]$fit.Tag.Extra -match '^(OpenUrl:|OpenDeviceMgr$|OpenCleanMgr$|OpenTaskMgr$)') { $guidanceSkipped++; continue }
                [void]$fixable.Add($fit)
            } catch { }
        }
        if ($fixable.Count -eq 0) { Set-Status $(if ($guidanceSkipped -gt 0) { "没有可一键自动修复的异常/注意项（$guidanceSkipped 项只能打开页面手动处理，一键不勾、不算修复）。" } else { '没有可一键修复的异常/注意项，先点全面检测。' }); return }
        $list.BeginUpdate()
        try {
            foreach ($i in $list.Items) { try { $i.Checked = $false } catch { } }
            foreach ($i in $fixable) { try { $i.Checked = $true } catch { } }
        } finally { $list.EndUpdate() }
        Set-Status "已一键勾选 $($fixable.Count) 项异常/注意（正常项没勾$(if ($guidanceSkipped -gt 0) { "，$guidanceSkipped 项只打开页面的引导没勾" })），确认后开始修复。"
        Invoke-SysRepair
    } catch {
        try { Write-Log ("一键勾选修复异常已兜底: " + $_.Exception.ToString()) } catch { }
        try { Set-Status '一键勾选修复时有个小错误，已记日志，没有开始修复。' } catch { }
    }
}

function Invoke-SysRepair {
  if (Test-AnyScan) { Set-Status '正在扫描，等扫描跑完或点右上角「停止」全停后再修复，防边扫边修撞车。'; return }
  if ($script:UpdateBusy) { Set-Status '正在检查/下载更新，等更新跑完再修复，防替换文件时撞车。'; return }
  # v81 逐项隔离: 先快照成纯数据再修; 单项任何环节出错只记该项, 整批继续;
  # 汇总弹窗/自动复检各自兜底, 不再因批后环节误报"修复时有个小错误"把整批吞掉。
  $stage = '读取勾选项'
  try {
    $entries = New-Object System.Collections.ArrayList  # v84 ArrayList 逐项 Add, 条目含 ListViewItem/哈希表混类型禁 @() 与 ToArray 转换
    $seenFix = @{}
    for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) {  # v84 索引循环读勾选项, 禁 @($list.CheckedItems|ForEach)——日志里整批抛错就是这类转换
        $ci = $list.CheckedItems[$cn]
        try {
            if (-not $ci.Tag -or $ci.Tag.Action -ne 'SysFix' -or -not $ci.Tag.Extra) { continue }
            $code = [string]$ci.Tag.Extra
            if ($seenFix.ContainsKey($code)) { continue }  # v66 同一修复只跑一次(如多行DNS/运行库)
            $seenFix[$code] = $true
            $nm = $code
            try { if ($ci.SubItems.Count -gt 2 -and $ci.SubItems[2].Text) { $nm = [string]$ci.SubItems[2].Text } } catch { }
            [void]$entries.Add(@{ Item = $ci; Name = $nm; Code = $code; Type = [string]$ci.Tag.Type })
        } catch {
            try { Write-Log ("读取勾选项时跳过一行异常行: " + $_.Exception.Message) } catch { }
        }
    }
    $checked = $entries  # v84 直接用 ArrayList(Count/索引/foreach 都够), 不再转 object[]
    if ($checked.Count -eq 0) {
        try { [void](Show-MsgBox @('先在检测/开机加速/软件卸载等列表里勾选要修复的项，再点这个按钮。', '修复已勾选异常')) } catch { }
        return
    }
    $stage = '生成确认清单'
    $lines = New-Object System.Collections.ArrayList
    foreach ($cent in $checked) {
        $desc = $cent.Code
        try { $desc = Get-FixDescription $cent.Code } catch { }
        [void]$lines.Add('· ' + $cent.Name + '：' + $desc)
    }
    $r = Show-MsgBox @(
        ("确定修复已勾选的 $($checked.Count) 项吗？`n`n" + ($lines -join "`n") + "`n`n修复前会先尝试创建系统还原点。"),
        '确认修复', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    $stage = '创建还原点'
    $mutatingCount = 0
    foreach ($cent in $checked) { if ($cent.Code -notmatch '^(OpenUrl:|OpenDeviceMgr|OpenCleanMgr|OpenTaskMgr|FixEventLog)') { $mutatingCount++ } }
    if ($mutatingCount -gt 0) {
        $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $true
        try { Set-ScanButtons $false } catch { }
        if (Test-IsAdmin) {
            try { Set-ProgressPercent 2 '约2%'; Set-Status '修复总进度约2%（估算）· 修复前正在创建系统还原点……'; Pump-UI } catch { }
            try {
                Enable-ComputerRestore -Drive $env:SystemDrive -Confirm:$false -ErrorAction SilentlyContinue
                Invoke-CheckpointWithPump 'XiaoyuCleaner 修复前'
                try { Write-Log '修复前还原点创建完成' } catch { }
            } catch {
                if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') {
                    $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false
                    try { Set-ScanButtons $true } catch { }
                    Set-Status '已停止修复，还没开始改任何东西。'
                    return
                }
                $r2 = Show-MsgBox @(
                    "还原点创建失败：$($_.Exception.Message)`n`n没有还原点兜底，还继续修复吗？",
                    '还原点失败', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
                if ($r2 -ne 'Yes') { $script:BusyDestructive = $false; try { Set-ScanButtons $true } catch { }; try { Set-Status '已取消修复。' } catch { }; return }
            }
        } else {
            $r3 = Show-MsgBox @(
                '当前不是管理员模式，建不了还原点，部分修复（服务/系统开关）也会失败。建议先管理员重启。`n`n点「是」照样修，点「否」取消。',
                '不是管理员模式', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($r3 -ne 'Yes') { $script:BusyDestructive = $false; try { Set-ScanButtons $true } catch { }; try { Set-Status '已取消修复。' } catch { }; return }
        }
    }
    $stage = '逐项修复'
    $script:RepairBatchSeq = [int]$script:RepairBatchSeq + 1
    $script:CurrentRepairBatch = [int]$script:RepairBatchSeq
    $script:RepairTotal = $checked.Count; $script:RepairDone = 0
    $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $true
    try { Set-ScanButtons $false } catch { }
    try { Set-ProgressPercent 0 '0%' } catch { }
    $resultByIndex = @{}
    try {
        # v68: 轻修复(服务/DNS/开关类)并行, 重修复(SFC/DISM/winget/还原点/MMCSS/摄像头等)保持串行
        $lightPattern = '^(FixService:|FixDnsFlush$|FixStorageSense$|FixGameMode$|FixHags$|FixFastBoot$|FixAutoUpdate$|FixMic$|FixPageAuto$|FixIconCache$|FixRunHistory$|TaskDisable:|TaskEnable:|PowerPlan:)'
        $lightIdx = New-Object System.Collections.Generic.List[int]
        $serialIdx = New-Object System.Collections.Generic.List[int]
        for ($ci2 = 0; $ci2 -lt $checked.Count; $ci2++) {
            if ($checked[$ci2].Code -match $lightPattern) { $lightIdx.Add($ci2) } else { $serialIdx.Add($ci2) }
        }
        if ($lightIdx.Count -ge 2) {
            try { Set-Status "正在并行修复 $($lightIdx.Count) 项互不依赖的轻修复（服务/开关/DNS类），重修复随后逐项串行……"; Pump-UI } catch { }
            $parResults = $null
            try {
                $lightCodes = New-Object System.Collections.ArrayList
                foreach ($lix in $lightIdx) { [void]$lightCodes.Add([string]$checked[$lix].Code) }
                $parResults = Invoke-LightFixesParallel $lightCodes
            } catch {
                # v81 并行整池出错不中断整批: 退回串行逐项修
                try { Write-Log ("并行轻修复整池异常, 退回串行: " + $_.Exception.ToString()) } catch { }
                $parResults = $null
            }
            if ($null -ne $parResults) {
                for ($lj = 0; $lj -lt $lightIdx.Count; $lj++) {
                    if ($parResults.ContainsKey($lj) -and $parResults[$lj]) {
                        $resultByIndex[$lightIdx[$lj]] = $parResults[$lj]
                    } else {
                        $serialIdx.Add($lightIdx[$lj])  # 没拿到结果的退回串行补修, 一项不丢
                    }
                }
            } else {
                foreach ($li in $lightIdx) { $serialIdx.Add($li) }
            }
            $serialIdx.Sort()
        } elseif ($lightIdx.Count -eq 1) {
            $serialIdx.Add($lightIdx[0])
            $serialIdx.Sort()
        }
        foreach ($si in $serialIdx) {
            if ($resultByIndex.ContainsKey($si)) { continue }
            if ($script:CancelScan -or $script:SharedState.Cancel) { $resultByIndex[$si] = @{ Ok = $false; Msg = '已按停止要求中断，剩余修复未执行' }; continue }
            $entry = $checked[$si]
            try {
                $script:RepairDone = $resultByIndex.Count
                $overallPct = [int][Math]::Round($script:RepairDone * 100.0 / $checked.Count)
                Set-ProgressPercent $overallPct "$overallPct%"
                Set-Status "修复总进度 $overallPct%（$($script:RepairDone)/$($checked.Count)项已完成）· 正在修复：$($entry.Name)……"
                Pump-UI
            } catch { }
            try {
                $msg = Invoke-OneFix $entry.Code
                $resultByIndex[$si] = @{ Ok = $true; Msg = [string]$msg }
            } catch {
                # v81 单项失败只记这一项, 后面的继续修; 取消单独写人话
                $failText = if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') { '已按停止要求中断这一步，剩余修复未执行' } else { [string]$_.Exception.Message }
                $resultByIndex[$si] = @{ Ok = $false; Msg = $failText }
                try { Write-Log ("修复单项失败 $($entry.Name) [$($entry.Code)]: " + $_.Exception.ToString()) } catch { }
            }
            try {
                $script:RepairDone = $resultByIndex.Count
                $overallPct = [int][Math]::Round($script:RepairDone * 100.0 / $checked.Count)
                Set-ProgressPercent $overallPct "$overallPct%"
            } catch { }
        }
    } catch {
        # 批处理层意外: 已有结果保留, 没结果的逐项记失败, 不整批吞掉
        try { Write-Log ("Invoke-SysRepair 批处理层异常(已逐项兜底): " + $_.Exception.ToString()) } catch { }
        for ($fi = 0; $fi -lt $checked.Count; $fi++) {
            if (-not $resultByIndex.ContainsKey($fi)) {
                $resultByIndex[$fi] = @{ Ok = $false; Msg = ('修复流程中断：' + [string]$_.Exception.Message) }
            }
        }
    } finally {
        $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false
        $script:RepairTotal = 0; $script:RepairDone = 0
        try { Set-ScanButtons $true } catch { }
    }
    $stage = '汇总结果'
    try { Clear-SharedCache } catch { }  # v68 修复改变了状态, 清共享缓存让复检读最新
    $okList = New-Object System.Collections.Generic.List[string]
    $failList = New-Object System.Collections.Generic.List[string]
    $guideList = New-Object System.Collections.Generic.List[string]  # v87 打开页面/调起卸载只是引导, 不算修复成功
    for ($ri = 0; $ri -lt $checked.Count; $ri++) {
        $entry = $checked[$ri]
        $res = $null
        try { if ($resultByIndex.ContainsKey($ri)) { $res = $resultByIndex[$ri] } } catch { }
        if ($res -and $res.Ok -and [string]$entry.Code -match '^(OpenUrl:|OpenDeviceMgr$|OpenCleanMgr$|OpenTaskMgr$|UninstallApp:)') {
            $guideList.Add("$($entry.Name)：$($res.Msg)（只是打开/调起，不算修复成功，手动处理完再复检）")
            try { Write-Log "修复引导 $($entry.Name) - $($res.Msg)" } catch { }
        } elseif ($res -and $res.Ok) {
            $okList.Add("$($entry.Name)：$($res.Msg)")
            try { Write-Log "修复成功 $($entry.Name) - $($res.Msg)" } catch { }
            try { $entry.Item.Checked = $false } catch { }
        } else {
            $failMsg = if ($res -and $res.Msg) { [string]$res.Msg } else { '没有返回结果，请复检确认状态。' }
            $failList.Add("$($entry.Name)：$failMsg")
            try { Write-Log "修复失败 $($entry.Name) - $failMsg" } catch { }
        }
    }
    $summary = "修复完成：成功 $($okList.Count) 项，失败 $($failList.Count) 项$(if ($guideList.Count -gt 0) { "，已打开引导 $($guideList.Count) 项（不算修复成功）" })。"
    if ($okList.Count -gt 0) { $summary += "`n`n成功：`n" + ($okList -join "`n") }
    if ($guideList.Count -gt 0) { $summary += "`n`n已打开引导（不算修复成功，手动处理完再复检）：`n" + ($guideList -join "`n") }
    if ($failList.Count -gt 0) { $summary += "`n`n失败：`n" + ($failList -join "`n") }
    # v0.07 MMCSS/摄像头/系统文件这类修不了时, 结果里明说下一步按钮, 弹窗后主动问要不要现在打开(默认否)
    $needSysRepairUpdate = $false
    for ($ni = 0; $ni -lt $checked.Count; $ni++) {
        $nres = $null
        try { if ($resultByIndex.ContainsKey($ni)) { $nres = $resultByIndex[$ni] } } catch { }
        if ((-not $nres -or -not $nres.Ok) -and ([string]$checked[$ni].Code -match '^(FixMmcss|FixCameraDcom|FixSfc)$' -or ([string]$nres.Msg) -match 'mmcss\.dll|FrameServer\.dll|系统文件.*修不了|智能系统文件修复后.*仍缺失')) { $needSysRepairUpdate = $true; break }
    }
    if ($needSysRepairUpdate) { $summary += "`n`n下一步：这类系统文件丢了/修不回，点系统修复页「一键系统修复更新」，走微软就地修复升级补回（保留文件、应用和设置）。" }
    try { $script:RepairDone = $checked.Count; Set-ProgressPercent 100 '100%'; Set-Status "修复总进度 100% · 修复完成：成功 $($okList.Count) 项，失败 $($failList.Count) 项$(if ($guideList.Count -gt 0) { "，引导 $($guideList.Count) 项不算成功" })。" } catch { }
    try { [void](Show-MsgBox @($summary, '修复结果')) }
    catch { try { Write-Log ("修复结果弹窗失败(结果已记日志): " + $_.Exception.Message) } catch { } }
    if ($needSysRepairUpdate) {
        try {
            $goSys = Show-MsgBox @("刚才有系统文件修不回（如 mmcss.dll 缺失）。`n`n要现在打开「一键系统修复更新」吗？它会先讲清保留什么、要下载多久、重启几次，你确认后才打开微软恢复页；没准备好点「否」，之后随时点系统修复页那个按钮。", '系统文件修不回', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
            if ($goSys -eq [System.Windows.Forms.DialogResult]::Yes) { [void](Open-SystemRepairUpdate) }
        } catch { try { Write-Log ("系统修复更新询问失败: " + $_.Exception.Message) } catch { } }
    }
    $stage = '自动复检'
    try {
        $hasSysDetect = $false
        foreach ($cent in $checked) { if ($cent.Type -eq '系统检测') { $hasSysDetect = $true; break } }
        if ($hasSysDetect) {
            try { Set-Status '修复完成，正在复检刷新状态……' } catch { }
            $recheckCat = if ($script:SysScanCat) { $script:SysScanCat } else { 'All' }
            Start-BackgroundScan "Scan-System '$recheckCat'" $null
        } else {
            try { Set-Status '修复完成。重新扫描对应页面可看最新状态。' } catch { }  # v62 非检测修复不跳页
        }
    } catch {
        # v81 复检启动失败不误报修复失败
        try { Write-Log ("修复后自动复检启动失败: " + $_.Exception.ToString()) } catch { }
        try { Set-Status '修复完成。自动复检没启动，手动点全面检测看最新状态。' } catch { }
    }
  } catch {
    try { Write-Log ("Invoke-SysRepair 异常已兜底(阶段=$stage): " + $_.Exception.ToString()) } catch { }
    $script:BusyDestructive = $false
    try { Set-ScanButtons $true } catch { }
    $shortMsg = [string]$_.Exception.Message
    if ($shortMsg.Length -gt 120) { $shortMsg = $shortMsg.Substring(0, 120) }
    try { Set-Status "修复在「$stage」时出错：$shortMsg（已记日志，勾选项还在，可重试）" } catch { }
  }
}


$btnOneClick.Add_Click({
    Start-BackgroundScan 'Scan-Cache' {
        $safe = New-Object System.Collections.ArrayList  # v84 ArrayList 逐项 Add, 禁 @($list.CheckedItems|Where) 混类型转换; v53 一键绝不碰残留/注册表/高危缓存/检测行
        for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) { $cit = $list.CheckedItems[$cn]; if ($cit.Tag -and $cit.Tag.Type -eq '缓存垃圾' -and $cit.Tag.Level -eq 0 -and -not $cit.Tag.HighRisk -and $cit.Tag.Action -in @('CacheFolder','CacheFiles')) { [void]$safe.Add($cit) } }
        if ($safe.Count -eq 0) {
            Set-Status '没扫到可安全清理的缓存，电脑已经很干净啦。'
            return
        }
        foreach ($i in $list.Items) { $i.Checked = ($i.Tag.Type -eq '缓存垃圾' -and $safe.Contains($i)) }
        Clean-Selected
    }
})
$btnScanAll.Add_Click({ Start-BackgroundScan 'Scan-Cache; Scan-Residue; Scan-Deep' $null })
$btnAll.Add_Click({
    # 全选只勾安全缓存(绿色建议删且非高危)。残留/注册表/驱动/服务/数据目录等推测与高危项永不参与全选, 只能逐项手动勾。
    $safeCount = 0
    foreach ($i in $list.Items) {
        $isSafe = ($i.Tag.Type -in @('缓存垃圾','推荐清理') -and $i.Tag.Level -eq 0 -and -not $i.Tag.HighRisk -and $i.Tag.Action -in @('CacheFolder','CacheFiles'))
        $i.Checked = $isSafe
        if ($isSafe) { $safeCount++ }
    }
    Set-Status "已全选安全项 $safeCount 项。残留/注册表/驱动/服务/数据目录等高危推测项未勾，需要请逐项看路径手动勾。"
})
$btnNone.Add_Click({ foreach ($i in $list.Items) { $i.Checked = $false } })
$btnDeep.Add_Click({ Start-BackgroundScan 'Scan-Deep' $null })
$btnCancel.Add_Click({
    # v0.08 取消随时可点: 扫描/检测/清理/修复/全部自动更新/自更新下载都走这里
    if ((Test-AnyScan) -and $script:SharedState.Cancel) {
        Stop-AllScansForce
        return
    }
    $script:CancelScan = $true; $script:SharedState.Cancel = $true
    $btnCancel.Text = '正在停止…'
    if (Test-AnyScan) {
        Set-Status "正在停止全部 $($script:ScanJobs.Count) 个扫描……3 秒没停会自动强制停止，也可以再点一次立刻强制停止。"
        $script:CancelForceTimer = New-Object System.Windows.Forms.Timer
        $script:CancelForceTimer.Interval = 3000
        $script:CancelForceTimer.Add_Tick({
            try { $script:CancelForceTimer.Stop(); $script:CancelForceTimer.Dispose() } catch { }
            if ((Test-AnyScan) -and $script:SharedState.Cancel) { Stop-AllScansForce }
        })
        $script:CancelForceTimer.Start()
    } elseif ($script:UpdateBusy) {
        Set-Status '正在停止升级下载……已下载的部分不会替换，旧版不动。'
    } else {
        Set-Status '正在停止……当前这一步会尽快停，剩余不再执行（Windows 系统/驱动更新装完当前项停后续，不强杀）。'
    }
})
$btnCleanMgr.Add_Click({ Run-CleanMgr })
$btnReport.Add_Click({
    $report = Join-Path ([Environment]::GetFolderPath('Desktop')) ('XiaoyuCleaner-report-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt')
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add('类型`t建议`t名称/路径`t大小`t说明')
    foreach ($i in $list.Items) {
        $lines.Add("$($i.SubItems[0].Text)`t$($i.SubItems[1].Text)`t$($i.SubItems[2].Text)`t$($i.SubItems[3].Text)`t$($i.SubItems[4].Text)")
    }
    Set-Content -LiteralPath $report -Value $lines -Encoding UTF8
    Set-Status "报告已导出到桌面 $(Split-Path $report -Leaf)，共 $($list.Items.Count) 项。报告含本机完整路径，外发前先脱敏。"
    Start-Process notepad.exe -ArgumentList ('"' + $report + '"')
})
$btnExportLog.Add_Click({
    # v82 导出日志到桌面: 先记一条再复制, 轮转的 .old 一并带上, 打开记事本方便发给小鱼排查
    try {
        try { Write-Log '用户导出日志' } catch { }
        $desktop = [Environment]::GetFolderPath('Desktop')
        $dest = Join-Path $desktop ('XiaoyuCleaner-log-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.txt')
        if (Test-Path -LiteralPath $script:LogFile) {
            Copy-Item -LiteralPath $script:LogFile -Destination $dest -Force -Confirm:$false -ErrorAction Stop
        } else {
            Set-Content -LiteralPath $dest -Value '暂无日志。' -Encoding UTF8
        }
        if (Test-Path -LiteralPath ($script:LogFile + '.old')) {
            try { Copy-Item -LiteralPath ($script:LogFile + '.old') -Destination ($dest -replace '\.txt$', '-old.txt') -Force -Confirm:$false -ErrorAction Stop } catch { }
        }
        Set-Status "日志已导出到桌面 $(Split-Path $dest -Leaf)，发给小鱼排查。日志含本机路径，外发前先脱敏。"
        Start-Process notepad.exe -ArgumentList ('"' + $dest + '"')
    } catch {
        try { Set-Status "导出日志失败：$($_.Exception.Message)" } catch { }
    }
})
$btnIgnore.Add_Click({
    $toIgnore = New-Object System.Collections.ArrayList
    for ($cn = 0; $cn -lt $list.CheckedItems.Count; $cn++) { $cit = $list.CheckedItems[$cn]; if ($cit.Tag -and $cit.Tag.Path) { [void]$toIgnore.Add($cit) } }
    if ($toIgnore.Count -eq 0) { Set-Status '先勾选要忽略的项目，再点这个按钮。'; return }
    foreach ($i in $toIgnore) {
        if (-not $script:IgnorePaths.ContainsKey($i.Tag.Path.ToLowerInvariant())) {
            Add-Content -LiteralPath $script:IgnoreFile -Value $i.Tag.Path -Encoding UTF8
        }
        $script:IgnorePaths[$i.Tag.Path.ToLowerInvariant()] = $true
    }
    for ($idx = $list.Items.Count - 1; $idx -ge 0; $idx--) {
        if ($list.Items[$idx].Checked -and $list.Items[$idx].Tag.Path) { $list.Items.RemoveAt($idx) }
    }
    Update-EmptyHint
    Set-Status "已忽略 $($toIgnore.Count) 项，以后扫描不再报它们。"
})
$btnRestore.Add_Click({
    if (-not (Test-IsAdmin)) {
        [void](Show-MsgBox @('创建还原点需要管理员权限，请先点「管理员重启」。', '小鱼电脑清理'))
        return
    }
    Set-Status '正在创建系统还原点……'
    try {
        Enable-ComputerRestore -Drive $env:SystemDrive -Confirm:$false -ErrorAction SilentlyContinue
        Invoke-CheckpointWithPump 'XiaoyuCleaner 手动创建'
        Set-Status '系统还原点创建完成。'
    } catch {
        Set-Status "还原点创建失败：$($_.Exception.Message)"
    }
})
$btnCache.Add_Click({ Start-BackgroundScan 'Scan-Cache' $null })
$btnResidue.Add_Click({ Start-BackgroundScan 'Scan-Residue' $null })
$btnSystemCheck.Add_Click({ Set-RepairTab 'All'; Start-BackgroundScan "Scan-System 'All'" $null })
$btnClean.Add_Click({ Clean-Selected })
$btnRepair.Add_Click({ Invoke-SysRepair })
$btnOneClickRepair.Add_Click({ Invoke-OneClickRepair })
$btnSysRepairUpdate.Add_Click({ [void](Open-SystemRepairUpdate) })  # v0.07 带确认打开恢复页, 默认否
$btnAllUpdate.Add_Click({ Invoke-AllAutoUpdate })  # v0.08 全部程序内自动更新
$btnHomeAllUpdate.Add_Click({ Invoke-AllAutoUpdate })  # v0.08 首页同入口
foreach ($rb2 in @($btnRepair2,$btnRepair3,$btnRepair4,$btnRepair5)) { $rb2.Add_Click({ Invoke-SysRepair }) }
foreach ($cb2 in @($btnClean2,$btnClean3,$btnClean4)) { $cb2.Add_Click({ Clean-Selected }) }
$btnSystemCheck2.Add_Click({ Set-RepairTab 'All'; Start-BackgroundScan "Scan-System 'All'" $null })
$btnStartup.Add_Click({ Start-BackgroundScan 'Scan-Startup' $null })
$btnPrivacy.Add_Click({ Start-BackgroundScan 'Scan-Privacy' $null })
$btnBigFiles.Add_Click({ Start-BackgroundScan 'Scan-BigFiles' $null })
$btnSoftware.Add_Click({ Start-BackgroundScan 'Scan-Software' $null })
$btnDup.Add_Click({ Start-BackgroundScan 'Scan-Duplicates' $null })
$btnEmpty.Add_Click({ Start-BackgroundScan 'Scan-Empty' $null })
$btnDiskMap.Add_Click({ Start-BackgroundScan 'Scan-DiskMap' $null })
$btnMem.Add_Click({ Start-BackgroundScan 'Scan-Memory' $null })
$btnBattery.Add_Click({ Start-BackgroundScan 'Scan-Battery' $null })
$btnCtxMenu.Add_Click({ Start-BackgroundScan 'Scan-ContextMenu' $null })
$btnTasks.Add_Click({ Start-BackgroundScan 'Scan-Tasks' $null })
$btnPrivacyHard.Add_Click({ Start-BackgroundScan 'Scan-PrivacyHardening' $null })
$btnComponents.Add_Click({ Invoke-ComponentCleanup })
$btnDriverPkg.Add_Click({ Start-BackgroundScan 'Scan-DriverPackages' $null })
$btnAppx.Add_Click({ Start-BackgroundScan 'Scan-Appx' $null })
$btnHosts.Add_Click({ Start-BackgroundScan 'Scan-Hosts' $null })
$btnPower.Add_Click({ Start-BackgroundScan 'Scan-PowerPlans' $null })
$btnDiskClean.Add_Click({ Start-BackgroundScan 'Scan-DiskClean' $null })
$btnGameMove.Add_Click({ Start-BackgroundScan 'Scan-GameMove' $null })
$btnSoftMove.Add_Click({ Start-BackgroundScan 'Scan-SoftwareMove' $null })
$btnFragment.Add_Click({ Start-BackgroundScan 'Scan-Fragment' $null })
$btnBigDup.Add_Click({ Start-BackgroundScan 'Scan-BigDupSpecial' $null })
$btnWeQq.Add_Click({ Start-BackgroundScan 'Scan-WeChatQq' $null })
$btnCleanDisk.Add_Click({ Clean-Selected })
$btnRepairDisk.Add_Click({ Invoke-SysRepair })
$btnDiskAll.Add_Click({
    $safeCount = 0
    foreach ($i in $list.Items) {
        $isSafe = ($i.Tag.Type -in @('缓存垃圾','推荐清理') -and $i.Tag.Level -eq 0 -and -not $i.Tag.HighRisk -and $i.Tag.Action -in @('CacheFolder','CacheFiles'))
        $i.Checked = $isSafe
        if ($isSafe) { $safeCount++ }
    }
    Set-Status "已全选安全项 $safeCount 项。需确认/搬家/卸载等逐项手动勾。"
})
$btnHardware.Add_Click({ Start-BackgroundScan 'Scan-Hardware' $null })
$btnDriverBak.Add_Click({ Start-BackgroundScan 'Scan-DriverBackup' $null })
$btnGameBoost.Add_Click({ Start-BackgroundScan 'Scan-GameBoost' $null })
$btnDefender.Add_Click({ Start-BackgroundScan 'Scan-Defender' $null })
$btnNetwork.Add_Click({ Start-BackgroundScan 'Scan-Network' $null })
$btnBsod.Add_Click({ Start-BackgroundScan 'Scan-Bsod' $null })
$btnEye.Add_Click({ Start-BackgroundScan 'Scan-EyeCare' $null })
$btnFirmware.Add_Click({ Start-BackgroundScan 'Scan-Firmware' $null })
$btnRepairMon.Add_Click({ Invoke-SysRepair })
$btnBigFilter.Add_Click({ Start-BackgroundScan 'Scan-BigFilesByType' $null })
$btnUpdates.Add_Click({ Start-BackgroundScan 'Scan-InstalledUpdates' $null })
$btnNetFix.Add_Click({ Start-BackgroundScan 'Scan-NetworkFix' $null })

# v89 工具箱深挖功能(联想/微软管家同类, 只做安全可逆的)
$btnTaskbarFix.Add_Click({
    $r = Show-MsgBox @('任务栏修复会重启资源管理器（任务栏和桌面图标会闪一下，打开的文件夹窗口会关），不删文件。确定吗？','任务栏修复',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    try {
        Stop-Process -Name explorer -Force -Confirm:$false -ErrorAction Stop
        Start-Sleep -Milliseconds 800
        if (-not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Process explorer.exe }
        Set-Status '任务栏已修复：资源管理器已重启。还异常就注销重新登录一次。'
        Write-Log '任务栏修复: 重启explorer'
    } catch { Set-Status "任务栏修复没成：$($_.Exception.Message)" }
})
$script:FloatBallForm = $null
$btnFloatBall.Add_Click({
    try {
        if ($script:FloatBallForm -and -not $script:FloatBallForm.IsDisposed) { $script:FloatBallForm.Close(); $script:FloatBallForm = $null; Set-Status '桌面悬浮球已关。'; return }
        $fb = New-Object System.Windows.Forms.Form
        $fb.Text = '小鱼悬浮球'; $fb.Size = New-Object System.Drawing.Size(150,64); $fb.FormBorderStyle = 'None'
        $fb.TopMost = $true; $fb.ShowInTaskbar = $false; $fb.BackColor = [System.Drawing.Color]::FromArgb(23,32,51)
        $wa = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
        $fb.Location = New-Object System.Drawing.Point(($wa.Right-166), ($wa.Bottom-80))
        $lbl = New-Object System.Windows.Forms.Label
        $lbl.Dock = 'Fill'; $lbl.TextAlign = 'MiddleCenter'; $lbl.ForeColor = [System.Drawing.Color]::White
        $lbl.Font = New-Object System.Drawing.Font('Microsoft YaHei UI',11,[System.Drawing.FontStyle]::Bold)
        $lbl.Text = '小鱼'
        $fb.Controls.Add($lbl)
        $script:FloatBallLabel = $lbl
        $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 2000
        $timer.Add_Tick({
            try {
                $os = Get-CimInstance Win32_OperatingSystem -Property TotalVisibleMemorySize,FreePhysicalMemory -ErrorAction Stop
                $used = [Math]::Round(100 * (1 - $os.FreePhysicalMemory / $os.TotalVisibleMemorySize))
                $script:FloatBallLabel.Text = "内存 $used%`n双击关"
            } catch { }
        })
        $fb.Add_FormClosed({ try { $timer.Stop(); $timer.Dispose() } catch { } })
        $lbl.Add_DoubleClick({ $fb.Close() })
        $script:FloatBallForm = $fb
        $fb.Show(); $timer.Start()
        Set-Status '桌面悬浮球已开（右下角显示内存占用，双击关，再点按钮也关）。'
    } catch { Set-Status "悬浮球打开失败：$($_.Exception.Message)" }
})
$btnPopupList.Add_Click({
    # 火绒/微软管家弹窗拦截同类弱版: 列常见弹窗推广进程, 只提示不自动杀, 主人勾选走进程管理
    Show-Page 'Toolbox'
    $list.Items.Clear(); $script:SeenRows.Clear()
    $known = @('pop','popup','adware','promo','push','notify','弹窗','推广')
    $hits = 0
    foreach ($proc in (Get-Process -ErrorAction SilentlyContinue)) {
        $n = [string]$proc.ProcessName
        foreach ($k in $known) {
            if ($n.ToLower().Contains($k)) {
                Add-Row '弹窗嫌疑' "$n (PID $($proc.Id))" '' 0 '名字带弹窗/推广特征，只提示不自动结束；确认是广告弹窗再去任务管理器结束，并在软件设置里关推广。' $false 'None' ''
                $hits++; break
            }
        }
    }
    if ($hits -eq 0) { Add-Row '弹窗拦截' '没发现名字带弹窗/推广特征的进程' '' 0 '常见弹窗软件会在名字里带 pop/push/promo 等字样；没查到不等于没弹窗，右下角弹窗出现时记下软件名再来查。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint
    Set-Status "弹窗拦截清单查完：$hits 个嫌疑进程（只提示，没动任何进程）。"
})


# v90 深挖功能(360/腾讯/火绒/联想同类, 只做安全可逆, 改系统必确认)
$btnDnsBest.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    Set-Status '正在测 DNS 速度……'; Pump-UI
    $cands = @(@('阿里 223.5.5.5','223.5.5.5'),@('腾讯 119.29.29.29','119.29.29.29'),@('114 114.114.114.114','114.114.114.114'),@('Cloudflare 1.1.1.1','1.1.1.1'))
    $results = New-Object System.Collections.ArrayList
    foreach ($c in $cands) {
        $ms = -1
        try { $p = Test-Connection -ComputerName $c[1] -Count 2 -ErrorAction Stop; $ms = [int](($p | Measure-Object ResponseTime -Average).Average) } catch { }
        [void]$results.Add(@{ Name=$c[0]; Ip=$c[1]; Ms=$ms })
        Add-Row 'DNS优选' $c[0] '' 0 $(if ($ms -ge 0) { "平均延迟 ${ms}ms" } else { 'ping 不通（可能禁 ping，不等于 DNS 不能用）' }) $false 'None' ''
    }
    Sort-Rows; Update-EmptyHint
    $best = $null; foreach ($r in $results) { if ($r.Ms -ge 0 -and (-not $best -or $r.Ms -lt $best.Ms)) { $best = $r } }
    if (-not $best) { Set-Status 'DNS 全 ping 不通，没改任何设置。网络本身可能有问题，先用断网修复。'; return }
    if (-not (Test-IsAdmin)) { Set-Status "最快是 $($best.Name)（$($best.Ms)ms）。改 DNS 要管理员，先点「管理员重启」再来测。"; return }
    $r2 = Show-MsgBox @("最快 DNS：$($best.Name)，平均 $($best.Ms)ms。`n把当前上网网卡的 DNS 改成它吗？旧值会记进日志，可在断网修复里恢复自动。",'DNS优选',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r2 -ne 'Yes') { Set-Status '没改 DNS。'; return }
    try {
        $ad = Get-NetAdapter -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' } | Select-Object -First 1
        $old = (Get-DnsClientServerAddress -InterfaceIndex $ad.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue).ServerAddresses -join ','
        Set-DnsClientServerAddress -InterfaceIndex $ad.ifIndex -ServerAddresses @($best.Ip,'223.6.6.6') -ErrorAction Stop
        Clear-DnsClientCache -ErrorAction SilentlyContinue
        Write-Log "DNS优选: 网卡=$($ad.Name) 旧=$old 新=$($best.Ip)"
        Set-Status "DNS 已改成 $($best.Name)（旧值 $old 已记日志）。"
    } catch { Set-Status "改 DNS 没成：$($_.Exception.Message)" }
})
$btnTraffic.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try {
        foreach ($ad in @(Get-NetAdapterStatistics -ErrorAction Stop)) {
            Add-Row '流量监控' ([string]$ad.Name) '' ([long]$ad.ReceivedBytes) "开机以来接收 $(Format-Size ([long]$ad.ReceivedBytes))，发送 $(Format-Size ([long]$ad.SentBytes))" $false 'None' ''
        }
    } catch { }
    $conn = @{}
    try { foreach ($c in @(Get-NetTCPConnection -State Established -ErrorAction Stop)) { $k=[int]$c.OwningProcess; $conn[$k]=1+$(if($conn.ContainsKey($k)){$conn[$k]}else{0}) } } catch { }
    $shown=0
    foreach ($k in ($conn.Keys | Sort-Object { -$conn[$_] })) {
        if ($shown -ge 15) { break }
        $pn='未知'; try { $pn=(Get-Process -Id $k -ErrorAction Stop).ProcessName } catch { }
        Add-Row '联网进程' "$pn (PID $k)" '' 0 "已建立连接 $($conn[$k]) 条，只看不动；不认识的进程再去弹窗/进程管理查" $false 'None' ''
        $shown++
    }
    if ($list.Items.Count -eq 0) { Add-Row '流量监控' '没查到网卡流量' '' 0 '可能网卡驱动不支持统计。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '流量监控查完（只看，没动任何进程）。'
})
$btnBadLnk.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    $dirs = @([Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('CommonDesktopDirectory'),[Environment]::GetFolderPath('StartMenu'),[Environment]::GetFolderPath('CommonStartMenu'))
    $shell = New-Object -ComObject WScript.Shell
    $bad = New-Object System.Collections.ArrayList
    foreach ($d in $dirs) {
        if (-not $d -or -not (Test-Path -LiteralPath $d)) { continue }
        foreach ($f in @(Get-ChildItem -LiteralPath $d -Filter '*.lnk' -Recurse -Force -ErrorAction SilentlyContinue)) {
            try {
                $target = [string]$shell.CreateShortcut($f.FullName).TargetPath
                if ($target -and -not (Test-Path -LiteralPath $target)) {
                    [void]$bad.Add($f.FullName)
                    Add-Row '无效快捷方式' $f.Name $f.FullName ([long]$f.Length) "目标不存在：$target" $false 'None' ''
                }
            } catch { }
        }
    }
    Sort-Rows; Update-EmptyHint
    if ($bad.Count -eq 0) { Set-Status '桌面和开始菜单没有无效快捷方式。'; return }
    $r = Show-MsgBox @("找到 $($bad.Count) 个无效快捷方式（目标已不存在）。删掉它们吗？删前会备份到隔离区，可恢复。",'无效快捷方式',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { Set-Status "找到 $($bad.Count) 个无效快捷方式，没删。"; return }
    $bak = Join-Path $script:QuarantineRoot ('badlnk-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $done=0
    foreach ($p in $bad) { try { New-Item -ItemType Directory -Path $bak -Force | Out-Null; Copy-Item -LiteralPath $p -Destination $bak -Force -ErrorAction Stop; Remove-Item -LiteralPath $p -Force -Confirm:$false -ErrorAction Stop; $done++ } catch { } }
    Write-Log "无效快捷方式删除 $done/$($bad.Count) 备份=$bak"
    Set-Status "已删 $done 个无效快捷方式，备份在隔离区。"
})
$btnShred.Add_Click({
    $dlg = New-Object System.Windows.Forms.OpenFileDialog
    $dlg.Title = '选要粉碎的文件（覆写后删除，不可恢复）'
    Restore-MainWindow; if ($dlg.ShowDialog($form) -ne 'OK') { return }
    $p = $dlg.FileName
    if ((Test-ProtectedPath $p) -or (Test-DangerousPath $p)) { [void](Show-MsgBox @('这是系统受保护路径，已拒绝粉碎。','文件粉碎')); return }
    $fi = Get-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue
    if (-not $fi -or $fi.PSIsContainer) { Set-Status '没选到文件。'; return }
    if ($fi.Length -gt 2GB) { [void](Show-MsgBox @('文件超过 2GB，粉碎太慢，已拒绝。先确认是不是选错了。','文件粉碎')); return }
    $r = Show-MsgBox @("粉碎这个文件？`n$p`n大小 $(Format-Size ([long]$fi.Length))`n`n会先随机覆写再删除，不可恢复，也不在隔离区。",'文件粉碎',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Warning,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    try {
        $fs = [IO.File]::Open($p,'Open','Write','None')
        try {
            $buf = New-Object byte[] 1048576; $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
            $left = [long]$fi.Length
            while ($left -gt 0) { $n=[int][Math]::Min($buf.Length,$left); $rng.GetBytes($buf); $fs.Write($buf,0,$n); $left-=$n }
            $fs.Flush($true); $fs.SetLength(0)
        } finally { $fs.Dispose() }
        Remove-Item -LiteralPath $p -Force -Confirm:$false -ErrorAction Stop
        Write-Log "文件粉碎: $p"
        Set-Status '文件已粉碎删除。'
    } catch { Set-Status "粉碎没成（文件可能被占用）：$($_.Exception.Message)" }
})
$btnHwReport.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try { $cs=Get-CimInstance Win32_ComputerSystem; Add-Row '硬件报告' "$($cs.Manufacturer) $($cs.Model)" '' ([long]$cs.TotalPhysicalMemory) "内存 $(Format-Size ([long]$cs.TotalPhysicalMemory))" $false 'None' '' } catch { }
    try { foreach($c in @(Get-CimInstance Win32_Processor)){ Add-Row '硬件报告' ([string]$c.Name) '' 0 "$($c.NumberOfCores) 核 $($c.NumberOfLogicalProcessors) 线程" $false 'None' '' } } catch { }
    try { foreach($g in @(Get-CimInstance Win32_VideoController)){ Add-Row '硬件报告' ([string]$g.Name) '' ([long]$g.AdapterRAM) "驱动 $($g.DriverVersion)" $false 'None' '' } } catch { }
    try { foreach($d in @(Get-CimInstance Win32_DiskDrive)){ Add-Row '硬件报告' ([string]$d.Model) '' ([long]$d.Size) "接口 $($d.InterfaceType)，状态 $($d.Status)" $false 'None' '' } } catch { }
    try { $b=Get-CimInstance Win32_BIOS; Add-Row '硬件报告' "BIOS $($b.SMBIOSBIOSVersion)" '' 0 "发布 $($b.ReleaseDate)" $false 'None' '' } catch { }
    try { foreach($bt in @(Get-CimInstance Win32_Battery)){ Add-Row '硬件报告' ([string]$bt.Name) '' 0 "电量 $($bt.EstimatedChargeRemaining)%，状态 $($bt.Status)" $false 'None' '' } } catch { }
    if ($list.Items.Count -eq 0) { Add-Row '硬件报告' '没查到硬件信息' '' 0 'WMI 可能异常，去系统修复查。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '硬件报告查完（只读）。'
})


# v91 挖空功能(只读优先, 改系统必确认默认否)
$btnSoftUpdate.Add_Click({ Invoke-AllAutoUpdate })  # v0.08 不再只列清单, 程序内自动更新
$btnSchedClean.Add_Click({
    $exists = $null; try { $exists = Get-ScheduledTask -TaskName 'XiaoyuCleanerWeekly' -ErrorAction Stop } catch { }
    if ($exists) {
        $r=Show-MsgBox @('每周定时打开已开启。关掉它吗？','定时打开',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
        if ($r -eq 'Yes') { try { Unregister-ScheduledTask -TaskName 'XiaoyuCleanerWeekly' -Confirm:$false -ErrorAction Stop; Set-Status '定时打开已关。' } catch { Set-Status "关定时打开没成：$($_.Exception.Message)" } }
        return
    }
    $r=Show-MsgBox @('开启每周日凌晨3点自动打开小鱼清理吗？只打开不自动删，删什么仍由你勾选确认。','定时打开',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    try {
        $bat = $env:XIAOYU_BAT; if (-not $bat) { $bat = Join-Path $env:USERPROFILE 'Desktop\XiaoyuCleaner.bat' }
        $act = New-ScheduledTaskAction -Execute $bat
        $trg = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At '03:00'
        Register-ScheduledTask -TaskName 'XiaoyuCleanerWeekly' -Action $act -Trigger $trg -Description '小鱼清理每周提醒打开（不自动删）' -Force -ErrorAction Stop | Out-Null
        Write-Log '定时打开已开启(只打开不自动删)'; Set-Status '定时打开已开：每周日凌晨3点打开小鱼清理，不自动删任何东西。再点本按钮可关。'
    } catch { Set-Status "开定时打开没成：$($_.Exception.Message)" }
})
$btnBootLog.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try { $os=Get-CimInstance Win32_OperatingSystem; Add-Row '开机记录' "上次开机 $($os.LastBootUpTime)" '' 0 "已运行 $([Math]::Round(((Get-Date)-$os.LastBootUpTime).TotalHours,1)) 小时" $false 'None' '' } catch { }
    try { foreach ($e in @(Get-WinEvent -FilterHashtable @{LogName='System';Id=6005,6006,6008} -MaxEvents 15 -ErrorAction Stop)) { Add-Row '开机记录' "$($e.TimeCreated)" '' 0 $(if($e.Id -eq 6005){'开机'}elseif($e.Id -eq 6006){'正常关机'}else{'异常关机'}) $false 'None' '' } } catch { }
    if ($list.Items.Count -eq 0) { Add-Row '开机记录' '没查到开机记录' '' 0 '事件日志可能被清过。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '开机记录查完（只读，不上传不排名）。'
})
$btnPermList.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    foreach ($cap in @('webcam','microphone','location')) {
        $base = "HKCU:\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\$cap"
        try { foreach ($k in @(Get-ChildItem $base -ErrorAction Stop)) { $v=(Get-ItemProperty $k.PSPath -ErrorAction SilentlyContinue).Value; Add-Row '权限清单' "$cap : $($k.PSChildName)" '' 0 "状态 $v，去系统隐私设置可关" $false 'None' '' } } catch { }
    }
    try { $fw=Get-NetFirewallProfile -ErrorAction Stop; foreach($f in $fw){ Add-Row '安全状态' "防火墙 $($f.Name)" '' 0 "启用=$($f.Enabled)" $false 'None' '' } } catch { }
    if ($list.Items.Count -eq 0) { Add-Row '权限清单' '没查到权限记录' '' 0 '去系统隐私设置看摄像头/麦克风。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '权限清单查完（只读）。'
})
$btnNetDiag.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear(); Set-Status '正在网络诊断……'; Pump-UI
    try { $cfg=Get-NetIPConfiguration -ErrorAction Stop | Where-Object {$_.IPv4DefaultGateway} | Select-Object -First 1
        Add-Row '网络诊断' "网卡 $($cfg.InterfaceAlias)" '' 0 "IP $($cfg.IPv4Address.IPAddress) 网关 $($cfg.IPv4DefaultGateway.NextHop) DNS $($cfg.DNSServer.ServerAddresses -join ',')" $false 'None' ''
        foreach ($t in @($cfg.IPv4DefaultGateway.NextHop,'223.5.5.5','1.1.1.1')) { $ms=-1; try{$p=Test-Connection $t -Count 2 -ErrorAction Stop; $ms=[int](($p|Measure-Object ResponseTime -Average).Average)}catch{}; Add-Row '网络诊断' "ping $t" '' 0 $(if($ms -ge 0){"平均 ${ms}ms"}else{'不通'}) $false 'None' '' }
    } catch { Add-Row '网络诊断' '没查到上网网卡' '' 0 '先查网线/WiFi，再用断网修复。' $false 'None' '' }
    try { $wifi = & netsh wlan show interfaces 2>$null | Out-String; if ($wifi -match 'SSID') { Add-Row 'WiFi' (($wifi -split "`n" | Where-Object {$_ -match 'SSID|Signal|信号|Authentication|身份验证'}) -join ' ') '' 0 '开放无密码WiFi别连重要账号' $false 'None' '' } } catch { }
    Sort-Rows; Update-EmptyHint; Set-Status '网络诊断查完（只读）。'
})
$btnUsbEject.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    $vols=@(); try { $vols=@(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=2' -ErrorAction Stop) } catch { }
    foreach ($v in $vols) { Add-Row 'U盘' "$($v.DeviceID) $($v.VolumeName)" '' ([long]$v.Size) "可用 $(Format-Size ([long]$v.FreeSpace))" $false 'None' '' }
    Sort-Rows; Update-EmptyHint
    if ($vols.Count -eq 0) { Set-Status '没插U盘/移动盘。'; return }
    $r=Show-MsgBox @("安全弹出 $($vols[0].DeviceID) 吗？有文件正在拷贝会失败，先关掉占用它的窗口。",'U盘弹出',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    try { $shell=New-Object -ComObject Shell.Application; $shell.Namespace(17).ParseName($vols[0].DeviceID).InvokeVerb('Eject'); Set-Status '已请求安全弹出，等系统提示再拔。' } catch { Set-Status "弹出没成：$($_.Exception.Message)" }
})
$btnPwdGen.Add_Click({
    $chars='ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789!@#$%^&*'
    $rng=[Security.Cryptography.RandomNumberGenerator]::Create(); $bytes=New-Object byte[] 20; $rng.GetBytes($bytes)
    $pwd=-join ($bytes | ForEach-Object { $chars[$_ % $chars.Length] })
    try { [System.Windows.Forms.Clipboard]::SetText($pwd) } catch { }
    [void](Show-MsgBox @("生成的20位强密码已复制到剪贴板（不保存不联网）：`n`n$pwd`n`n粘贴到密码管理器后记得清剪贴板。",'密码生成'))
    Set-Status '强密码已生成并复制（本地生成，没保存）。'
})
$btnTimeline.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try { foreach ($e in @(Get-WinEvent -FilterHashtable @{LogName='System';Id=6005,6006,6008,41,1074} -MaxEvents 30 -ErrorAction Stop)) { Add-Row '活动时间线' "$($e.TimeCreated)" '' 0 "事件$($e.Id)：$(($e.Message -split "`n")[0])" $false 'None' '' } } catch { }
    if ($list.Items.Count -eq 0) { Add-Row '活动时间线' '没查到记录' '' 0 '事件日志可能被清。' $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '活动时间线查完（只读，查异常关机看41/6008）。'
})
$btnDiskRepair.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try { foreach ($d in @(Get-PhysicalDisk -ErrorAction Stop)) { Add-Row '磁盘健康' ([string]$d.FriendlyName) '' ([long]$d.Size) "健康 $($d.HealthStatus) 介质 $($d.MediaType)" $false 'None' '' } } catch { }
    Sort-Rows; Update-EmptyHint
    $r=Show-MsgBox @('对C盘跑只读磁盘检查（chkdsk，不修复不重启，可能几分钟）吗？','磁盘修复',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { Set-Status '磁盘健康列完，没跑检查。'; return }
    Set-Status '正在只读检查C盘……'; Pump-UI
    try { $out=& chkdsk C: 2>&1 | Out-String; $tail=(($out -split "`n") | Select-Object -Last 6) -join ' '; Add-Row '磁盘修复' 'chkdsk C: 结果' '' 0 $tail $false 'None' ''; Write-Log "chkdsk只读: $tail" } catch { Add-Row '磁盘修复' '检查没成' '' 0 $_.Exception.Message $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status '磁盘只读检查完（没修复，要修复需管理员安排重启时修）。'
})
$btnSysSwitches.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    $adv='HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
    try { $p=Get-ItemProperty $adv -ErrorAction Stop
        Add-Row '系统开关' '显示文件扩展名' '' 0 "当前 HideFileExt=$($p.HideFileExt)（0=显示）" $false 'None' ''
        Add-Row '系统开关' '显示隐藏文件' '' 0 "当前 Hidden=$($p.Hidden)（1=显示）" $false 'None' ''
    } catch { }
    Add-Row '系统开关' '存储感知/截图/录音/计算器' '' 0 '点确定打开系统设置存储页；截图Win+Shift+S、录音机和计算器在开始菜单' $false 'None' ''
    Sort-Rows; Update-EmptyHint
    $r=Show-MsgBox @('把文件扩展名显示出来吗？（防把.exe看成图片，可逆，在资源管理器选项里能改回）','系统开关',[System.Windows.Forms.MessageBoxButtons]::YesNo,[System.Windows.Forms.MessageBoxIcon]::Question,[System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -eq 'Yes') { try { Set-ItemProperty $adv -Name HideFileExt -Value 0 -ErrorAction Stop; Write-Log '系统开关: 显示扩展名'; Set-Status '已显示文件扩展名，重启资源管理器或重开文件夹生效。' } catch { Set-Status "改开关没成：$($_.Exception.Message)" } }
    else { Set-Status '系统开关列完，没改。' }
})

$btnHomeBoost.Add_Click({ Show-Page 'Toolbox'; Start-BackgroundScan 'Scan-Memory' $null })
$btnHomeUpdates.Add_Click({ Show-Page 'Toolbox'; Start-BackgroundScan 'Scan-InstalledUpdates' $null })
$btnHomeBig.Add_Click({ Show-Page 'Big'; Start-BackgroundScan 'Scan-BigFilesByType' $null })
$btnHomeNet.Add_Click({ Show-Page 'Toolbox'; Start-BackgroundScan 'Scan-NetworkFix' $null })
$btnQuarantine.Add_Click({
    if (-not (Test-Path -LiteralPath $script:QuarantineRoot)) {
        New-Item -ItemType Directory -Path $script:QuarantineRoot -Force | Out-Null
    }
    Start-Process explorer.exe -ArgumentList ('"' + $script:QuarantineRoot + '"')
})

$btnEmptyQ.Add_Click({
    if (-not (Test-Path -LiteralPath $script:QuarantineRoot)) {
        Set-Status '隔离区是空的，没有待彻底删除的残留。'
        return
    }
    $qSize = Get-PathSize $script:QuarantineRoot $null -NoCache
    if ($qSize -le 0) {
        Set-Status '隔离区是空的，没有待彻底删除的残留。'
        return
    }
    if (-not (Test-QuarantineSafe)) { [void](Show-MsgBox @('隔离区根目录是链接或不可信，已拒绝清空（防删到链接指向的资料）。请手动检查 ' + $script:QuarantineRoot, '隔离区异常')); return }
    $r = Show-MsgBox @(
        "隔离区：$script:QuarantineRoot`n里面有约 $(Format-Size $qSize) 已隔离的残留。`n`n彻底删除后不可恢复，空间才会真正释放。确定电脑用着没问题再删。`n`n确定彻底删除吗？",
        '彻底删除隔离区', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($r -ne 'Yes') { return }
    $script:CancelScan = $false; $script:SharedState.Cancel = $false; $script:BusyDestructive = $true; Set-ScanButtons $false
    Set-Status '正在彻底删除隔离区……'
    try { Clear-SafeFolder $script:QuarantineRoot -AllowQuarantineRoot } catch { Set-Status "彻底删除隔离区没成：$($_.Exception.Message)"; Write-Log "彻底删除隔离区失败: $($_.Exception.Message)" } finally { Set-ScanButtons $true; $script:BusyDestructive = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false }
    $remain = Get-PathSize $script:QuarantineRoot $null -NoCache
    Write-Log "彻底删除隔离区 释放=$($qSize - $remain) 剩余=$remain"
    if ($remain -gt 0) {
        Set-Status "隔离区已删大部分，还剩 $(Format-Size $remain) 被占用，重启后再删一次。"
    } else {
        Set-Status "隔离区已彻底删除，释放约 $(Format-Size $qSize)，残留真没了。"
    }
})
$btnAdmin.Add_Click({
    if (Test-IsAdmin) {
        [void](Show-MsgBox @('已经是管理员模式了。', '小鱼电脑清理'))
    } else {
        try {
        if ($env:XIAOYU_BAT -and (Test-Path -LiteralPath $env:XIAOYU_BAT)) {
            # 单文件版: 以管理员身份重新运行 bat 本身
            Start-Process -FilePath $env:XIAOYU_BAT -Verb RunAs -ErrorAction Stop
        } else {
            Start-Process powershell.exe -Verb RunAs -ErrorAction Stop -ArgumentList @(
                '-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-STA', '-File', "`"$PSCommandPath`"")
        }
        $form.Close()
        } catch { Set-Status '管理员重启已取消，继续普通模式。' }
    }
})

# ---------- 检查更新(v71 点一下就升 / v80 直连失败自动切国内镜像, 不用VPN) ----------
# v71 修主人反馈「界面还是没更新」: 旧流程 raw 被缓存读到旧版本号、两次确认框默认还选「否」、
# 升级完不自动重启, 任一环卡住看起来都像没更新。新流程: 破缓存+双地址+自动重试,
# 点按钮即同意, 下载->校验->备份替换->自动重启新版一口气走完, 全程状态栏报进度。
$script:UpdateBusy = $false
$script:KnownRemoteVersion = 0
function Add-CacheBust([string]$url) {
    $sep = if ($url.Contains('?')) { '&' } else { '?' }
    $stamp = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
    return $url + $sep + 't=' + $stamp + [Guid]::NewGuid().ToString('N').Substring(0, 8)
}
function Get-UpdateUrlPairs {
    # v89 学联想国内CDN优先: 国内镜像排最前 -> jsDelivr国内节点 -> 直连垫底; 9源仍并行竞速,
    # 顺序决定下载换源先后与同速优先, 不开VPN先走国内源不再等直连超时
    $pairs = @()
    foreach ($prefix in $script:UpdateMirrorPrefixes) {
        $pairs += @{ Name = ('镜像 ' + $prefix); Version = ($prefix + $script:UpdateVersionUrl); Bat = ($prefix + $script:UpdateBatUrl) }
    }
    if ($script:UpdateCdnVersionUrl -and $script:UpdateCdnBatUrl) {
        $pairs += @{ Name = 'jsDelivr CDN'; Version = $script:UpdateCdnVersionUrl; Bat = $script:UpdateCdnBatUrl }
    }
    $pairs += @{ Name = '直连'; Version = $script:UpdateVersionUrl; Bat = $script:UpdateBatUrl }
    $altV = $script:UpdateVersionUrl -replace '/main/', '/refs/heads/main/'
    $altB = $script:UpdateBatUrl -replace '/main/', '/refs/heads/main/'
    if ($altV -ne $script:UpdateVersionUrl) { $pairs += @{ Name = '直连备'; Version = $altV; Bat = $altB } }
    return $pairs
}
function Invoke-UpdateDownload([string]$url, [string]$outFile, [int]$timeoutSec) {
    try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
    $headers = @{ 'Cache-Control' = 'no-cache, no-store'; 'Pragma' = 'no-cache' }
    if ($outFile) {
        # v83 更新包流式下载带真实百分比
        [void](Invoke-DownloadWithProgress (Add-CacheBust $url) $outFile '下载更新包' $timeoutSec $headers 5 (5MB))
        return $null
    }
    return Invoke-WebRequest -Uri (Add-CacheBust $url) -Headers $headers -UseBasicParsing -TimeoutSec $timeoutSec -ErrorAction Stop
}
$script:UpdateSourceCache = Join-Path $env:USERPROFILE 'XiaoyuCleaner-update-source.txt'
function Save-UpdateSource([string]$name) { try { [IO.File]::WriteAllText($script:UpdateSourceCache, $name, [Text.Encoding]::UTF8) } catch { } }
function Get-RemoteVersionInfo {
    # v86 并行竞速: 9源同时查, 3秒截止, 取最高版本里最快的; 缓存源结果优先同版本
    $pairs = Get-UpdateUrlPairs
    $cached = ''; try { if (Test-Path -LiteralPath $script:UpdateSourceCache) { $cached = [IO.File]::ReadAllText($script:UpdateSourceCache).Trim() } } catch { }
    $state = [hashtable]::Synchronized(@{ Results = [System.Collections.ArrayList]::Synchronized((New-Object System.Collections.ArrayList)) })
    $jobs = New-Object System.Collections.ArrayList
    foreach ($pair in $pairs) {
        try {
            $rs = [runspacefactory]::CreateRunspace(); $rs.Open()
            $rs.SessionStateProxy.SetVariable('State', $state)
            $rs.SessionStateProxy.SetVariable('PairName', [string]$pair.Name)
            $rs.SessionStateProxy.SetVariable('PairVersion', [string]$pair.Version)
            $rs.SessionStateProxy.SetVariable('PairBat', [string]$pair.Bat)
            $ps = [powershell]::Create(); $ps.Runspace = $rs
            [void]$ps.AddScript({
                $sw = [Diagnostics.Stopwatch]::StartNew()
                try {
                    try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
                    $sep = if ($PairVersion.Contains('?')) { '&' } else { '?' }
                    $u = $PairVersion + $sep + 't=' + [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() + [Guid]::NewGuid().ToString('N').Substring(0,8)
                    $resp = Invoke-WebRequest -Uri $u -Headers @{ 'Cache-Control'='no-cache, no-store'; 'Pragma'='no-cache' } -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
                    $lines = ([string]$resp.Content).Trim().Trim([char]0xFEFF) -split '\r?\n'
                    $v = 0; $sha = ''; $verText = $lines[0].Trim()
                    if ($lines.Count -gt 1 -and $lines[1].Trim() -match '^[0-9a-fA-F]{64}$') { $sha = $lines[1].Trim().ToLower() }
                    if ($verText -match '^(\d+)\.(\d{2})$') { $v = 92 + ([int]$Matches[1] * 100) + [int]$Matches[2] } elseif (-not [int]::TryParse($verText, [ref]$v)) { $v = 0 }
                    if ($v -gt 0) {
                        [void]$State.Results.Add(@{ Version=$v; BatUrl=$PairBat; Source=$PairName; Ms=[int]$sw.ElapsedMilliseconds; Sha256=$sha })
                    }
                } catch { }
            })
            [void]$jobs.Add(@{ PS=$ps; RS=$rs; Handle=$ps.BeginInvoke() })
        } catch { }
    }
    $deadline = [DateTime]::UtcNow.AddSeconds(4)
    while ([DateTime]::UtcNow -lt $deadline) {
        $done = $true; foreach ($j in $jobs) { if (-not $j.Handle.IsCompleted) { $done = $false; break } }
        # 有新版且等满1.5秒给更快源机会即可收工, 不等慢源
        $hasNew = $false; foreach ($r in @($state.Results)) { if ($r.Version -gt $script:Version) { $hasNew = $true; break } }
        if ($done -or ($hasNew -and [DateTime]::UtcNow -gt $deadline.AddSeconds(-2.5))) { break }
        try { Pump-UI } catch { }; Start-Sleep -Milliseconds 100
    }
    foreach ($j in $jobs) { try { $j.PS.Stop() } catch { }; try { $j.PS.Dispose() } catch { }; try { $j.RS.Close(); $j.RS.Dispose() } catch { } }
    $best = $null
    foreach ($r in @($state.Results)) {
        Write-Log "检查更新: $($r.Source) 读到 v$(Format-DisplayVersion ([int]$r.Version))（内部$($r.Version)） ($($r.Ms)ms)"
        if (-not $best -or $r.Version -gt $best.Version -or ($r.Version -eq $best.Version -and (($r.Source -eq $cached -and $best.Source -ne $cached) -or ($r.Source -eq $cached) -eq ($best.Source -eq $cached) -and $r.Ms -lt $best.Ms))) { $best = $r }
    }
    if ($best) { Save-UpdateSource ([string]$best.Source); return $best }
    Write-Log '检查更新: 并行竞速9源3秒全失败'
    return $null
}
function Test-UpdateFile([string]$path, [int]$remote, [string]$sha256) {
    # 校验不过绝不替换: 大小/启动标记/版本号对得上/语法能解析/CRLF
    try {
        $f = Get-Item -LiteralPath $path -ErrorAction Stop
        if ($f.Length -le 50KB -or $f.Length -ge 5MB) { return $false }
        $text = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8)
        if (-not $text.Contains('#__PS_START__')) { return $false }
        if ($text -notmatch ('(?m)^\$script:Version\s*=\s*' + $remote + '\s*$')) { return $false }
        if (-not $text.Contains("`r`n")) { return $false }
        $psPart = $text.Substring($text.IndexOf('#__PS_START__'))
        $parseErr = $null; $tokens = $null
        [void][System.Management.Automation.Language.Parser]::ParseInput($psPart, [ref]$tokens, [ref]$parseErr)
        if ($parseErr -and $parseErr.Count -gt 0) { return $false }
        if ($sha256) {  # v89 version.txt第二行带SHA256时强校验, 镜像篡改/截断过不了
            $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash.ToLower()
            if ($hash -ne $sha256.ToLower()) { return $false }
        }
        return $true
    } catch { return $false }
}
function Start-NewVersion([string]$batPath) {
    # 清掉隐藏标记再启动, 新版 bat 头才会自己最小化重开只留界面(不清会冒黑窗);
    # 子进程继承当前权限, 管理员模式升级完还是管理员
    $oldHidden = $env:XIAOYU_HIDDEN
    try {
        Remove-Item Env:XIAOYU_HIDDEN -ErrorAction SilentlyContinue
        $dir = Split-Path -Parent $batPath
        if ($dir -and (Test-Path -LiteralPath $dir)) { Start-Process -FilePath $batPath -WorkingDirectory $dir -ErrorAction Stop }
        else { Start-Process -FilePath $batPath -ErrorAction Stop }
        return $true
    } catch {
        Write-Log "自动重启新版失败: $($_.Exception.Message)"
        return $false
    } finally {
        if ($null -ne $oldHidden) { $env:XIAOYU_HIDDEN = $oldHidden }
    }
}

# v89 后台预下载(学联想/火绒: 后台先下好校验好, 主人点更新秒装; 不学强制静默安装, 只预下载不自动装)
$script:UpdateCacheDir = Join-Path $env:USERPROFILE 'XiaoyuCleaner-update-cache'
$script:Predownloaded = $null
$script:PredownloadBusy = $false
function Set-UpdateReadyButton([int]$remote) {
    try {
        $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)（已预下载）"
        if ($script:BtnState[$btnUpdate]) { $script:BtnState[$btnUpdate].Alert = $true }
        $btnUpdate.Invalidate()
    } catch { }
}
function Find-CachedUpdate {
    # 跨次启动保留的预下载包: 取高于当前版的最高版, 校验过才认, 校验不过删掉防毒缓存
    try {
        if (-not (Test-Path -LiteralPath $script:UpdateCacheDir)) { return $null }
        $best = $null
        foreach ($f in (Get-ChildItem -LiteralPath $script:UpdateCacheDir -Filter 'XiaoyuCleaner-v*.bat' -File -ErrorAction SilentlyContinue)) {
            if ($f.Name -match '^XiaoyuCleaner-v(\d+)\.bat$') {
                $v = [int]$Matches[1]
                if ($v -le $script:Version) { Remove-Item -LiteralPath $f.FullName -Force -Confirm:$false -ErrorAction SilentlyContinue; continue }
                if (Test-UpdateFile $f.FullName $v) { if (-not $best -or $v -gt $best.Version) { $best = @{ Version = $v; Path = $f.FullName; Sha256 = '' } } }
                else { Remove-Item -LiteralPath $f.FullName -Force -Confirm:$false -ErrorAction SilentlyContinue }
            }
        }
        return $best
    } catch { return $null }
}
function Start-Predownload([int]$remote, [string]$batUrl, [string]$sha256) {
    if ($remote -le $script:Version -or $script:PredownloadBusy -or $script:UpdateBusy) { return }
    if ($script:Predownloaded -and $script:Predownloaded.Version -ge $remote) { return }
    try {
        if (-not (Test-Path -LiteralPath $script:UpdateCacheDir)) { [void][IO.Directory]::CreateDirectory($script:UpdateCacheDir) }
        $dest = Join-Path $script:UpdateCacheDir ("XiaoyuCleaner-v$remote.bat")
        if ((Test-Path -LiteralPath $dest) -and (Test-UpdateFile $dest $remote $sha256)) {
            $script:Predownloaded = @{ Version = $remote; Path = $dest; Sha256 = $sha256 }
            $script:KnownRemoteVersion = $remote
            Set-UpdateReadyButton $remote
            Set-Status "新版 v$(Format-DisplayVersion $remote) 已预下载好（当前 v$script:DisplayVersion），点右上角「一键升级」秒装，不用等下载。"
            Write-Log "预下载命中缓存 v$(Format-DisplayVersion $remote)"
            return
        }
        $script:PredownloadBusy = $true
        $urls = New-Object System.Collections.ArrayList
        if ($batUrl) { [void]$urls.Add($batUrl) }
        foreach ($pair in (Get-UpdateUrlPairs)) { if (-not $urls.Contains([string]$pair.Bat)) { [void]$urls.Add([string]$pair.Bat) } }
        $script:PredownloadState = [hashtable]::Synchronized(@{ Done = $false; Ok = $false; Source = '' })
        $rs = [runspacefactory]::CreateRunspace(); $rs.Open()
        $rs.SessionStateProxy.SetVariable('State', $script:PredownloadState)
        $rs.SessionStateProxy.SetVariable('Urls', $urls)
        $rs.SessionStateProxy.SetVariable('Dest', $dest)
        $ps = [powershell]::Create(); $ps.Runspace = $rs
        [void]$ps.AddScript({
            try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
            foreach ($u in $Urls) {
                try {
                    $sep = if ($u.Contains('?')) { '&' } else { '?' }
                    $busted = $u + $sep + 't=' + [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() + [Guid]::NewGuid().ToString('N').Substring(0,8)
                    $part = $Dest + '.part'
                    Invoke-WebRequest -Uri $busted -Headers @{ 'Cache-Control'='no-cache, no-store'; 'Pragma'='no-cache' } -UseBasicParsing -TimeoutSec 30 -OutFile $part -ErrorAction Stop
                    $len = (Get-Item -LiteralPath $part).Length
                    if ($len -gt 50KB -and $len -lt 5MB) {
                        Move-Item -LiteralPath $part -Destination $Dest -Force -Confirm:$false -ErrorAction Stop
                        $State.Ok = $true; $State.Source = $u; break
                    }
                    Remove-Item -LiteralPath $part -Force -Confirm:$false -ErrorAction SilentlyContinue
                } catch { }
            }
            $State.Done = $true
        })
        $script:PredownloadJob = @{ PS = $ps; RS = $rs; Handle = $ps.BeginInvoke(); Remote = $remote; Sha256 = $sha256; Dest = $dest }
        $script:PredownloadTimer = New-Object System.Windows.Forms.Timer
        $script:PredownloadTimer.Interval = 500
        $script:PredownloadTimer.Add_Tick({
            try {
                if (-not $script:PredownloadState.Done) { return }
                $script:PredownloadTimer.Stop(); $script:PredownloadTimer.Dispose()
                try { $script:PredownloadJob.PS.Dispose() } catch { }
                try { $script:PredownloadJob.RS.Close(); $script:PredownloadJob.RS.Dispose() } catch { }
                $script:PredownloadBusy = $false
                $r = [int]$script:PredownloadJob.Remote; $d = [string]$script:PredownloadJob.Dest; $sha = [string]$script:PredownloadJob.Sha256
                if ($script:PredownloadState.Ok -and (Test-UpdateFile $d $r $sha)) {
                    $script:Predownloaded = @{ Version = $r; Path = $d; Sha256 = $sha }
                    $script:KnownRemoteVersion = $r
                    if (-not $script:UpdateBusy) {
                        Set-UpdateReadyButton $r
                        Set-Status "新版 v$(Format-DisplayVersion $r) 已在后台预下载并校验好（当前 v$script:DisplayVersion），点右上角「一键升级」秒装。"
                    }
                    Write-Log "后台预下载 v$(Format-DisplayVersion $r) 完成并校验通过"
                } else {
                    Remove-Item -LiteralPath $d -Force -Confirm:$false -ErrorAction SilentlyContinue
                    Write-Log "后台预下载 v$(Format-DisplayVersion $r) 没成功, 点更新时走正常下载"
                }
            } catch { try { $script:PredownloadTimer.Stop() } catch { }; $script:PredownloadBusy = $false }
        })
        $script:PredownloadTimer.Start()
        Write-Log "开始后台预下载 v$(Format-DisplayVersion $remote)(国内源优先)"
    } catch { $script:PredownloadBusy = $false; Write-Log "后台预下载启动失败: $($_.Exception.Message)" }
}

function Invoke-SelfUpdate {
    if ($script:UpdateBusy) { Set-Status '正在升级中，等它跑完，别重复点。'; return }
    if ($script:BusyDestructive) { Set-Status '正在清理/修复，先等它跑完再点更新。'; return }
    if (Test-AnyScan) { Set-Status '正在扫描，先点右上角「停止」全停或等它扫完再点更新。'; return }
    $script:UpdateBusy = $true
    $script:CancelScan = $false; $script:SharedState.Cancel = $false
    try { Set-ScanButtons $false } catch { }  # 更新期间锁扫描/清理/修复按钮防撞车; v0.08 停止按钮可点, 下载中取消不替换旧版
    $oldBtnText = $btnUpdate.Text
    $tmpFile = $null; $launchPath = $null; $upgradedTo = 0
    try {
        $btnUpdate.Enabled = $false
        $btnUpdate.Text = '正在检查…'; $btnUpdate.Invalidate()
        if ($progress) { $progress.Style = 'Marquee'; $progress.Visible = $true; $progress.BringToFront() }
        if ($lblProgress) { $lblProgress.Text = ''; $lblProgress.Visible = $true; $lblProgress.BringToFront() }
        $downloaded = $false; $remote = 0
        if ($script:Predownloaded -and $script:Predownloaded.Version -gt $script:Version -and (Test-Path -LiteralPath $script:Predownloaded.Path) -and (Test-UpdateFile $script:Predownloaded.Path ([int]$script:Predownloaded.Version) ([string]$script:Predownloaded.Sha256))) {
            # v89 已预下载校验好: 跳过检查与下载, 直接替换重启(秒装)
            $remote = [int]$script:Predownloaded.Version
            $tmpFile = [string]$script:Predownloaded.Path
            $downloaded = $true
            $script:KnownRemoteVersion = $remote
            $btnUpdate.Text = "升级到 v$(Format-DisplayVersion $remote)…"; $btnUpdate.Invalidate()
            Set-Status "新版 v$(Format-DisplayVersion $remote) 已预下载好，正在直接替换（旧版自动备份）……"
            Write-Log "使用预下载包秒装 v$(Format-DisplayVersion $remote)"
        } else {
        Set-Status "正在检查更新（当前 v$script:DisplayVersion）……"
        $info = Get-RemoteVersionInfo
        if (-not $info) {
            Set-Status '检查更新失败：直连和国内镜像都连不上，旧版照常可用。网络恢复后或开代理再点一次。'
            return
        }
        $remote = [int]$info.Version
        $script:KnownRemoteVersion = $remote
        if ($remote -le $script:Version) {
            $btnUpdate.Text = "已是最新 v$script:DisplayVersion"
            Set-Status "检查更新完成：已是最新版 v$script:DisplayVersion，界面就是这一版。"
            return
        }
        # 点按钮即同意: 不再弹确认框(旧版默认选否, 按回车就取消了)
        $btnUpdate.Text = "升级到 v$(Format-DisplayVersion $remote)…"; $btnUpdate.Invalidate()
        $downloaded = $false
        # 先用读到新版的那个源下 bat, 不行再按直连->镜像->CDN 顺序逐个换源; 每源1次, 校验不变
        $batSources = @(@{ Name = [string]$info.Source; Bat = $info.BatUrl })
        foreach ($pair in (Get-UpdateUrlPairs)) {
            $seen = $false
            foreach ($s in $batSources) { if ($s.Bat -eq $pair.Bat) { $seen = $true; break } }
            if (-not $seen) { $batSources += @{ Name = $pair.Name; Bat = $pair.Bat } }
        }
        $batSources = @($batSources[0]) + $batSources  # v86 最快源先自动重试一次再换源
        foreach ($src in $batSources) {
            if ($downloaded) { break }
            try {
                Set-Status "发现新版 v$(Format-DisplayVersion $remote)（当前 v$script:DisplayVersion），正在下载（$($src.Name)）……"
                $tmpFile = Join-Path $env:TEMP ('XiaoyuCleaner-update-' + $remote + '-' + [Guid]::NewGuid().ToString('N') + '.bat')
                Invoke-UpdateDownload $src.Bat $tmpFile 20 | Out-Null
                Set-Status "v$(Format-DisplayVersion $remote) 下载完，正在校验……"
                if (Test-UpdateFile $tmpFile $remote ([string]$info.Sha256)) { $downloaded = $true; Write-Log "更新包下载校验通过(源 $($src.Name))" }
                else {
                    Write-Log "更新包校验没通过(源 $($src.Name)), 换下一个源"
                    Remove-Item -LiteralPath $tmpFile -Force -Confirm:$false -ErrorAction SilentlyContinue
                    $tmpFile = $null
                }
            } catch {
                if ($_.Exception.Message -eq 'XIAOYU_USER_CANCEL') {
                    if ($tmpFile) { Remove-Item -LiteralPath $tmpFile -Force -Confirm:$false -ErrorAction SilentlyContinue; $tmpFile = $null }
                    Set-Status '已停止升级下载，旧版没动。想升再点一次「一键升级」。'
                    $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)"
                    return
                }
                Write-Log "下载更新失败(源 $($src.Name)): $($_.Exception.Message), 换下一个源"
                if ($tmpFile) { Remove-Item -LiteralPath $tmpFile -Force -Confirm:$false -ErrorAction SilentlyContinue; $tmpFile = $null }
            }
            if (-not $downloaded) { Start-Sleep -Milliseconds 200 }
        }
        }
        if (-not $downloaded) {
            Set-Status "新版 v$(Format-DisplayVersion $remote) 下载/校验没成功，直连和镜像都试过了，旧版没动。网络好点时再点一次「一键升级」。"
            $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)"
            return
        }
        if ($script:CancelScan) { Set-Status '已停止升级，下载好的包没替换，旧版没动。'; $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)"; return }
        Set-Status "校验通过，正在替换为 v$(Format-DisplayVersion $remote)（旧版自动备份）……"
        $selfPath = $env:XIAOYU_BAT
        $replaced = $false
        if ($selfPath -and (Test-Path -LiteralPath $selfPath)) {
            $bakFile = $selfPath + '.' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.bak'
            $stageFile = $selfPath + '.new-' + [Guid]::NewGuid().ToString('N').Substring(0, 8)
            try {
                Copy-Item -LiteralPath $tmpFile -Destination $stageFile -Force -Confirm:$false -ErrorAction Stop
                try { [IO.File]::Replace($stageFile, $selfPath, $bakFile) }
                catch {
                    Copy-Item -LiteralPath $selfPath -Destination $bakFile -Force -Confirm:$false -ErrorAction Stop
                    Copy-Item -LiteralPath $stageFile -Destination $selfPath -Force -Confirm:$false -ErrorAction Stop
                    Remove-Item -LiteralPath $stageFile -Force -Confirm:$false -ErrorAction SilentlyContinue
                }
                # 替换后回读版本号, 确认真换上了才算升级
                if (Test-UpdateFile $selfPath $remote) { $replaced = $true; $launchPath = $selfPath }
                else { Write-Log '替换后回读校验没通过, 改走同目录新版文件' }
            } catch {
                Write-Log "原地替换失败: $($_.Exception.Message), 改走同目录新版文件"
                Remove-Item -LiteralPath $stageFile -Force -Confirm:$false -ErrorAction SilentlyContinue
            }
        }
        if (-not $replaced) {
            # 原文件被锁/只读/在压缩包临时目录时: 新版落同目录(不行落桌面)并直接打开它,
            # 不让主人对着旧界面以为没更新
            $altDir = if ($selfPath) { Split-Path -Parent $selfPath } else { $null }
            $altPath = $null
            foreach ($dir in @($altDir, [Environment]::GetFolderPath('Desktop'))) {
                if (-not $dir) { continue }
                try {
                    $candidate = Join-Path $dir ("XiaoyuCleaner-v$(Format-DisplayVersion $remote).bat")
                    Copy-Item -LiteralPath $tmpFile -Destination $candidate -Force -Confirm:$false -ErrorAction Stop
                    if (Test-UpdateFile $candidate $remote) { $altPath = $candidate; break }
                } catch { Write-Log "新版落盘失败($dir): $($_.Exception.Message)" }
            }
            if (-not $altPath) {
                Set-Status "新版 v$(Format-DisplayVersion $remote) 下载好了但没地方放（原文件被锁、桌面也写不进），旧版没动。把工具挪到桌面再点更新。"
                $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)"
                return
            }
            $launchPath = $altPath
        }
        $upgradedTo = $remote
        Write-Log "自动升级 v$script:DisplayVersion -> v$(Format-DisplayVersion $remote) 完成, 新版文件 $launchPath"
        $btnUpdate.Text = "重启到 v$(Format-DisplayVersion $remote)…"; $btnUpdate.Invalidate()
        Set-Status "已升级到 v$(Format-DisplayVersion $remote)，正在自动重启新版，界面马上换新……"
        Pump-UI; Start-Sleep -Milliseconds 700
        if (Start-NewVersion $launchPath) {
            $form.Close()
        } else {
            Set-Status "已升级到 v$(Format-DisplayVersion $remote) 但自动重启没成，关掉这个窗口、重新打开 $launchPath 就是新版。"
            $btnUpdate.Text = "已升级 v$(Format-DisplayVersion $remote)"
        }
    } catch {
        Write-Log "检查更新失败详情：$($_.Exception.Message)"
        Set-Status "更新失败：$($_.Exception.Message)。旧版照常可用，没动任何文件，再点一次试试。"
    } finally {
        if ($tmpFile -and $tmpFile -notlike ($script:UpdateCacheDir + '*')) { Remove-Item -LiteralPath $tmpFile -Force -Confirm:$false -ErrorAction SilentlyContinue }  # v89 预下载缓存保留
        if ($progress -and -not $script:BusyDestructive) { $progress.Visible = $false }
        if ($lblProgress -and -not $script:BusyDestructive) { $lblProgress.Visible = $false }
        $script:UpdateBusy = $false; $script:CancelScan = $false; $script:SharedState.Cancel = $false
        try { if (-not $form.IsDisposed) { Set-ScanButtons $true } } catch { }  # v87 解更新锁(导航/列表一并恢复)
        if (-not $form.IsDisposed) {
            $btnUpdate.Enabled = $true
            if ($upgradedTo -le 0 -and $btnUpdate.Text -match '正在|升级到|重启到') { $btnUpdate.Text = $oldBtnText }
            if ($btnUpdate.Text -notmatch '一键升级') { if ($script:BtnState[$btnUpdate]) { $script:BtnState[$btnUpdate].Alert = $false } }  # v76 非待升级状态清琥珀提醒
            $btnUpdate.Invalidate()
        }
    }
}
$btnUpdate.Add_Click({ Invoke-SelfUpdate })
# 启动静默检查: 窗口显示后1.2秒后台查(破缓存+直连失败切镜像, 不用VPN), 有新版按钮直接变「一键升级」,
# 点完自动下载替换重启; 查不到安静, 不弹窗不打扰
function Start-SilentUpdateCheck {
    if ($script:SilentUpdateStarted -or $script:UpdateBusy) { return }
    $script:SilentUpdateStarted = $true
    # v89 先认跨次启动留下的预下载包, 有就立刻亮秒装按钮, 再查有没有更新的
    $cachedUpdate = Find-CachedUpdate
    if ($cachedUpdate) {
        $script:Predownloaded = $cachedUpdate
        $script:KnownRemoteVersion = [int]$cachedUpdate.Version
        Set-UpdateReadyButton ([int]$cachedUpdate.Version)
        Set-Status "新版 v$(Format-DisplayVersion ([int]$cachedUpdate.Version)) 已预下载好（当前 v$script:DisplayVersion），点右上角「一键升级」秒装。"
        Write-Log "启动命中预下载缓存 v$(Format-DisplayVersion ([int]$cachedUpdate.Version))"
    }
    # v87 静默检查与手动检查同款9源并行竞速: 旧版串行逐源3秒, 最坏二十多秒才提示新版
    $script:UpdateState = [hashtable]::Synchronized(@{ Results = [System.Collections.ArrayList]::Synchronized((New-Object System.Collections.ArrayList)) })
    $script:SilentJobs = New-Object System.Collections.ArrayList
    $script:SilentStartedAt = [DateTime]::UtcNow
    try {
        foreach ($pair in (Get-UpdateUrlPairs)) {
            try {
                $rs = [runspacefactory]::CreateRunspace(); $rs.Open()
                $rs.SessionStateProxy.SetVariable('UpdateState', $script:UpdateState)
                $rs.SessionStateProxy.SetVariable('PairVersion', [string]$pair.Version)
                $rs.SessionStateProxy.SetVariable('PairName', [string]$pair.Name)
                $rs.SessionStateProxy.SetVariable('PairBat', [string]$pair.Bat)
                $ps = [powershell]::Create(); $ps.Runspace = $rs
                [void]$ps.AddScript({
                    try {
                        try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
                        $sep = if ($PairVersion.Contains('?')) { '&' } else { '?' }
                        $busted = $PairVersion + $sep + 't=' + [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() + [Guid]::NewGuid().ToString('N').Substring(0, 8)
                        $sw = [Diagnostics.Stopwatch]::StartNew()
                        $txt = Invoke-WebRequest -Uri $busted -Headers @{ 'Cache-Control' = 'no-cache, no-store'; 'Pragma' = 'no-cache' } -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
                        $lines = ([string]$txt.Content).Trim().Trim([char]0xFEFF) -split '\r?\n'
                        $v = 0; $sha = ''; $verText = $lines[0].Trim()
                        if ($lines.Count -gt 1 -and $lines[1].Trim() -match '^[0-9a-fA-F]{64}$') { $sha = $lines[1].Trim().ToLower() }
                        if ($verText -match '^(\d+)\.(\d{2})$') { $v = 92 + ([int]$Matches[1] * 100) + [int]$Matches[2] } elseif (-not [int]::TryParse($verText, [ref]$v)) { $v = 0 }
                        if ($v -gt 0) { [void]$UpdateState.Results.Add(@{ Version = $v; Source = $PairName; BatUrl = $PairBat; Sha256 = $sha; Ms = [int]$sw.ElapsedMilliseconds }) }
                    } catch { }
                })
                [void]$script:SilentJobs.Add(@{ PS = $ps; RS = $rs; Handle = $ps.BeginInvoke() })
            } catch { }
        }
        $script:UpdateTimer = New-Object System.Windows.Forms.Timer
        $script:UpdateTimer.Interval = 400
        $script:UpdateTimer.Add_Tick({
            try {
                $elapsed = ([DateTime]::UtcNow - $script:SilentStartedAt).TotalSeconds
                $allDone = $true
                foreach ($j in $script:SilentJobs) { if (-not $j.Handle.IsCompleted) { $allDone = $false; break } }
                $remote = 0; $bestInfo = $null
                $snap = @()
                try { [Threading.Monitor]::Enter($script:UpdateState.Results.SyncRoot); try { $snap = $script:UpdateState.Results.ToArray() } finally { [Threading.Monitor]::Exit($script:UpdateState.Results.SyncRoot) } } catch { }
                foreach ($r in $snap) { if (-not $bestInfo -or [int]$r.Version -gt $remote -or ([int]$r.Version -eq $remote -and [int]$r.Ms -lt [int]$bestInfo.Ms)) { $remote = [int]$r.Version; $bestInfo = $r } }
                # 全完成/4秒截止/已发现新版且等满1.5秒给更高版本源机会, 任一即收工
                if (-not $allDone -and $elapsed -lt 4 -and -not ($remote -gt $script:Version -and $elapsed -ge 1.5)) { return }
                $script:UpdateTimer.Stop()
                foreach ($j in $script:SilentJobs) { try { $j.PS.Stop() } catch { }; try { $j.PS.Dispose() } catch { }; try { $j.RS.Close(); $j.RS.Dispose() } catch { } }
                $script:SilentJobs = New-Object System.Collections.ArrayList
                if ($script:UpdateBusy) { return }  # 手动更新中静默结果不覆盖按钮/状态
                if ($remote -gt $script:Version) {
                    $script:KnownRemoteVersion = $remote
                    if ($script:Predownloaded -and $script:Predownloaded.Version -ge $remote) {
                        Set-UpdateReadyButton $remote
                    } else {
                        Set-Status "发现新版 v$(Format-DisplayVersion $remote)（当前 v$script:DisplayVersion），正在后台预下载，下载好点「一键升级」秒装。"
                        $btnUpdate.Text = "一键升级 v$(Format-DisplayVersion $remote)"
                        if ($script:BtnState[$btnUpdate]) { $script:BtnState[$btnUpdate].Alert = $true }; $btnUpdate.Invalidate()
                        Start-Predownload $remote ([string]$bestInfo.BatUrl) ([string]$bestInfo.Sha256)
                    }
                }
            } catch { try { $script:UpdateTimer.Stop() } catch { } }
        })
        $script:UpdateTimer.Start()
    } catch { }
}

$form.Add_Shown({
    $script:MainShown = $true
    # v0.08 非管理员点全部自动更新后管理员重启续跑: 标记还在且已是管理员就自动接着跑, 不用再点第二次
    if ($env:XIAOYU_AUTO_ALL_UPDATE -eq '1') {
        $env:XIAOYU_AUTO_ALL_UPDATE = ''
        if (Test-IsAdmin) {
            $script:AutoAllUpdateTimer = New-Object System.Windows.Forms.Timer
            $script:AutoAllUpdateTimer.Interval = 800
            $script:AutoAllUpdateTimer.Add_Tick({
                $script:AutoAllUpdateTimer.Stop(); $script:AutoAllUpdateTimer.Dispose()
                Invoke-AllAutoUpdate -AlreadyConfirmed
            })
            $script:AutoAllUpdateTimer.Start()
            return
        }
    }
    $script:DeferUpdateTimer = New-Object System.Windows.Forms.Timer
    $script:DeferUpdateTimer.Interval = 1200
    $script:DeferUpdateTimer.Add_Tick({
        $script:DeferUpdateTimer.Stop(); $script:DeferUpdateTimer.Dispose()
        Start-SilentUpdateCheck
    })
    $script:DeferUpdateTimer.Start()
})

Write-Log '程序启动'
if (-not (Test-IsAdmin)) {
    $ar = Show-MsgBox @(
        "建议先用普通模式扫一遍、看报告，确认要清系统缓存/服务残留时再管理员重启。管理员模式误判时破坏面更大。`n`n点「是」以管理员身份重新打开，点「否」普通模式继续（推荐先普通）。",
        '小鱼电脑清理', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
    if ($ar -eq 'Yes') {
        try {
        if ($env:XIAOYU_BAT -and (Test-Path -LiteralPath $env:XIAOYU_BAT)) {
            Start-Process -FilePath $env:XIAOYU_BAT -Verb RunAs -ErrorAction Stop
        } else {
            Start-Process powershell.exe -Verb RunAs -ErrorAction Stop -ArgumentList @(
                '-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-STA', '-File', "`"$PSCommandPath`"")
        }
        exit
        } catch { Write-Log '管理员重启已取消，普通模式继续' }
    }
}
$form.Add_FormClosing({
    param($s2,$e)
    $script:FormClosing = $true  # v0.05 看门狗在关窗时不许把窗口拉回来
    if ($script:BusyDestructive) {
        $cr = Show-MsgBox @('正在清理/修复，中途关窗可能留下半成品。确定要关吗？', '正在忙', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning, [System.Windows.Forms.MessageBoxDefaultButton]::Button2)
        if ($cr -ne 'Yes') { $e.Cancel = $true; $script:FormClosing = $false }
    } elseif (Test-AnyScan) {
        $script:SharedState.Cancel = $true
        foreach ($job in @($script:ScanJobs.Values)) { try { if ($job.PS) { [void]$job.PS.BeginStop($null, $null) } } catch { } }
    }
})
try {
    $wa = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
    if ($form.Width -gt $wa.Width) { $form.Width = $wa.Width }
    if ($form.Height -gt $wa.Height) { $form.Height = $wa.Height }
    if ($form.MinimumSize.Width -gt $wa.Width -or $form.MinimumSize.Height -gt $wa.Height) { $form.MinimumSize = New-Object System.Drawing.Size([Math]::Min(920,$wa.Width), [Math]::Min(680,$wa.Height)) }
} catch { }
try { Layout-Responsive -Force } catch { }
Show-Page 'Home'

# v92 复核补漏(火绒/360/腾讯/联想/微软管家同类, 只读或引导, 不改系统)
$btnArpDhcp.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try {
        $cfgs = @(Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' -ErrorAction SilentlyContinue)
        foreach ($c in $cfgs) {
            $gw = @($c.DefaultIPGateway)[0]; $dhcp = [string]$c.DHCPServer
            Add-Row 'ARP/DHCP' ([string]$c.Description) '' 0 "IP $(@($c.IPAddress)[0])，网关 $gw，DHCP服务器 $(if($dhcp){$dhcp}else{'没查到/手动IP'})，DHCP启用 $($c.DHCPEnabled)。只看不改。" $false 'None' ''
            if ($gw) {
                $arpLine = (& arp.exe -a $gw 2>$null | Select-String -SimpleMatch $gw | Select-Object -First 1)
                Add-Row 'ARP/DHCP' "网关 $gw 的MAC" '' 0 "$(if($arpLine){$arpLine.Line.Trim()}else{'ARP表里没查到网关，刚联网可先ping网关再查'})。网关MAC突然变了可能是ARP欺骗，家里网络先重启路由器再看。" $false 'None' ''
            }
        }
        if ($cfgs.Count -eq 0) { Add-Row 'ARP/DHCP' '没查到已联网网卡' '' 0 '先确认网线/WiFi已连接再查。' $false 'None' '' }
    } catch { Add-Row 'ARP/DHCP' '检测失败' '' 0 $_.Exception.Message $false 'None' '' }
    Sort-Rows; Update-EmptyHint; Set-Status 'ARP/DHCP检测完（只读，没改网络）。'
})
$btnVulnList.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear(); Set-Status '正在查待装更新和病毒库新旧……'; Pump-UI
    try {
        $mp = Get-MpComputerStatus -ErrorAction SilentlyContinue
        if ($mp) { Add-Row '漏洞更新' 'Defender病毒库' '' 0 "版本 $($mp.AntivirusSignatureVersion)，更新于 $($mp.AntivirusSignatureLastUpdated)。超过3天没更新去Windows安全中心更新。" $false 'None' '' }
        # v0.02 COM更新查询走后台(可达数分钟), 界面只Pump等待不假死
        $titles = @(Invoke-BackgroundWithPump {
            $sess = New-Object -ComObject Microsoft.Update.Session
            $searcher = $sess.CreateUpdateSearcher()
            $res = $searcher.Search("IsInstalled=0 and IsHidden=0 and Type='Software'")
            foreach ($u in $res.Updates) { [string]$u.Title }
        } '正在查待装系统更新' 600)
        $n = $titles.Count
        foreach ($t in ($titles | Select-Object -First 30)) { Add-Row '漏洞更新' ([string]$t) '' 0 "待装更新。点系统修复页「全部自动更新」程序内自动装，或去设置-Windows更新安装。" $false 'None' '' }
        if ($n -eq 0) { Add-Row '漏洞更新' '没查到待装的系统更新' '' 0 '已是最新或更新服务被管家接管。已装更新在工具箱「已装更新」看。' $false 'None' '' }
        Set-Status "漏洞更新清单查完：待装 $n 个（点「全部自动更新」程序内自动装）。"
    } catch { Add-Row '漏洞更新' '查询失败' '' 0 "$($_.Exception.Message)。可去设置-Windows更新手动检查。" $false 'None' ''; Set-Status '漏洞更新查询失败，已记原因。' }
    Sort-Rows; Update-EmptyHint
})
$btnDriverAge.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear(); Set-Status '正在列驱动新旧（只读，可能十几秒）……'; Pump-UI
    try {
        $drivers = @(Get-CimInstance Win32_PnPSignedDriver -Property DeviceName,DriverVersion,DriverDate,Manufacturer -ErrorAction SilentlyContinue | Where-Object { $_.DeviceName -and $_.DriverDate })
        $old = @($drivers | Sort-Object DriverDate | Select-Object -First 30)
        foreach ($d in $old) {
            $dateText = ''; try { $dateText = ([DateTime]$d.DriverDate).ToString('yyyy-MM-dd') } catch { $dateText = [string]$d.DriverDate }
            Add-Row '驱动新旧' ([string]$d.DeviceName) '' 0 "版本 $($d.DriverVersion)，日期 $dateText，厂商 $($d.Manufacturer)。老不等于坏，没毛病别乱更；要更新点「全部自动更新」装 Windows 官方驱动，原厂完整包去联想官网按机型下，别用驱动精灵类工具。" $false 'None' ''
        }
        if ($old.Count -eq 0) { Add-Row '驱动新旧' '没查到驱动日期' '' 0 '可去设备管理器逐个看驱动日期。' $false 'None' '' }
        Set-Status "驱动新旧列完：共 $($drivers.Count) 个带日期驱动，列最老30个（只读，没装没卸）。"
    } catch { Add-Row '驱动新旧' '查询失败' '' 0 $_.Exception.Message $false 'None' ''; Set-Status '驱动清单查询失败。' }
    Sort-Rows; Update-EmptyHint
})
$btnServiceList.Add_Click({
    Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear()
    try {
        $svcs = @(Get-CimInstance Win32_Service -Property Name,DisplayName,State,StartMode,PathName -ErrorAction SilentlyContinue | Where-Object { $_.StartMode -eq 'Auto' -and $_.PathName -and $_.PathName -notmatch 'Windows\\System32|Windows\\SysWOW64|Microsoft' } | Select-Object -First 40)
        foreach ($s in $svcs) { Add-Row '服务项' "$($s.DisplayName) ($($s.Name))" '' 0 "状态 $($s.State)，自启。路径 $($s.PathName)。只看不禁用，杀毒/驱动服务禁了会出事；确要关去 services.msc 先改手动观察。" $false 'None' '' }
        if ($svcs.Count -eq 0) { Add-Row '服务项' '没查到第三方自启服务' '' 0 '开机加速页管启动项，这里补服务项只读清单。' $false 'None' '' }
        Set-Status "服务项清单列完：第三方自启服务 $($svcs.Count) 个（只读）。"
    } catch { Add-Row '服务项' '查询失败' '' 0 $_.Exception.Message $false 'None' ''; Set-Status '服务项查询失败。' }
    Sort-Rows; Update-EmptyHint
})
$btnGlobalSearch.Add_Click({
    try {
        Add-Type -AssemblyName Microsoft.VisualBasic -ErrorAction SilentlyContinue
        Restore-MainWindow; $kw = [Microsoft.VisualBasic.Interaction]::InputBox('输入文件名关键词（在桌面/文档/下载里找，最多列50个）','全局文件搜索','')
        if (-not $kw -or -not $kw.Trim()) { return }
        Show-Page 'Toolbox'; $list.Items.Clear(); $script:SeenRows.Clear(); Set-Status "正在找带「$kw」的文件……"; Pump-UI
        $roots = @([Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('MyDocuments'),(Join-Path $env:USERPROFILE 'Downloads'))
        $found = 0
        foreach ($root in $roots) {
            if (-not (Test-Path -LiteralPath $root)) { continue }
            $script:SearchSeen = 0
            foreach ($f in (Get-ChildItem -LiteralPath $root -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object { $script:SearchSeen++; if (($script:SearchSeen % 500) -eq 0) { Pump-UI }; $_.Name -like "*$kw*" } | Select-Object -First 50)) {
                Add-Row '全局搜索' $f.Name $f.FullName ([long]$f.Length) "路径 $($f.FullName)，修改 $($f.LastWriteTime)。双击行看详情，去资源管理器打开所在文件夹。" $false 'None' ''
                $found++; if ($found -ge 50) { break }
            }
            if ($found -ge 50) { break }
        }
        if ($found -eq 0) { Add-Row '全局搜索' "没找到带「$kw」的文件" '' 0 '只搜了桌面/文档/下载。换个关键词，或用资源管理器搜整个盘。' $false 'None' '' }
        Sort-Rows; Update-EmptyHint; Set-Status "全局搜索完：找到 $found 个（只列不打开不删除）。"
    } catch { Set-Status "全局搜索失败：$($_.Exception.Message)" }
})


# v0.02 标准主消息泵代替ShowDialog模态泵: 最小化/还原/任务栏行为与普通桌面程序一致
[System.Windows.Forms.Application]::Run($form)
