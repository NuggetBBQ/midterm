import 'package:flutter/material.dart';
import 'package:midterm_app/components/sub_card.dart' show SubscriptionsManager;
import 'package:midterm_app/pages/P03_createsubbill_page.dart';

class homepage extends StatelessWidget {
  final List<Map<String, dynamic>> buttons = [
    {'label' : 'สร้างบิลใหม่', 'icon': Icons.create, 'route' : '/01'},
    {'label' : 'Subscriptions', 'icon': Icons.apps, 'route' : '/02'},
    {'label' : 'หารแอพ', 'icon': Icons.rocket, 'route' : '/03'},
    {'label' : '04', 'icon': Icons.home, 'route' : '/04'},
    {'label' : '05', 'icon': Icons.home, 'route' : '/05'},
    {'label' : 'Test', 'icon': Icons.pages, 'route' : '/99'},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Home"),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
        children: buttons.map((button) {
          return InkWell(
            onTap: () {
              if (button['route'] == '/03') {
                final subscriptionsData = SubscriptionsManager.subscriptions;
                
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => createsubbill(subscriptions: subscriptionsData), 
                  ),
                );
              } else {
                Navigator.pushNamed(context, button['route']);
              }
            },
            child: Container(
              margin: EdgeInsets.all(10.0),
              padding: EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 163, 217, 233),
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(button['icon']),
                  Text(button['label']),
                ],
              ),
            ),
          );
        }).toList(),
      ) ,
    );
  }
}