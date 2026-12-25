import 'package:flutter/material.dart';

void insertCharacter(TextEditingController controller, String letter) {
  final value = controller.value;
  final range = value.selection.isValid
      ? value.selection
      : TextSelection.collapsed(offset: value.text.length);
  final text = value.text.replaceRange(range.start, range.end, letter);
  if (letter == '@' && text.indexOf('@') != text.lastIndexOf('@')) return;
  controller.value = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: range.start + letter.length),
  );
}

String searchKey(String text) => text
    .trim()
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('İ', 'i')
    .replaceAll('\u0307', '')
    .replaceAll('ç', 'c')
    .replaceAll('ğ', 'g')
    .replaceAll('ö', 'o')
    .replaceAll('ş', 's')
    .replaceAll('ü', 'u');

class TurkishKeys extends StatefulWidget {
  const TurkishKeys({super.key, required this.controller});
  final TextEditingController controller;
  @override
  State<TurkishKeys> createState() => _TurkishKeysState();
}

class _TurkishKeysState extends State<TurkishKeys> {
  bool upper = false;
  @override
  Widget build(BuildContext context) => TextFieldTapRegion(
    child: ExcludeFocus(
      child: SizedBox(
        height: 48,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            IconButton(
              tooltip: 'Büyük harf',
              isSelected: upper,
              onPressed: () => setState(() => upper = !upper),
              icon: const Icon(Icons.keyboard_capslock),
            ),
            for (final letter in (upper ? 'ÇĞİIÖŞÜ' : 'çğıiöşü').split(''))
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size(40, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
                onPressed: () => insertCharacter(widget.controller, letter),
                child: Text(letter),
              ),
          ],
        ),
      ),
    ),
  );
}
