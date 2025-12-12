class RModel {
    List<Product> products;

    RModel({
        required this.products,
    });

    factory RModel.fromJson(Map<String, dynamic> json) => RModel(
        products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
    };
}

class Product {
    String name;
    String price;
    String description;
    String image;

    Product({
        required this.name,
        required this.price,
        required this.description,
        required this.image,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        price: json["price"],
        description: json["description"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "price": price,
        "description": description,
        "image": image,
    };
}
