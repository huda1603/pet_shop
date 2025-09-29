import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pet_shop/screen/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return MaterialApp(
      theme: ThemeData(
        textTheme: GoogleFonts.oleoScriptTextTheme(Theme.of(context).textTheme),
      ),
      debugShowCheckedModeBanner: false,
      title: 'Toko Hewan Peliharaan',
      home: HomeScreen(),
    );
  }
}
