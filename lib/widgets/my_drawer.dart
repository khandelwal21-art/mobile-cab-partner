import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key,required this.menuItems,required this.name});

  final List<Map<String, dynamic>> menuItems;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          DrawerHeader(
              child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.blue,
              ),
              const SizedBox(width: 15,),
              Text(name,
                style: GoogleFonts.lato(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                  color: Colors.black
              ),
              ),
            ],
          )
          ),
          Expanded(
            child: ListView.builder(
                 itemCount: menuItems.length,
                itemBuilder: (context,index) {
                   final item=menuItems[index];
                    return ListTile(
                      leading: Icon(item['icon']),
                      title: Text(item['title'],
                        style: GoogleFonts.lato(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap:(){
                        Get.back();
                        Get.toNamed(item['route']);
                      }

                    );

            }),
          )
        ]
      ),

    );
  }
}
