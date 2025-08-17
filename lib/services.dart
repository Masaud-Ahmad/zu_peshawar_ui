// import 'package:brt/main.dart';
// import 'package:brt/colors.dart';
import 'package:flutter/material.dart';

class Services extends StatefulWidget {
  const Services({super.key});

  @override
  State<Services> createState() => _ServicesState();
}

class _ServicesState extends State<Services> with TickerProviderStateMixin {
  int curretindex = 0;
  List<String> assest1 = [
    "assets/zu_service1.jpg",
    "assets/zu_bus.jpg",
    "assets/zu_logo.png",
    "assets/zu_map.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.green,
        title: Text(
          "Service Hours",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.only(top: 20)),
            TabPageSelector(
              controller: TabController(
                length: assest1.length,
                initialIndex: curretindex,
                vsync: this,
              ),
              selectedColor: Colors.green,
              color: Colors.white,
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
                height: 330,
                width: MediaQuery.of(context).size.width,
                child: PageView.builder(
                  itemCount: assest1.length,
                  controller:
                      PageController(initialPage: 0, viewportFraction: 1),
                  physics: BouncingScrollPhysics(),
                  onPageChanged: (value) {
                    curretindex = value;
                    setState(() {});
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 28.0),
                      child: Container(
                        child: Image.asset(
                          assest1[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    );
                  },
                ))
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: const Color.fromARGB(255, 255, 252, 252),
        child: Padding(
          padding: EdgeInsets.all(4),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 9,
              backgroundColor: Colors.green,
              padding: EdgeInsets.symmetric(vertical: 0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26),
              ),
            ),
            onPressed: () {},
            child: Text(
              "ZU Wallet",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900),
            ),
          ),
        ),
      ),
    );
  }
}
