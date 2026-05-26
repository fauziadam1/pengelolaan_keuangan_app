import 'package:flutter/material.dart';

import 'data/sample_data.dart';
import 'models/finance_models.dart';
import 'pages/budgets_page.dart';
import 'pages/overview_page.dart';
import 'pages/transactions_page.dart';
import 'pages/wallets_page.dart';
import 'sheets/budget_form_sheet.dart';
import 'sheets/category_form_sheet.dart';
import 'sheets/transaction_form_sheet.dart';
import 'sheets/wallet_form_sheet.dart';

class FinanceHomePage extends StatefulWidget {
  const FinanceHomePage({super.key});

  @override
  State<FinanceHomePage> createState() => _FinanceHomePageState();
}

class _FinanceHomePageState extends State<FinanceHomePage> {
  final List<Wallet> _wallets = List.of(sampleWallets);
  final List<FinanceCategory> _categories = List.of(sampleCategories);
  final List<FinanceTransaction> _transactions = List.of(sampleTransactions);
  final List<Budget> _budgets = List.of(sampleBudgets);

  int _selectedIndex = 0;
  DateTime _selectedMonth = DateTime(2026, 5);
  int? _selectedWalletId;

  List<FinanceTransaction> get _monthlyTransactions {
    return _transactions.where((transaction) {
      final sameMonth =
          transaction.date.year == _selectedMonth.year &&
          transaction.date.month == _selectedMonth.month;
      final sameWallet =
          _selectedWalletId == null ||
          transaction.walletId == _selectedWalletId;
      return sameMonth && sameWallet;
    }).toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  List<FinanceTransaction> get _monthlyExpenses {
    return _monthlyTransactions
        .where((item) => item.type == TransactionType.expense)
        .toList();
  }

  double get _monthlyExpenseTotal {
    return _monthlyExpenses.fold(0, (sum, item) => sum + item.amount);
  }

  double get _monthlyIncomeTotal {
    return _monthlyTransactions
        .where((item) => item.type == TransactionType.income)
        .fold(0, (sum, item) => sum + item.amount);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      OverviewPage(
        month: _selectedMonth,
        expenses: _monthlyExpenses,
        categories: _categories,
        incomeTotal: _monthlyIncomeTotal,
        expenseTotal: _monthlyExpenseTotal,
        onMonthChanged: _selectMonth,
      ),
      TransactionsPage(
        month: _selectedMonth,
        selectedWalletId: _selectedWalletId,
        transactions: _monthlyTransactions,
        wallets: _wallets,
        categories: _categories,
        onMonthChanged: _selectMonth,
        onWalletChanged: (value) => setState(() => _selectedWalletId = value),
        onAddCategory: _showAddCategorySheet,
        onAddTransaction: _showAddTransactionSheet,
      ),
      BudgetsPage(
        budgets: _budgets,
        categories: _categories,
        expenses: _monthlyExpenses,
        month: _selectedMonth,
        onMonthChanged: _selectMonth,
        onAddBudget: _showAddBudgetSheet,
      ),
      WalletsPage(wallets: _wallets, onAddWallet: _showAddWalletSheet),
    ];

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: pages[_selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.donut_large_outlined),
            selectedIcon: Icon(Icons.donut_large_rounded),
            label: 'Overview',
          ),
          NavigationDestination(
            icon: Icon(Icons.swap_vert_rounded),
            selectedIcon: Icon(Icons.swap_vertical_circle_rounded),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.savings_outlined),
            selectedIcon: Icon(Icons.savings_rounded),
            label: 'Budgets',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Wallet',
          ),
        ],
      ),
    );
  }

  Future<void> _selectMonth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedMonth,
      firstDate: DateTime(2020),
      lastDate: DateTime(2032),
      helpText: 'Pilih bulan',
      fieldHintText: 'bulan/tanggal/tahun',
    );
    if (picked != null) {
      setState(() => _selectedMonth = DateTime(picked.year, picked.month));
    }
  }

  Future<void> _showAddTransactionSheet() async {
    final result = await showModalBottomSheet<FinanceTransaction>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => TransactionFormSheet(
        wallets: _wallets,
        categories: _categories,
        initialDate: DateTime.now(),
        nextId: _transactions.length + 1,
      ),
    );

    if (result != null) {
      setState(() => _transactions.add(result));
    }
  }

  Future<void> _showAddCategorySheet() async {
    final result = await showModalBottomSheet<FinanceCategory>(
      context: context,
      isScrollControlled: true,
      builder: (context) => CategoryFormSheet(nextId: _categories.length + 1),
    );

    if (result != null) {
      setState(() => _categories.add(result));
    }
  }

  Future<void> _showAddBudgetSheet() async {
    final result = await showModalBottomSheet<Budget>(
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          BudgetFormSheet(categories: _categories, nextId: _budgets.length + 1),
    );

    if (result != null) {
      setState(() {
        _budgets.removeWhere(
          (budget) => budget.categoryId == result.categoryId,
        );
        _budgets.add(result);
      });
    }
  }

  Future<void> _showAddWalletSheet() async {
    final result = await showModalBottomSheet<Wallet>(
      context: context,
      isScrollControlled: true,
      builder: (context) => WalletFormSheet(nextId: _wallets.length + 1),
    );

    if (result != null) {
      setState(() => _wallets.add(result));
    }
  }
}
