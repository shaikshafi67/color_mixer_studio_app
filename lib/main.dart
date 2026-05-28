import 'package:flutter/material.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Color Mixer Studio',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        sliderTheme: const SliderThemeData(
          showValueIndicator: ShowValueIndicator.onDrag,
        ),
      ),
      home: const MixerScreen(),
    );
  }
}

class MixerScreen extends StatefulWidget {
  const MixerScreen({super.key});

  @override
  State<MixerScreen> createState() => _MixerScreenState();
}

class _MixerScreenState extends State<MixerScreen> {
  // State variables for RGB channels (0.0 to 255.0)
  double _red = 100;
  double _green = 149;
  double _blue = 237;

  // List to store saved favorite colors
  final List<Color> _favoriteColors = [];

  // Getter to combine channels into a Color object
  Color get _currentColor => Color.fromARGB(
        255,
        _red.round(),
        _green.round(),
        _blue.round(),
      );

  // Helper to convert Color to Hex String
  String get _hexCode {
    final r = _red.round().toRadixString(16).padLeft(2, '0').toUpperCase();
    final g = _green.round().toRadixString(16).padLeft(2, '0').toUpperCase();
    final b = _blue.round().toRadixString(16).padLeft(2, '0').toUpperCase();
    return '#$r$g$b';
  }

  // Method to add current color to favorites
  void _saveFavorite() {
    setState(() {
      // Avoid duplicates
      if (!_favoriteColors.contains(_currentColor)) {
        _favoriteColors.insert(0, _currentColor);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Color saved to favorites!')),
    );
  }

  // Method to set color from presets or favorites
  void _setColor(Color color) {
    setState(() {
      _red = ((color.r * 255.0).round() & 0xff).toDouble();
      _green = ((color.g * 255.0).round() & 0xff).toDouble();
      _blue = ((color.b * 255.0).round() & 0xff).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Determine text color based on background brightness for readability
    final textColor =
        _currentColor.computeLuminance() > 0.5 ? Colors.black : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Mixer Studio'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 1. Color Preview Container
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _currentColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _hexCode,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    'R:${_red.round()} G:${_green.round()} B:${_blue.round()}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textColor.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 2. Sliders
            _buildColorSlider("Red", Colors.red, _red, (val) => _red = val),
            _buildColorSlider("Green", Colors.green, _green, (val) => _green = val),
            _buildColorSlider("Blue", Colors.blue, _blue, (val) => _blue = val),

            const Divider(height: 40),

            // 3. Preset Colors
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Presets", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildPresetButton(Colors.red),
                  _buildPresetButton(Colors.green),
                  _buildPresetButton(Colors.blue),
                  _buildPresetButton(Colors.orange),
                  _buildPresetButton(Colors.purple),
                  _buildPresetButton(Colors.teal),
                  _buildPresetButton(Colors.black),
                  _buildPresetButton(Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 4. Save Button
            ElevatedButton.icon(
              onPressed: _saveFavorite,
              icon: const Icon(Icons.favorite),
              label: const Text("Save to Favorites"),
              style: ElevatedButton.styleFrom(
                backgroundColor: _currentColor,
                foregroundColor: textColor,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),

            const SizedBox(height: 30),

            // 5. Favorites List
            if (_favoriteColors.isNotEmpty) ...[
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Your Saved Colors",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _favoriteColors.length,
                itemBuilder: (context, index) {
                  final color = _favoriteColors[index];
                  return GestureDetector(
                    onTap: () => _setColor(color),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Helper Widget for Sliders
  Widget _buildColorSlider(
    String label,
    Color activeColor,
    double value,
    Function(double) onChanged,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(
                    color: activeColor, fontWeight: FontWeight.bold)),
            Text(value.round().toString()),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 255,
          activeColor: activeColor,
          label: value.round().toString(),
          onChanged: (val) {
            setState(() {
              onChanged(val);
            });
          },
        ),
      ],
    );
  }

  // Helper Widget for Preset Buttons
  Widget _buildPresetButton(Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
        onTap: () => _setColor(color),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }
}