import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../utils/finance_formatters.dart';
import 'sheet_scaffold.dart';
import 'transaction_form_sheet.dart';

class BudgetFormSheet extends StatefulWidget {
  const BudgetFormSheet({
    super.key,
    required this.categories,
    required this.nextId,
  });

  final List<FinanceCategory> categories;
  final int nextId;

  @override
  State<BudgetFormSheet> createState() => _BudgetFormSheetState();
}

class _BudgetFormSheetState extends State<BudgetFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _limitController = TextEditingController();
  late int _categoryId;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.categories.first.id;
  }

  @override
  void dispose() {
    _limitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: 'Tambah Budget',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            DropdownButtonFormField<int>(
              initialValue: _categoryId,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: widget.categories
                  .map(
                    (category) => DropdownMenuItem(
                      value: category.id,
                      child: Text(category.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _categoryId = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _limitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Limit budget',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              validator: amountValidator,
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              child: const Text('Simpan Budget'),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      Budget(
        id: widget.nextId,
        categoryId: _categoryId,
        limit: parseAmount(_limitController.text),
      ),
    );
  }
}
