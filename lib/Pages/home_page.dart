import 'package:flutter/material.dart';
import 'package:furnitue_app/Model/chairs_model.dart' show chairs;
import 'package:furnitue_app/Model/seller_model.dart' show seller;
import 'package:furnitue_app/Pages/cart_page.dart';
import 'package:furnitue_app/Pages/favourite_page.dart';
import 'package:furnitue_app/Pages/notification_page.dart';
import 'package:furnitue_app/Pages/profile_page.dart';
import 'package:furnitue_app/Pages/product_details.dart';
import 'package:furnitue_app/Widgets/custom_card.dart';
import 'package:furnitue_app/Widgets/custom_seller.dart';
import 'package:furnitue_app/Widgets/custom_text.dart';
import 'package:furnitue_app/Widgets/search.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 2; // الصفحة الأساسية Home

  final List<Widget> _pages = const [
    NotificationPage(),
    FavouritePage(),
    HomePageContent(), // فصل محتوى الصفحة
    CartPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Color(0xff416954),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// --------------------------
// محتوى الصفحة الرئيسية
// --------------------------
class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  int selectContainer = -1;
  List<String> categories = ['Chairs', 'Cupboard', 'Tables', 'Lamps'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: 'Discover The Best\nFurniture.',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/elaraby.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30),
            // Search Bar
            Search(
              onSearch: (value) {
                print('بحث عن: $value');
                // هنا ممكن تعمل فلترة على الكراسي حسب النص
              },
            ),
            Gap(20),
            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: CustomText(
                text: 'Categories',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (context, index) => Gap(12),
                  itemBuilder: (context, index) {
                    bool isSelect = index == selectContainer;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectContainer = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 400),
                        width: 105,
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isSelect ? Color(0xff416954) : Color(0xffF2F2F2),
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isSelect ? Colors.white : Color(0xff416954),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Gap(20),
            // Chairs List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SizedBox(
                height: 330,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: chairs.length,
                  separatorBuilder: (context, index) => Gap(17),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => ProductDetails(
                              image: chairs[index].image,
                              rate: chairs[index].rate,
                              title: chairs[index].title,
                              subtitle: chairs[index].subtitle,
                              price: chairs[index].price,
                            ),
                          ),
                        );
                      },
                      child: CustomCard(
                        image: chairs[index].image,
                        rate: chairs[index].rate,
                        title: chairs[index].title,
                        subtitle: chairs[index].subtitle,
                        price: chairs[index].price,
                      ),
                    );
                  },
                ),
              ),
            ),
            Gap(20),
            // Best Seller
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: CustomText(
                text: 'Best Seller',
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(20),
            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: seller.length,
                separatorBuilder: (context, index) => Gap(17),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => ProductDetails(
                            image: seller[index].image,
                            rate: seller[index].rate,
                            title: seller[index].title,
                            subtitle: seller[index].subtitle,
                            price: seller[index].price,
                          ),
                        ),
                      );
                    },
                    child: CustomSeller(
                      rate: seller[index].rate,
                      title: seller[index].title,
                      subtitle: seller[index].subtitle,
                      price: seller[index].price,
                      image: seller[index].image,
                    ),
                  );
                },
              ),
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
