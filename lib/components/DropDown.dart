import 'package:flutter/material.dart';

class ListItem{
  String logo;
  String name;

  ListItem({required this.logo, required this.name});
}

class Dropdown extends StatefulWidget {
  String icone;
  String title;
  List<ListItem> items;
  
  Dropdown({super.key, required this.icone, required this.title, required this.items});

  @override
  State<Dropdown> createState() => _DropdownState();
}

class _DropdownState extends State<Dropdown> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: 65,
            padding: EdgeInsetsGeometry.directional(start: 15),
            decoration: BoxDecoration( 
              gradient: LinearGradient(colors: <Color>[Color.fromARGB(255, 10, 52, 76), Color.fromARGB(255, 28, 86, 115)], begin: AlignmentGeometry.centerStart, end: AlignmentGeometry.centerEnd),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Color(0x71000000),
                  offset: Offset(
                    0,
                    2,
                  ),
                  spreadRadius: 2,
                )
              ],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(_isExpanded ? 0 : 12),
                bottomRight: Radius.circular(_isExpanded ? 0 : 12),
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Image.asset(widget.icone, fit: BoxFit.cover,),
                ),
                Text(widget.title, style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600)),
                IconButton(onPressed: (){
                  setState(() { 
                  _isExpanded = !_isExpanded;
                });
                }, icon: Icon(_isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right, color: Colors.white, size: 40,))
              ],
            ),
          ),

          if(_isExpanded)
          Container(
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsetsGeometry.directional(start: 15),
            decoration: BoxDecoration( 
              gradient: LinearGradient(colors: <Color>[Color.fromARGB(255, 28, 86, 115), Color.fromARGB(255, 24, 124, 174)], begin: AlignmentGeometry.centerStart, end: AlignmentGeometry.centerEnd),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Color(0x71000000),
                  offset: Offset(
                    0,
                    2,
                  ),
                  spreadRadius: 2,
                )
              ],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
                topLeft: Radius.circular(0),
                topRight: Radius.circular(0),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.items.map((item) {
                  return Row(
                    children: [
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: Image.asset(item.logo, fit: BoxFit.cover,),
                      ),
                      SizedBox(width: 10, height: 85,),
                      Text(item.name, style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w600)),
                      SizedBox(width: 10, height: 65,),
                    ],
                  );
                }).toList(),
              ) ,
            ) 
          )
      ],
    );
    
  }
}