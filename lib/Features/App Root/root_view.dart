import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Core/Utils/colors_manager.dart';
import '../../Core/Utils/styles_manager.dart';
import '../Cart/View/cart_view.dart';
import '../Home/View/home_view.dart';
import '../Order History/View/order_history_view.dart';
import '../Profile/View/Profile Home/Widgets/profile_view_body.dart';

class RootView extends StatefulWidget {
  const RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
  late PageController pageController;
  late List<Widget> screens;
  int currentScreen = 0;
  bool isAnimating = false;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: currentScreen);
    screens = [HomeView(), CartView(), OrderHistoryView(), ProfileView()];
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          if (!isAnimating) {
            setState(() {
              currentScreen = index;
            });
          }
        },
        children: screens,
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ColorsManager.primary,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black54.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white38,
            currentIndex: currentScreen,
            onTap: (index) async {
              setState(() {
                currentScreen = index;
              });
              isAnimating = true;
              await pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
              isAnimating = false;
            },
            items: const [
              BottomNavigationBarItem(
                label: "Home",
                icon: Icon(CupertinoIcons.home),
              ),
              BottomNavigationBarItem(
                label: "Cart",
                icon: Icon(CupertinoIcons.cart_fill),
              ),
              BottomNavigationBarItem(
                label: "Order History",
                icon: Icon(Icons.local_restaurant_sharp),
              ),
              BottomNavigationBarItem(
                label: "Profile",
                icon: Icon(CupertinoIcons.profile_circled),
              ),
            ],
            selectedLabelStyle: StylesManager.caption(
              font: AppFont.LuckiestGuy,
            ).copyWith(fontWeight: FontWeight.w300),
            unselectedLabelStyle: StylesManager.caption(),
          ),
        ),
      ),
    );
  }
}
