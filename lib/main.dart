import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;
  
  void dispose() {
    super.dispose();
  }

  void _incrementCounter() {
    if (_counter < 100) {
      setState(() {
        _counter++;
      });
    }
  }

  void _decrementCounter() {
    if (_counter > 0) {
      setState(() {
        _counter--;
      });
    }
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  Color _getCounterColor() {
    if (_counter > 50) {
      return Colors.green;
    } else if (1 <=_counter && _counter <= 50) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: _getCounterColor(),
              child: Text(
                '$_counter',
                style: const TextStyle(fontSize: 50.0),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text('Ignite'),
              ),
              ElevatedButton(
                onPressed: _decrementCounter,
                child: const Text('Abort'),
              ),
        ],
      ),
      ElevatedButton(
        onPressed: _resetCounter,
        child: const Text('Reset'),
      ),
      AlertDialog(
        title: const Text('Launch Status'),
        content: Text(_counter == 100 ? '🚀 Rocket Launched!' : 'Rocket not ready.'),
      ),
        ]
    ));
  }
}