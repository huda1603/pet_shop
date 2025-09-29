import 'package:flutter/material.dart';
import 'package:pet_shop/widget/hewan_peliharaan.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  int? _selectedIndex;

  List<String> animalList = [
    "Kucing",
    "Anjing",
    "Burung",
    "Reptil",
    "Hewan Pengerat",
    "Ikan",
  ];

  void onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    Image(image: AssetImage("assets/pets-hotel-symbol.png")),
                    Text(
                      "Hudapetshop",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(10),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: StadiumBorder(),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Cari Hewan Peliharaan...",
                        style: TextStyle(color: Colors.black.withAlpha(100)),
                      ),
                      Icon(Icons.search, size: 20),
                    ],
                  ),
                ),
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: animalList.length,
                    shrinkWrap: false,
                    itemBuilder: (BuildContext context, int index) {
                      String animal = animalList[index];
                      return Padding(
                        padding: EdgeInsets.all(6),
                        child: Container(
                          width: 70,
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            shape: StadiumBorder(),
                            color: Colors.white,
                          ),
                          child: Placeholder(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(children: [HewanPeliharaanBuilder()]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.yellow,
        items: [
          BottomNavigationBarItem(
            icon: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Placeholder(),
            ),
            label: "XXX",
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Placeholder(),
            ),
            label: "XXX",
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Placeholder(),
            ),
            label: "XXX",
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Placeholder(),
            ),
            label: "XXX",
          ),
        ],
        currentIndex: _selectedIndex ?? 0,
        onTap: onItemTapped,
      ),
    );
  }
}
