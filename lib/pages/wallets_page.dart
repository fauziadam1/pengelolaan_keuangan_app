import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../widgets/app_chrome.dart';
import '../widgets/finance_cards.dart';

class WalletsPage extends StatelessWidget {
  const WalletsPage({
    super.key,
    required this.wallets,
    required this.onAddWallet,
  });

  final List<Wallet> wallets;
  final VoidCallback onAddWallet;

  @override
  Widget build(BuildContext context) {
    final total = wallets.fold<double>(
      0,
      (sum, wallet) => sum + wallet.balance,
    );
    return PageShell(
      title: 'Wallet',
      subtitle: 'Kelola sumber dana',
      action: FilledButton.icon(
        onPressed: onAddWallet,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Wallet'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          TotalBalanceCard(total: total),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Semua Wallet'),
          const SizedBox(height: 12),
          ...wallets.map((wallet) => WalletCard(wallet: wallet)),
        ],
      ),
    );
  }
}
