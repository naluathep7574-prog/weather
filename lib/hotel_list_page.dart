import 'package:flutter/material.dart';
import 'hotel.dart';

class HotelListPage extends StatelessWidget {
  final List<Hotel> hotels = [
    Hotel(
      name: 'โรงแรมเอราวัณ',
      location: 'กรุงเทพมหานคร',
      price: 2500,
      imageUrl: 'https://unsplash.com/photos/a-large-swimming-pool-surrounded-by-palm-trees-_pPHgeHz1uk',
      description: 'โรงแรมหรูใจกลางกรุงเทพ ใกล้แหล่งช็อปปิ้งและสถานที่ท่องเที่ยวสำคัญ',
      facilities: ['Wi-Fi ฟรี', 'สระว่ายน้ำ', 'ฟิตเนส', 'อาหารเช้า'],
    ),
    Hotel(
      name: 'โรงแรมเชียงใหม่วิว',
      location: 'เชียงใหม่',
      price: 1800,
      imageUrl: 'https://unsplash.com/photos/a-couple-of-lawn-chairs-sitting-next-to-a-pool-iWmf9Gl3yMw',
      description: 'โรงแรมบรรยากาศดี พร้อมวิวภูเขาและธรรมชาติอันสวยงาม',
      facilities: ['Wi-Fi ฟรี', 'จักรยานให้เช่า', 'ร้านกาแฟ', 'ที่จอดรถ'],
    ),
    Hotel(
      name: 'โรงแรมพัทยารีสอร์ท',
      location: 'ชลบุรี',
      price: 3200,
      imageUrl: 'https://unsplash.com/photos/white-bed-linen-with-throw-pillows-Yrxr3bsPdS0',
      description: 'รีสอร์ทติดทะเล เหมาะสำหรับการพักผ่อนและกิจกรรมริมชายหาด',
      facilities: ['Wi-Fi ฟรี', 'สระว่ายน้ำ', 'บาร์', 'สปา'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('รายการโรงแรมในประเทศไทย'),
        centerTitle: true,
        elevation: 4,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    hotel.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                ListTile(
                  title: Text(hotel.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  subtitle: Text('${hotel.location} • ${hotel.price.toStringAsFixed(0)} บาท/คืน'),
                  trailing: Icon(Icons.arrow_forward_ios, size: 18, color: Colors.indigo),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/detail',
                      arguments: hotel,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
