import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../utils/finance_formatters.dart';
import 'sheet_scaffold.dart';
import 'transaction_form_sheet.dart';

class WalletFormSheet extends StatefulWidget {
  const WalletFormSheet({super.key, required this.nextId});

  final int nextId;

  @override
  State<WalletFormSheet> createState() => _WalletFormSheetState();
}

class _WalletFormSheetState extends State<WalletFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _balanceController = TextEditingController();
  final _colors = const [
    Color(0xFF0B7A75),
    Color(0xFF2563EB),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
  ];
  int _selectedColor = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: 'Tambah Wallet',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama wallet',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  requiredText(value, 'Nama wallet wajib diisi'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _balanceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Saldo awal',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              validator: amountValidator,
            ),
            const SizedBox(height: 14),
            Row(
              children: List.generate(_colors.length, (index) {
                final selected = index == _selectedColor;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => setState(() => _selectedColor = index),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: _colors[index],
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(color: Colors.black, width: 3)
                            : null,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              child: const Text('Simpan Wallet'),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      Wallet(
        id: widget.nextId,
        name: _nameController.text.trim(),
        balance: parseAmount(_balanceController.text),
        color: _colors[_selectedColor],
      ),
    );
  }
}
