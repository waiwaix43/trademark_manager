// screens/trademark_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/trademark_provider.dart';
import 'trademark_edit_screen.dart';

class TrademarkDetailScreen extends StatelessWidget {
  final String id;
  const TrademarkDetailScreen({Key? key, required this.id}) : super(key: key);

  @override
Widget build(BuildContext context) {
  final prov = Provider.of<TrademarkProvider>(context);

  final tm = prov.findById(id);

  if (tm == null) {
    return Scaffold(
      appBar: AppBar(), 
      body: const Center(
        child: Text('Item not found.'),
      ),
    );
  }

    final df = DateFormat.yMMMMd();

    return Scaffold(
      appBar: AppBar(
        title: Text(tm.name),
        actions: [
          IconButton(
            icon:Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => TrademarkEditScreen(isEditing: true, trademark: tm)),
              );
            },
          ),
          
          IconButton(
  icon: Icon(Icons.delete),
  onPressed: () async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ลบรายการ'),
        content: const Text('ยืนยันการลบรายการนี้หรือไม่?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('ยกเลิก')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('ลบ')),
        ],
      ),
    );
    if (ok == true) {
      final provider = Provider.of<TrademarkProvider>(context, listen: false);
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      await provider.remove(id);
    }
  },
)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            if (tm.imageUrl != null && tm.imageUrl!.isNotEmpty)
              Image.network(tm.imageUrl!, height: 200, fit: BoxFit.cover)
            else
              SizedBox(
                height: 200,
                child: Center(child: Text(tm.name, style: Theme.of(context).textTheme.headlineSmall)),
              ),
            const SizedBox(height: 16),
            Text('ชื่อเครื่องหมาย: ${tm.name}', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('เจ้าของ: ${tm.owner}'),
            const SizedBox(height: 8),
            Text('คลาส: ${tm.trademarkClass}'),
            const SizedBox(height: 8),
            Text('วันที่จดทะเบียน: ${df.format(tm.registrationDate)}'),
            const SizedBox(height: 8),
            Text('สถานะ: ${tm.status}'),
            const SizedBox(height: 12),
            Text('หมายเหตุ:'),
            const SizedBox(height: 6),
            Text(tm.note.isNotEmpty ? tm.note : '-'),
          ],
        ),
      ),
    );
  }
}
