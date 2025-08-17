import 'dart:async';
import 'package:flutter/material.dart';

class ImagesSlider extends StatefulWidget {
  const ImagesSlider({super.key});

  @override
  State<ImagesSlider> createState() => _ImagesSliderState();
}

class _ImagesSliderState extends State<ImagesSlider>
    with TickerProviderStateMixin {
  int currentIndex = 0;
  late PageController _pageController;
  late TabController _tabController;
  Timer? _timer;

  List<String> assets = [
    "assets/images/zu_logo.png",
    "assets/images/zu_award.jpg",
    "assets/images/zu_bus.jpg",
    "assets/images/zu_khan.jpeg",
    "assets/images/zu_map.png",
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _tabController = TabController(length: assets.length, vsync: this);

    // Auto-slide every 3 seconds
    _timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
      if (currentIndex < assets.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          currentIndex,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
      _tabController.animateTo(currentIndex);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 314,
          width: MediaQuery.of(context).size.width,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (value) {
              currentIndex = value;
              _tabController.animateTo(currentIndex);
              setState(() {});
            },
            itemCount: assets.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    assets[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 8),
        TabPageSelector(
          controller:
              _tabController, // Use the TabController initialized in initState
          selectedColor: Colors.green,
          color: Colors.grey,
        ),
      ],
    );
  }
}
