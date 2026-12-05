import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _parentPinKey = 'parent_pin_code';

Future<bool> verifyParentPin(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final stored = prefs.getString(_parentPinKey) ?? '1234';

  final controller = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Ebeveyn alanı'),
      content: TextField(
        controller: controller,
        obscureText: true,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(labelText: 'PIN'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('İptal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, controller.text == stored),
          child: const Text('Gir'),
        ),
      ],
    ),
  );
  return ok == true;
}

Future<void> configureParentPin(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final controller = TextEditingController(text: prefs.getString(_parentPinKey));
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('PIN ayarla'),
      content: TextField(
        controller: controller,
        obscureText: true,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(hintText: '4 rakam'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('İptal'),
        ),
        FilledButton(
          onPressed: () async {
            await prefs.setString(_parentPinKey, controller.text);
            if (ctx.mounted) Navigator.pop(ctx);
          },
          child: const Text('Kaydet'),
        ),
      ],
    ),
  );
}