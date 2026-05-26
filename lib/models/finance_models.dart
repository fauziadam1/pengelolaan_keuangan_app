import 'package:flutter/material.dart';

enum TransactionType { expense, income }

class Wallet {
  const Wallet({
    required this.id,
    required this.name,
    required this.balance,
    required this.color,
  });

  final int id;
  final String name;
  final double balance;
  final Color color;
}

class FinanceCategory {
  const FinanceCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.customIcon,
  });

  final int id;
  final String name;
  final IconData icon;
  final Color color;
  final String? customIcon;
}

class FinanceTransaction {
  const FinanceTransaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.walletId,
    required this.categoryId,
    required this.type,
  });

  final int id;
  final String title;
  final double amount;
  final DateTime date;
  final int walletId;
  final int categoryId;
  final TransactionType type;
}

class Budget {
  const Budget({
    required this.id,
    required this.categoryId,
    required this.limit,
  });

  final int id;
  final int categoryId;
  final double limit;
}

class CategoryTotal {
  const CategoryTotal({required this.category, required this.amount});

  final FinanceCategory category;
  final double amount;
}
