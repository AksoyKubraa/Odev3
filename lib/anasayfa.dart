import 'package:flutter/material.dart';
import 'package:odev3/theme/app_colors.dart' as color;
import 'package:odev3/components/category_item.dart';

class Anasayfa extends StatelessWidget {
  const Anasayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color.AppColors.lemonColor,
      appBar: AppBar(
        backgroundColor: color.AppColors.mintColor,
        title: const Text('App Name',style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Container(
              padding: const EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search,color: Colors.brown),
                    border: InputBorder.none,
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      color: Colors.brown,
                    ),
                  ),
                ),

              ),
            const SizedBox(height: 15),

            // Categories
            const Text(
              "Categories",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: CategoryItem( icon: Icons.beach_access, title: 'Beach Access',)),
                Expanded(child: CategoryItem( icon: Icons.sunny, title: 'Sun',)),
                Expanded(child: CategoryItem( icon: Icons.surfing, title: 'Surf',)),
                Expanded(child: CategoryItem( icon: Icons.dark_mode_outlined, title: 'Moon',)),
              ],
            ),
            const SizedBox(height: 20),

             // IMG
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Image Area",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
                const SizedBox(height: 12),
                //  Row 1
                SizedBox(
                  height: 240,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 200,
                        child: Image.asset("assets/images/img1.jpg"),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        height: 200,
                        child: Image.asset("assets/images/img2.jpg"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16), // Satırlar arası boşluk
                // Row 2
                SizedBox(
                  height: 240,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 200,
                        child: Image.asset("assets/images/img2.jpg"),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        height: 200,
                        child: Image.asset("assets/images/img1.jpg"),
                      ),
                    ],
                  ),
                ),
              ],
            ),



          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: color.AppColors.greenColor,
        unselectedItemColor: Colors.brown,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
          BottomNavigationBarItem(icon: Icon(Icons.message_outlined), label: "Message"),
        ],
      ),
    );
  }



}
