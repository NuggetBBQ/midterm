import 'package:flutter/material.dart';
import 'package:midterm_app/components/sub_card.dart' show SubCardData;

class createsubbill extends StatefulWidget {
  final List<SubCardData> subscriptions;

  const createsubbill({
    super.key,
    required this.subscriptions,
  });

  @override
  State<createsubbill> createState() => _createsubbillState();
}

class _createsubbillState extends State<createsubbill> {
 
  Set<SubCardData> _selectedSubs = {}; 
  
 
  int _splitCount = 2; 

 
  double get _totalSelectedAmount {
    return _selectedSubs.fold(0.0, (sum, sub) => sum + sub.price);
  }
 
  double get _costPerPerson {
    if (_splitCount <= 0) return 0.0;
    return _totalSelectedAmount / _splitCount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('หารค่าสมาชิก'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
 
           _CountInput(),
          
 
          Expanded(child: _SubscriptionList()),
          
 
          _Summary(),
        ],
      ),
    );
  }

 
  Widget  _CountInput() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('จำนวนคนที่หาร:'),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: () {
                  if (_splitCount > 1) {
                    setState(() => _splitCount--);
                  }
                },
              ),
              Text('$_splitCount คน'),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () {
                  setState(() => _splitCount++);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
  
 
  Widget _SubscriptionList() {
    return ListView.builder(
      itemCount: widget.subscriptions.length,
      itemBuilder: (context, index) {
        final sub = widget.subscriptions[index];
        final isSelected = _selectedSubs.contains(sub);
       
        return CheckboxListTile(
          title: Text(sub.name),
          subtitle: Text('ราคาเต็ม: ${sub.price.toStringAsFixed(2)} ฿'),
          secondary: Image.network(sub.imageurl, width: 40, height: 40),
          value: isSelected,
          onChanged: (bool? value) {
            setState(() {
              if (value == true) {
                _selectedSubs.add(sub);
              } else {
                _selectedSubs.remove(sub);
              }
            });
          },
        );
      },
    );
  }

 
  Widget _Summary() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.inversePrimary,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'ยอดรวมที่เลือก: ${_totalSelectedAmount.toStringAsFixed(2)} ฿',
            textAlign: TextAlign.right,
          ),
          const Divider(),
          Text(
            'ยอดที่ต้องจ่ายต่อคน: ${_costPerPerson.toStringAsFixed(2)} ฿',
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 10),
 
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('บันทึก')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade700,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: const Text('บันทึก'),
          ),
        ],
      ),
    );
  }
}