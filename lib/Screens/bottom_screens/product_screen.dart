import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:online_store/Screens/product_detail_screen.dart';
import 'package:online_store/models/productsModels.dart';
import 'package:online_store/widgets/header.dart';
import 'package:sizer/sizer.dart';

class ProductScreen extends StatefulWidget {
  // const ProductScreen({super.key});
  String? category;
  ProductScreen({super.key, this.category});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Products> allProducts = [];
  TextEditingController sC = TextEditingController();

  getData() async {
    await FirebaseFirestore.instance
        .collection("products")
        .get()
        .then((QuerySnapshot? snapshot) {
      if (widget.category == null) {
        for (var e in snapshot!.docs) {
          if (e.exists) {
            setState(() {
              allProducts.add(
                Products(
                  id: e["id"],
                  productName: e["productName"],
                  imageUrls: e["imageUrls"],
                ),
              );
            });
          }
        }
      } else {
        snapshot!.docs
            .where((element) => element["category"] == widget.category)
            .forEach((e) {
          if (e.exists) {
            setState(() {
              allProducts.add(
                Products(
                  id: e["id"],
                  productName: e["productName"],
                  imageUrls: e["imageUrls"],
                ),
              );
            });
          }
        });
      }
    });
    // print(allProducts[0].discountPrice);
  }

  List<Products> totalItems = [];

  @override
  void initState() {
    getData();
    Future.delayed(const Duration(seconds: 1), () {
      totalItems.addAll(allProducts);
    });

    super.initState();
  }

  filterData(String query) {
    List<Products> dummySearch = [];
    dummySearch.addAll(allProducts);
    if (query.isNotEmpty) {
      List<Products> dummyData = [];
      for (var element in dummySearch) {
        if (element.productName!.toLowerCase().contains(query.toLowerCase())) {
          dummyData.add(element);
        }
      }
      setState(() {
        allProducts.clear();
        allProducts.addAll(dummyData);
      });
      return;
    } else {
      setState(() {
        allProducts.clear();
        allProducts.addAll(totalItems);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(5.h),
            child: Header(
              title: widget.category ?? "All PRODUCT",
            )),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextFormField(
                controller: sC,
                onChanged: (v) {
                  filterData(sC.text);
                },
                decoration: const InputDecoration(
                  hintText: "search your favourite pro...",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: allProducts.length,
                itemBuilder: (BuildContext context, int index) {
                  return Material(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(
                                      id: allProducts[index].id,
                                    )));
                      },
                      child: Container(
                          child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black)),
                              child: Image.network(
                                allProducts[index].imageUrls!.last,
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Expanded(
                                child: Text(
                              allProducts[index].productName!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(overflow: TextOverflow.ellipsis),
                            )),
                          ],
                        ),
                      )),
                    ),
                  );
                },
              ),
            ),
          ],
        ));
  }
}
