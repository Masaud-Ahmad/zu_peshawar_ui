import 'package:flutter/material.dart';

class Busarrival extends StatelessWidget {
  const Busarrival({super.key});

  @override
  Widget build(BuildContext context) {
    final Matrix4 initialZoom = Matrix4.identity()..scale(2.0);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          centerTitle: true,
          title: Text(
            "Bus Arrival",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.green,
        ),
        body: Container(
          color: Colors.white,
          child: InteractiveViewer(
            transformationController: TransformationController(initialZoom),
            minScale: 1.0,
            maxScale: 2.0,
            child: SizedBox.expand(
              child: Image.asset(
                "assets/images/zu_map.png", // Make sure the path is correct

                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
