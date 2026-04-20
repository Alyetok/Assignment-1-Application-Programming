import 'package:flutter/material.dart';

class Calculation extends StatefulWidget {
  const Calculation({super.key, required String title});

  @override
  State<Calculation> createState() => _CalculationState();
}

class _CalculationState extends State<Calculation> {
  TextEditingController numaController = TextEditingController();
  TextEditingController numbController = TextEditingController();
  TextEditingController numcController = TextEditingController();

  String name = "GPA calculator";
  double result = 0.0;
  double gpa = 0.0;

  double calculateGpa(double score) {
    if (score >= 80)
      return 4.0;
    else if (score >= 75)
      return 3.7;
    else if (score >= 70)
      return 3.3;
    else if (score >= 65)
      return 3.0;
    else if (score >= 60)
      return 2.7;
    else if (score >= 55)
      return 2.3;
    else if (score >= 50)
      return 2.0;
    else if (score >= 45)
      return 1.7;
    else if (score >= 40)
      return 1.0;
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('UUM GPA Calculator')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/Logo UUM.png', width: 225, height: 120),

              SizedBox(height: 10),
              Text(
                'Enter subject grades:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10, width: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 150,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: 'Subject 1',
                      ),
                      controller: numaController,
                    ),
                  ),
                  SizedBox(height: 10, width: 20),
                  Container(
                    width: 150,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: 'Subject 2',
                      ),
                      controller: numbController,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                width: 150,
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Subject 3',
                  ),
                  controller: numcController,
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    double numA = double.tryParse(numaController.text) ?? 0.0;
                    double numB = double.tryParse(numbController.text) ?? 0.0;
                    double numC = double.tryParse(numcController.text) ?? 0.0;
                    result = (numA + numB + numC) / 3;
                    gpa = calculateGpa(result);
                  });
                },
                child: Text('Calculate'),
              ),
              SizedBox(height: 10),
              Text(
                'Result: ${result.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text(
                'Your GPA is ${gpa.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
