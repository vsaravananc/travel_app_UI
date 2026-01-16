import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      margin: .only(top: 20,left: 5,right: 5),
      padding: .symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        border: BoxBorder.all(width: 2, color: Color(0XffD2D2D2)),
        borderRadius: .circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "Search places",
              style: TextStyle(
                fontFamily: 'poppin',
                fontWeight: .w600,
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ),
          VerticalDivider(thickness: 2),
          const SizedBox(width: 13),
          Image.asset("assets/images/filter.png", height: 20, width: 20),
        ],
      ),
    );
  }
}
