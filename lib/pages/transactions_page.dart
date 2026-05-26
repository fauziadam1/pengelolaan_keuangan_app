import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../utils/finance_formatters.dart';
import '../utils/finance_helpers.dart';
import '../widgets/app_chrome.dart';
import '../widgets/finance_cards.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({
    super.key,
    required this.month,
    required this.selectedWalletId,
    required this.transactions,
    required this.wallets,
    required this.categories,
    required this.onMonthChanged,
    required this.onWalletChanged,
    required this.onAddCategory,
    required this.onAddTransaction,
  });

  final DateTime month;
  final int? selectedWalletId;
  final List<FinanceTransaction> transactions;
  final List<Wallet> wallets;
  final List<FinanceCategory> categories;
  final VoidCallback onMonthChanged;
  final ValueChanged<int?> onWalletChanged;
  final VoidCallback onAddCategory;
  final VoidCallback onAddTransaction;

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'Transaksi',
      subtitle: 'Catat arus kas harian per wallet',
      action: FilledButton.icon(
        onPressed: onAddTransaction,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          DecoratedBox(
            decoration: panelDecoration(),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: MonthButton(
                          month: month,
                          onPressed: onMonthChanged,
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filledTonal(
                        tooltip: 'Tambah kategori',
                        onPressed: onAddCategory,
                        icon: const Icon(Icons.category_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int?>(
                    initialValue: selectedWalletId,
                    decoration: const InputDecoration(
                      labelText: 'Filter wallet',
                      prefixIcon: Icon(Icons.account_balance_wallet_rounded),
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem<int?>(
                        value: null,
                        child: Text('Semua wallet'),
                      ),
                      ...wallets.map(
                        (wallet) => DropdownMenuItem<int?>(
                          value: wallet.id,
                          child: Text(wallet.name),
                        ),
                      ),
                    ],
                    onChanged: onWalletChanged,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Daftar Transaksi'),
          const SizedBox(height: 12),
          ...groupTransactions(transactions).entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TransactionDateHeader(date: entry.key),
                ...entry.value.map((transaction) {
                  final category = findCategory(
                    categories,
                    transaction.categoryId,
                  );
                  return TransactionTile(
                    transaction: transaction,
                    category: category,
                    wallet: findWallet(wallets, transaction.walletId),
                  );
                }),
              ],
            );
          }),
          if (transactions.isEmpty)
            const EmptyState(
              icon: Icons.search_off_rounded,
              title: 'Transaksi tidak ditemukan',
              message: 'Coba ganti bulan atau wallet filter.',
            ),
        ],
      ),
    );
  }
}

class _TransactionDateHeader extends StatelessWidget {
  const _TransactionDateHeader({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF12312E),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              formatShortDay(date),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            formatCompactDate(date),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.black54,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
