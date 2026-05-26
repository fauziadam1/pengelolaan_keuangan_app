import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import '../utils/finance_formatters.dart';
import '../utils/finance_helpers.dart';
import '../widgets/app_chrome.dart';
import '../widgets/donut_chart.dart';
import '../widgets/finance_cards.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({
    super.key,
    required this.month,
    required this.expenses,
    required this.categories,
    required this.incomeTotal,
    required this.expenseTotal,
    required this.onMonthChanged,
  });

  final DateTime month;
  final List<FinanceTransaction> expenses;
  final List<FinanceCategory> categories;
  final double incomeTotal;
  final double expenseTotal;
  final VoidCallback onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final data = categoryTotals(expenses, categories);
    final net = incomeTotal - expenseTotal;

    return PageShell(
      title: 'Overview',
      subtitle: 'Analisis pengeluaran per kategori',
      action: MonthButton(month: month, onPressed: onMonthChanged),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          HeroSummaryCard(income: incomeTotal, expense: expenseTotal, net: net),
          const SizedBox(height: 18),
          SectionHeader(
            title: 'Distribusi Pengeluaran',
            trailing: Text(
              formatCurrency(expenseTotal),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 12),
          DecoratedBox(
            decoration: panelDecoration(),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: data.isEmpty
                  ? const EmptyState(
                      icon: Icons.pie_chart_outline_rounded,
                      title: 'Belum ada pengeluaran',
                      message: 'Tambahkan transaksi untuk melihat donat chart.',
                    )
                  : Column(
                      children: [
                        SizedBox(
                          height: 220,
                          child: DonutChart(data: data, total: expenseTotal),
                        ),
                        const SizedBox(height: 10),
                        ...data.map((item) => LegendTile(item: item)),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Insight Bulanan'),
          const SizedBox(height: 12),
          _MonthlyInsightSummary(
            month: month,
            topCategory: data.isEmpty ? null : data.first,
            incomeTotal: incomeTotal,
            expenseTotal: expenseTotal,
          ),
        ],
      ),
    );
  }
}

class _MonthlyInsightSummary extends StatelessWidget {
  const _MonthlyInsightSummary({
    required this.month,
    required this.topCategory,
    required this.incomeTotal,
    required this.expenseTotal,
  });

  final DateTime month;
  final CategoryTotal? topCategory;
  final double incomeTotal;
  final double expenseTotal;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isCurrentMonth = now.year == month.year && now.month == month.month;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final elapsedDays = isCurrentMonth
        ? now.day.clamp(1, daysInMonth)
        : daysInMonth;
    final remainingDays = isCurrentMonth
        ? (daysInMonth - now.day).clamp(0, daysInMonth)
        : 0;
    final dailyAverage = expenseTotal / elapsedDays;
    final projectedExpense = dailyAverage * daysInMonth;
    final topCategoryText = topCategory == null
        ? 'Belum ada data'
        : '${topCategory!.category.name} (${(topCategory!.amount / expenseTotal * 100).round()}%)';

    return GridView.count(
      crossAxisCount: MediaQuery.sizeOf(context).width > 520 ? 4 : 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.35,
      children: [
        _MetricTile(
          icon: Icons.today_rounded,
          label: 'Rata-rata Harian',
          value: formatCurrency(dailyAverage),
          color: const Color(0xFF0B7A75),
        ),
        _MetricTile(
          icon: Icons.event_available_rounded,
          label: 'Sisa Hari',
          value: '$remainingDays hari',
          color: const Color(0xFF2563EB),
        ),
        _MetricTile(
          icon: Icons.timeline_rounded,
          label: 'Proyeksi Expense',
          value: formatCurrency(projectedExpense),
          color: projectedExpense > incomeTotal && incomeTotal > 0
              ? Colors.red.shade600
              : const Color(0xFFF59E0B),
        ),
        _MetricTile(
          icon: Icons.category_rounded,
          label: 'Kategori Terbesar',
          value: topCategoryText,
          color: topCategory?.category.color ?? Colors.black45,
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
