import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../account.dart';
import 'products_screen.dart';

class WebHome extends StatefulWidget {
  const WebHome({super.key, required this.account});
  final Account account;
  @override
  State<WebHome> createState() => _WebHomeState();
}

class _WebHomeState extends State<WebHome> {
  MethodChannel? channel;
  bool loading = true, failed = false, switching = false;
  int revision = 0;
  void bind(int id) {
    final connection = MethodChannel('fitizbaby/site/$id');
    channel = connection;
    connection.setMethodCallHandler((event) async {
      if (!mounted || connection != channel) return;
      switch (event.method) {
        case 'expired':
          widget.account.expired();
          break;
        case 'error':
          setState(() {
            failed = true;
            loading = false;
          });
          break;
        case 'loaded':
          setState(() => loading = false);
          break;
      }
    });
    connection.invokeMethod<void>('start', {
      'origin': Account.site,
      'cookie': widget.account.cookie,
    });
  }

  void retry() {
    channel?.setMethodCallHandler(null);
    channel = null;
    setState(() {
      failed = false;
      loading = true;
      revision++;
    });
  }

  Future<void> catalog() async {
    if (switching) return;
    setState(() => switching = true);
    try {
      await widget.account.refreshCatalog();
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      final current = widget.account.changeCount;
      final addProduct = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (_) =>
              ProductsScreen(account: widget.account, allowWebEntry: true),
        ),
      );
      if (!mounted) return;
      if (addProduct == true) {
        await channel?.invokeMethod<void>('addProduct');
      } else if (current != widget.account.changeCount) {
        await channel?.invokeMethod<void>('reload');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message(e))));
      }
    } finally {
      if (mounted) setState(() => switching = false);
    }
  }

  @override
  void dispose() {
    channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) async {
      if (didPop) return;
      final back = await channel?.invokeMethod<bool>('back') ?? false;
      if (!back &&
          context.mounted &&
          ModalRoute.of(context)?.isCurrent == true) {
        final leave = await showDialog<bool>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: const Text('Hesabından çıkmak istiyor musun?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: const Text('Vazgeç'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialog, true),
                child: const Text('Çıkış yap'),
              ),
            ],
          ),
        );
        if (leave == true && context.mounted) Navigator.pop(context);
      }
    },
    child: Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: AndroidView(
                key: ValueKey(revision),
                viewType: 'fitizbaby/site',
                onPlatformViewCreated: bind,
              ),
            ),
            if (failed)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.white,
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          const Icon(Icons.cloud_off_outlined, size: 40),
                          const Text(
                            'Web sayfası yüklenemedi. Tekrar deneyebilir veya mobil kataloğu açabilirsin.',
                          ),
                          FilledButton(
                            onPressed: retry,
                            child: const Text('Tekrar dene'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (loading || switching) const LinearProgressIndicator(),
          ],
        ),
      ),
      bottomNavigationBar: Material(
        color: Colors.white,
        elevation: 5,
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: switching ? null : catalog,
                  icon: const Icon(Icons.grid_view_rounded),
                  label: const Text('Mobil katalog'),
                ),
              ),
              IconButton(
                tooltip: 'Etiketi tara',
                onPressed: loading || switching || failed
                    ? null
                    : () => channel?.invokeMethod<void>('scanLabel'),
                icon: const Icon(Icons.document_scanner_outlined),
              ),
              IconButton(
                tooltip: 'Yenile',
                onPressed: failed
                    ? retry
                    : () => channel?.invokeMethod<void>('reload'),
                icon: const Icon(Icons.refresh),
              ),
              IconButton(
                tooltip: 'Çıkış',
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
