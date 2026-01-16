import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learningios/feature/product_detail/product_detail.dart';

class ProductsWidget extends StatelessWidget {
  const ProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(vertical: 8),
      height: 420,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: .horizontal,
        padding: .symmetric(vertical: 10),
        separatorBuilder: (c, i) => const SizedBox(width: 10),
        itemCount: 8,
        itemBuilder: (c, i) =>
            ProductCardWidget(key: ValueKey('product_widget$i'), index: i),
      ),
    );
  }
}

class ProductCardWidget extends StatelessWidget {
  final int index;
  const ProductCardWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final String tag = "image_holderTag$index";
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (c) =>
              ProductDetail(key: ValueKey("product_value_key"), tag: tag),
        ),
      ),
      child: Hero(
        tag: tag,
        child: Material(
          child: Container(
            width: 270,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/first.png"),
                fit: .cover,
              ),
              borderRadius: .circular(20),
            ),
            padding: .symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                Align(
                  alignment: .topRight,
                  child: Container(
                    padding: .all(8),
                    decoration: BoxDecoration(
                      borderRadius: .circular(25),
                      color: Colors.black26,
                    ),
                    child: Icon(CupertinoIcons.heart, color: Colors.white),
                  ),
                ),
                Spacer(),
                Container(
                  width: .infinity,
                  padding: .symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: .circular(25),
                    color: Colors.black38,
                  ),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Mount Fuji,",
                            style: TextStyle(
                              fontFamily: 'poppin',
                              fontSize: 16,
                              fontWeight: .w600,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            ' Tokyo',
                            style: TextStyle(
                              fontFamily: 'poppin',
                              fontSize: 14,
                              color: const Color.fromARGB(255, 200, 200, 200),
                              fontWeight: .w600,
                            ),
                          ),
                        ],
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
                              color: const Color.fromARGB(255, 200, 200, 200),
                              fontWeight: .w600,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            CupertinoIcons.star,
                            size: 18,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "4.8",
                            style: TextStyle(color: Colors.white, fontSize: 14),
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
    );
  }
}
