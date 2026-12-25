import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../account.dart';
import '../registration.dart';
import 'products_screen.dart';
import 'web_home.dart';
import '../widgets/turkish_input.dart';
import 'dart:io' show Platform;

class Login extends StatefulWidget {
  const Login({super.key, this.client});
  final http.Client? client;
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final email = TextEditingController(), password = TextEditingController();
  final emailFocus = FocusNode(), passwordFocus = FocusNode();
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
    emailFocus.dispose();
    passwordFocus.dispose();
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
      final showWeb = Platform.isAndroid && Account.site.isNotEmpty;
      await account.login(
        email.text.trim(),
        password.text,
        loadCatalog: !showWeb,
      );
      if (!mounted) return;
      password.clear();
      await nav.push(
        MaterialPageRoute(
          builder: (_) => showWeb
              ? WebHome(account: account)
              : ProductsScreen(account: account),
        ),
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

  Widget field({required bool isEmail}) {
    final controller = isEmail ? email : password;
    final focus = isEmail ? emailFocus : passwordFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          focusNode: focus,
          obscureText: !isEmail && obscurePassword,
          keyboardType: isEmail
              ? TextInputType.emailAddress
              : TextInputType.visiblePassword,
          textInputAction: isEmail
              ? TextInputAction.next
              : TextInputAction.done,
          autocorrect: false,
          enableSuggestions: false,
          autofillHints: [
            isEmail ? AutofillHints.username : AutofillHints.password,
          ],
          onSubmitted: (_) {
            if (isEmail) {
              passwordFocus.requestFocus();
            } else {
              submit();
            }
          },
          decoration: InputDecoration(
            labelText: isEmail ? 'E-posta' : 'Parola',
            hintText: isEmail ? 'ornek@eposta.com' : null,
            prefixIcon: Icon(
              isEmail ? Icons.mail_outline_rounded : Icons.lock_outline,
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xffd4d4d8)),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            suffixIcon: isEmail
                ? IconButton(
                    tooltip: '@ ekle',
                    icon: const Icon(Icons.alternate_email_rounded),
                    onPressed: () {
                      emailFocus.requestFocus();
                      insertCharacter(email, '@');
                    },
                  )
                : IconButton(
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
        ListenableBuilder(
          listenable: focus,
          builder: (_, _) => focus.hasFocus
              ? TurkishKeys(controller: controller)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final compact =
        MediaQuery.textScalerOf(context).scale(16) > 20 ||
        MediaQuery.sizeOf(context).height < 600;
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xffdcfce7), Color(0xfff7fee7), Color(0xfffffbeb)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(compact ? 12 : 18),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: CustomPaint(
                            size: const Size.square(40),
                            painter: _BrandMark(),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text.rich(
                              TextSpan(
                                text: 'Fitiz',
                                children: [
                                  TextSpan(
                                    text: 'Baby',
                                    style: TextStyle(color: Color(0xff15803d)),
                                  ),
                                ],
                              ),
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: compact ? 12 : 22),
                    Container(
                      padding: EdgeInsets.all(compact ? 14 : 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xffe4e4e7)),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 30,
                            offset: Offset(0, 10),
                            color: Color(0x0e14532d),
                          ),
                        ],
                      ),
                      child: AutofillGroup(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (!compact)
                              const Text(
                                'FITIZBABY HESABI',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xff15803d),
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.6,
                                ),
                              ),
                            const SizedBox(height: 6),
                            Text(
                              'Tekrar hoş geldin',
                              style: TextStyle(
                                fontSize: compact ? 20 : 25,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.7,
                              ),
                            ),
                            if (!compact)
                              const Padding(
                                padding: EdgeInsets.only(top: 5),
                                child: Text(
                                  'Beslenme yolculuğuna kaldığın yerden devam et.',
                                  style: TextStyle(color: Color(0xff52525b)),
                                ),
                              ),
                            const SizedBox(height: 20),
                            field(isEmail: true),
                            const SizedBox(height: 14),
                            field(isEmail: false),
                            if (error.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  error,
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ),
                            if (busy && Account.base.startsWith('https://'))
                              const Text(
                                'İlk bağlantı yaklaşık bir dakika sürebilir.',
                              ),
                            const SizedBox(height: 16),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(0, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                              onPressed: disabled ? null : submit,
                              child: Text(busy ? 'Bağlanıyor…' : 'Giriş yap'),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 48),
                                side: const BorderSide(
                                  color: Color(0xffbbdfc7),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                              icon: const Icon(
                                Icons.open_in_new_rounded,
                                size: 17,
                              ),
                              onPressed: disabled ? null : register,
                              label: const Text('Kaydol'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Kaydını tarayıcıda tamamlayıp buradan giriş yapabilirsin.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Color(0xff52525b)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Port of the site's BrandMark, in its original 64 × 64 coordinate system.
class _BrandMark extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 64, size.height / 64);
    final pen = Paint()..color = const Color(0xff15803d);
    canvas.drawPath(
      Path()
        ..moveTo(31, 35)
        ..cubicTo(23, 24, 29, 11, 48, 8)
        ..cubicTo(50, 23, 42, 34, 31, 35)
        ..close(),
      pen,
    );
    canvas.drawPath(
      Path()
        ..moveTo(29, 36)
        ..cubicTo(16, 35, 11, 28, 12, 18)
        ..cubicTo(24, 17, 33, 25, 29, 36)
        ..close(),
      Paint()..color = const Color(0xaa15803d),
    );
    pen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(30, 44)
        ..cubicTo(30, 31, 35, 23, 42, 15)
        ..moveTo(33, 39)
        ..cubicTo(44, 39, 54, 43, 54, 47)
        ..cubicTo(54, 52, 44, 56, 31, 56)
        ..cubicTo(18, 56, 8, 52, 8, 47)
        ..cubicTo(8, 43, 15, 40, 24, 39)
        ..moveTo(16, 47)
        ..cubicTo(22, 51, 41, 51, 47, 47),
      pen,
    );
  }

  @override
  bool shouldRepaint(_BrandMark old) => false;
}
