import 'package:flutter/material.dart';
import 'package:midterm_app/components/item.dart' hide BillSummary;
import 'package:midterm_app/pages/P10_Summary_page.dart';
import 'package:midterm_app/pages/P12_AddItem_page.dart';

class createbill extends StatefulWidget {
  const createbill({super.key});

  @override
  State<createbill> createState() => _createbillState();
}

class _createbillState extends State<createbill> {
  final _formKey = GlobalKey<FormState>();

  List<Friend> _Friends = [
    Friend(name: 'A', id: 'A'),
    Friend(name: 'B', id: 'B'),
    Friend(name: 'C', id: 'C'),
  ];
 
  List<Food> _Foods = []; 
  
  final TextEditingController _newFriend = TextEditingController();

  double get _totalBill => _Foods.fold(0.0, (sum, item) => sum + item.price);

 void _addFriend(String name) {
    if (name.isEmpty) return;
    setState(() {
      _Friends.add(Friend(name: name, id: name));
      _newFriend.clear();
    });
  }
void _showSummary() {
    if (_Foods.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('โปรดเพิ่มรายการอาหารก่อน')),
      );
      return;
    }
    
    final summary = _calculateSummary();
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryPage(summary: summary),
      ),
    );
  }
  

  BillSummary _calculateSummary() {
    Map<String, double> cost = {};
    for (var p in _Friends) {
      cost[p.name] = 0.0;
    }
    
    for (var item in _Foods) {
      final double costPerPerson = item.pricePerPerson;     
      for (var id in item.FriendId) {

        final friend = _Friends.firstWhere((p) => p.id == id);
        cost[friend.name] = cost[friend.name]! + costPerPerson;
      }
    }
       
    return BillSummary (cost: cost, total: _totalBill);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('บิลของฉัน'), 
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          _Friendslist(),
          
          Expanded(child: _ItemsList()),
          
          _Summary(),
        ],
      ),
    );
  }
  

  Widget _Friendslist() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color.fromARGB(255, 183, 216, 233),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('รายชื่อคนที่ต้องหาร:'),
          Wrap(
            spacing: 10.0,
            children: _Friends.map((p) => Chip(
              label: Text(p.name),
              onDeleted: () {
                setState(() {
                  _Friends.removeWhere((item) => item.id == p.id);
                });
              },
            )).toList(),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _newFriend,
                  decoration: const InputDecoration(hintText: 'เพิ่มชื่อเพื่อน'),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.person_add),
                onPressed: () => _addFriend(_newFriend.text),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _ItemsList() {
    return ListView.builder(
      itemCount: _Foods.length,
      itemBuilder: (context, index) {
        final item = _Foods[index];
        final FriendsCount = item.FriendId.length;
        return ListTile(
          leading: const Icon(Icons.star),
          title: Text(item.name),
          subtitle: Text('${item.price.toStringAsFixed(2)} ฿ / หาร $FriendsCount คน'),
          trailing: Text('${item.pricePerPerson.toStringAsFixed(2)} ฿/คน'),
          onLongPress: () {
            setState(() {
              _Foods.removeAt(index);
            });
          },
        );
      },
    );
  }
  
  Widget _Summary() {
    return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'ยอดรวมบิล: ${_totalBill.toStringAsFixed(2)} ฿',
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 15),

        ElevatedButton.icon(
          onPressed: _additem,
          icon: const Icon(Icons.fastfood),
          label: const Text('เพิ่มรายการอาหาร'),
          style: ElevatedButton.styleFrom(
             backgroundColor: const Color.fromARGB(255, 255, 246, 233), 
             padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        const SizedBox(height: 10),

        ElevatedButton(
          onPressed: _showSummary,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 91, 165, 240),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: const Text('สรุปและคำนวณยอด'),
        ),
      ],
    )
  );
}

  void _additem() async {
    if (_Friends.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('โปรดเพิ่มรายชื่อเพื่อนก่อน')),
      );
      return;
    }
    
    final result = await showDialog(
      context: context,
      builder: (context) {
        return AddItem(friends: _Friends);
      },
    );

    if (result != null && result is Food) {
      setState(() {
        _Foods.add(result);
      });
    }
  }
}