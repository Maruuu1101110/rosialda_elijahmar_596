import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? title;
  int counter = 0;
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;
  @override
  void initState() {
    super.initState();
    title = "Home Page";
    number1.text = "0";
    number2.text = "0";
  }

  @override
  void dispose() {
    super.dispose();
  }

  void handleButtonClick() {
    setState(() => counter += 1);
  }

  void handleAddition() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void resetCounter() {
    setState(() => counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    double screenSize = MediaQuery.of(context).size.width;
    bool isHor = screenSize > 500;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            Text(
              title ?? "Theres no title",
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "$counter",
              style: TextStyle(color: Colors.green, fontSize: 50),
            ),
            ElevatedButton(
              onPressed: handleButtonClick,
              child: Icon(Icons.add),
            ),
            SizedBox(height: 50, width: 50),
            SizedBox(
              width: 100,
              child: Flex(
                direction: isHor ? Axis.horizontal : Axis.vertical,
                children: [
                  TextField(controller: number1, textAlign: TextAlign.center),
                  TextField(controller: number2, textAlign: TextAlign.center),
                  SizedBox(height: 20),
                  ElevatedButton(onPressed: handleAddition, child: Text("Add")),
                  SizedBox(height: 20),
                  Text("Total: $total"),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: resetCounter,
            child: Icon(Icons.refresh),
          ),
          FloatingActionButton(
            onPressed: handleButtonClick,
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
