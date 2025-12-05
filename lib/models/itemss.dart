import 'dart:convert';

MenuResponse menuResponseFromJson(String str) =>
    MenuResponse.fromJson(json.decode(str));

String menuResponseToJson(MenuResponse data) => json.encode(data.toJson());

class MenuResponse {
  List<Category> categories;

  MenuResponse({required this.categories});

  factory MenuResponse.fromJson(Map<String, dynamic> json) => MenuResponse(
        categories: List<Category>.from(
            json["categories"].map((x) => Category.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
      };
}

class Category {
  int id;
  String name;
  List<Dish> dishes;

  Category({
    required this.id,
    required this.name,
    required this.dishes,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        name: json["name"],
        dishes:
            List<Dish>.from(json["dishes"].map((x) => Dish.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "dishes": List<dynamic>.from(dishes.map((x) => x.toJson())),
      };
}

class Dish {
  int id;
  String name;
  String price;
  String currency;
  int calories;
  String description;
  List<Addon> addons;
  String imageUrl;
  bool customizationsAvailable;
  bool isVeg;

  Dish({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.calories,
    required this.description,
    required this.addons,
    required this.imageUrl,
    required this.customizationsAvailable,
    required this.isVeg,
  });

  factory Dish.fromJson(Map<String, dynamic> json) => Dish(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        currency: json["currency"],
        calories: json["calories"],
        description: json["description"],
        addons:
            List<Addon>.from(json["addons"].map((x) => Addon.fromJson(x))),
        imageUrl: json["image_url"],
        customizationsAvailable: json["customizations_available"],
        isVeg: json["is_veg"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "currency": currency,
        "calories": calories,
        "description": description,
        "addons": List<dynamic>.from(addons.map((x) => x.toJson())),
        "image_url": imageUrl,
        "customizations_available": customizationsAvailable,
        "is_veg": isVeg,
      };
}

class Addon {
  int id;
  String name;
  String price;

  Addon({
    required this.id,
    required this.name,
    required this.price,
  });

  factory Addon.fromJson(Map<String, dynamic> json) => Addon(
        id: json["id"],
        name: json["name"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
      };
}
