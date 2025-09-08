import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(MaterialApp(home: CircleArea()));

class CircleArea extends StatefulWidget {
  @override
  _CircleAreaState createState() => _CircleAreaState();
}

class _CircleAreaState extends State<CircleArea> {
  TextEditingController _controller = TextEditingController();
  String _result = '';

  // User-defined function to calculate area
  double calculateArea(double radius) => pi * radius * radius;

  // User-defined function to handle calculation
  void calculate() {
    setState(() {
      double? radius = double.tryParse(_controller.text);
      _result = radius != null 
        ? 'Area: ${calculateArea(radius).toStringAsFixed(2)}'
        : 'Invalid input';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Circle Area')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: 'Radius'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculate,
              child: Text('Calculate'),
            ),
            SizedBox(height: 20),
            Text(_result, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}