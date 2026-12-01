import 'package:flutter/widgets.dart';
import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

/// Safe non-null lookup for [AppLocalizations], falling back to French
/// when a widget is rendered in isolation without localization delegates.
AppLocalizations appLocalizationsOf(BuildContext context) {
  return AppLocalizations.of(context) ??
      lookupAppLocalizations(const Locale('fr'));
}

/// Domain helpers extending the generated [AppLocalizations] class.
extension AppLocalizationsX on AppLocalizations {
  /// ISO language code of the active localization (alias for [localeName]).
  String get languageCode => localeName;

  /// Translates specific biomechanical activity codes or fall event types.
  String translateEventType(String eventType) {
    switch (eventType.toLowerCase()) {
      case 'fall_forward':
        return evtFallForward;
      case 'fall_backward':
        return evtFallBackward;
      case 'fall_lateral':
        return evtFallLateral;
      case 'fall_recovery':
        return evtFallRecovery;
      case 'stand_up':
        return evtStandUp;
      case 'fall_generic':
        return evtFallGeneric;
      case 'fall':
      case 'fall_detected':
        return evtFallDetected;
      case 'free_fall':
        return evtFreeFall;
      case 'high_impact':
        return evtHighImpact;
      case 'stumble_recover':
        return evtStumbleRecover;
      case 'prolonged_immobility':
        return evtProlongedImmobility;
      case 'inactivity_alert':
        return evtInactivityAlert;
      case 'walk':
      case 'walking':
        return evtWalk;
      case 'run':
      case 'running':
        return evtRun;
      case 'stairs_up':
        return evtStairsUp;
      case 'stairs_down':
        return evtStairsDown;
      case 'stairs':
        return evtStairs;
      case 'calibration':
      case 'sensor_calibration':
        return evtCalibration;
      case 'idle':
        return evtIdle;
      case 'sit_down':
      case 'sit':
        return evtSitDown;
      case 'lying_supine':
        return evtLyingSupine;
      case 'lying_prone':
        return evtLyingProne;
      case 'lying_lateral':
        return evtLyingLateral;
      case 'lie_down':
        return evtLieDown;
      case 'jump':
        return evtJump;
      case 'activity_transition':
        return evtActivityTransition;
      default:
        return eventType.replaceAll('_', ' ');
    }
  }
}
