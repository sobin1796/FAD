import 'dart:io';
import 'package:appinio_social_share/appinio_social_share.dart';

final socialShare = AppinioSocialShare();

Future<void> shareOnPlatform(String text) async {
  if (Platform.isAndroid) {
    // Use system share instead
    await socialShare.android.shareToSystem("Share", text, null);
  } else if (Platform.isIOS) {
    await socialShare.iOS.shareToSystem(
      text,
    );
  }
}
