import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:online_store/Screens/product_detail_screen.dart';
import 'package:online_store/models/categoryModel.dart';
import 'package:online_store/models/productsModels.dart';
import 'package:online_store/utils/styles.dart';
import 'package:online_store/widgets/category_home_boxes.dart';
import 'package:sizer/sizer.dart';

// List categories = [
//   "GROCERY",
//   "ELECTRONICS",
//   "COSMETICS",
//   "PHARMACY",
//   "GARMENTS"
// ];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List image = [
    "https://cdn.pixabay.com/photo/2021/01/29/14/41/wardrobe-5961193_1280.jpg",
    "https://cdn.pixabay.com/photo/2023/10/01/14/40/medicine-8287535_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/03/02/20/13/grocery-1232944_1280.jpg",
    "https://cdn.pixabay.com/photo/2021/01/29/14/41/wardrobe-5961193_1280.jpg",
    "https://cdn.pixabay.com/photo/2023/10/01/14/40/medicine-8287535_1280.jpg",
    "https://cdn.pixabay.com/photo/2016/03/02/20/13/grocery-1232944_1280.jpg",
  ];

  List<Products> allProducts = [];

  getData() async {
    await FirebaseFirestore.instance
        .collection("products")
        .get()
        .then((QuerySnapshot? snapshot) {
      for (var e in snapshot!.docs) {
        if (e.exists) {
          setState(() {
            allProducts.add(
              Products(
                brand: e["brand"],
                category: e["category"],
                id: e['id'],
                productName: e["productName"],
                detail: e["detail"],
                price: e["price"],
                discountPrice: e["discountPrice"],
                serialCode: e["serialCode"],
                imageUrls: e["imageUrls"],
                isOnSale: e["isOnSale"],
                isFavourite: e["isFavourite"],
                isPopular: e["isPopular"],
              ),
            );
          });
        }
      }
    });
    print(allProducts[0].discountPrice);
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    getData();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 27.h,
                child: Column(
                  children: [
                    Container(
                        child: RichText(
                            text: const TextSpan(
                      children: [
                        TextSpan(
                          text: "ONLINE",
                          style: TextStyle(
                            fontSize: 27,
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: "BUY",
                          style: TextStyle(
                            fontSize: 27,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ))),
                    const CategoryHomeBoxes(),
                  ],
                ),
              ),
              SizedBox(
                height: 63.h,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      carousel(image: image),
                      const Text(
                        "POPULAR ITEMS",
                        style: TextStyle(
                          fontSize: 25,
                        ),
                      ),
                      allProducts.isEmpty
                          ? const CircularProgressIndicator()
                          : PopularItems(allProducts: allProducts),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.greenAccent,
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(18.0),
                                    child: Text(
                                      "HOT SALES",
                                      textAlign: TextAlign.center,
                                      style: StoreStyle.boldStyle
                                          .copyWith(fontSize: 17),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(18.0),
                                    child: Text(
                                      "NEW ARRIVAL",
                                      textAlign: TextAlign.center,
                                      style: StoreStyle.boldStyle
                                          .copyWith(fontSize: 17),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        "TOP BRANDS",
                        style: TextStyle(
                          fontSize: 25,
                        ),
                      ),
                      Brands(allProducts: allProducts),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PopularItems extends StatelessWidget {
  const PopularItems({
    super.key,
    required this.allProducts,
  });

  final List<Products> allProducts;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 17.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: allProducts
            .where((element) => element.isPopular == true)
            .map((e) => Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ProductDetailScreen(
                                          id: e.id,
                                        )));
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                e.imageUrls![0],
                                height: 80,
                                width: 80,
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: Text(e.productName!)),
                      ],
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class Brands extends StatelessWidget {
  const Brands({
    super.key,
    required this.allProducts,
  });

  final List<Products> allProducts;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12.h,
      constraints: const BoxConstraints(
        minHeight: 50,
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: allProducts
            .map((e) => Padding(
                  padding: const EdgeInsets.all(5),
                  child: Container(
                    constraints: const BoxConstraints(
                      minHeight: 90,
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.primaries[Random().nextInt(15)],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              e.brand![0],
                              style: StoreStyle.boldStyle.copyWith(
                                  color: Colors.white,
                                  fontStyle: FontStyle.italic),
                            ),
                            Text(e.brand!),
                          ],
                        ),
                      ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class carousel extends StatelessWidget {
  const carousel({
    super.key,
    required this.image,
  });

  final List image;

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
        items: image
            .map((e) => Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: CachedNetworkImage(
                          imageUrl: e,
                          placeholder: (c, i) =>
                              Center(child: Image.asset(categories[0].image!)),
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 140,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            gradient: LinearGradient(colors: [
                              Colors.blueAccent.withOpacity(0.3),
                              Colors.redAccent.withOpacity(0.3),
                            ])),
                      ),
                    ),
                    Positioned(
                      bottom: 30,
                      left: 20,
                      child: Container(
                        color: Colors.black.withOpacity(0.5),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            "TITLE",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ),
                      ),
                    )
                  ],
                ))
            .toList(),
        options: CarouselOptions(
          height: 140,
          autoPlay: true,
        ));
  }
}
