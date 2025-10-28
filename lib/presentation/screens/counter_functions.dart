import 'package:flutter/material.dart';

class CounterFunctions extends StatefulWidget {
  const CounterFunctions({super.key});

  @override
  State<CounterFunctions> createState() => _CounterFunctionsState();
}

class _CounterFunctionsState extends State<CounterFunctions> {
  int clickCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter functions'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                clickCount = 0;
              });
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${clickCount == 1 ? 'Click' : 'Clicks'}',
              style: TextStyle(fontSize: 30),
            ),
            Text(
              '$clickCount',
              style: const TextStyle(
                fontSize: 160,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          floatingActionButton(
            icon: Icons.exposure_zero,
            onPressed: () {
              setState(() {
                clickCount = 0;
              });
            },
          ),
          SizedBox(height: 16),
          floatingActionButton(
            icon: Icons.exposure_plus_1,
            onPressed: () {
              setState(() {
                clickCount++;
              });
            },
          ),
          SizedBox(height: 16),
          floatingActionButton(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(2)),
            ),
            icon: Icons.exposure_minus_1,
            onPressed: () {
              setState(() {
                if (clickCount > 0) {
                  clickCount--;
                }
              });
            },
          ),
        ],
      ),
    );
  }
}

class floatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final ShapeBorder shape;

  const floatingActionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.shape = const CircleBorder(),
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: shape,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}
