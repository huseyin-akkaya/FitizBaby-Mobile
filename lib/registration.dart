import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'account.dart';

class Registration {
  static const _browser = MethodChannel('fitizbaby/registration');

  // Use the same web origin as the API, without forwarding login form data.
  static Uri page(String origin) {
    final site = Uri.tryParse(origin);
    if (site == null ||
        site.host.isEmpty ||
        site.userInfo.isNotEmpty ||
        site.hasQuery ||
        site.hasFragment ||
        (site.path.isNotEmpty && site.path != '/') ||
        (site.scheme != 'https' &&
            !(kDebugMode &&
                site.scheme == 'http' &&
                const {
                  'localhost',
                  '127.0.0.1',
                  '10.0.2.2',
                }.contains(site.host)))) {
      throw const FormatException('Geçersiz web adresi');
    }
    return site.resolve('/register');
  }

  static Future<void> open() async {
    await _browser.invokeMethod<void>(
      'openRegistration',
      page(Account.origin).toString(),
    );
  }
}
