

import 'package:adiyogi/translations_generated/translations.g.dart';

enum AppVideoType {
  network,
  live,
  drm,
  file,
}

enum RootTabs { home, wisdom, explore, yoga, ieo, sgex }

enum Weekday {
  mon(1, 'Monday'),
  tue(2, 'Tuesday'),
  wed(3, 'Wednesday'),
  thu(4, 'Thursday'),
  fri(5, 'Friday'),
  sat(6, 'Saturday'),
  sun(7, 'Sunday');

  const Weekday(this.value, this.name);
  final int value;
  final String name;

  String get twoLetterCode {
    switch (this) {
      case Weekday.mon:
        return t.common.mo;
      case Weekday.tue:
        return t.common.tu;
      case Weekday.wed:
        return t.common.we;
      case Weekday.thu:
        return t.common.th;
      case Weekday.fri:
        return t.common.fr;
      case Weekday.sat:
        return t.common.sa;
      case Weekday.sun:
        return t.common.su;
    }
  }

  String get weekdayName => name;
  static String getTwoLetterWeekday(DateTime date) {
    final day =
        Weekday.values[date.weekday - 1].name.toString().substring(0, 2).toLowerCase();
    if (day == "mo") {
      return t.common.mo;
    } else if (day == "tu") {
      return t.common.tu;
    } else if (day == "we") {
      return t.common.we;
    } else if (day == "th") {
      return t.common.th;
    } else if (day == "fr") {
      return t.common.fr;
    } else if (day == "sa") {
      return t.common.sa;
    } else if (day == "su") {
      return t.common.su;
    }
    return '';
  }

  static Weekday fromId(int weekday) {
    return Weekday.values[weekday - 1];
  }
}

enum UserLoginAuthType { login, signup }

enum LoginMethod { phone, email, google, apple }

enum OtpState { idle, changing, detect }

/// adding social share related enums in common types
/// so that they can be used in multiple places

// enum ShareSource {

// /**
//  * <home_page,pm_streak_page,pm_minute_page,milestone_page, achievement_screen,profile>
//  */

//   const ShareSource(this.value);
//   final String value;
// }

enum ShareType { dailyWisdom, streak, milestone, achievement, badges }

enum SharePlatform {
  whatsapp('WA'),
  instagram('Insta'),
  twitter('twitter'),
  facebook('fb'),
  ios('Ios'),
  messages('Messages');

  const SharePlatform(this.value);
  final String value;
}

enum SocialMediaApps {
  whatsapp('whatsapp'),
  instagramStories('instagram_stories'),
  twitter('twitter'),
  messenger('messenger'),
  facebook('facebook'),
  messengerLite('messenger-lite'),
  telegram('telegram'),
  instagram('instagram'),
  smsMessage('message'),
  facebookLite('facebook-lite'),
  facebookStories('facebook_stories'),
  saveImage('save_image'),
  saveQr('save_qr'),
  systemShare('system_share');

  const SocialMediaApps(this.value);
  final String value;
}

