import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../utils/finance_helpers.dart';
import '../widgets/app_chrome.dart';
import '../widgets/finance_cards.dart';

class BudgetsPage extends StatelessWidget {
  const BudgetsPage({
    super.key,
    required this.budgets,
    required this.categories,
    required this.expenses,
    required this.month,
    required this.onMonthChanged,
    required this.onAddBudget,
  });

  final List<Budget> budgets;
  final List<FinanceCategory> categories;
  final List<FinanceTransaction> expenses;
  final DateTime month;
  final VoidCallback onMonthChanged;
  final VoidCallback onAddBudget;

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'Budgets',
      subtitle: 'Batas pengeluaran bulanan',
      action: FilledButton.icon(
        onPressed: onAddBudget,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Budget'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          MonthButton(month: month, onPressed: onMonthChanged),
          const SizedBox(height: 18),
          ...budgets.map((budget) {
            final category = findCategory(categories, budget.categoryId);
            final spent = expenses
                .where((item) => item.categoryId == budget.categoryId)
                .fold<double>(0, (sum, item) => sum + item.amount);
            return BudgetCard(category: category, budget: budget, spent: spent);
          }),
          if (budgets.isEmpty)
            const EmptyState(
              icon: Icons.savings_outlined,
              title: 'Belum ada budget',
              message: 'Tambahkan batas pengeluaran untuk kategori spesifik.',
            ),
        ],
      ),
    );
  }
}
