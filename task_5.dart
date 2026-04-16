class Item {
  String? _name;
  double _price;
  int _quantity;

  Item(this._name, this._price, this._quantity);

  String? get name => _name;
  double get price => _price;
  int get quantity => _quantity;

  set name(String? newName) {
    if (newName != null && newName.isNotEmpty) {
      _name = newName;
    }
  }

  set price(double newPrice) {
    if (newPrice >= 0) _price = newPrice;
  }

  set quantity(int newQty) {
    if (newQty >= 0) _quantity = newQty;
  }

  void display() {
    print(
      'Item: ${_name ?? 'Unknown'}, '
      'Price: RM${_price.toInt()}, '
      'Quantity: $_quantity',
    );
  }
}

class Store {
  List<Item> _items = [];

  void addItem(Item item) {
    _items.add(item);
  }

  double totalValue() {
    return _items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  void applyDiscount(double Function(double) discountFn) {
    for (var item in _items) {
      item.price = discountFn(item.price);
    }
  }

  void displayAll() {
    print('Store Items:');
    for (var item in _items) {
      item.display();
    }
    print('Total value: RM${totalValue().toInt()}');
  }
}

void main() {
  var store = Store();
  store.addItem(Item('Laptop', 3000, 2));
  store.addItem(Item('Mouse', 50, 5));
  store.addItem(Item(null, 0, 0));
  print('Before discount:');
  store.displayAll();
  print('');
  store.applyDiscount((price) => price * 0.9);

  print('After 10% discount:');
  store.displayAll();
}
