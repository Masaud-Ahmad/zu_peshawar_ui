import 'package:flutter/material.dart';

class Leader extends StatelessWidget {
  const Leader({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          title: Text("Leader"),
          backgroundColor: Colors.green,
        ),
      ),
    );
  }
}
