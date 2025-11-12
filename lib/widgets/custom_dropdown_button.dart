import 'package:flutter/material.dart';

class CustomDropdownButtonClass extends StatelessWidget {
  List<String> items;
  double width;
  CustomDropdownButtonClass({required this.items, required this.width});
  @override
  Widget build(BuildContext context) {
     return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      width: width,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 201, 201, 201),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton(
        value: items.first,
        onChanged: (_){},
        items: items.map(
         (e){
           return DropdownMenuItem(
              value: e,
              child: Text(e),
            );
          },
        ).toList(),
        underline: Container(),
        dropdownColor: const Color.fromARGB(255, 144, 145, 145),
        style: const TextStyle(color: Color.fromARGB(255, 7, 7, 7)),
      ),
    );
  }

}
