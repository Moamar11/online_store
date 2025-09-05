import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';
import 'package:online_store/Screens/web_side/addproducts_screen.dart';
import 'package:online_store/Screens/web_side/dashboard_screen.dart';
import 'package:online_store/Screens/web_side/deleteproducts_screen.dart';
import 'package:online_store/Screens/web_side/updateproducts_screen.dart';

class WebMainScreen extends StatefulWidget {
  // const WebMainScreen({super.key});
  static const String id = "webmain";

  const WebMainScreen({super.key});

  @override
  State<WebMainScreen> createState() => _WebMainScreenState();
}

class _WebMainScreenState extends State<WebMainScreen> {
  Widget selectedScreen = const DashboardScreen();

  chooseScreens(item) {
    switch (item) {
      case DashboardScreen.id:
        setState(() {
          selectedScreen = const DashboardScreen();
        });
        break;
      case AddproductsScreen.id:
        setState(() {
          selectedScreen = const AddproductsScreen();
        });
        break;
      case UpdateproductsScreen.id:
        setState(() {
          selectedScreen = const UpdateproductsScreen();
        });
        break;
      case DeleteproductsScreen.id:
        setState(() {
          selectedScreen = const DeleteproductsScreen();
        });
        break;
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("ADMIN"),
        ),
        sideBar: SideBar(
            backgroundColor: Colors.black,
            textStyle: const TextStyle(color: Color(0xFFFFFFFF), fontSize: 16),
            onSelected: (items) {
              chooseScreens(items.route);
            },
            items: const [
              AdminMenuItem(
                  title: "DASHBOARD",
                  icon: Icons.dashboard,
                  route: DashboardScreen.id),
              AdminMenuItem(
                title: "ADD PRODUCTS",
                icon: Icons.add,
                route: AddproductsScreen.id,
              ),
              AdminMenuItem(
                title: "UPDATE PRODUCTS",
                icon: Icons.update,
                route: UpdateproductsScreen.id,
              ),
              AdminMenuItem(
                title: "DELETE PRODUCTS",
                icon: Icons.delete,
                route: DeleteproductsScreen.id,
              ),
              AdminMenuItem(
                title: "CART ITEMS",
                icon: Icons.shop,
              ),
            ],
            selectedRoute: WebMainScreen.id),
        body: selectedScreen);
  }
}
