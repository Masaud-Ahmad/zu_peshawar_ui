import 'package:flutter/material.dart';

class Complaint extends StatelessWidget {
  const Complaint({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Complaint",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.green,
        elevation: .9,
      ),
      body: Container(
        color: Colors.white,
        margin: EdgeInsets.all(6),
        child: Column(
          children: [
            Container(
              margin:
                  EdgeInsets.all(10), // adds space around so shadow is visible
              decoration: BoxDecoration(
                color: Colors.white, // must add this to see the shadow properly
                borderRadius:
                    BorderRadius.circular(10), // optional: rounded corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 1,
                    offset: Offset(0, 3), // shadow slightly below
                  ),
                ],
              ),
              child: ListTile(
                leading: Icon(
                  Icons.chat,
                  color: Colors.green,
                ),
                title: Text(
                  "Chat Us On Whatsapp",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text("+920001111"),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(.3),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(0, 3))
                  ]),
              child: ListTile(
                leading: Icon(
                  Icons.call,
                  color: Colors.green,
                ),
                title: Text(
                  "Make a Phone Call",
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
                subtitle: Text("+920001111"),
              ),
            ),
            Divider(),
            Container(
              margin: EdgeInsets.only(top: 15, left: 10, right: 10),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 1, color: Colors.grey),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(.3),
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: Offset(3, 5))
                  ]),
              child: TextFormField(
                maxLines: 5,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(4),
                  border: InputBorder.none,
                  hintText: "Enter Your Complaint ...",
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
