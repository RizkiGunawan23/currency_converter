import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  final TextEditingController currencyController = TextEditingController();
  String convertedAmount = '\$0';

  // Dipanggil sebelum method build pertama kali dijalankan.
  @override
  void initState() {
    super.initState();
    // Sesuatu dipanggil setelah super.initState()
  }

  // Dipanggil saat widget dihapus dari tree.
  @override
  void dispose() {
    currencyController.dispose();
    // Sesuatu dipanggil sebelum super.dispose()
    super.dispose();
  }

  InputBorder inputBorder(double borderWidth) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        width: borderWidth,
      ),
      borderRadius: const BorderRadius.all(
        Radius.circular(20.0),
      ),
    );
  }

  void convertCurrency() {
    final String input = currencyController.text;

    if (input.isEmpty) {
      debugPrint('Input is empty');
      return;
    }

    final String cleanedInput = input.replaceAll('Rp', '').replaceAll('.', '');
    final int? parsedValue = int.tryParse(cleanedInput);

    if (parsedValue == null) {
      debugPrint('Invalid input');
      return;
    }

    const int usdRate = 16_705;
    final double convertedValue = parsedValue / usdRate;
    final formatter = NumberFormat('#,##0.00', 'id');
    setState(() {
      convertedAmount = '\$${formatter.format(convertedValue)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20.0,
            children: [
              Text(
                convertedAmount,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextField(
                controller: currencyController,
                decoration: InputDecoration(
                  hintText: 'Please enter the amount in IDR',
                  hintStyle: const TextStyle(
                    color: Colors.black,
                  ),
                  prefixIcon: const Icon(Icons.money),
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: inputBorder(2.0),
                  enabledBorder: inputBorder(1.0),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: const TextStyle(
                  color: Colors.black,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.deny('-'),
                  CurrencyTextInputFormatter.currency(
                    locale: 'id',
                    symbol: 'Rp',
                    decimalDigits: 0,
                  ),
                ],
                cursorColor: Colors.black,
              ),
              ElevatedButton(
                onPressed: convertCurrency,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  overlayColor: Colors.white,
                  elevation: 10.0,
                  minimumSize: const Size(double.infinity, 50),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20.0),
                    ),
                  ),
                  splashFactory: InkRipple.splashFactory,
                ),
                child: const Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.blueGrey,
    );
  }
}
