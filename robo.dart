import 'dart:io';

List<Map<String, dynamic>> menu = [
  {'name': 'Classic Burger', 'price': 120.0},
  {'name': 'Chicken Wrap', 'price': 95.0},
  {'name': 'French Fries', 'price': 45.0},
  {'name': 'Iced Cola', 'price': 30.0},
  {'name': 'Cheesecake', 'price': 75.0},
];
List<Map<String, dynamic>> orderList = [];

dynamic subTotal = 0;
Future<void> main() async {
  print('========== Welcome to RoboTech Restaurant ==========');
  print('''1. Show Menu
2. Add Item to Order
3. View Current Order
4. Checkout
5. Exit''');
  await mainMenu();
}

//function display menu
void displayMenu() {
  print('------------ Menu ------------ ');
  print('''1. Classic Burger - 120.0 EGP
2. Chicken Wrap - 95.0 EGP
3. French Fries - 45.0 EGP
4. Iced Cola - 30.0 EGP
5. Cheesecake - 75.0 EGP''');
}

//function add item to order
void addItem() {
  print('Enter Item number');

  int n = int.parse(stdin.readLineSync()!);
  if (n < 0 || n > 5) {
    print('Invalid Order');
  } else {
    print('Enter quantity');
    int m = int.parse(stdin.readLineSync()!);
    if (m > 0) {
      print("$m x ${menu[n - 1]['name']} added succesfully !");
    }
    subTotal = m * (menu[n - 1]['price']);
    orderList.add({
      'name': '${menu[n - 1]['name']}',
      'price': '${menu[n - 1]['price']}',
      'quantity': m,
      'subtotal': subTotal,
    });
  }
}

//function view the current order
void viewCurrentOrder() {
  if (orderList.isEmpty) {
    print('Order is empty');
  } else {
    num totalBill = 0;
    print('------------ Current Order ------------');
    for (var item in orderList) {
      print('${item['quantity']} x ${item['name']} _${item['subtotal']} EGP');
      totalBill += item['subtotal'] as num;
    }
    print('-------------------------');
    print('Total Bill :$totalBill EGP');
  }
}

//function checkout
Future<void> checkout() async {
  if (orderList.isEmpty) {
    print('Your order is empty ,Please add items before checking out');
  } else {
    print('Processing your order....');
    print('------------ Final Receipt ------------');
    await Future.delayed(Duration(seconds: 2));
    num totalAmount = 0;

    for (var item in orderList) {
      print('${item['quantity']} x ${item['name']} _${item['subtotal']} EGP');
      totalAmount += item['subtotal'] as num;
    }
    print('-------------------------');
    print('Total Amount :$totalAmount EGP');
    print(''' Order Confirmed!
      Thank you for visiting RoboTech Resturant!''');
  }
}

//main menu
Future<void> mainMenu() async {
  while (true) {
    print('Choose an Option:');
    String? input = stdin.readLineSync();
    int? choice = int.tryParse(input ?? '');
    switch (choice) {
      case 1:
        displayMenu();
        break;
      case 2:
        addItem();
        break;
      case 3:
        viewCurrentOrder();
        break;
      case 4:
        await checkout();
        break;
      case 5:
        print('Thank you for visiting!');
        print('Goodbye!');
        exit(0);
      default:
        print('Invalid choice ,Please Enter number from 1 to 5');
    }
  }
}
