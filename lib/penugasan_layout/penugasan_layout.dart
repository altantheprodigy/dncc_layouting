import 'package:dncc2/ui/colors.dart';
import 'package:flutter/material.dart';
import 'package:with_space_between/with_space_between.dart';

import '../ui/reuse_title.dart';
import '../ui/typography.dart';

class PenugasanLayout extends StatelessWidget {
  const PenugasanLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuList = [
      {
        'title': 'Nasi Goreng Spesial Khas Malang',
        'image': 'assets/images/nasi-goreng.png',
        'time': '5 Min',
        'type': 'Rice',
        'rating': 5,
        'color': hijau,
      },
      {
        'title': 'Nasi Goreng Spesial Khas Malang',
        'image': 'assets/images/nasi-goreng.png',
        'time': '5 Min',
        'type': 'Rice',
        'rating': 5,
        'color': pink,
      },
      {
        'title': 'Nasi Goreng Spesial Khas Malang',
        'image': 'assets/images/nasi-goreng.png',
        'time': '5 Min',
        'type': 'Rice',
        'rating': 5,
        'color': blue,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  height: 100,
                  width: 100,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hallo Papaww!!",
                          style: mSemiBold.copyWith(color: textDark),
                        ),
                        Text(
                          "Ready to cook something delicious today?",
                          style: xsRegular.copyWith(color: textBrown),
                        ),
                      ].withSpaceBetween(height: 5),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: iconPurple,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/profile.jpg',
                        height: 40,
                        width: 40,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/bakso.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          "Bakso",
                          style: xsRegular.copyWith(color: textBrown),
                        ),
                      ].withSpaceBetween(height: 7),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/ramen.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          "Ramen",
                          style: xsRegular.copyWith(color: textBrown),
                        ),
                      ].withSpaceBetween(height: 7),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/pizza.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          "Pizza",
                          style: xsRegular.copyWith(color: textBrown),
                        ),
                      ].withSpaceBetween(height: 7),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/taco.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          "Taco",
                          style: xsRegular.copyWith(color: textBrown),
                        ),
                      ].withSpaceBetween(height: 7),
                    ),
                  ],
                ),
              ),
              const ReuseTitle(title: "Recomended"),
              // Container(
              //   width: 250,
              //   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(15),
              //     color: hijau,
              //   ),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     mainAxisAlignment: MainAxisAlignment.start,
              //     children: [
              //       Image.asset(
              //         'assets/images/nasi-goreng.png',
              //         height: 100,
              //         width: 100,
              //       ),
              //       Text(
              //         "Nasi Goreng Spesial Khas Malang",
              //         style: smSemiBold.copyWith(color: textWhite),
              //       ),
              //       Row(
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           Icon(Icons.star, size: 20, color: Colors.yellow),
              //           Icon(Icons.star, size: 20, color: Colors.yellow),
              //           Icon(Icons.star, size: 20, color: Colors.yellow),
              //           Icon(Icons.star, size: 20, color: Colors.yellow),
              //           Icon(Icons.star, size: 20, color: Colors.yellow),
              //         ],
              //       ),
              //       Row(
              //         children: [
              //           Row(
              //             crossAxisAlignment: CrossAxisAlignment.center,
              //             children: [
              //               Icon(Icons.timer_sharp, size: 15, color: textDark),
              //               Text(
              //                 "5 Min",
              //                 style: xsRegular.copyWith(color: textDark),
              //               ),
              //             ].withSpaceBetween(width: 5),
              //           ),
              //           Row(
              //             crossAxisAlignment: CrossAxisAlignment.center,
              //             children: [
              //               Icon(Icons.restaurant_menu, size: 15, color: textDark),
              //               Text(
              //                 "5 Min",
              //                 style: xsRegular.copyWith(color: textDark),
              //               ),
              //             ].withSpaceBetween(width: 5),
              //           ),
              //         ].withSpaceBetween(width: 10),
              //       )
              //     ].withSpaceBetween(height: 10),
              //   ),
              // ),
              SizedBox(
                height: 280, // tinggi container list
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: menuList.length, // jumlah item
                  itemBuilder: (context, index) {
                    final item = menuList[index]; // ambil item dari list
                    return Padding(
                      padding: const EdgeInsets.only(right: 50.0),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 200,
                            padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: item['color'], // warna dari data
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 50),
                                Text(
                                  item['title'],
                                  style: sRegular.copyWith(color: textWhite),
                                ),
                                Row(
                                  children: List.generate(
                                    item['rating'],
                                    (_) => const Icon(
                                      Icons.star,
                                      size: 20,
                                      color: Colors.yellow,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.timer_sharp,
                                          size: 15,
                                          color: textDark,
                                        ),
                                        Text(
                                          item['time'],
                                          style: xsRegular.copyWith(
                                            color: textDark,
                                          ),
                                        ),
                                      ].withSpaceBetween(width: 5),
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.restaurant_menu,
                                          size: 15,
                                          color: textDark,
                                        ),
                                        Text(
                                          item['type'],
                                          style: xsRegular.copyWith(
                                            color: textDark,
                                          ),
                                        ),
                                      ].withSpaceBetween(width: 5),
                                    ),
                                  ].withSpaceBetween(width: 10),
                                ),
                              ].withSpaceBetween(height: 10),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: -50,
                            child: Image.asset(
                              item['image'],
                              height: 130,
                              width: 130,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ].withSpaceBetween(height: 30),
          ),
        ),
      ),
    );
  }
}
