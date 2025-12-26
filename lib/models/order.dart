import 'dart:convert';
import 'dart:io';

class Order {
  String item;
  String itemName;
  double price;
  String currency;
  int quantity;

  // Constructor
  Order({
    required this.item,
    required this.itemName,
    required this.price,
    required this.currency,
    required this.quantity,
  });

  // Factory constructor to create an Order from JSON
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      item: json['Item'],
      itemName: json['ItemName'],
      price: json['Price'].toDouble(),
      currency: json['Currency'],
      quantity: json['Quantity'],
    );
  }

  // Convert an Order object to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'Item': item,
      'ItemName': itemName,
      'Price': price,
      'Currency': currency,
      'Quantity': quantity,
    };
  }
}

// Convert JSON string to list of Orders
List<Order> parseOrders(String jsonString) {
  var jsonData = jsonDecode(jsonString) as List;
  return jsonData.map((order) => Order.fromJson(order)).toList();
}

// Display orders as a table
void displayOrders(List<Order> orders) {
  // Find the longest itemName in the list of orders
  int maxItemNameLength = orders.fold(0, (maxLength, order) {
    return order.itemName.length > maxLength ? order.itemName.length : maxLength;
  });

  // Set column widths dynamically based on the longest itemName
  int itemWidth = 10; // Fixed width for the item ID
  int itemNameWidth = maxItemNameLength > 15 ? maxItemNameLength : 15; // Minimum 15 if all names are short
  int priceWidth = 10;
  int currencyWidth = 10;
  int quantityWidth = 10;

  // Print the header
  print('${'Item'.padRight(itemWidth)}| ${'ItemName'.padRight(itemNameWidth)}| ${'Price'.padRight(priceWidth)}| ${'Currency'.padRight(currencyWidth)}| ${'Quantity'.padRight(quantityWidth)}');
  print('-' * (itemWidth + itemNameWidth + priceWidth + currencyWidth + quantityWidth + 4));

  // Print each order's data
  for (var order in orders) {
    print(
      '${order.item.padRight(itemWidth)}| ${order.itemName.padRight(itemNameWidth)}| ${order.price.toStringAsFixed(2).padRight(priceWidth)}| ${order.currency.padRight(currencyWidth)}| ${order.quantity.toString().padRight(quantityWidth)}');
  }
}


// Function to add a new order
void addNewOrder(List<Order> orders) {
  String item;
  String itemName;
  double price;
  String currency;
  int quantity;

  // Validate Item input (cannot be empty)
  while (true) {
    print('Enter Item:');
    item = stdin.readLineSync()!;
    if (item.isEmpty) {
      print('Item cannot be empty. Please enter a valid item.');
    } else {
      break;
    }
  }

  // Validate Item Name input (cannot be empty)
  while (true) {
    print('Enter Item Name:');
    itemName = stdin.readLineSync()!;
    if (itemName.isEmpty) {
      print('Item Name cannot be empty. Please enter a valid item name.');
    } else {
      break;
    }
  }

  // Validate Price input (must be a positive number)
  while (true) {
    print('Enter Price:');
    String? priceInput = stdin.readLineSync();
    try {
      price = double.parse(priceInput!);
      if (price <= 0) {
        print('Price must be a positive number. Please enter a valid price.');
      } else {
        break;
      }
    } catch (e) {
      print('Invalid input. Please enter a valid number for price.');
    }
  }

  // Validate Currency input (cannot be empty)
  while (true) {
    print('Enter Currency:');
    currency = stdin.readLineSync()!;
    if (currency.isEmpty) {
      print('Currency cannot be empty. Please enter a valid currency.');
    } else {
      break;
    }
  }

  // Validate Quantity input (must be a positive integer)
  while (true) {
    print('Enter Quantity:');
    String? quantityInput = stdin.readLineSync();
    try {
      quantity = int.parse(quantityInput!);
      if (quantity <= 0) {
        print('Quantity must be a positive integer. Please enter a valid quantity.');
      } else {
        break;
      }
    } catch (e) {
      print('Invalid input. Please enter a valid integer for quantity.');
    }
  }

  // Add new order to the list
  orders.add(Order(
    item: item,
    itemName: itemName,
    price: price,
    currency: currency,
    quantity: quantity,
  ));
  print('New order added successfully!');
}

// Function to search orders by product name
void searchOrderByProductName(List<Order> orders) {
  print('Enter Product Name to search:');
  String searchTerm = stdin.readLineSync()!;
  var result = orders.where((order) => order.itemName.contains(searchTerm)).toList();

  if (result.isEmpty) {
    print('No orders found for "$searchTerm".');
  } else {
    print('Found Orders for "$searchTerm":');
    displayOrders(result);
  }
}

// Save orders to a JSON file
void saveOrdersToFile(List<Order> orders) {
  String jsonString = jsonEncode(orders.map((order) => order.toJson()).toList());
  File('order.json').writeAsStringSync(jsonString);
  print('Orders saved to order.json');
}
