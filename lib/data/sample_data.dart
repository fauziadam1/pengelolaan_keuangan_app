import 'package:flutter/material.dart';

import '../models/finance_models.dart';

final sampleWallets = <Wallet>[
  const Wallet(
    id: 1,
    name: 'Main Wallet',
    balance: 8200000,
    color: Color(0xFF0B7A75),
  ),
  const Wallet(id: 2, name: 'BCA', balance: 12400000, color: Color(0xFF2563EB)),
  const Wallet(id: 3, name: 'Cash', balance: 950000, color: Color(0xFFF59E0B)),
];

final sampleCategories = <FinanceCategory>[
  const FinanceCategory(
    id: 1,
    name: 'Food & Drink',
    icon: Icons.restaurant_rounded,
    color: Color(0xFFEF4444),
  ),
  const FinanceCategory(
    id: 2,
    name: 'Transport',
    icon: Icons.directions_car_filled_rounded,
    color: Color(0xFF2563EB),
  ),
  const FinanceCategory(
    id: 3,
    name: 'Shopping',
    icon: Icons.shopping_bag_rounded,
    color: Color(0xFF8B5CF6),
  ),
  const FinanceCategory(
    id: 4,
    name: 'Bills',
    icon: Icons.receipt_long_rounded,
    color: Color(0xFF14B8A6),
  ),
  const FinanceCategory(
    id: 5,
    name: 'Entertainment',
    icon: Icons.movie_rounded,
    color: Color(0xFFF97316),
  ),
];

final sampleTransactions = <FinanceTransaction>[
  FinanceTransaction(
    id: 1,
    title: 'Lunch team',
    amount: 155000,
    date: DateTime(2026, 5, 26),
    walletId: 1,
    categoryId: 1,
    type: TransactionType.expense,
  ),
  FinanceTransaction(
    id: 2,
    title: 'Ride to office',
    amount: 46000,
    date: DateTime(2026, 5, 25),
    walletId: 3,
    categoryId: 2,
    type: TransactionType.expense,
  ),
  FinanceTransaction(
    id: 3,
    title: 'Groceries',
    amount: 620000,
    date: DateTime(2026, 5, 22),
    walletId: 2,
    categoryId: 3,
    type: TransactionType.expense,
  ),
  FinanceTransaction(
    id: 4,
    title: 'Salary',
    amount: 9500000,
    date: DateTime(2026, 5, 20),
    walletId: 2,
    categoryId: 4,
    type: TransactionType.income,
  ),
  FinanceTransaction(
    id: 5,
    title: 'Coffee',
    amount: 42000,
    date: DateTime(2026, 4, 29),
    walletId: 1,
    categoryId: 1,
    type: TransactionType.expense,
  ),
];

final sampleBudgets = <Budget>[
  const Budget(id: 1, categoryId: 1, limit: 1500000),
  const Budget(id: 2, categoryId: 2, limit: 750000),
  const Budget(id: 3, categoryId: 3, limit: 2200000),
];
