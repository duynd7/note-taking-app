import 'package:flutter/material.dart';

class Bmicalculator extends StatefulWidget {
  final bmi = 0;
  const Bmicalculator({super.key});

  @override
  State<Bmicalculator> createState() => _BmicalculatorState();
}

class _BmicalculatorState extends State<Bmicalculator> {
  double bmi = 0;
  @override
  Widget build(BuildContext context) {
    // Get the total screen width
    final TextEditingController _weightController = TextEditingController();
    final TextEditingController _heightController = TextEditingController();
    final screenWidth = MediaQuery.of(context).size.width;

    double weight = 0;
    double height = 0;

    void calculateBMI() {
      int weight = int.tryParse(_weightController.text) ?? 0;
      int heightCm = int.tryParse(_heightController.text) ?? 0;
      double heightM = heightCm / 100;
      if (heightM > 0) {
        setState(() {
          bmi = weight / (heightM * heightM);
        });
      } else {
        setState(() {
          bmi = 0;
        });
      }
      print('Calculating BMI... height: $heightM, weight: $weight, bmi: $bmi');
    }

    void clearInput() {
      _weightController.clear();
      _heightController.clear();
      setState(() {
        bmi = 0;
      });
    }

    return Container(
      padding: const EdgeInsets.all(16),
      width: screenWidth * 0.8,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border(
          bottom: BorderSide(color: Colors.black, width: 2),
          top: BorderSide(color: Colors.black, width: 2),
          left: BorderSide(color: Colors.black, width: 2),
          right: BorderSide(color: Colors.black, width: 2),
        )
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          TextField(
            controller: _weightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Weight in kg',
            ),
            onChanged: (value) => {weight = double.tryParse(value) ?? 0},
          ),
          TextField(
            controller: _heightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Height in cm',
            ),
            onChanged: (value) => {height = double.tryParse(value) ?? 0},
          ),
          Row(
            spacing: 10,
            children: [
              ElevatedButton(onPressed: calculateBMI, child: const Text('Calculate')),
              ElevatedButton(onPressed: clearInput, child: const Text('Clear')),
            ],
          ),
          RichText(text: TextSpan(
            children: bmi == 0 ? [
              const TextSpan(
                text: 'Please enter valid weight and height.',
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            ] :
            [
              const TextSpan(
                text: 'Your BMI is: ',
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
              TextSpan(
                text: bmi.toStringAsFixed(2),
                style: const TextStyle(color: Colors.blue, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          )),
        ]
      )
    );
  }
}