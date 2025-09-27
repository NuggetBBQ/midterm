import 'package:flutter/material.dart';

class SubCardData {
  const SubCardData ({
    required this.name,
    required this.price,
    required this.imageurl,
  });

  final String name;
  final double price;
  final String imageurl;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubCardData &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          price == other.price;

  @override
  int get hashCode => name.hashCode ^ price.hashCode;
}

class SubscriptionsManager {
  static final List<SubCardData> subscriptions = [
    const SubCardData(
      name: 'Netflix',
      price: 419.0,
      imageurl: 'https://cdn-icons-png.flaticon.com/128/2504/2504929.png',
    ),
    const SubCardData(
      name: 'YouTube Premium',
      price: 159.0,
      imageurl: 'https://cdn-icons-png.flaticon.com/128/2504/2504965.png',
    ),
    const SubCardData(
      name: 'Spotify Family',
      price: 209.0,
      imageurl: 'https://cdn-icons-png.flaticon.com/128/2504/2504940.png',
    ),
  ];
}

class SubCard extends StatelessWidget {
  const SubCard({super.key,required this.data});

  final SubCardData data;
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('แสดงรายละเอียดของ ${data.name}')),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          border : Border.all(
            color: Theme.of(context).colorScheme.inversePrimary,
            ),
            borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150.0,
            child: Image.network(data.imageurl),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data.name),
              Text('${data.price} บาท'),
            ],
          )
        ],
      ),
    ),
    );
  }
}