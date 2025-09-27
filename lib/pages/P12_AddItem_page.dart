import 'package:flutter/material.dart';
import 'package:midterm_app/components/item.dart';

class AddItem extends StatefulWidget {
  final List<Friend> friends;

  const AddItem({super.key, required this.friends});

  @override
  State<AddItem> createState() => _AddItemState();
}

class _AddItemState extends State<AddItem> {
  final _itemFormKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  List<String> _selectedFriends = [];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('เพิ่มรายการอาหาร'),
      content: SingleChildScrollView(
        child: Form(
          key: _itemFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อรายการ'),
                validator: (v) => v!.isEmpty ? 'โปรดระบุชื่อ' : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'ราคา'),
                keyboardType: TextInputType.number,
                validator: (v) => double.tryParse(v!) == null || double.parse(v) <= 0
                    ? 'ระบุราคาที่ถูกต้อง'
                    : null,
              ),
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text('ใครต้องจ่ายรายการนี้บ้าง:'),
              ),
              ...widget.friends.map((p) => CheckboxListTile(
                    title: Text(p.name),
                    value: _selectedFriends.contains(p.id),
                    onChanged: (bool? isChecked) {
                      setState(() {
                        if (isChecked == true) {
                          _selectedFriends.add(p.id);
                        } else {
                          _selectedFriends.remove(p.id);
                        }
                      });
                    },
                  )).toList(),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('ยกเลิก')),
        ElevatedButton(
          onPressed: _addItem,
          child: const Text('เพิ่ม'),
        ),
      ],
    );
  }

  void _addItem() {
    if (_itemFormKey.currentState!.validate()) {
      if (_selectedFriends.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
             const SnackBar(content: Text('โปรดเลือกเพื่อนที่หารรายการนี้'))
        );
        return;
      }
      
      final newItem = Food(
        name: _nameController.text,
        price: double.parse(_priceController.text),
        FriendId: _selectedFriends,
      );
      
      Navigator.pop(context, newItem); 
    }
  }
}