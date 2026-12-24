import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../account.dart';
import '../registration.dart';
import 'products_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key, this.client});
  final http.Client? client;
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final email = TextEditingController(), password = TextEditingController();
  String error = '';
  bool busy = false;
  bool openingRegistration = false;
  bool obscurePassword = true;

  bool get disabled => busy || openingRegistration;

  Future<void> register() async {
    if (disabled) return;
    FocusScope.of(context).unfocus();
    setState(() {
      openingRegistration = true;
      error = '';
    });
    try {
      await Registration.open();
    } on FormatException {
      error = 'Kayıt için geçerli bir web adresi ayarlanmalı.';
    } on MissingPluginException {
      error = 'Web kaydı için Android uygulamasını kullanın.';
    } on PlatformException {
      error = 'Tarayıcı açılamadı. Varsayılan tarayıcınızı kontrol edin.';
    } finally {
      if (mounted) setState(() => openingRegistration = false);
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (disabled) return;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      error = '';
    });
    final nav = Navigator.of(context);
    final account = Account(widget.client ?? http.Client(), () {
      if (mounted) {
        nav.popUntil((r) => r.isFirst);
        error = 'Oturum sona erdi.';
      }
    });
    try {
      await account.login(email.text.trim(), password.text);
      if (!mounted) return;
      password.clear();
      await nav.push(
        MaterialPageRoute(builder: (_) => ProductsScreen(account: account)),
      );
    } catch (e) {
      error = message(e);
    } finally {
      if (account.cookie != null) {
        try {
          await account.call('auth/logout', {});
        } catch (_) {
          error = 'Yerel oturum kapandı. Sunucuda çıkış doğrulanamadı.';
        }
      }
      account.client.close();
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 1916 / 609,
                  child: Image.asset(
                    'assets/images/hero-cartoon.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'FitizBaby',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'E-posta',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: password,
                  obscureText: obscurePassword,
                  autocorrect: false,
                  enableSuggestions: false,
                  onSubmitted: (_) => submit(),
                  decoration: InputDecoration(
                    labelText: 'Parola',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      tooltip: obscurePassword
                          ? 'Parolayı göster'
                          : 'Parolayı gizle',
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () =>
                          setState(() => obscurePassword = !obscurePassword),
                    ),
                  ),
                ),
                if (error.isNotEmpty)
                  Text(
                    error,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                const SizedBox(height: 20),
                if (busy && Account.base.startsWith('https://'))
                  const Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Text('İlk bağlantı yaklaşık bir dakika sürebilir.'),
                  ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 50),
                    backgroundColor: const Color(0xFF15803D),
                  ),
                  onPressed: disabled ? null : submit,
                  child: Text(busy ? 'Bağlanıyor…' : 'Giriş yap'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 50),
                    foregroundColor: const Color(0xFF166534),
                  ),
                  onPressed: disabled ? null : register,
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: const Text('Kaydol'),
                ),
                const SizedBox(height: 10),
                Text(
                  'Kayıt tarayıcıda açılır. Ardından uygulamaya dönüp web hesabınla giriş yap.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
