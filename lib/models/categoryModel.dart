class Category {
  String? title;
  String? image;

  Category({required this.title, this.image});
}

List<Category> categories = [
  Category(title: "GROCERY", image: 'assets/images_categories/Grocery.png'),
  Category(
      title: "ELECTRONICS", image: 'assets/images_categories/Electronics.png'),
  Category(title: "COSMETICS", image: 'assets/images_categories/Cosmetics.png'),
  Category(title: "PHARMACY", image: 'assets/images_categories/Pharmacy.png'),
  Category(title: "GARMENTS", image: 'assets/images_categories/Garments.png'),
];
