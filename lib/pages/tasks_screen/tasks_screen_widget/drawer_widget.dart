import 'package:flutter/material.dart';
//import 'package:to_do_list/pages/favourite_screen/favourite_screen.dart';

class DrawerWidget extends StatelessWidget {
  final String? nameDrawer;
  final Widget Function(BuildContext)? builder;
  const DrawerWidget(
      {super.key, required this.nameDrawer, required this.builder});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal.shade300),
            child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome Back,',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      nameDrawer!,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 30),
                    )
                  ],
                )),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              FocusScope.of(context).unfocus();
            },
            leading: Icon(Icons.home_rounded),
            title: Text('Home'),
          ),
          ListTile(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: builder!));
            },
            leading: Icon(
              Icons.favorite_rounded,
              color: Colors.red.shade300,
            ),
            title: Text('Favourites'),
          ),
        ],
      ),
    );
  }
}
