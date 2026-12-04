// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'هيلث كيكس موبايل';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get refresh => 'تحديث';

  @override
  String get confirm => 'تأكيد';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get connected => 'متصل';

  @override
  String get disconnected => 'غير متصل';

  @override
  String get status => 'الحالة';

  @override
  String get details => 'التفاصيل';

  @override
  String get error => 'خطأ';

  @override
  String get success => 'نجاح';

  @override
  String get active => 'نشط';

  @override
  String get inactive => 'غير نشط';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginSubtitle => 'ادخل إلى مساحتك في هيلث كيكس';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get deleteAccount => 'حذف حسابي';

  @override
  String get deleteAccountConfirmTitle => 'هل تريد حذف حسابك؟';

  @override
  String get deleteAccountConfirmMessage =>
      'هذا الإجراء لا رجعة فيه. سيتم حذف بيانات ملفك الشخصي وسجل خطواتك وتنبيهات السقوط وجهات اتصال الطوارئ نهائياً. سيتم فصل بيانات الحساسات مجهولة الهوية عن هويتك.';

  @override
  String get deleteAccountConfirmButton => 'حذف نهائياً';

  @override
  String get deleteAccountSuccess => 'تم حذف حسابك بنجاح.';

  @override
  String get deleteAccountError => 'فشل حذف الحساب.';

  @override
  String get sessionChecking => 'جارٍ التحقق من الجلسة...';

  @override
  String get invalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صالحة.';

  @override
  String get dashboardTitle => 'لوحة تحكم البوابة';

  @override
  String get bluetoothCardTitle => 'البلوتوث منخفض الطاقة';

  @override
  String get cloudCardTitle => 'سحابة AWS IoT Core';

  @override
  String get testHaptic => 'اختبار الاهتزاز';

  @override
  String get testHapticDesc => 'تشغيل نبضة اهتزازية تجريبية';

  @override
  String get studioSessionButton => 'جلسة الاستوديو';

  @override
  String get hapticSuccess => 'تم إرسال الاهتزاز بنجاح';

  @override
  String get stepsToday => 'خطوات اليوم';

  @override
  String stepsGoal(int goal) {
    return 'الهدف: $goal خطوة';
  }

  @override
  String get cadence => 'معدل الخطوات';

  @override
  String get spmUnit => 'خطوة/د';

  @override
  String get stepsHistory => 'سجل عداد الخطوات';

  @override
  String get syncSteps => 'مزامنة الخطوات';

  @override
  String get stepsSyncSuccess => 'تمت مزامنة الخطوات بنجاح';

  @override
  String get recentActivities => 'الأنشطة الأخيرة';

  @override
  String get waitingDetections => 'في انتظار عمليات الرصد...';

  @override
  String get fallBadge => 'سقوط';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get bluetoothAndCloud => 'البلوتوث والسحابة';

  @override
  String get bluetoothFootwear => 'الحذاء المتصل (BLE)';

  @override
  String get cloudIot => 'بوابة السحابة (AWS IoT)';

  @override
  String get scanBle => 'بحث';

  @override
  String get disconnectBle => 'قطع الاتصال';

  @override
  String get reconnectMqtt => 'إعادة الاتصال بالسحابة';

  @override
  String get inactivitySection => 'تنبيه الخمول المطول';

  @override
  String get inactivityTitle => 'تنبيه الخمول المطول';

  @override
  String get inactivityDesc =>
      'يهتز الحذاء بهدوء بعد الجلوس لفترة طويلة دون حركة';

  @override
  String inactivityThreshold(int minutes) {
    return 'المدة قبل التنبيه: $minutes دقيقة';
  }

  @override
  String inactivityCooldown(int minutes) {
    return 'مهلة التكرار: $minutes دقيقة';
  }

  @override
  String get sensorCalibrationSection => 'معايرة الحساس';

  @override
  String get sensorCalibrationTitle => 'معايرة زاوية الميل';

  @override
  String get sensorCalibrationDesc =>
      'إعادة معايرة حساس IMU لضمان دقة احتساب الخطوات وتحديد الاتجاه';

  @override
  String get calibrateAction => 'معايرة';

  @override
  String get appearanceTheme => 'المظهر والسمة';

  @override
  String get themeTitle => 'سمة التطبيق';

  @override
  String get themeDesc => 'اختر الوضع الفاتح أو الداكن أو التلقائي للنظام.';

  @override
  String get themeSystem => 'تلقائي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageRegion => 'اللغة والمنطقة';

  @override
  String get languageTitle => 'لغة التطبيق';

  @override
  String get languageDesc => 'اختر لغة عرض واجهة التطبيق.';

  @override
  String get systemInfo => 'معلومات النظام';

  @override
  String get firmwareUpdate => 'تحديث البرنامج الثابت (OTA)';

  @override
  String get eventLogsTitle => 'سجل الأحداث';

  @override
  String get clearLogs => 'مسح السجلات';

  @override
  String get exportLogs => 'تصدير عبر البريد';

  @override
  String get studioTitle => 'جلسة تسجيل الاستوديو';

  @override
  String get studioSubtitle => 'تسجيل حركي حيوي عالي الدقة بتردد 54 هرتز';

  @override
  String get studioActivityType => 'نوع النشاط';

  @override
  String get studioStartRecording => 'بدء التسجيل';

  @override
  String studioCountdown(int step) {
    return 'استعد: $step/3';
  }

  @override
  String get studioRecording => 'التسجيل جارٍ الآن...';

  @override
  String get studioTransmitting => 'مزامنة البيانات الحركية...';

  @override
  String get studioSuccess => 'اكتمل التسجيل بنجاح!';

  @override
  String get customActivityLabel => 'أخرى / مخصص';

  @override
  String get evtFallForward => 'سقوط إلى الأمام';

  @override
  String get evtFallBackward => 'سقوط إلى الخلف';

  @override
  String get evtFallLateral => 'سقوط جانبي';

  @override
  String get evtFallRecovery => 'نهوض بعد سقوط';

  @override
  String get evtStandUp => 'نهوض';

  @override
  String get evtFallGeneric => 'سقوط';

  @override
  String get evtFallDetected => 'تم رصد سقوط';

  @override
  String get evtFreeFall => 'سقوط حر (صدمة عنيفة)';

  @override
  String get evtHighImpact => 'صدمة قوية';

  @override
  String get evtStumbleRecover => 'تعثر مع استعادة التوازن';

  @override
  String get evtProlongedImmobility => 'سكون مطول';

  @override
  String get evtInactivityAlert => 'تنبيه الخمول';

  @override
  String get evtWalk => 'مشي';

  @override
  String get evtRun => 'جري';

  @override
  String get evtStairs => 'درج';

  @override
  String get evtStairsUp => 'درج (صعود)';

  @override
  String get evtStairsDown => 'درج (نزول)';

  @override
  String get evtCalibration => 'معايرة الحساسات';

  @override
  String get evtIdle => 'راحة / جلوس';

  @override
  String get evtSitDown => 'جالس';

  @override
  String get evtLyingSupine => 'استلقاء على الظهر';

  @override
  String get evtLyingProne => 'استلقاء على البطن';

  @override
  String get evtLyingLateral => 'استلقاء جانبي';

  @override
  String get evtLieDown => 'الاستلقاء (انتقال)';

  @override
  String get evtJump => 'قفز';

  @override
  String get evtActivityTransition => 'تغير النشاط';

  @override
  String get studioGaugePrepare => 'استعد: 3... 2... 1...';

  @override
  String get studioGaugeVibrateHint => 'يهتز الحذاء لضبط إيقاع البداية.';

  @override
  String get studioGaugeRecording => '🔴 جارٍ التسجيل...';

  @override
  String get studioGaugePerformGesture =>
      'قم بالحركة المطلوبة حتى يكتمل الشريط.';

  @override
  String get studioGaugeSyncing => '⚡ جارٍ مزامنة البيانات البيوميكانيكية...';

  @override
  String studioGaugeTransferringFrames(int count) {
    return 'جارٍ نقل $count إطارًا عالي التردد...';
  }

  @override
  String get studioGaugeReceivingFrames =>
      'جارٍ استقبال الإطارات عالية التردد عبر BLE...';

  @override
  String get studioGaugeSuccess => '✅ اكتمل التسجيل بنجاح!';

  @override
  String studioGaugeSamplesSynced(int count) {
    return 'تمت مزامنة $count عينة.';
  }

  @override
  String get studioGaugeCancelled => 'تم إلغاء الجلسة';

  @override
  String get studioGaugeErrorTitle => 'خطأ في الاستوديو';

  @override
  String get studioGaugeErrorFallback => 'حدث خطأ أثناء التسجيل.';

  @override
  String get fallAlertTitleAcknowledged => 'تم تأكيد المساعدة';

  @override
  String get fallAlertTitleExhausted => 'لم يرد أي جهة اتصال — اتصل بالرقم 112';

  @override
  String get fallAlertTitleEscalating => 'تم إرسال التنبيه إلى جهات الاتصال';

  @override
  String get fallAlertTitlePending => 'تم اكتشاف سقوط — هل أنت بخير؟';

  @override
  String get fallAlertSecondsUnit => 'ثوانٍ';

  @override
  String get fallAlertPendingDesc =>
      'في حال عدم الرد، سيتم إرسال تنبيه إلى جهات الاتصال في حالات الطوارئ.';

  @override
  String fallAlertEscalatingRankTotal(int rank, int total) {
    return 'تم إرسال التنبيه إلى جهة الاتصال رقم $rank من $total — بانتظار التأكيد…';
  }

  @override
  String fallAlertEscalatingRankOnly(int rank) {
    return 'تم إرسال التنبيه إلى جهة الاتصال رقم $rank — بانتظار التأكيد…';
  }

  @override
  String get fallAlertEscalatingGeneric =>
      'تم إرسال التنبيه — بانتظار التأكيد…';

  @override
  String get fallAlertDefaultContactName => 'أحد المقربين';

  @override
  String fallAlertAcknowledgedBy(String name) {
    return 'اطمئن: تولى $name التعامل مع تنبيهك';
  }

  @override
  String get fallAlertExhaustedDesc =>
      'لم يتمكن أي شخص من تأكيد المساعدة في الوقت المحدد. اتصل بخدمات الطوارئ فورًا.';

  @override
  String get fallAlertCloseScreen => 'إغلاق الشاشة';

  @override
  String get fallAlertImOkayCancel => 'أنا بخير (إلغاء التنبيه)';

  @override
  String get fallAlertNeedHelpNow => 'أحتاج إلى المساعدة الآن';

  @override
  String get fallAlertCall112 => 'الاتصال بالرقم 112';

  @override
  String get eventsHistoryTitle => 'سجل الأحداث';

  @override
  String get eventsFilterAll => 'الكل';

  @override
  String get eventsFilterFalls => 'السقوط / الطوارئ';

  @override
  String get eventsFilterImpacts => 'الصدمات';

  @override
  String get eventsFilterActivity => 'النشاط';

  @override
  String get eventsEmptyTitle => 'لم يتم اكتشاف أي أحداث';

  @override
  String get eventsEmptySubtitle =>
      'ستظهر هنا التنبيهات والأحداث البيوميكانيكية المسجلة لهذه الفئة.';

  @override
  String get eventsLoadErrorTitle => 'خطأ في التحميل';

  @override
  String get eventsLoadErrorFallback => 'حدث خطأ في الشبكة.';

  @override
  String get eventLogsEmptySnack => 'سجل الأحداث فارغ.';

  @override
  String get eventLogsClearDialogTitle => 'مسح السجلات';

  @override
  String get eventLogsClearDialogContent =>
      'هل تريد حقًا مسح جميع الأحداث من السجل المحلي؟';

  @override
  String get eventLogsClearConfirm => 'مسح';

  @override
  String get eventLogsScreenTitle => 'سجل الأحداث';

  @override
  String get eventLogsExportTooltip => 'تصدير عبر البريد الإلكتروني';

  @override
  String get eventLogsClearTooltip => 'مسح السجل';

  @override
  String get eventLogsSearchHint => 'البحث في السجلات...';

  @override
  String get eventLogsNoEvents => 'لم يتم تسجيل أي أحداث.';

  @override
  String get eventLogsNoFilterMatch => 'لا توجد سجلات تطابق عامل التصفية.';

  @override
  String get eventLogsLineCopied => 'تم نسخ سطر السجل!';

  @override
  String eventLogsTotalCount(int filtered, int total) {
    return 'الإجمالي: $filtered / $total حدثًا';
  }

  @override
  String get eventLogsScrollBottom => 'الأسفل';

  @override
  String get stepsHistoryScreenTitle => 'سجل الخطوات';

  @override
  String get stepsSyncingSnack => 'جارٍ مزامنة الخطوات مع الخادم...';

  @override
  String get stepsSyncSuccessSnack => 'تمت المزامنة بنجاح!';

  @override
  String get stepsSyncPartialSnack => 'مزامنة جزئية أو مؤجلة.';

  @override
  String get stepsSyncNowTooltip => 'المزامنة الآن';

  @override
  String get stepsLast7Days => 'آخر 7 أيام';

  @override
  String get stepsLast30Days => 'آخر 30 يومًا';

  @override
  String get stepsAveragePerDay => 'المتوسط اليومي';

  @override
  String get stepsBestDay => 'أفضل يوم';

  @override
  String get stepsTotalAccumulated => 'الإجمالي التراكمي';

  @override
  String get stepsLegendWalk => 'مشي';

  @override
  String get stepsLegendRun => 'جري';

  @override
  String get stepsLegendStairs => 'الدرج';

  @override
  String get stepsLegendOther => 'أخرى';

  @override
  String get stepsDailyBreakdown => 'التفصيل اليومي';

  @override
  String stepsCountLabel(int count) {
    return '$count خطوة';
  }

  @override
  String stepsWalkCount(int count) {
    return 'مشي: $count';
  }

  @override
  String stepsRunCount(int count) {
    return 'جري: $count';
  }

  @override
  String stepsStairsCount(int count) {
    return 'الدرج: $count';
  }

  @override
  String stepsOtherCount(int count) {
    return 'أخرى: $count';
  }

  @override
  String gatewayBleConnectedTooltip(String device, int mtu) {
    return 'البلوتوث متصل ($device، MTU: $mtu)';
  }

  @override
  String get gatewayBleScanningTooltip => 'البلوتوث: جارٍ البحث...';

  @override
  String get gatewayBleConnectingTooltip => 'البلوتوث: جارٍ الاتصال...';

  @override
  String get gatewayBleDisconnectedTooltip => 'البلوتوث غير متصل';

  @override
  String gatewayMqttConnectedTooltip(String region) {
    return 'AWS IoT Core: متصل (المنفذ 443 WSS، $region)';
  }

  @override
  String get gatewayMqttDisconnectedTooltip => 'AWS IoT Core: غير متصل';

  @override
  String gatewayShoeLabel(String deviceId) {
    return 'الحذاء $deviceId';
  }

  @override
  String get loginPlatformTagline =>
      'منصة التحليل البيوميكانيكي وبوابة إنترنت الأشياء';

  @override
  String get loginAuthenticating => 'جارٍ المصادقة...';

  @override
  String get loginContinueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get loginContinueWithMicrosoft =>
      'المتابعة باستخدام Microsoft / Azure';

  @override
  String get settingsAccountSectionHeader => 'الحساب والملف الشخصي';

  @override
  String get settingsDefaultUserName => 'المستخدم';

  @override
  String get settingsSystemInfoHeader => 'معلومات النظام';

  @override
  String get settingsMobileAppTitle => 'تطبيق الهاتف المحمول';

  @override
  String get settingsFirmwareTileTitle =>
      'البرنامج الثابت للحذاء الذكي (ESP32-S3)';

  @override
  String get settingsGatewaySectionHeader => 'البوابة والاتصال';

  @override
  String settingsBleConnectedMtu(int mtu) {
    return 'متصل (MTU: $mtu)';
  }

  @override
  String get settingsBleScanning => 'جارٍ المسح...';

  @override
  String get settingsBleConnecting => 'جارٍ الاتصال...';

  @override
  String settingsTargetDevice(String deviceName) {
    return 'الجهاز المستهدف: $deviceName';
  }

  @override
  String get settingsRescanBle => 'إعادة المسح';

  @override
  String get settingsCalibrateShoeAttitude => 'معايرة ميل المستشعر';

  @override
  String get settingsMqttGatewayDesc =>
      'بوابة WebSockets MQTT SigV4 (المنفذ 443)';

  @override
  String get settingsReconnectCloudMqtt => 'إعادة الاتصال بـ Cloud MQTT';

  @override
  String get settingsFallSensitivityTitle => 'حساسية اكتشاف السقوط';

  @override
  String get settingsFallSensitivitySubtitle =>
      'اضبط عتبة الثقة لتفعيل التنبيهات';

  @override
  String get settingsBleSyncedLive => 'متزامن مباشرة مع الحذاء';

  @override
  String get settingsBleSyncOnNextConnect =>
      'ستتم المزامنة عند اتصال BLE القادم';

  @override
  String get settingsSedentaryAlertTitle => 'تنبيه الخمول';

  @override
  String get settingsSedentaryAlertSubtitle =>
      'اهتزاز خفيف في الحذاء بعد فترة طويلة من عدم الحركة';

  @override
  String get settingsDelayBeforeFirstAlert => 'المدة قبل أول تنبيه';

  @override
  String get settingsRepeatAlertsTitle => 'تكرار التنبيهات';

  @override
  String get settingsRepeatAlertsSubtitle =>
      'يهتز الحذاء على فترات منتظمة إذا بقيت جالسًا';

  @override
  String get settingsRepeatCooldownLabel => 'مهلة التكرار (التهدئة / الغفوة)';

  @override
  String get settingsActiveSurveillanceTitle => 'وضع المراقبة النشطة';

  @override
  String get settingsActiveSurveillanceSubtitle =>
      'يبقي الاتصال نشطًا عند إطفاء الشاشة للتسجيل والقياس عن بُعد';

  @override
  String get settingsActiveSurveillanceDisabledSnack =>
      'تم تعطيل وضع المراقبة النشطة.';

  @override
  String get settingsActiveSurveillanceAndroidOnly =>
      'إبقاء بوابة BLE/MQTT نشطة عند إطفاء الشاشة متاح حاليًا لنظام Android فقط ولا يدعم iOS بسبب قيود التشغيل في الخلفية.';

  @override
  String get settingsBatterySmartTitle => 'إدارة ذكية للبطارية';

  @override
  String get settingsBatterySmartDesc =>
      'يظل إشعار دائم ظاهرًا طالما أن المراقبة نشطة.\nإذا أُغلق الحذاء أو خرج عن النطاق لأكثر من 5 دقائق، تتوقف الخدمة تلقائيًا لتوفير البطارية.';

  @override
  String get settingsFallDetectionHeader => 'اكتشاف السقوط';

  @override
  String get settingsInactivityHeader => 'تذكير الخمول المطوّل';

  @override
  String get settingsCalibrationHeader => 'معايرة المستشعر (الميل)';

  @override
  String get settingsCalibrationZeroTitle => 'معايرة الميل (تصفير الجاذبية)';

  @override
  String get settingsCalibrationZeroSubtitle =>
      'يعيد معايرة الأفقية وتعويض الميل الميكانيكي';

  @override
  String get settingsHealthIntegrationsHeader => 'تكاملات الصحة (CONNECTIVITY)';

  @override
  String get healthConnectSubtitleDefault =>
      'تصدير خطوات الحذاء إلى تطبيقات الصحة (Google Fit وغيرها)';

  @override
  String healthConnectSubtitleSynced(String time) {
    return 'نشط • آخر مزامنة: $time';
  }

  @override
  String get healthConnectDisabledSnack =>
      'تم تعطيل مزامنة Google Health Connect.';

  @override
  String get healthConnectAndroidOnlySnack =>
      'يتوفر Google Health Connect على أجهزة Android فقط.';

  @override
  String get healthConnectEnabledSnack =>
      'تم تفعيل مزامنة Google Health Connect!';

  @override
  String get healthConnectPermissionDeniedSnack =>
      'تم رفض الإذن من قِبل المستخدم.';

  @override
  String get healthConnectInstallTitle => 'مطلوب Health Connect';

  @override
  String get healthConnectInstallContent =>
      'تطبيق Google Health Connect غير مثبت على هذا الجهاز.\n\nهل ترغب في فتح متجر Google Play لتثبيته وتفعيل المزامنة؟';

  @override
  String get healthConnectInstallLater => 'لاحقًا';

  @override
  String get healthConnectInstallAction => 'تثبيت';

  @override
  String get firmwareUpdateScreenTitle =>
      'تحديث البرنامج الثابت عبر الهواء (OTA)';

  @override
  String get firmwareUpToDateTitle => 'البرنامج الثابت محدّث بالفعل';

  @override
  String firmwareUpToDateMessage(String installed, String cloud) {
    return 'الإصدار المثبت على الحذاء ($installed) مماثل أو أحدث من الإصدار السحابي المحدد ($cloud).\n\nهل تريد فرض إعادة التنزيل والتثبيت؟';
  }

  @override
  String get firmwareForceDownload => 'فرض التنزيل';

  @override
  String firmwareDownloadSuccess(String sizeKb) {
    return 'تم تنزيل الملف الثنائي بنجاح ($sizeKb كيلوبايت). تم التحقق من SHA-256!';
  }

  @override
  String get firmwareSha256Mismatch =>
      'تنبيه: قيمة SHA-256 المحسوبة لا تطابق البصمة الرسمية.';

  @override
  String firmwareDownloadFailed(String error) {
    return 'فشل التنزيل: $error';
  }

  @override
  String get firmwareNoBleDevice => 'لا يوجد حذاء متصل عبر BLE.';

  @override
  String get firmwareSelectBinaryPrompt => 'يرجى تحديد أو تحميل ملف ثنائي.';

  @override
  String get firmwareCorruptedSha256 =>
      'لا يمكن تثبيت ملف ثنائي ببصمة SHA-256 تالفة.';

  @override
  String get firmwareLaunchOtaButton => 'بدء التحديث عبر الهواء (OTA)';

  @override
  String get settingsFirmwareStateConnected => ' (متصل)';

  @override
  String get settingsFirmwareStateCached => ' (آخر إصدار محفوظ)';

  @override
  String get settingsFirmwareReadingVersion => 'جارٍ قراءة الإصدار...';

  @override
  String get settingsFirmwareUnavailable => 'غير متاح (قم بتوصيل الحذاء)';

  @override
  String get settingsEventLogsSubtitle => 'عرض الأحداث الأخيرة';

  @override
  String get dashboardLogoutConfirmMessage =>
      'هل أنت متأكد من رغبتك في تسجيل الخروج من جلسة HealthKicks؟';

  @override
  String get dashboardLogoutTooltip => 'تسجيل الخروج';

  @override
  String get firmwareBinaryCardTitle => 'ملف البرنامج الثابت الثنائي (.bin)';

  @override
  String get firmwareBinaryCardDesc =>
      'سيتم التحقق من الملف الذي تم تنزيله عبر بصمة SHA-256 التشفيرية قبل التثبيت.';

  @override
  String firmwareBinaryFileMeta(String sizeKb, String version) {
    return '$sizeKb كيلوبايت · الهدف: $version';
  }

  @override
  String firmwareSha256Verified(String hash) {
    return 'تم التحقق من SHA-256: $hash...';
  }

  @override
  String get firmwareSha256Invalid => 'بصمة SHA-256 غير مطابقة!';

  @override
  String get firmwareNoFileSelected => 'لم يتم تحديد أي ملف';

  @override
  String get firmwareDownloadFromCloudLabel =>
      'التنزيل من السحابة (AWS S3) أو عبر رابط URL';

  @override
  String get firmwareDownloadButton => 'تنزيل';

  @override
  String get firmwareUnknownDate => 'غير معروف';

  @override
  String get firmwareCloudReleaseTitle => 'أحدث إصدار سحابي';

  @override
  String get firmwareCheckLatestTooltip => 'التحقق من أحدث إصدار';

  @override
  String get firmwareCheckingCloud => 'جارٍ البحث عن أحدث إصدار على الخادم...';

  @override
  String firmwareCloudUnavailable(String error) {
    return 'المعلومات السحابية غير متاحة: $error';
  }

  @override
  String firmwareNewVersionAvailable(String version) {
    return 'يتوفر إصدار جديد ($version)!';
  }

  @override
  String firmwareUpToDateBanner(String version) {
    return 'البرنامج الثابت لديك محدّث ($version).';
  }

  @override
  String firmwareMetaCloudVersion(String version) {
    return '• الإصدار السحابي: $version';
  }

  @override
  String firmwareMetaReleaseDate(String date) {
    return '• تاريخ الإصدار: $date';
  }

  @override
  String firmwareMetaBinarySize(String sizeKb) {
    return '• حجم الملف الثنائي: $sizeKb كيلوبايت';
  }

  @override
  String firmwareMetaExpectedSha256(String hash) {
    return '• بصمة SHA-256 المتوقعة: $hash...';
  }

  @override
  String get calibrationShoeError => 'تم استلام خطأ في المعايرة من الحذاء.';

  @override
  String calibrationCommandFailed(String error) {
    return 'فشل إرسال الأمر: $error';
  }

  @override
  String get calibrationDialogTitle => 'معايرة الميل';

  @override
  String get calibrationBleDisconnectedWarning =>
      'الحذاء غير متصل عبر BLE. يرجى إنشاء الاتصال قبل بدء المعايرة.';

  @override
  String get calibrationInstructions =>
      '1. ضع الحذاء على سطح مستوٍ وأفقي (النعل مسطح تماماً).\n\n2. انقر على \"بدء\". يجب أن يظل الحذاء ثابتاً تماماً لمدة 4 ثوانٍ.\n\n3. سيعمل اهتزاز مزدوج على تأكيد النجاح والحفظ في الذاكرة.';

  @override
  String get calibrationMeasuring => 'جارٍ قياس الميل...\nلا تحرك الحذاء.';

  @override
  String calibrationRemainingSeconds(String seconds) {
    return 'المتبقي $seconds ثانية';
  }

  @override
  String get calibrationSuccessMessage =>
      'تمت المعايرة بنجاح!\nتم حفظ محاذاة الجاذبية الآن.';

  @override
  String get calibrationFailedFallback => 'فشلت المعايرة.';

  @override
  String get calibrationStartButton => 'بدء';

  @override
  String get calibrationFinishButton => 'إنهاء';

  @override
  String get logExportCopiedSnack => 'تم نسخ السجلات إلى الحافظة!';

  @override
  String logExportEmailSubject(String deviceId, String date) {
    return 'سجل أحداث HealthKicks - $deviceId - $date';
  }

  @override
  String get logExportEmailFailedSnack =>
      'تعذر فتح تطبيق البريد الإلكتروني. تم نسخ السجلات إلى الحافظة.';

  @override
  String get logExportDialogTitle => 'تصدير السجل';

  @override
  String logExportEventCount(int count) {
    return 'إرسال $count أحداث عبر البريد الإلكتروني.';
  }

  @override
  String get logExportRecipientLabel => 'المستلم (اختياري)';

  @override
  String get logExportRecipientHint => 'مثال: support@healthkicks.fr';

  @override
  String get logExportCopyButton => 'نسخ';

  @override
  String get logExportSendButton => 'إرسال';

  @override
  String get studioCaptureSuccessMessage => 'تم التقاط التسجيل بنجاح';

  @override
  String get studioDialogTitle => 'تسجيل الاستوديو';

  @override
  String get studioRecentlyUsed => 'المستخدمة مؤخراً';

  @override
  String get studioCustomLabelField => 'تسمية مخصصة';

  @override
  String get studioCustomLabelHint => 'مثال: نط_الحبل، القرفصاء...';

  @override
  String get studioDurationFixed => 'المدة: 5 ثوانٍ';
}
