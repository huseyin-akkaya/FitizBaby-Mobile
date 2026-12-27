import 'package:flutter/material.dart';

/// Selection is local to the sheet until the reader applies the changes.
Future<Set<String>?> showCatalogPicker(
  BuildContext context, {
  required String title,
  required String note,
  required List<({String id, String title, String? description})> options,
  required String action,
  Set<String> initial = const {},
  int? limit,
  Widget? Function(String id)? preview,
}) {
  final selected = {...initial};
  return showModalBottomSheet<Set<String>>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => StatefulBuilder(
      builder: (context, update) => SafeArea(
        top: false,
        child: FractionallySizedBox(
          heightFactor: 0.88,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView(
                  key: const ValueKey('catalog-options'),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(note),
                    if (limit == null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: selected.isEmpty
                              ? null
                              : () => update(selected.clear),
                          child: const Text('Seçimleri temizle'),
                        ),
                      ),
                    const Divider(height: 24),
                    for (final option in options)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        secondary: preview?.call(option.id),
                        title: Text(option.title),
                        subtitle: option.description == null
                            ? null
                            : Text(option.description!),
                        value: selected.contains(option.id),
                        onChanged:
                            limit != null &&
                                selected.length >= limit &&
                                !selected.contains(option.id)
                            ? null
                            : (checked) => update(() {
                                if (checked == true) {
                                  selected.add(option.id);
                                } else {
                                  selected.remove(option.id);
                                }
                              }),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: FilledButton(
                  onPressed: limit != null && selected.isEmpty
                      ? null
                      : () => Navigator.pop(context, selected),
                  child: Text(action, textAlign: TextAlign.center),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
