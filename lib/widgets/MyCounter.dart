import 'package:flutter/material.dart';

class MyCounter extends StatefulWidget {
  final int count;
  const MyCounter({super.key, required this.count});

  @override
  State<MyCounter> createState() => _MyCounterState();
}

class _MyCounterState extends State<MyCounter> {
  int count = 0;

  @override
  void initState() {
    super.initState();
    count = widget.count;
  }

  void increase() {
    setState(() {
      count++;
    });
  }

  void decrease() {
    setState(() {
      count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        spacing: 50,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: decrease,
            icon: const Icon(Icons.skip_previous, size: 24, color: Colors.black),
          ),
          Text('Count: $count', style: TextStyle(fontSize: 24, color: Colors.white),),
          IconButton(
            onPressed: increase,
            icon: const Icon(Icons.skip_next, size: 24, color: Colors.black),
          ),
        ],
      )
    );
  }
}