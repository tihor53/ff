import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Main()));

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  int index = 0;
  final List<Map<String, Object>> cart = [];

  final List<Map<String, Object>> products = [
    {'name': 'Phone', 'price': 10000},
    {'name': 'Laptop', 'price': 50000},
  ];

  void add(Map<String, Object> item) => setState(() => cart.add(item));

  int get total => cart.fold(0, (sum, item) => sum + (item['price'] as int));

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView(
        children: products
            .map(
              (p) => ListTile(
                title: Text(p['name'] as String),
                subtitle: Text('₹${p['price']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => add(p),
                ),
              ),
            )
            .toList(),
      ),
      Column(
        children: [
          Expanded(
            child: ListView(
              children: cart
                  .map(
                    (i) => ListTile(
                      title: Text(i['name'] as String),
                      subtitle: Text('₹${i['price']}'),
                    ),
                  )
                  .toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Total: ₹$total', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      const Center(child: Text('Profile')),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping App')),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
