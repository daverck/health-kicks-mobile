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
}
