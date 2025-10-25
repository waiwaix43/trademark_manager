// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/trademark_provider.dart';
import '../models/trademark.dart';
import 'trademark_detail_screen.dart';
import 'trademark_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/';
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    // init provider data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TrademarkProvider>(context, listen: false).init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TrademarkProvider>(context);
    final list = _query.isEmpty ? provider.items : provider.search(_query);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trademark App'),
        actions: [
          IconButton(
            icon:Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => TrademarkEditScreen(isEditing: false)),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหา ชื่อ/เจ้าของ/คลาส',
                prefixIcon:Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
        ),
      ),
      body: list.isEmpty
          ? const Center(child: Text('ยังไม่มีรายการ'))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (ctx, i) {
                final Trademark t = list[i];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(t.name.isNotEmpty ? t.name[0].toUpperCase() : '?'),
                  ),
                  title: Text(t.name),
                  subtitle: Text('${t.owner} • Class ${t.trademarkClass}'),
                  trailing: Text(t.status, style: TextStyle(
                    color: t.status == 'Registered' ? Colors.green :
                           t.status == 'Pending' ? Colors.orange : Colors.red
                  )),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => TrademarkDetailScreen(id: t.id)),
                  ),
                );
              },
            ),
    );
  }
}
