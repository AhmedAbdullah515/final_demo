class Productmodel {
  final int id;
  final String name;
  final double price;
  final String imageurl;
  final String description;

  Productmodel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageurl,
    required this.description,
  });
}

class Products {
  List<Productmodel> products;
  Products({required this.products});
  factory Products.fromjson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Productmodel>(
          (product) => Productmodel(
            id: product["id"],
            name: product["name"],
            price: product["price"],
            imageurl: product["image"],
            description: product["description"],
          ),
        )
        .toList();
        return Products(products: templist);
  }
}
