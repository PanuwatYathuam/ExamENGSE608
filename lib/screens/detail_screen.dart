import 'package:flutter/material.dart';
import '../models/item_model.dart';

class DetailScreen extends StatelessWidget {
  final TravelItem item;

  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายละเอียดสิ่งของ'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'ชื่อ: ${item.name}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 30),
                _buildDetailRow(Icons.category, 'หมวดหมู่', item.category),
                const SizedBox(height: 15),
                _buildDetailRow(
                  Icons.format_list_numbered,
                  'จำนวน',
                  item.quantity.toString(),
                ),
                const SizedBox(height: 15),
                _buildDetailRow(
                  item.isPacked == 1 ? Icons.check_circle : Icons.cancel,
                  'สถานะ',
                  item.isPacked == 1 ? 'จัดแล้ว' : 'ยังไม่จัด',
                  color: item.isPacked == 1 ? Colors.green : Colors.red,
                ),
                const SizedBox(height: 15),
                _buildDetailRow(
                  Icons.note,
                  'หมายเหตุ',
                  item.note.isEmpty ? '-' : item.note,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    Color? color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color ?? Colors.blueGrey, size: 28),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: color ?? Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
