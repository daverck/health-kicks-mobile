// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'HealthKicks 移动端';

  @override
  String get loading => '加载中…';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get retry => '重试';

  @override
  String get refresh => '刷新';

  @override
  String get confirm => '确认';

  @override
  String get viewAll => '查看全部';

  @override
  String get connected => '已连接';

  @override
  String get disconnected => '已断开';

  @override
  String get status => '状态';

  @override
  String get details => '详情';

  @override
  String get error => '错误';

  @override
  String get success => '成功';

  @override
  String get active => '运行中';

  @override
  String get inactive => '未激活';

  @override
  String get loginTitle => '登录';

  @override
  String get loginSubtitle => '进入您的 HealthKicks 健康空间';

  @override
  String get emailLabel => '电子邮箱';

  @override
  String get passwordLabel => '密码';

  @override
  String get loginButton => '登录';

  @override
  String get logout => '退出登录';

  @override
  String get dangerZone => '危险区域';

  @override
  String get deleteAccount => '注销并删除我的账户';

  @override
  String get deleteAccountConfirmTitle => '确定要删除您的账户吗？';

  @override
  String get deleteAccountConfirmMessage =>
      '此操作不可撤销。您的个人资料、计步历史记录、跌倒告警记录和紧急联系人将被永久删除。已匿名的传感器数据将与您的身份彻底解绑。';

  @override
  String get deleteAccountConfirmButton => '永久删除';

  @override
  String get deleteAccountSuccess => '您的账户已成功删除。';

  @override
  String get deleteAccountError => '删除账户失败。';

  @override
  String get sessionChecking => '正在检查登录状态...';

  @override
  String get invalidCredentials => '邮箱或密码不正确。';

  @override
  String get dashboardTitle => '网关控制台';

  @override
  String get bluetoothCardTitle => '低功耗蓝牙 (BLE)';

  @override
  String get cloudCardTitle => 'AWS IoT 核心云端';

  @override
  String get testHaptic => '触觉测试';

  @override
  String get testHapticDesc => '触发鞋端振动脉冲';

  @override
  String get studioSessionButton => 'Studio 动作采集';

  @override
  String get hapticSuccess => '振动指令已成功发送';

  @override
  String get stepsToday => '今日步数';

  @override
  String stepsGoal(int goal) {
    return '目标：$goal 步';
  }

  @override
  String get cadence => '步频';

  @override
  String get spmUnit => '步/分';

  @override
  String get stepsHistory => '计步历史记录';

  @override
  String get syncSteps => '同步计步数据';

  @override
  String get stepsSyncSuccess => '计步数据已同步成功';

  @override
  String get recentActivities => '近期活动';

  @override
  String get waitingDetections => '等待活动识别...';

  @override
  String get fallBadge => '跌倒';

  @override
  String get settingsTitle => '设置';

  @override
  String get bluetoothAndCloud => '蓝牙与云端连接';

  @override
  String get bluetoothFootwear => '智能鞋夹设备 (BLE)';

  @override
  String get cloudIot => '云端网关 (AWS IoT)';

  @override
  String get scanBle => '搜索';

  @override
  String get disconnectBle => '断开连接';

  @override
  String get reconnectMqtt => '重新连接云端';

  @override
  String get inactivitySection => '久坐防衰提醒';

  @override
  String get inactivityTitle => '长时间久坐不活动提醒';

  @override
  String get inactivityDesc => '当长时间保持静坐未行走时，鞋端将进行温和微振动提醒';

  @override
  String inactivityThreshold(int minutes) {
    return '告警等待时长：$minutes 分钟';
  }

  @override
  String inactivityCooldown(int minutes) {
    return '重复提醒间隔：$minutes 分钟';
  }

  @override
  String get sensorCalibrationSection => '传感器校准';

  @override
  String get sensorCalibrationTitle => '倾角与零偏校准';

  @override
  String get sensorCalibrationDesc => '校准 IMU 惯性传感器以获得精准的计步与姿态';

  @override
  String get calibrateAction => '开始校准';

  @override
  String get appearanceTheme => '外观与主题';

  @override
  String get themeTitle => '应用主题';

  @override
  String get themeDesc => '选择浅色、深色或随系统自动切换。';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色模式';

  @override
  String get themeDark => '深色模式';

  @override
  String get languageRegion => '语言与地区';

  @override
  String get languageTitle => '应用语言';

  @override
  String get languageDesc => '选择您偏好的应用界面显示语言。';

  @override
  String get systemInfo => '系统信息';

  @override
  String get firmwareUpdate => '固件 OTA 在线升级';

  @override
  String get eventLogsTitle => '系统事件日志';

  @override
  String get clearLogs => '清空日志';

  @override
  String get exportLogs => '邮件导出日志';

  @override
  String get studioTitle => 'Studio 动作录制会话';

  @override
  String get studioSubtitle => '54 Hz 高频生物力学姿态采集';

  @override
  String get studioActivityType => '动作类型';

  @override
  String get studioStartRecording => '开始录制';

  @override
  String studioCountdown(int step) {
    return '准备阶段：$step/3';
  }

  @override
  String get studioRecording => '正在高频采集录制中...';

  @override
  String get studioTransmitting => '正在同步生物力学遥测数据...';

  @override
  String get studioSuccess => '数据采集已成功完成！';

  @override
  String get customActivityLabel => '其他 / 自定义标签';

  @override
  String get evtFallForward => '向前跌倒';

  @override
  String get evtFallBackward => '向后跌倒';

  @override
  String get evtFallLateral => '侧向跌倒';

  @override
  String get evtFallRecovery => '跌倒后站起';

  @override
  String get evtStandUp => '站起';

  @override
  String get evtFallGeneric => '跌倒';

  @override
  String get evtFallDetected => '检测到跌倒';

  @override
  String get evtFreeFall => '自由落体（剧烈冲击）';

  @override
  String get evtHighImpact => '剧烈撞击';

  @override
  String get evtStumbleRecover => '绊倒并恢复平衡';

  @override
  String get evtProlongedImmobility => '长时间静止不动';

  @override
  String get evtInactivityAlert => '久坐提醒';

  @override
  String get evtWalk => '日常行走';

  @override
  String get evtRun => '奔跑';

  @override
  String get evtStairs => '爬楼梯';

  @override
  String get evtStairsUp => '上楼梯';

  @override
  String get evtStairsDown => '下楼梯';

  @override
  String get evtCalibration => '传感器校准';

  @override
  String get evtIdle => '静止休息 / 坐姿';

  @override
  String get evtSitDown => '坐姿';

  @override
  String get evtLyingSupine => '仰卧';

  @override
  String get evtLyingProne => '俯卧';

  @override
  String get evtLyingLateral => '侧卧';

  @override
  String get evtLieDown => '躺下 (过渡)';

  @override
  String get evtJump => '跳跃';

  @override
  String get evtActivityTransition => '活动状态转换';

  @override
  String get studioGaugePrepare => '请做好准备：3... 2... 1...';

  @override
  String get studioGaugeVibrateHint => '智能鞋会通过振动提示开始节奏。';

  @override
  String get studioGaugeRecording => '🔴 正在录制中...';

  @override
  String get studioGaugePerformGesture => '请持续执行指定动作，直到进度条结束。';

  @override
  String get studioGaugeSyncing => '⚡ 正在同步生物力学数据...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return '正在传输 $count 帧高频数据...';
  }

  @override
  String get studioGaugeReceivingFrames => '正在通过蓝牙 BLE 接收高频数据帧...';

  @override
  String get studioGaugeSuccess => '✅ 采集已成功完成！';

  @override
  String studioGaugeSamplesSynced(int count) {
    return '已同步 $count 条样本数据。';
  }

  @override
  String get studioGaugeCancelled => '会话已取消';

  @override
  String get studioGaugeErrorTitle => 'Studio 错误';

  @override
  String get studioGaugeErrorFallback => '采集过程中发生错误。';

  @override
  String get fallAlertTitleAcknowledged => '已确认援助';

  @override
  String get fallAlertTitleExhausted => '无紧急联系人响应 — 请拨打 112';

  @override
  String get fallAlertTitleEscalating => '已向紧急联系人发送警报';

  @override
  String get fallAlertTitlePending => '检测到跌倒 — 您还好吗？';

  @override
  String get fallAlertSecondsUnit => '秒';

  @override
  String get fallAlertPendingDesc => '若您未回应，系统将向您的紧急联系人发送警报。';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return '已向第 $rank/$total 位联系人发送警报 — 等待确认…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return '已向第 $rank 位联系人发送警报 — 等待确认…';
  }

  @override
  String get fallAlertEscalatingGeneric => '警报已发送 — 等待确认…';

  @override
  String get fallAlertDefaultContactName => '一位联系人';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return '请放心：$name 已接手处理您的警报';
  }

  @override
  String get fallAlertExhaustedDesc => '在规定时间内无联系人确认援助，请立即联系急救服务。';

  @override
  String get fallAlertCloseScreen => '关闭界面';

  @override
  String get fallAlertImOkayCancel => '我没事（取消警报）';

  @override
  String get fallAlertNeedHelpNow => '我现在需要帮助';

  @override
  String get fallAlertCall112 => '拨打 112';

  @override
  String get eventsHistoryTitle => '事件历史';

  @override
  String get eventsFilterAll => '全部';

  @override
  String get eventsFilterFalls => '跌倒 / 紧急';

  @override
  String get eventsFilterImpacts => '冲击';

  @override
  String get eventsFilterActivity => '活动';

  @override
  String get eventsEmptyTitle => '未检测到事件';

  @override
  String get eventsEmptySubtitle => '此类别记录的生物力学警报和事件将显示在此处。';

  @override
  String get eventsLoadErrorTitle => '加载失败';

  @override
  String get eventsLoadErrorFallback => '发生网络错误。';

  @override
  String get eventLogsEmptySnack => '事件日志为空。';

  @override
  String get eventLogsClearDialogTitle => '清空日志';

  @override
  String get eventLogsClearDialogContent => '确定要清空本地日志中的所有事件吗？';

  @override
  String get eventLogsClearConfirm => '清空';

  @override
  String get eventLogsScreenTitle => '事件日志';

  @override
  String get eventLogsExportTooltip => '通过邮件导出';

  @override
  String get eventLogsClearTooltip => '清空日志';

  @override
  String get eventLogsSearchHint => '搜索日志...';

  @override
  String get eventLogsNoEvents => '暂无记录的事件。';

  @override
  String get eventLogsNoFilterMatch => '没有匹配筛选条件的日志。';

  @override
  String get eventLogsLineCopied => '日志行已复制！';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return '共 $filtered / $total 条事件';
  }

  @override
  String get eventLogsScrollBottom => '底部';

  @override
  String get stepsHistoryScreenTitle => '步数历史';

  @override
  String get stepsSyncingSnack => '正在与服务器同步步数...';

  @override
  String get stepsSyncSuccessSnack => '同步成功！';

  @override
  String get stepsSyncPartialSnack => '部分同步或已延后。';

  @override
  String get stepsSyncNowTooltip => '立即同步';

  @override
  String get stepsLast7Days => '最近 7 天';

  @override
  String get stepsLast30Days => '最近 30 天';

  @override
  String get stepsAveragePerDay => '日均步数';

  @override
  String get stepsBestDay => '最高单日';

  @override
  String get stepsTotalAccumulated => '累计总计';

  @override
  String get stepsLegendWalk => '步行';

  @override
  String get stepsLegendRun => '跑步';

  @override
  String get stepsLegendStairs => '楼梯';

  @override
  String get stepsLegendOther => '其他';

  @override
  String get stepsDailyBreakdown => '每日明细';

  @override
  String stepsCountLabel(int count) {
    return '$count 步';
  }

  @override
  String stepsWalkCount(int count) {
    return '步行: $count';
  }

  @override
  String stepsRunCount(int count) {
    return '跑步: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return '楼梯: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return '其他: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return '蓝牙已连接（$device，MTU: $mtu）';
  }

  @override
  String get gatewayBleScanningTooltip => '蓝牙：正在搜索...';

  @override
  String get gatewayBleConnectingTooltip => '蓝牙：正在连接...';

  @override
  String get gatewayBleDisconnectedTooltip => '蓝牙已断开';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core：已连接（443 端口 WSS，$region）';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core：已断开';

  @override
  String gatewayShoeLabel(String deviceId) {
    return '智能鞋 $deviceId';
  }

  @override
  String get loginPlatformTagline => '生物力学分析平台与物联网网关';

  @override
  String get loginAuthenticating => '正在认证...';

  @override
  String get loginContinueWithGoogle => '使用 Google 继续';

  @override
  String get loginContinueWithMicrosoft => '使用 Microsoft / Azure 继续';

  @override
  String get settingsAccountSectionHeader => '账户与资料';

  @override
  String get settingsDefaultUserName => '用户';

  @override
  String get settingsSystemInfoHeader => '系统信息';

  @override
  String get settingsMobileAppTitle => '移动应用';

  @override
  String get settingsFirmwareTileTitle => '智能鞋固件 (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => '网关与连接';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return '已连接 (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => '正在扫描...';

  @override
  String get settingsBleConnecting => '正在连接...';

  @override
  String settingsTargetDevice(String deviceName) {
    return '目标设备：$deviceName';
  }

  @override
  String get settingsRescanBle => '重新扫描';

  @override
  String get settingsCalibrateShoeAttitude => '校准传感器姿态';

  @override
  String get settingsMqttGatewayDesc => 'WebSockets MQTT SigV4 网关（443 端口）';

  @override
  String get settingsReconnectCloudMqtt => '重新连接云端 MQTT';

  @override
  String get settingsFallSensitivityTitle => '跌倒检测灵敏度';

  @override
  String get settingsFallSensitivitySubtitle => '调整触发警报的置信度阈值';

  @override
  String get settingsBleSyncedLive => '已与智能鞋实时同步';

  @override
  String get settingsBleSyncOnNextConnect => '将在下次蓝牙连接时自动同步';

  @override
  String get settingsSedentaryAlertTitle => '久坐提醒';

  @override
  String get settingsSedentaryAlertSubtitle => '长时间静止后智能鞋将轻柔振动提醒';

  @override
  String get settingsDelayBeforeFirstAlert => '首次提醒等待时长';

  @override
  String get settingsRepeatAlertsTitle => '重复提醒';

  @override
  String get settingsRepeatAlertsSubtitle => '如果您持续久坐，将按固定间隔再次振动提醒';

  @override
  String get settingsRepeatCooldownLabel => '重复间隔（冷却 / 稍后提醒）';

  @override
  String get settingsActiveSurveillanceTitle => '主动监测模式';

  @override
  String get settingsActiveSurveillanceSubtitle => '息屏时保持连接活跃以持续录制和遥测';

  @override
  String get settingsActiveSurveillanceDisabledSnack => '已关闭主动监测模式。';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      '息屏保持 BLE/MQTT 网关目前仅支持 Android，受系统后台限制暂不支持 iOS。';

  @override
  String get settingsBatterySmartTitle => '智能电池管理';

  @override
  String get settingsBatterySmartDesc =>
      '开启监测期间将保持常驻通知。\n如果智能鞋关机或超出范围超过 5 分钟，服务将自动停止以节省电量。';

  @override
  String get settingsFallDetectionHeader => '跌倒检测';

  @override
  String get settingsInactivityHeader => '长时间久坐提醒';

  @override
  String get settingsCalibrationHeader => '传感器姿态校准';

  @override
  String get settingsCalibrationZeroTitle => '姿态校准（零重力偏置）';

  @override
  String get settingsCalibrationZeroSubtitle => '重新校准水平度与机械倾角补偿';

  @override
  String get settingsHealthIntegrationsHeader => '健康数据集成';

  @override
  String get healthConnectSubtitleDefault => '将智能鞋步数导出到您的健康应用（Google Fit 等）';

  @override
  String healthConnectSubtitleSynced(String time) {
    return '已启用 • 上次同步：$time';
  }

  @override
  String get healthConnectDisabledSnack => '已关闭 Google Health Connect 同步。';

  @override
  String get healthConnectAndroidOnlySnack =>
      'Google Health Connect 仅适用于 Android 设备。';

  @override
  String get healthConnectEnabledSnack => '已启用 Google Health Connect 同步！';

  @override
  String get healthConnectPermissionDeniedSnack => '用户拒绝了授权。';

  @override
  String get healthConnectInstallTitle => '需要安装 Health Connect';

  @override
  String get healthConnectInstallContent =>
      '此设备尚未安装 Google Health Connect。\n\n是否前往 Google Play 商店安装并启用同步？';

  @override
  String get healthConnectInstallLater => '稍后';

  @override
  String get healthConnectInstallAction => '安装';

  @override
  String get firmwareUpdateScreenTitle => 'OTA 固件升级';

  @override
  String get firmwareUpToDateTitle => '固件已是最新版本';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return '智能鞋当前版本（$installed）已等于或高于所选云端版本（$cloud）。\n\n是否强制重新下载并刷写该版本？';
  }

  @override
  String get firmwareForceDownload => '强制下载';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return '固件下载成功（$sizeKb KB），SHA-256 校验通过！';
  }

  @override
  String get firmwareSha256Mismatch => '警告：计算得到的 SHA-256 校验值与官方摘要不匹配。';

  @override
  String firmwareDownloadFailed(String error) {
    return '下载失败：$error';
  }

  @override
  String get firmwareNoBleDevice => '未通过蓝牙连接智能鞋。';

  @override
  String get firmwareSelectBinaryPrompt => '请选择或加载固件二进制文件。';

  @override
  String get firmwareCorruptedSha256 => '无法刷写 SHA-256 校验损坏的固件文件。';

  @override
  String get firmwareLaunchOtaButton => '开始 OTA 固件升级';

  @override
  String get settingsFirmwareStateConnected => '（已连接）';

  @override
  String get settingsFirmwareStateCached => '（上次缓存版本）';

  @override
  String get settingsFirmwareReadingVersion => '正在读取版本...';

  @override
  String get settingsFirmwareUnavailable => '不可用（请连接智能鞋）';

  @override
  String get settingsEventLogsSubtitle => '查看最近事件';

  @override
  String get dashboardLogoutConfirmMessage => '确定要退出当前 HealthKicks 会话吗？';

  @override
  String get dashboardLogoutTooltip => '退出登录';

  @override
  String get firmwareBinaryCardTitle => '固件二进制文件 (.bin)';

  @override
  String get firmwareBinaryCardDesc => '下载的文件将在刷写前通过加密 SHA-256 摘要进行校验。';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb KB · 目标版本：$version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'SHA-256 校验通过：$hash...';
  }

  @override
  String get firmwareSha256Invalid => 'SHA-256 校验失败！';

  @override
  String get firmwareNoFileSelected => '未选择文件';

  @override
  String get firmwareDownloadFromCloudLabel => '从云端 (AWS S3) 或 URL 下载';

  @override
  String get firmwareDownloadButton => '下载';

  @override
  String get firmwareUnknownDate => '未知';

  @override
  String get firmwareCloudReleaseTitle => '最新云端版本';

  @override
  String get firmwareCheckLatestTooltip => '检查最新版本';

  @override
  String get firmwareCheckingCloud => '正在服务器上检查最新版本...';

  @override
  String firmwareCloudUnavailable(String error) {
    return '云端信息不可用：$error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return '发现新版本（$version）！';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return '您的固件已是最新版本（$version）。';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• 云端版本：$version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• 发布日期：$date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• 二进制大小：$sizeKb KB';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• 预期 SHA-256 摘要：$hash...';
  }

  @override
  String get calibrationShoeError => '收到来自智能鞋的校准错误。';

  @override
  String calibrationCommandFailed(String error) {
    return '发送指令失败：$error';
  }

  @override
  String get calibrationDialogTitle => '姿态校准';

  @override
  String get calibrationBleDisconnectedWarning => '智能鞋未通过蓝牙连接。请先建立连接再开始校准。';

  @override
  String get calibrationInstructions =>
      '1. 将智能鞋平放在水平平面上（鞋底完全放平）。\n\n2. 点击“开始”。智能鞋必须保持完全静止 4 秒钟。\n\n3. 双次震动将确认校准成功并保存至内存。';

  @override
  String get calibrationMeasuring => '正在测量姿态...\n请勿移动智能鞋。';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return '剩余 $seconds 秒';
  }

  @override
  String get calibrationSuccessMessage => '校准成功！\n重力对齐配置已保存。';

  @override
  String get calibrationFailedFallback => '校准失败。';

  @override
  String get calibrationStartButton => '开始';

  @override
  String get calibrationFinishButton => '完成';

  @override
  String get logExportCopiedSnack => '日志已复制到剪贴板！';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'HealthKicks 事件日志 - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack => '无法打开邮件应用。日志已复制到剪贴板。';

  @override
  String get logExportDialogTitle => '导出日志';

  @override
  String logExportEventCount(int count) {
    return '通过邮件发送 $count 条事件。';
  }

  @override
  String get logExportRecipientLabel => '收件人（可选）';

  @override
  String get logExportRecipientHint => '例如：support@healthkicks.fr';

  @override
  String get logExportCopyButton => '复制';

  @override
  String get logExportSendButton => '发送';

  @override
  String get studioCaptureSuccessMessage => '采集成功完成';

  @override
  String get studioDialogTitle => 'Studio 录制';

  @override
  String get studioRecentlyUsed => '最近使用';

  @override
  String get studioCustomLabelField => '自定义标签';

  @override
  String get studioCustomLabelHint => '例如：跳绳、深蹲...';

  @override
  String get studioDurationFixed => '时长：5 秒';
}
