import 'dart:convert';

List<ProductModel> productModelFromJson(String str) => List<ProductModel>.from(
  json.decode(str).map((x) => ProductModel.fromJson(x as Map<String, dynamic>)),
);

String productModelToJson(List<ProductModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductModel {
  int id;
  String title;
  String slug;
  int price;
  String description;
  CategoryModel category;
  List<String> images;
  String creationAt;
  String updatedAt;

  ProductModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.creationAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as int? ?? 0,
    title: json['title'] as String? ?? '',
    slug: json['slug'] as String? ?? '',
    price: json['price'] as int? ?? 0,
    description: json['description'] as String? ?? '',
    category: CategoryModel.fromJson(
      (json['category'] as Map?)?.cast<String, dynamic>() ??
          <String, dynamic>{},
    ),
    images: List<String>.from(
      (json['images'] as List? ?? <dynamic>[]).map((x) => x.toString()),
    ),
    creationAt: json['creationAt'] as String? ?? '',
    updatedAt: json['updatedAt'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'slug': slug,
    'price': price,
    'description': description,
    'category': category.toJson(),
    'images': List<dynamic>.from(images.map((x) => x)),
    'creationAt': creationAt,
    'updatedAt': updatedAt,
  };
}

class CategoryModel {
  int id;
  String name;
  String slug;
  String image;
  String creationAt;
  String updatedAt;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'] as int? ?? 0,
    name: json['name'] as String? ?? '',
    slug: json['slug'] as String? ?? '',
    image: json['image'] as String? ?? '',
    creationAt: json['creationAt'] as String? ?? '',
    updatedAt: json['updatedAt'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'slug': slug,
    'image': image,
    'creationAt': creationAt,
    'updatedAt': updatedAt,
  };
}
