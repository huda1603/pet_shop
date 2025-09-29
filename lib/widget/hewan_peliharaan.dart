import 'package:flutter/material.dart';
import 'package:pet_shop/model/animal.dart';

class HewanPeliharaanBuilder extends StatefulWidget {
  @override
  _HewanPeliharaanBuilderState_ createState() =>
      _HewanPeliharaanBuilderState_();
}

class _HewanPeliharaanBuilderState_ extends State<HewanPeliharaanBuilder> {
  List<(String, String)> animalList = [
    ("Kucing", "assets/animal.png"),
    ("Anjing", "assets/pets.png"),
    ("Burung", "assets/pigeon.png"),
    ("Reptil", "assets/chameleon.png"),
    ("Hewan Pengerat", "assets/capybara.png"),
    ("Ikan", "assets/fish.png"),
  ];
  bool tampilLengkap = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 7,
      children: [
        tampilLengkap == true ? animalGrid(animalList.length) : animalGrid(4),
        GestureDetector(
          onTap: () {
            setState(() {
              tampilLengkap = !tampilLengkap;
            });
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  SizedBox(height: 6),
                  tampilLengkap == false
                      ? Transform.rotate(
                        angle: -90 * 3.14159 / 180,
                        child: Icon(Icons.arrow_back_ios_new),
                      )
                      : Transform.rotate(
                        angle: 90 * 3.14159 / 180,
                        child: Icon(Icons.arrow_back_ios_new),
                      ),
                ],
              ),
              Positioned(
                top: 0,
                child:
                    tampilLengkap == false
                        ? Transform.rotate(
                          angle: -90 * 3.14159 / 180,
                          child: Icon(Icons.arrow_back_ios_new),
                        )
                        : Transform.rotate(
                          angle: 90 * 3.14159 / 180,
                          child: Icon(Icons.arrow_back_ios_new),
                        ),
              ),
            ],
          ),
        ),
        GridView.count(
          primary: false,
          shrinkWrap: true,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          crossAxisCount: 2,
          childAspectRatio: 1 / 1.2,
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.only(left: 25, right: 25),
          children: [
            for (int i = 0; i < 4; i++) ...[
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xFFc4c4c4),
                ),
                child: Placeholder(),
              ),
            ],
          ],
        ),
      ],
    );
  }

  GridView animalGrid(int animalCount) {
    return GridView.count(
      primary: false,
      shrinkWrap: true,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      crossAxisCount: 2,
      childAspectRatio: 3 / 1,
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.only(left: 25, right: 25),
      children: [
        for (int i = 0; i < animalCount; i++) ...[
          Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: 20),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFFc4c4c4),
                      ),
                      child: Placeholder(),
                    ),
                  ),
                ],
              ),
              Positioned(
                left: 10,
                top: 0,
                child: Image(
                  image: AssetImage(animalList[i].$2),
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
