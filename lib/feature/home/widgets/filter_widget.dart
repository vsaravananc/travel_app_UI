import 'package:flutter/material.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(top: 15.0),
      child: Column(
        mainAxisSize: .min,
        spacing: 15,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                "Popular places",
                style: TextStyle(
                  fontFamily: 'poppin',
                  fontWeight: .w800,
                  color: Colors.black,
                  fontSize: 18,
                ),
              ),
              Text(
                "View all",
                style: TextStyle(
                  fontFamily: 'poppin',
                  fontWeight: .w700,
                  color: Colors.grey.shade500,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 74,
            child: ListView.separated(
              padding: .symmetric(vertical: 10),
              separatorBuilder: (c, i) => SizedBox(width: 25),
              itemBuilder: (c, i) =>
                  FilterBoxWidget(isSelected: i == 0, data: filterOptions[i]),
              itemCount: filterOptions.length,
              scrollDirection: .horizontal,
            ),
          ),
        ],
      ),
    );
  }
}

class FilterBoxWidget extends StatelessWidget {
  final bool isSelected;
  final String data;
  const FilterBoxWidget({
    super.key,
    required this.isSelected,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 40,maxWidth: 140),
      padding: .symmetric(horizontal: 15),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(30, 174, 173, 173),
            blurRadius: 19,
            offset: Offset(0, 2),
          ),
        ],
        borderRadius: .circular(18),
        color: isSelected ? Color(0Xff2F2F2F) : Color.fromARGB(233, 245, 244, 244),
      ),
      child: Center(
        child: Text(
          data,
          style: TextStyle(
            color: isSelected ? Color(0XffFFFFFF) : Color.fromARGB(255, 195, 195, 195),
            fontFamily: 'poppin',
            fontSize: isSelected ? 16 : 14,
            fontWeight: isSelected ? .w600 : .w500,
          ),
        ),
      ),
    );
  }
}

final List<String> filterOptions = [
  "Most Viewed",
  "Nearby",
  "Latest",
  "5 star",
];
