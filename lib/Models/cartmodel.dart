class Cartmodel {
  final int id;
  final int productid;
  final String productName;
  final double price;
  final String imageurl;
  final String description;
  final int quantity;

  Cartmodel({
    required this.id,
    required this.productid,
    required this.productName,
    required this.price,
    required this.imageurl,
    required this.description,
    required this.quantity,
  });
}

class Carts {
  List<Cartmodel> carts;
  Carts({required this.carts});
  factory Carts.fromjson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Cartmodel>(
          (product) => Cartmodel(
            id: product["id"],
            productid: product["productId"],
            productName: product["productName"],
            price: product["price"],
            imageurl: product["image"],
            description: product["description"],
            quantity: product["quantity"],
          ),
        )
        .toList();
    return Carts(carts: templist);
  }
}
