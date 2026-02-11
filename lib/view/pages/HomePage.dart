import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/view/pages/%20IncomingOrdersPage.dart';
import 'package:mystore/view/pages/PreparingPage.dart';
import 'package:mystore/view/pages/ProductsPage.dart';
import 'package:mystore/view/pages/ProfilePage.dart';



class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages =  [
    IncomingOrdersPage(),
    ProductsPage(),
    ProfilePage()
  ];
  List titles=['Orders','My products','Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar( actions: [titles[_selectedIndex]=='Orders'?
      IconButton(
      onPressed: () {Get.to(PreparingPage());},
      icon: const Icon(Icons.access_time, size: 30),
    ):Container(),SizedBox(width: 20,)],
            centerTitle: true,
            title:  Text(
              "${titles[_selectedIndex]}",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            flexibleSpace: const FlexibleSpaceBar(),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(0),
                bottomLeft: Radius.circular(0),
              ),
            ),
            expandedHeight: 60,
            backgroundColor: MyColors.primary,
            floating: true,
          ),
          SliverFillRemaining(
            child: _pages[_selectedIndex],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.1))
          ],
        ),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: MyColors.primary,
              borderRadius: const BorderRadius.all(Radius.circular(0)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: GNav(
                tabBorderRadius: 100,
                gap: 10,
                iconSize: 25,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                activeColor: MyColors.primary,
                color: Colors.white,
                tabBackgroundColor: Colors.white,
                backgroundColor: MyColors.primary,
                selectedIndex: _selectedIndex,
                onTabChange: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                tabs: const [
                  GButton(
                    icon: Icons.list_alt,
                    text: 'Orders',
                  ),
                  GButton(
                    icon: Icons.shopping_bag,
                    text: 'Product',
                  ),
                  GButton(
                    icon: Icons.person,
                    text: 'Profile',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
