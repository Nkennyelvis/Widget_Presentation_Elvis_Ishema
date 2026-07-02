import 'package:flutter/material.dart';
import 'car_config.dart';

class CarBuilderScreen extends StatefulWidget {
  const CarBuilderScreen({super.key});

  @override
  State<CarBuilderScreen> createState() => _CarBuilderScreenState();
}

class _CarBuilderScreenState extends State<CarBuilderScreen> {
 
  final List<Map<String, dynamic>> _colorOptions = [
    {'name': 'Crimson Red', 'color': const Color(0xFFC62828)},
    {'name': 'Midnight Black', 'color': const Color(0xFF212121)},
    {'name': 'Pearl White', 'color': const Color(0xFFF5F5F5)},
    {'name': 'Ocean Blue', 'color': const Color(0xFF1565C0)},
    {'name': 'Racing Yellow', 'color': const Color(0xFFFBC02D)},
  ];

  final List<String> _rimStyles = ['Standard', 'Sport', 'Off-Road'];


  late CarConfig _config;

  @override
  void initState() {
    super.initState();
    _config = CarConfig(
      bodyColor: _colorOptions[0]['color'],
      colorName: _colorOptions[0]['name'],
      rimStyle: _rimStyles[0],
      trimQuality: 0.3,
    );
  }

  void _selectColor(Map<String, dynamic> option) {
    setState(() {
      _config.bodyColor = option['color'];
      _config.colorName = option['name'];
    });
  }

  void _selectRim(String style) {
    setState(() {
      _config.rimStyle = style;
    });
  }

  void _updateTrim(double value) {
    setState(() {
      _config.trimQuality = value;
    });
  }

  void _confirmOrder() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Order Confirmed 🚗'),
        content: Text(
          'Your ${_config.colorName} build with ${_config.rimStyle} rims '
          'and ${_config.trimLabel} interior is ready.\n\n'
          'Total: \$${_config.totalPrice.toStringAsFixed(0)}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Nice!'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Builder'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCarPreview(),
            const SizedBox(height: 24),
            _buildColorPicker(),
            const SizedBox(height: 24),
            _buildRimPicker(),
            const SizedBox(height: 24),
            _buildTrimSlider(),
            const SizedBox(height: 24),
            _buildPriceSummary(),
            const SizedBox(height: 24),
            _buildConfirmButton(),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #1: AnimatedContainer
  // ---------------------------------------------------------------------
  Widget _buildCarPreview() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _config.bodyColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _config.bodyColor.withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    Icons.directions_car_filled,
                    key: ValueKey(_config.rimStyle),
                    size: 90,
                    color: _config.bodyColor.computeLuminance() > 0.5
                        ? Colors.black87
                        : Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${_config.colorName} • ${_config.rimStyle} Rims',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #2: GestureDetector + custom selection indicator
  // ---------------------------------------------------------------------
  Widget _buildColorPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Body Color', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _colorOptions.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final option = _colorOptions[index];
              final isSelected = option['color'] == _config.bodyColor;
              return GestureDetector(
                onTap: () => _selectColor(option),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: option['color'],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.indigo : Colors.transparent,
                      width: 3,
                    ),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                    ],
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          color: option['color'].computeLuminance() > 0.5
                              ? Colors.black
                              : Colors.white,
                        )
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #3: ChoiceChip (Material chip selection widget)
  // ---------------------------------------------------------------------
  Widget _buildRimPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Rim Style', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          children: _rimStyles.map((style) {
            final isSelected = _config.rimStyle == style;
            return ChoiceChip(
              label: Text(style),
              selected: isSelected,
              selectedColor: Colors.indigo,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              onSelected: (_) => _selectRim(style),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #4: Slider (continuous value selector)
  // ---------------------------------------------------------------------
  Widget _buildTrimSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Interior Trim — ${_config.trimLabel}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Slider(
          value: _config.trimQuality,
          onChanged: _updateTrim,
          activeColor: Colors.indigo,
          divisions: 10,
          label: '${(_config.trimQuality * 100).round()}%',
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #5: Card + ListTile (structured summary list)
  // ---------------------------------------------------------------------
  Widget _buildPriceSummary() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.color_lens, color: Colors.indigo),
            title: const Text('Color'),
            trailing: Text(_config.colorName),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.album, color: Colors.indigo),
            title: const Text('Rims'),
            trailing: Text(_config.rimStyle),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.chair, color: Colors.indigo),
            title: const Text('Interior'),
            trailing: Text(_config.trimLabel),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Total Price', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text(
              '\$${_config.totalPrice.toStringAsFixed(0)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.indigo,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // WIDGET TECH #6: ElevatedButton + AlertDialog
  // ---------------------------------------------------------------------
  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _confirmOrder,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text('Confirm Build', style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
