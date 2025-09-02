import 'package:flutter/material.dart';
import 'hotel_list_page.dart';
import 'hotel_detail_page.dart';
import 'hotel.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Arial',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HotelListPage(),
        '/detail': (context) => HotelDetailPage(),
      },
    );
  }
}
