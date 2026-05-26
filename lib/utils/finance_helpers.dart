import 'package:flutter/material.dart';

import '../models/finance_models.dart';

List<CategoryTotal> categoryTotals(
  List<FinanceTransaction> transactions,
  List<FinanceCategory> categories,
) {
  final totals = <int, double>{};
  for (final transaction in transactions) {
    totals.update(
      transaction.categoryId,
      (value) => value + transaction.amount,
      ifAbsent: () => transaction.amount,
    );
  }

  return categories.map((category) {
    return CategoryTotal(category: category, amount: totals[category.id] ?? 0);
  }).toList()..sort((a, b) => b.amount.compareTo(a.amount));
}

Map<DateTime, List<FinanceTransaction>> groupTransactions(
  List<FinanceTransaction> transactions,
) {
  final grouped = <DateTime, List<FinanceTransaction>>{};
  for (final transaction in transactions) {
    final date = DateTime(
      transaction.date.year,
      transaction.date.month,
      transaction.date.day,
    );
    grouped.putIfAbsent(date, () => []).add(transaction);
  }
  return grouped;
}

FinanceCategory findCategory(List<FinanceCategory> categories, int id) {
  return categories.firstWhere(
    (category) => category.id == id,
    orElse: () => const FinanceCategory(
      id: -1,
      name: 'Other',
      icon: Icons.category_rounded,
      color: Colors.grey,
    ),
  );
}

Wallet? findWallet(List<Wallet> wallets, int id) {
  for (final wallet in wallets) {
    if (wallet.id == id) return wallet;
  }
  return null;
}
