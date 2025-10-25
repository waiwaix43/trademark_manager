// screens/trademark_edit_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../models/trademark.dart';
import '../providers/trademark_provider.dart';
import '../helpers/validators.dart';

class TrademarkEditScreen extends StatefulWidget {
  final bool isEditing;
  final Trademark? trademark;
  const TrademarkEditScreen({Key? key, required this.isEditing, this.trademark}) : super(key: key);

  @override
  State<TrademarkEditScreen> createState() => _TrademarkEditScreenState();
}

class _TrademarkEditScreenState extends State<TrademarkEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _ownerCtl = TextEditingController();
  final _classCtl = TextEditingController();
  final _dateCtl = TextEditingController();
  final _statusCtl = TextEditingController();
  final _noteCtl = TextEditingController();
  final _imageCtl = TextEditingController();
  DateTime? _pickedDate;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing && widget.trademark != null) {
      final t = widget.trademark!;
      _nameCtl.text = t.name;
      _ownerCtl.text = t.owner;
      _classCtl.text = t.trademarkClass;
      _pickedDate = t.registrationDate;
      _dateCtl.text = DateFormat('yyyy-MM-dd').format(t.registrationDate);
      _statusCtl.text = t.status;
      _noteCtl.text = t.note;
      _imageCtl.text = t.imageUrl ?? '';
    } else {
      _statusCtl.text = 'Pending';
      _pickedDate = DateTime.now();
      _dateCtl.text = DateFormat('yyyy-MM-dd').format(_pickedDate!);
    }
  }

  @override
  void dispose() {
    _nameCtl.dispose();
    _ownerCtl.dispose();
    _classCtl.dispose();
    _dateCtl.dispose();
    _statusCtl.dispose();
    _noteCtl.dispose();
    _imageCtl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final dt = await showDatePicker(
      context: context,
      initialDate: _pickedDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 10),
    );
    if (dt != null) {
      setState(() {
        _pickedDate = dt;
        _dateCtl.text = DateFormat('yyyy-MM-dd').format(dt);
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final prov = Provider.of<TrademarkProvider>(context, listen: false);
    final id = widget.isEditing ? widget.trademark!.id : Uuid().v4();
    final newTm = Trademark(
      id: id,
      name: _nameCtl.text.trim(),
      owner: _ownerCtl.text.trim(),
      trademarkClass: _classCtl.text.trim(),
      registrationDate: _pickedDate ?? DateTime.now(),
      status: _statusCtl.text.trim(),
      note: _noteCtl.text.trim(),
      imageUrl: _imageCtl.text.trim().isEmpty ? null : _imageCtl.text.trim(),
    );
    if (widget.isEditing) {
      await prov.update(id, newTm);
    } else {
      await prov.add(newTm);
    }
    if (Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'แก้ไข Trademark' : 'เพิ่ม Trademark'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameCtl,
                decoration: const InputDecoration(labelText: 'ชื่อเครื่องหมาย'),
                validator: (v) => Validators.notEmpty(v, 'ชื่อเครื่องหมาย'),
              ),
              TextFormField(
                controller: _ownerCtl,
                decoration: const InputDecoration(labelText: 'เจ้าของ'),
                validator: (v) => Validators.notEmpty(v, 'เจ้าของ'),
              ),
              TextFormField(
                controller: _classCtl,
                decoration: const InputDecoration(labelText: 'คลาส (Class)'),
                validator: (v) => Validators.notEmpty(v, 'คลาส'),
              ),
              TextFormField(
                controller: _dateCtl,
                decoration: InputDecoration(
                  labelText: 'วันที่จดทะเบียน',
                  suffixIcon: IconButton(icon: const Icon(Icons.calendar_today), onPressed: _pickDate),
                ),
                readOnly: true,
                validator: (v) => Validators.validateDate(v),
              ),
              TextFormField(
                controller: _statusCtl,
                decoration: const InputDecoration(labelText: 'สถานะ'),
                validator: (v) => Validators.notEmpty(v, 'สถานะ'),
              ),
              TextFormField(
                controller: _imageCtl,
                decoration: const InputDecoration(labelText: 'URL รูป (ถ้ามี)'),
              ),
              TextFormField(
                controller: _noteCtl,
                decoration: const InputDecoration(labelText: 'หมายเหตุ'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _save,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
