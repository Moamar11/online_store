
import 'package:flutter/material.dart';
import 'package:online_store/Screens/bottom_screens/product_screen.dart';
import 'package:online_store/models/categoryModel.dart';
import 'package:sizer/sizer.dart';

class CategoryHomeBoxes extends StatelessWidget {
  const CategoryHomeBoxes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...List.generate(
            categories.length,
            (index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.h),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => ProductScreen(
                            category:  categories[index].title!,


                          )));
                    },
                    child: SizedBox(
                      height: 18.h,
                      width: 18.w,
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("${categories[index].image}")),
                          // boxShadow: [
                          //   BoxShadow(
                          //     blurRadius: 5,
                          //     spreadRadius: 3,
                          //     color: Colors.red.withOpacity(0.4),
                          //   ),
                          // ],
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.black),
                          // color: Colors
                          //     .primaries[Random().nextInt(categories.length)],
                        ),
                        child: const Center(
                            child: Padding(
                          padding: EdgeInsets.all(8.0),
                        )),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    categories[index].title!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 10, color: Colors.black),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
