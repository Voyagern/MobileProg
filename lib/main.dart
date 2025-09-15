import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator TVA',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculatorTVA(),
    );
  }
}
class CalculatorTVA extends StatefulWidget {
  const CalculatorTVA({super.key});

  @override
  State<CalculatorTVA> createState() => _CalculatorTVAState();
}

class _CalculatorTVAState extends State<CalculatorTVA> {
  final TextEditingController _pretController = TextEditingController();
  double _tva = 0.05; // TVA default 5%
  String _rezultat = "";

  void _calculeazaTVA() {
    double? pretFaraTVA = double.tryParse(_pretController.text);
    if (pretFaraTVA != null) {
      double pretFinal = pretFaraTVA * (1 + _tva);
      setState(() {
        _rezultat = "Preț final: ${pretFinal.toStringAsFixed(2)} lei";
      });
    } else {
      setState(() {
        _rezultat = "Introduceți un preț valid!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator TVA")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Introduceți prețul fără TVA:"),
            TextField(
              controller: _pretController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Ex: 100",
              ),
            ),
            const SizedBox(height: 20),
            const Text("Alegeți procent TVA:"),
            DropdownButton<double>(
              value: _tva,
              items: const [
                DropdownMenuItem(value: 0.05, child: Text("5%")),
                DropdownMenuItem(value: 0.08, child: Text("8%")),
                DropdownMenuItem(value: 0.20, child: Text("20%")),
              ],
              onChanged: (value) {
                setState(() {
                  _tva = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculeazaTVA,
              child: const Text("Calculează"),
            ),
            const SizedBox(height: 20),
            Text(
              _rezultat,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
