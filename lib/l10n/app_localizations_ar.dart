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
}
