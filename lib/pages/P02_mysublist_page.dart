import 'package:flutter/material.dart';
import 'package:midterm_app/components/sub_card.dart' show SubCard, SubCardData, SubscriptionsManager;
import 'package:midterm_app/pages/P11_SelectForm_page.dart';

class mysublist extends StatefulWidget {
  const mysublist({super.key}); 

  @override
  State<mysublist> createState() => _mysublistState();
}

class _mysublistState extends State<mysublist> {
  
  @override
  Widget build(BuildContext context) {
    final subscriptions = SubscriptionsManager.subscriptions; 
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการสมาชิก'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: subscriptions.length,
        itemBuilder: (context, index) {
          return SubCard(data: subscriptions[index]);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async{
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => SelectFormPage(),
            ),
          );
          if (result != null && result is SubCardData) {
            setState(() {
              SubscriptionsManager.subscriptions.add(result);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}