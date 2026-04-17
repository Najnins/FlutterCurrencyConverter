import 'package:flutter/material.dart';
import '../utils/currency_converter.dart';
import 'summary_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController usdController = TextEditingController();
  final TextEditingController cadController = TextEditingController();

  bool _isUpdating = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();

    usdController.addListener(() {
      if (_isUpdating) return;
      _convertFromUsd();
    });

    cadController.addListener(() {
      if (_isUpdating) return;
      _convertFromCad();
    });
  }

  void _convertFromUsd() {
    final text = usdController.text.trim();

    if (text.isEmpty) {
      _isUpdating = true;
      cadController.clear();
      _isUpdating = false;
      setState(() {
        errorMessage = '';
      });
      return;
    }

    final value = double.tryParse(text);

    if (value == null) {
      setState(() {
        errorMessage = 'Please enter a valid numeric USD amount.';
      });
      return;
    }

    final converted = CurrencyConverter.usdToCad(value);

    _isUpdating = true;
    cadController.text = converted.toStringAsFixed(2);
    _isUpdating = false;

    setState(() {
      errorMessage = '';
    });
  }

  void _convertFromCad() {
    final text = cadController.text.trim();

    if (text.isEmpty) {
      _isUpdating = true;
      usdController.clear();
      _isUpdating = false;
      setState(() {
        errorMessage = '';
      });
      return;
    }

    final value = double.tryParse(text);

    if (value == null) {
      setState(() {
        errorMessage = 'Please enter a valid numeric CAD amount.';
      });
      return;
    }

    final converted = CurrencyConverter.cadToUsd(value);

    _isUpdating = true;
    usdController.text = converted.toStringAsFixed(2);
    _isUpdating = false;

    setState(() {
      errorMessage = '';
    });
  }

  void _goToSummary() {
    final usd = double.tryParse(usdController.text.trim());
    final cad = double.tryParse(cadController.text.trim());

    if (usd == null || cad == null) {
      setState(() {
        errorMessage = 'Please enter a valid number in either USD or CAD field.';
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryScreen(
          usdAmount: usd,
          cadAmount: cad,
          exchangeRate: CurrencyConverter.exchangeRate,
        ),
      ),
    );
  }

  @override
  void dispose() {
    usdController.dispose();
    cadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Input Screen'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: usdController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'USD',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: cadController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'CAD',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.currency_exchange),
              ),
            ),
            const SizedBox(height: 16),
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
              ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _goToSummary,
                child: const Text('Go to Summary'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}