import 'package:flutter/material.dart';
import 'features/cart/cart_screen.dart';
import 'features/home/home_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/search/search_screen.dart';
import 'features/category/category_screen.dart';
import 'features/favorite/favorite_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    SearchScreen(),
    CategoryScreen(),
    FavoriteScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  final List<String> titles = const [
    'Trang chủ',
    'Tìm kiếm',
    'Danh mục',
    'Món nổi bật',
    'Giỏ hàng',
    'Hồ sơ',
  ];

  void changePage(int index) {
    setState(() {
      currentIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFFF6B35)),
              accountName: Text('Nguyễn Minh Công'),
              accountEmail: Text('2224802010932 - D22CNTT04'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 45, color: Color(0xFFFF6B35)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Trang chủ'),
              onTap: () => changePage(0),
            ),
            ListTile(
              leading: const Icon(Icons.search),
              title: const Text('Tìm kiếm'),
              onTap: () => changePage(1),
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('Danh mục'),
              onTap: () => changePage(2),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Món nổi bật'),
              onTap: () => changePage(3),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text('Giỏ hàng'),
              onTap: () => changePage(4),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Hồ sơ'),
              onTap: () => changePage(5),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text(titles[currentIndex]),
        backgroundColor: const Color(0xFFFF6B35),
        foregroundColor: Colors.white,
      ),
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex > 3 ? 0 : currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category),
            label: 'Category',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}
