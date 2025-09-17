import 'package:flutter/material.dart';

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
      ),

        home:const ConverterScreen(),

    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {

  final TextEditingController _controller = TextEditingController();
  
  String fromUnit = 'Meters';
  
  String toUnit = 'Kilometers';
  
  double result = 0.0;
  
  final List<String> units = ['Meters', 'Kilometers'];
  
  void convert(){
    double value =  double.tryParse(_controller.text)?? 0;

    if(fromUnit == "Meters" && toUnit == "Kilometers"){
      result = value/1000;
    }
    else if (fromUnit == "Kilometers" && toUnit =="Meters"){
      result = value * 1000;
    }
    else{
      result = value;
    }
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Unit Converter"
        ),
      ),
      body: Padding(padding: const EdgeInsets.all(20),
       child:
        Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const
              InputDecoration(
                labelText: "Enter value",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                DropdownButton<String>(
                  value: fromUnit,
                  items: units.map((String unit){
                    return DropdownMenuItem(value: unit,
                    child: Text(unit));

                  }).toList(),

                  onChanged: (value){
                    setState(() {
                      fromUnit = value!;
                    });
                  },
                ),

                const Icon(Icons.arrow_forward),

                DropdownButton<String>(
                  value: toUnit,
                  items: units.map((String unit){
                    return DropdownMenuItem(value: unit,
                        child: Text(unit));

                  }).toList(),

                  onChanged: (value){
                    setState(() {
                      toUnit = value!;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: convert, child:
            const Text("Convert"),),

            const SizedBox(height: 20),

            Text("Result: $result $toUnit",
            style: const TextStyle(
              fontSize: 20,

              fontWeight: FontWeight.bold
            ),
            )


          ],
        ),
      ),
    );
  }
}
