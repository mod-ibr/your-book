class CategoryModel {
  final String name;
  final String imageUrl;
  final String num;

  CategoryModel(
      {required this.name, required this.imageUrl, required this.num});
}

List<CategoryModel> categories = [
  CategoryModel(
      name: 'Comedy', imageUrl: 'assets/icons/category.svg', num: '+21'),
  CategoryModel(
      name: 'Movies', imageUrl: 'assets/icons/category.svg', num: '+11'),
  CategoryModel(
      name: 'Jobs', imageUrl: 'assets/icons/category.svg', num: '+16'),
  CategoryModel(
      name: 'Sports', imageUrl: 'assets/icons/category.svg', num: '+19'),
  CategoryModel(
      name: 'Fashion', imageUrl: 'assets/icons/category.svg', num: '+29'),
  CategoryModel(
      name: 'E-Sports', imageUrl: 'assets/icons/category.svg', num: '+30'),
];
