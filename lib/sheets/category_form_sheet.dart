import 'package:flutter/material.dart';

import '../models/finance_models.dart';
import 'sheet_scaffold.dart';

class CategoryFormSheet extends StatefulWidget {
  const CategoryFormSheet({super.key, required this.nextId});

  final int nextId;

  @override
  State<CategoryFormSheet> createState() => _CategoryFormSheetState();
}

class _CategoryFormSheetState extends State<CategoryFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _customIconController = TextEditingController();
  final _customColorController = TextEditingController(text: '#0B7A75');
  final _palette = const [
    Color(0xFF0B7A75),
    Color(0xFFEF4444),
    Color(0xFF2563EB),
    Color(0xFFF59E0B),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFF10B981),
    Color(0xFF06B6D4),
    Color(0xFF84CC16),
    Color(0xFFF97316),
    Color(0xFF6366F1),
    Color(0xFF14B8A6),
    Color(0xFFDC2626),
    Color(0xFF1D4ED8),
    Color(0xFFA16207),
    Color(0xFF7C3AED),
    Color(0xFFBE185D),
    Color(0xFF15803D),
    Color(0xFF0891B2),
    Color(0xFF4D7C0F),
    Color(0xFFEA580C),
    Color(0xFF4338CA),
    Color(0xFF0F766E),
    Color(0xFF374151),
  ];
  final _icons = const [
    Icons.restaurant_rounded,
    Icons.local_cafe_rounded,
    Icons.fastfood_rounded,
    Icons.local_bar_rounded,
    Icons.cake_rounded,
    Icons.lunch_dining_rounded,
    Icons.local_grocery_store_rounded,
    Icons.directions_car_filled_rounded,
    Icons.two_wheeler_rounded,
    Icons.train_rounded,
    Icons.directions_bus_rounded,
    Icons.local_taxi_rounded,
    Icons.local_gas_station_rounded,
    Icons.airplane_ticket_rounded,
    Icons.shopping_bag_rounded,
    Icons.shopping_cart_rounded,
    Icons.checkroom_rounded,
    Icons.diamond_rounded,
    Icons.card_giftcard_rounded,
    Icons.receipt_long_rounded,
    Icons.payments_rounded,
    Icons.credit_card_rounded,
    Icons.account_balance_rounded,
    Icons.savings_rounded,
    Icons.currency_exchange_rounded,
    Icons.movie_rounded,
    Icons.music_note_rounded,
    Icons.sports_esports_rounded,
    Icons.sports_soccer_rounded,
    Icons.fitness_center_rounded,
    Icons.celebration_rounded,
    Icons.home_rounded,
    Icons.apartment_rounded,
    Icons.chair_rounded,
    Icons.cleaning_services_rounded,
    Icons.bed_rounded,
    Icons.health_and_safety_rounded,
    Icons.medical_services_rounded,
    Icons.local_hospital_rounded,
    Icons.spa_rounded,
    Icons.school_rounded,
    Icons.menu_book_rounded,
    Icons.work_rounded,
    Icons.business_center_rounded,
    Icons.laptop_mac_rounded,
    Icons.flight_takeoff_rounded,
    Icons.hotel_rounded,
    Icons.beach_access_rounded,
    Icons.map_rounded,
    Icons.pets_rounded,
    Icons.child_care_rounded,
    Icons.volunteer_activism_rounded,
    Icons.phone_iphone_rounded,
    Icons.wifi_rounded,
    Icons.electric_bolt_rounded,
    Icons.water_drop_rounded,
    Icons.category_rounded,
    Icons.more_horiz_rounded,
  ];
  int? _selectedColor = 0;
  Color _selectedColorValue = const Color(0xFF0B7A75);
  int _selectedIcon = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _customIconController.dispose();
    _customColorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: 'Tambah Kategori',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama kategori',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  requiredText(value, 'Nama kategori wajib diisi'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _customIconController,
              decoration: const InputDecoration(
                labelText: 'Icon dari keyboard',
                hintText: 'Contoh: 🍜, 🚗, 💸',
                prefixIcon: Icon(Icons.keyboard_rounded),
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            _IconPreview(
              customIcon: _customIconController.text,
              fallbackIcon: _icons[_selectedIcon],
              color: _selectedColorValue,
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Material Icon fallback',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: _icons.length,
              itemBuilder: (context, index) {
                final selected = index == _selectedIcon;
                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(() => _selectedIcon = index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selected
                          ? _selectedColorValue.withValues(alpha: 0.14)
                          : const Color(0xFFF1F3EE),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: selected
                            ? _selectedColorValue
                            : const Color(0xFFE3E5DF),
                        width: selected ? 2 : 1,
                      ),
                    ),
                    child: Icon(
                      _icons[index],
                      color: selected ? _selectedColorValue : Colors.black54,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Warna',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: _palette.length,
              itemBuilder: (context, index) {
                final selected = index == _selectedColor;
                return InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () {
                    setState(() {
                      _selectedColor = index;
                      _selectedColorValue = _palette[index];
                      _customColorController.text = _colorToHex(
                        _palette[index],
                      );
                    });
                  },
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: _palette[index],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? Colors.black : Colors.white,
                        width: selected ? 3 : 2,
                      ),
                    ),
                    child: selected
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 18,
                          )
                        : null,
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _customColorController,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: 'Warna custom',
                hintText: '#1E88E5',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _selectedColorValue,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFE3E5DF)),
                    ),
                  ),
                ),
                border: const OutlineInputBorder(),
              ),
              validator: _hexColorValidator,
              onChanged: (value) {
                final color = _tryParseHexColor(value);
                if (color == null) return;
                setState(() {
                  _selectedColor = null;
                  _selectedColorValue = color;
                });
              },
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              child: const Text('Simpan Kategori'),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      FinanceCategory(
        id: widget.nextId,
        name: _nameController.text.trim(),
        icon: _icons[_selectedIcon],
        color: _selectedColorValue,
        customIcon: _customIconController.text.trim().isEmpty
            ? null
            : _customIconController.text.trim(),
      ),
    );
  }

  String? _hexColorValidator(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (_tryParseHexColor(value) == null) {
      return 'Gunakan format hex seperti #1E88E5';
    }
    return null;
  }

  Color? _tryParseHexColor(String value) {
    final normalized = value.trim().replaceFirst('#', '');
    if (!RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(normalized)) return null;
    return Color(int.parse('FF$normalized', radix: 16));
  }

  String _colorToHex(Color color) {
    final value = color.toARGB32() & 0xFFFFFF;
    return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}

class _IconPreview extends StatelessWidget {
  const _IconPreview({
    required this.customIcon,
    required this.fallbackIcon,
    required this.color,
  });

  final String customIcon;
  final IconData fallbackIcon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final trimmedIcon = customIcon.trim();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F4),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE3E5DF)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: trimmedIcon.isEmpty
                ? Icon(fallbackIcon, color: color)
                : Center(
                    child: Text(
                      trimmedIcon,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, height: 1),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              trimmedIcon.isEmpty
                  ? 'Kosongkan field keyboard untuk pakai Material Icon.'
                  : 'Icon keyboard ini akan dipakai di kategori.',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
