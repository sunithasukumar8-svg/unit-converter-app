import 'package:flutter/material.dart';

void main() {
  runApp(const UnitFlowApp());
}

const navy = Color(0xFF151A30);
const cardColor = Color(0xFF242B45);
const blue = Color(0xFF6C8CFF);
const mint = Color(0xFF65D6B3);

class UnitFlowApp extends StatelessWidget {
  const UnitFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNITFLOW',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: navy,
        colorScheme: const ColorScheme.dark(primary: blue),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'UNITFLOW',
          style: TextStyle(
            color: mint,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
        backgroundColor: navy,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            const Text(
              'Convert Smarter.',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose a category to start converting.',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 30),
            converterCard(
              context,
              'Length Converter',
              'Convert meters, kilometers and centimeters',
              Icons.straighten,
              'Length',
            ),
            converterCard(
              context,
              'Weight Converter',
              'Convert kilograms, grams and pounds',
              Icons.monitor_weight_outlined,
              'Weight',
            ),
            converterCard(
              context,
              'Temperature Converter',
              'Convert Celsius, Fahrenheit and Kelvin',
              Icons.thermostat,
              'Temperature',
            ),
            const Spacer(),
            const Center(
              child: Text(
                'UNITFLOW • SIMPLE • FAST • ACCURATE',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 11,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget converterCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String type,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ConverterScreen(type: type),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: blue.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: mint, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: mint, size: 17),
          ],
        ),
      ),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  final String type;

  const ConverterScreen({super.key, required this.type});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController inputController =
      TextEditingController(text: '1');

  late List<String> units;

  String fromUnit = '';
  String toUnit = '';
  String result = '0';

  @override
  void initState() {
    super.initState();

    if (widget.type == 'Length') {
      units = ['Meter', 'Kilometer', 'Centimeter'];
    } else if (widget.type == 'Weight') {
      units = ['Kilogram', 'Gram', 'Pound'];
    } else {
      units = ['Celsius', 'Fahrenheit', 'Kelvin'];
    }

    fromUnit = units[0];
    toUnit = units[1];

    convert();
  }

  double convertLength(double value, String from, String to) {
    double meters = value;

    if (from == 'Kilometer') meters = value * 1000;
    if (from == 'Centimeter') meters = value / 100;

    if (to == 'Kilometer') return meters / 1000;
    if (to == 'Centimeter') return meters * 100;

    return meters;
  }

  double convertWeight(double value, String from, String to) {
    double kg = value;

    if (from == 'Gram') kg = value / 1000;
    if (from == 'Pound') kg = value * 0.45359237;

    if (to == 'Gram') return kg * 1000;
    if (to == 'Pound') return kg / 0.45359237;

    return kg;
  }

  double convertTemperature(
      double value, String from, String to) {
    double celsius = value;

    if (from == 'Fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    }

    if (from == 'Kelvin') {
      celsius = value - 273.15;
    }

    if (to == 'Fahrenheit') {
      return (celsius * 9 / 5) + 32;
    }

    if (to == 'Kelvin') {
      return celsius + 273.15;
    }

    return celsius;
  }

  void convert() {
    double? value = double.tryParse(inputController.text);

    if (value == null) {
      setState(() {
        result = 'Invalid input';
      });
      return;
    }

    double converted;

    if (widget.type == 'Length') {
      converted = convertLength(value, fromUnit, toUnit);
    } else if (widget.type == 'Weight') {
      converted = convertWeight(value, fromUnit, toUnit);
    } else {
      converted =
          convertTemperature(value, fromUnit, toUnit);
    }

    setState(() {
      result = converted.toStringAsFixed(4);
    });
  }

  Widget unitDropdown(
      String selected, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: selected,
      dropdownColor: cardColor,
      decoration: InputDecoration(
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      items: units.map((unit) {
        return DropdownMenuItem(
          value: unit,
          child: Text(unit),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.type} Converter',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: navy,
        foregroundColor: mint,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              widget.type.toUpperCase(),
              style: const TextStyle(
                color: blue,
                letterSpacing: 3,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Convert your units easily.',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            const Text('Enter Value',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),

            TextField(
              controller: inputController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                      decimal: true, signed: true),
              onChanged: (_) => convert(),
              decoration: InputDecoration(
                hintText: 'Enter a number',
                filled: true,
                fillColor: cardColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text('From',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),

            unitDropdown(fromUnit, (value) {
              setState(() {
                fromUnit = value!;
              });
              convert();
            }),

            const SizedBox(height: 20),

            const Center(
              child: Icon(
                Icons.swap_vert_circle,
                color: mint,
                size: 35,
              ),
            ),

            const SizedBox(height: 15),

            const Text('To',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),

            unitDropdown(toUnit, (value) {
              setState(() {
                toUnit = value!;
              });
              convert();
            }),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF354D82), Color(0xFF242B45)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'CONVERTED RESULT',
                    style: TextStyle(
                      color: Colors.white60,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    result,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: mint,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    toUnit,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: convert,
                icon: const Icon(Icons.calculate),
                label: const Text(
                  'CONVERT NOW',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: mint,
                  foregroundColor: navy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }
}