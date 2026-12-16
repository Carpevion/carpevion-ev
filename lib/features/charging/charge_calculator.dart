import 'package:flutter/material.dart';

class ChargeCalculator extends StatefulWidget {
  const ChargeCalculator({super.key});

  @override
  State<ChargeCalculator> createState() => _ChargeCalculatorState();
}

class _ChargeCalculatorState extends State<ChargeCalculator> {
  final fields = List.generate(6, (_) => TextEditingController());
  final labels = const [
    'Usable battery (kWh)',
    'Current charge (%)',
    'Target charge (%)',
    'Average wall power (kW)',
    'Tariff per kWh',
    'Charging efficiency (%)',
  ];
  String result = '';

  @override
  void initState() {
    super.initState();
    fields[1].text = '20';
    fields[2].text = '80';
    fields[5].text = '85';
  }

  @override
  void dispose() {
    for (final field in fields) {
      field.dispose();
    }
    super.dispose();
  }

  void calculate() {
    final values = fields.map((f) => double.tryParse(f.text)).toList();
    if (values.any((v) => v == null || !v.isFinite)) {
      setState(() => result = 'Enter valid numbers in all fields.');
      return;
    }
    final v = values.cast<double>();
    if (v[0] <= 0 ||
        v[1] < 0 ||
        v[2] > 100 ||
        v[2] <= v[1] ||
        v[3] <= 0 ||
        v[4] < 0 ||
        v[5] <= 0 ||
        v[5] > 100) {
      setState(() => result = 'Check the battery, charge and tariff values.');
      return;
    }
    final energy = v[0] * (v[2] - v[1]) / v[5];
    final hours = energy / v[3];
    final cost = energy * v[4];
    setState(() {
      result =
          'Wall energy: ${energy.toStringAsFixed(2)} kWh\n'
          'Estimated time: ${hours.toStringAsFixed(2)} hours\n'
          'Estimated cost: ${cost.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Charging calculator')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        for (var i = 0; i < fields.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: fields[i],
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(labelText: labels[i]),
            ),
          ),
        FilledButton(onPressed: calculate, child: const Text('Calculate')),
        const SizedBox(height: 16),
        Text(result),
        const SizedBox(height: 16),
        const Text(
          'Planning estimate only. Charging power, losses and taper vary. '
          'Use the vehicle and charger manufacturer limits.',
        ),
      ],
    ),
  );
}
