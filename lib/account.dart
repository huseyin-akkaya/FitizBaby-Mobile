import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'models/product.dart';

class Account extends ChangeNotifier {
  Account(this.client, this.expired);
  final http.Client client;
  final VoidCallback expired;
  String? cookie, id;
  List<Product> products = [];
  Set<String> favorites = {};
  bool saving = false;
  int changeCount = 0;
  // The hosted app serves both /register and /api from the same origin.
  static const site = String.fromEnvironment(
    'FITIZBABY_URL',
    defaultValue: 'https://fitizbaby-demo.onrender.com',
  );
  static const base = site != ''
      ? site
      : String.fromEnvironment('API_URL', defaultValue: 'http://10.0.2.2:3001');
  static const origin = site != ''
      ? site
      : String.fromEnvironment(
          'WEB_ORIGIN',
          defaultValue: 'http://localhost:8080',
        );
  Future<Map<String, dynamic>> call(
    String path, [
    Map? body,
    String method = 'POST',
  ]) async {
    if ((!kDebugMode || site.isNotEmpty) && !base.startsWith('https://')) {
      throw 'HTTPS adresi gerekli.';
    }
    final request = http.Request(
      body == null ? 'GET' : method,
      Uri.parse('$base/api/v1/$path'),
    )..followRedirects = false;
    request.headers.addAll({
      'Origin': origin,
      'Content-Type': 'application/json',
      'Cookie': ?cookie,
      'X-FitizBaby-Account': ?id,
    });
    if (body != null) request.bodyBytes = utf8.encode(jsonEncode(body));
    // A sleeping demo server can take around a minute to start. Never replay a POST.
    final coldLogin = path == 'auth/login' && base.startsWith('https://');
    final response = await client
        .send(request)
        .then(http.Response.fromStream)
        .timeout(Duration(seconds: coldLogin ? 90 : 15));
    if (response.statusCode == 204) return {};
    if (response.bodyBytes.isEmpty ||
        response.headers['content-type']?.contains('text/html') == true) {
      throw 'Sunucu henüz hazır değil. Biraz sonra tekrar dene.';
    }
    final result =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    if (response.statusCode != 200) {
      if (id != null &&
          (response.statusCode == 401 ||
              result['error']?['code'] == 'ACCOUNT_CHANGED')) {
        expired();
      }
      throw result['error']?['message'] ?? 'İstek başarısız.';
    }
    if (path == 'auth/login') {
      cookie = response.headers['set-cookie']?.split(';').first;
      id = result['user']['id'] as String;
      if (cookie == null) throw 'Oturum oluşturulamadı.';
    } else if (result['userId'] != id) {
      throw 'Hesap uyuşmuyor.';
    }
    return result;
  }

  Future<void> login(
    String email,
    String password, {
    bool loadCatalog = true,
  }) async {
    await call('auth/login', {'email': email, 'password': password});
    if (loadCatalog) await refreshCatalog();
  }

  Future<void> refreshCatalog() async {
    final rows = await Future.wait([
      call('products/catalog'),
      call('products'),
      call('favorites'),
    ]);
    products = [
      for (final r in rows.take(2))
        for (final item in r['products']) Product.fromJson(item),
    ];
    favorites = Set<String>.from(rows.last['productIds']);
  }

  Future<void> toggle(String key) async {
    if (saving) return;
    saving = true;
    try {
      final r = await call('favorites', {
        'productId': key,
        'favorite': !favorites.contains(key),
      });
      favorites = Set<String>.from(r['productIds']);
      changeCount++;
      notifyListeners();
    } finally {
      saving = false;
    }
  }
}

String message(Object e) {
  if (e is String) return e;
  if (e is TimeoutException) {
    return 'Sunucu zamanında yanıt vermedi. Bağlantını kontrol edip tekrar dene.';
  }
  return 'Sunucuya bağlanılamadı. API adresini ve bağlantıyı kontrol edin.';
}
