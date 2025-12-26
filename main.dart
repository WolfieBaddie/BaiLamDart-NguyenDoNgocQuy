import "package:bailamdart/models/order.dart";
import 'dart:io';
void main() {
  String jsonString = '[{"Item": "A1000","ItemName": "Iphone 15","Price": 1200,"Currency": "USD","Quantity": 1},{"Item": "A1001","ItemName": "Iphone 16","Price": 1500,"Currency": "USD","Quantity": 1}]';
  
  List<Order> orders = parseOrders(jsonString);
  
  while (true) {
    print('\n1. Display Orders');
    print('2. Add New Order');
    print('3. Search Order');
    print('4. Save Orders');
    print('5. Exit');
    stdout.write('Enter your choice: ');
    
    String choice = stdin.readLineSync()!;
    
    switch (choice) {
      case '1':
        displayOrders(orders);
        break;
      case '2':
        addNewOrder(orders);
        break;
      case '3':
        searchOrderByProductName(orders);
        break;
      case '4':
        saveOrdersToFile(orders);
        break;
      case '5':
        print('Exiting...');
        return;
      default:
        print('Invalid choice. Please try again.');
    }
  }
}