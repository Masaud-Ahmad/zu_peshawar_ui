import 'package:flutter/material.dart';
import 'package:zu_peshawar_ui/bicylce.dart';
import 'package:zu_peshawar_ui/bus.dart';
import 'package:zu_peshawar_ui/colors.dart';
import 'package:zu_peshawar_ui/imageslider.dart';
import 'package:zu_peshawar_ui/tickets.dart';

class Myhome extends StatefulWidget {
  const Myhome({super.key});

  @override
  State<Myhome> createState() => _MyhomeState();
}

class _MyhomeState extends State<Myhome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          title: Text(
            "Zu Peshawar",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: greeen,
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 12), // use proper spacing here
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.notifications_none),
                color: Colors.white,
              ),
            ),
          ],
        ),
        drawer: Drawer(
          child: Column(
            children: [
              Container(),
              Expanded(
                child: ListView(
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: greeen),
                      child: Text(
                        "Menu",
                        style: TextStyle(color: white, fontSize: 24),
                      ),
                    ),
                    SizedBox(height: 10),
                    ListTile(leading: Icon(Icons.home), title: Text("Home")),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.person, size: 20),
                      title: Text("My Profile"),
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text("Helpline"),
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text("Settings"),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: Container(
          color: Colors.grey.shade200,
          padding: EdgeInsets.only(bottom: 6),
          child: DefaultTabController(
            length: 3,
            child: Column(
              children: [
                Container(
                  height: 60,
                  color: Colors.black45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Welcome Masaud Ahmad",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: white,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "RS 0",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: white,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ImagesSlider(),
                const TabBar(
                  labelColor: Colors.green,
                  unselectedLabelColor: Color.fromARGB(255, 153, 149, 149),
                  indicatorColor: Colors.green,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
                  tabs: [
                    Tab(text: "BUS"),
                    Tab(text: "Bicycle"),
                    Tab(text: "Tickets"),
                  ],
                ),
                Expanded(
                  flex: 1,
                  child: TabBarView(
                    children: [
                      Bus(), // Tab 1 Content
                      Bicycle(), // Tab 2 Content
                      Tickets(), // Tab 3 Content
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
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
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
