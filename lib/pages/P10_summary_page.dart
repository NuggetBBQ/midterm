import 'package:flutter/material.dart';

class BillSummary {
  final Map<String, double> cost; 
  final double total; 

  BillSummary({required this.cost, required this.total});
}

class SummaryPage extends StatelessWidget {
  final BillSummary summary;

  const SummaryPage({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('สรุปบิล'),
        backgroundColor: const Color.fromARGB(255, 132, 199, 136),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('รวมแล้วบิลนี้:'),
            Text('${summary.total.toStringAsFixed(2)} ฿'),
            const Divider(height: 30),
            
            const Text('ต้องเก็บเงิน:'),
            const SizedBox(height: 10),
            
            Expanded(
              child: ListView(
                children: summary.cost.entries.map((entry) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                        child: Text(
                          entry.key.substring(0, 1), 
                        ),
                      ),
                      title: Text(entry.key),
                      trailing: Text('${entry.value.toStringAsFixed(2)} ฿'),
                    ),
                  );
                }).toList(),
              ),
            ),
            
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('บันทึกบิลสำเร็จแล้ว')),
                );
              },
              label: const Text('บันทึก'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 165, 235, 169),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}