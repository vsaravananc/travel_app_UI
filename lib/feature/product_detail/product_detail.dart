import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProductDetail extends StatelessWidget {
  final String tag;
  const ProductDetail({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Padding(
          padding: const .symmetric(horizontal: 8),
          child: Column(
            children: [
              Hero(
                tag: tag,
                child: Container(
                  margin: .only(top: 8),
                  height: MediaQuery.sizeOf(context).height / 1.8,
                  width: .infinity,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        spreadRadius: 9,
                        blurRadius: 18,
                      ),
                    ],
                    borderRadius: .vertical(
                      top: .circular(48),
                      bottom: .circular(20),
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/images/first.png"),
                      fit: .cover,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: SafeArea(
                      bottom: false,
                      child: Column(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Padding(
                            padding: const .symmetric(horizontal: 12),
                            child: Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    padding: .all(8),
                                    decoration: BoxDecoration(
                                      borderRadius: .circular(25),
                                      color: Colors.black45,
                                    ),
                                    child: Icon(
                                      CupertinoIcons.back,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),

                                Container(
                                  padding: .all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: .circular(25),
                                    color: Colors.black45,
                                  ),
                                  child: Icon(
                                    CupertinoIcons.bookmark,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: .symmetric(horizontal: 12, vertical: 13),
                            width: .infinity,
                            padding: .symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: .circular(25),
                              color: Colors.black38,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    spacing: 6,
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        "Mount Fuji",
                                        style: TextStyle(
                                          fontFamily: 'poppin',
                                          fontSize: 22,
                                          fontWeight: .w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Row(
                                        crossAxisAlignment: .start,
                                        children: [
                                          Icon(
                                            Icons.location_on_outlined,
                                            color: Colors.white,
                                            size: 19,
                                          ),
                                          Text(
                                            ' Tokyo, Japan',
                                            style: TextStyle(
                                              fontFamily: 'poppin',
                                              fontSize: 14,
                                              color: const Color.fromARGB(
                                                255,
                                                200,
                                                200,
                                                200,
                                              ),
                                              fontWeight: .w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                Column(
                                  crossAxisAlignment: .center,
                                  children: [
                                    Text(
                                      "Price",
                                      style: TextStyle(
                                        fontFamily: 'poppin',
                                        fontSize: 18,
                                        fontWeight: .w600,
                                        color: Colors.white30,
                                      ),
                                    ),
                                    Row(
                                      crossAxisAlignment: .center,
                                      children: [
                                        Text(
                                          r'$',
                                          style: TextStyle(
                                            fontFamily: 'poppin',
                                            fontSize: 18,
                                            color: const Color(0xFFC8C8C8),
                                            fontWeight: .w600,
                                          ),
                                        ),
                                        Text(
                                          ' 200',
                                          style: TextStyle(
                                            fontFamily: 'poppin',
                                            fontSize: 18,
                                            color: const Color(0xFFE4E4E4),
                                            fontWeight: .w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Padding(
                  padding: const .symmetric(horizontal: 5),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: .start,
                        spacing: 15,
                        children: [
                          Text(
                            "Overview",
                            style: TextStyle(
                              fontFamily: 'poppin',
                              fontSize: 18,
                              fontWeight: .w700,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Details",
                            style: TextStyle(
                              fontFamily: 'poppin',
                              fontSize: 16,
                              color: Colors.black38,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Row(
                            spacing: 6,
                            children: [
                              Container(
                                padding: .all(6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: .circular(6),
                                ),
                                child: Icon(CupertinoIcons.time, size: 18),
                              ),
                              Text("8 hours"),
                            ],
                          ),
                          Row(
                            spacing: 6,
                            children: [
                              Container(
                                padding: .all(6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: .circular(6),
                                ),
                                child: Icon(CupertinoIcons.cloud, size: 18),
                              ),
                              Text("16 C"),
                            ],
                          ),
                          Row(
                            spacing: 6,
                            children: [
                              Container(
                                padding: .all(6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: .circular(6),
                                ),
                                child: Icon(CupertinoIcons.star, size: 18),
                              ),
                              Text("4.5"),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: Text(
                          "This vast mountain range is renowned for its remarkable diversity in terms of topography and climate. It features towering peaks, active volcanoes, deep canyons, expansive plateaus, and lush valleys. The Andes are also home to ",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: .w500,
                            color: Colors.grey.shade500,
                          ),
                          overflow: .fade,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: .symmetric(horizontal: 18, vertical: 15),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: .symmetric(vertical: 20),
              backgroundColor: Color(0Xff1B1B1B),
              shape: RoundedRectangleBorder(
                borderRadius: .circular(22)
              )
            ),
            onPressed: () {},
            child: Row(
              spacing: 10,
              mainAxisAlignment: .center,
              crossAxisAlignment: .end,
              children: [
                Text(
                  "Book Now",
                  style: TextStyle(
                    fontWeight: .w800,
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'poppin',
                  ),
                ),
                Icon(CupertinoIcons.location,color: Colors.white,size: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
