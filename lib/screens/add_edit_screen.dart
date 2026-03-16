import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item_model.dart';
import '../providers/item_provider.dart';

class AddEditScreen extends StatefulWidget {
  final TravelItem? item;

  const AddEditScreen({super.key, this.item});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _category;
  late int _quantity;
  late int _isPacked;
  late String _note;

  @override
  void initState() {
    super.initState();
    _name = widget.item?.name ?? '';
    _category = widget.item?.category ?? 'อื่นๆ';
    _quantity = widget.item?.quantity ?? 1;
    _isPacked = widget.item?.isPacked ?? 0;
    _note = widget.item?.note ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ItemProvider>(context, listen: false);
    // ดึงหมวดหมู่มาแสดงใน Dropdown โดยตัดคำว่า 'ทั้งหมด' ออก
    final formCategories = provider.categories
        .where((c) => c != 'ทั้งหมด')
        .toList();
    if (!formCategories.contains(_category)) {
      _category = formCategories.isNotEmpty ? formCategories.first : 'อื่นๆ';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'เพิ่มสิ่งของ' : 'แก้ไขสิ่งของ'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // ใช้ formKey สำหรับ Validation
          child: ListView(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(
                  labelText: 'ชื่อสิ่งของ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อสิ่งของ'; // ป้องกันการกรอกข้อมูลไม่ครบ
                  }
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(
                  labelText: 'หมวดหมู่',
                  border: OutlineInputBorder(),
                ),
                items: formCategories.map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _category = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _quantity.toString(),
                decoration: const InputDecoration(
                  labelText: 'จำนวน',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty)
                    return 'กรุณากรอกจำนวน'; // ป้องกันการกรอกข้อมูลไม่ครบ
                  if (int.tryParse(value) == null)
                    return 'กรุณากรอกตัวเลขที่ถูกต้อง';
                  return null;
                },
                onSaved: (value) => _quantity = int.parse(value!),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('สถานะ: จัดลงกระเป๋าแล้ว'),
                value: _isPacked == 1,
                onChanged: (value) {
                  setState(() {
                    _isPacked = value ? 1 : 0;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _note,
                decoration: const InputDecoration(
                  labelText: 'หมายเหตุ (ตัวเลือก)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                onSaved: (value) => _note = value ?? '',
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newItem = TravelItem(
                      id: widget.item?.id,
                      name: _name,
                      category: _category,
                      quantity: _quantity,
                      isPacked: _isPacked,
                      note: _note,
                    );

                    if (widget.item == null) {
                      provider.addItem(newItem);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('เพิ่มข้อมูลสำเร็จ')),
                      ); // ข้อความแจ้งเตือน
                    } else {
                      provider.updateItem(newItem);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('แก้ไขข้อมูลสำเร็จ')),
                      ); // ข้อความแจ้งเตือน
                    }
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.save),
                label: Text(
                  widget.item == null ? 'บันทึกข้อมูล' : 'อัปเดตข้อมูล',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
