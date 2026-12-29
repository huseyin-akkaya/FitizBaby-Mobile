import 'package:flutter/material.dart';
import '../account.dart';
import '../models/product.dart';

const meals = {
  'breakfast': 'Kahvaltı',
  'lunch': 'Öğle',
  'dinner': 'Akşam',
  'snacks': 'Ara öğün',
};
num number(dynamic v) => num.tryParse('$v'.replaceAll(',', '.')) ?? 0;
num quantity(Map row) => row['mode'] == 'package'
    ? number(row['packageSize']) * number(row['packageCount'])
    : number(row['amount']);

class Meals extends StatefulWidget {
  const Meals(this.account, {super.key, this.product});
  final Account account;
  final Product? product;
  @override
  State<Meals> createState() => _MealsState();
}

class _MealsState extends State<Meals> {
  DateTime date = DateTime.now();
  String get day => date.toIso8601String().substring(0, 10);
  String meal = 'breakfast', error = '';
  final amount = TextEditingController(text: '100');
  Map? doc;
  bool busy = false;
  @override
  void initState() {
    super.initState();
    update();
  }

  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  Future<void> update([Product? p]) async {
    setState(() {
      busy = true;
      error = '';
    });
    try {
      Map? body;
      if (p != null) {
        final raw = amount.text.trim().replaceAll(',', '.');
        if (!RegExp(r'^(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)$').hasMatch(raw)) {
          throw 'Geçerli bir miktar girin.';
        }
        final value = number(raw);
        if (!value.isFinite || value <= 0 || value > 100000) {
          throw 'Geçerli bir miktar girin.';
        }
        final data = {
          for (final key in meals.keys) key: [...?doc!['data']?[key] as List?],
        };
        final rows = data[meal]!;
        final index = rows.indexWhere((r) => r['productId'].toString() == p.id);
        if (index < 0) {
          rows.add({'productId': p.id, 'mode': 'custom', 'amount': value});
        } else {
          final old = rows[index];
          if (old['snapshot']?['serving'] != p.serving) {
            throw 'Kayıtlı ürünün birimi farklı veya eksik.';
          }
          final total = quantity(old) + value;
          if (total > 100000) {
            throw 'Aynı öğünde bu ürünün toplam miktarı 100.000 değerini aşamaz.';
          }
          rows[index] = {...old, 'mode': 'custom', 'amount': total};
        }
        body = {'revision': doc!['revision'], 'data': data};
      }
      doc = (await widget.account.call(
        'nutrition/day:$day',
        body,
        'PUT',
      ))['document'];
      if (p != null && mounted) {
        widget.account.changeCount++;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Öğüne eklendi')));
      }
    } catch (e) {
      error = message(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final totals = {'calories': 0.0, 'protein': 0.0, 'carbs': 0.0, 'fat': 0.0};
    final entries = <Widget>[];
    bool incomplete = false;
    for (final key in meals.keys) {
      for (final row in doc?['data']?[key] ?? []) {
        final snapshot = row['snapshot'];
        final q = quantity(row);
        for (final k in totals.keys) {
          if (snapshot?[k] == null) {
            incomplete = true;
          } else {
            totals[k] = totals[k]! + number(snapshot[k]) * q / 100;
          }
        }
        entries.add(
          ListTile(
            title: Text(
              "${meals[key]} · ${snapshot?['name'] ?? row['productId']}",
            ),
            subtitle: Text(
              "${q == q.truncate() ? q.truncate() : q} ${snapshot?['serving']?.split(' ').last ?? '—'}",
            ),
          ),
        );
      }
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Öğünler')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextButton(
            onPressed: busy
                ? null
                : () async {
                    final chosen = await showDatePicker(
                      context: context,
                      initialDate: date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (chosen != null && mounted) {
                      date = chosen;
                      doc = null;
                      update();
                    }
                  },
            child: Text(day),
          ),
          if (busy) const LinearProgressIndicator(),
          if (error.isNotEmpty) ...[
            Text(error),
            TextButton(
              onPressed: () => update(),
              child: const Text('Yeniden yükle'),
            ),
          ],
          if (doc != null) ...[
            if (p != null) ...[
              Text(p.name),
              DropdownButton<String>(
                value: meal,
                items: [
                  for (final e in meals.entries)
                    DropdownMenuItem(value: e.key, child: Text(e.value)),
                ],
                onChanged: busy ? null : (v) => setState(() => meal = v!),
              ),
              TextField(
                controller: amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Miktar (${p.serving.split(" ").last})',
                ),
              ),
              FilledButton(
                onPressed: busy ? null : () => update(p),
                child: const Text('Kaydet'),
              ),
            ] else
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Katalogdan ürün seç'),
              ),
            const Divider(),
            Text(
              'Günlük toplam',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            for (final e in {
              'calories': 'Enerji',
              'protein': 'Protein',
              'carbs': 'Karbonhidrat',
              'fat': 'Yağ',
            }.entries)
              Text(
                "${e.value} · ${totals[e.key]!.toStringAsFixed(2)} ${e.key == 'calories' ? 'kcal' : 'g'}",
              ),
            if (incomplete)
              const Text('Eksik değerler toplama dahil edilmedi.'),
            if (entries.isEmpty) const Text('Bu gün için kayıt yok.'),
            ...entries,
          ],
        ],
      ),
    );
  }
}
