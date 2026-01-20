import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MoneyLoad extends StatelessWidget {
  const MoneyLoad({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset('assets/images/money_load.json',
            height: 250, width: 250),
      ),
    );
  }
}
