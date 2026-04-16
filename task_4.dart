class Product {
  String? _name;
  double _price;
  Product(this._name, this._price);
  String? get name => _name;
  double get price => _price;
  set name(String? newName) {
    if (newName != null && newName.isNotEmpty) {
      _name = newName;
    }
  }

  set price(double newPrice) {
    if (newPrice >= 0) {
      _price = newPrice;
    }
  }

  void display() {
    print('Product: ${_name ?? 'Unknown'}, Price: \$${_price.toInt()}');
  }
}

void main() {
  var product = Product(null, 0);
  product.display();

  product.name = 'Laptop';
  product.price = 1000;
  product.display();
}
