// ignore_for_file: use_build_context_synchronously, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../utils/app_constants.dart';
import '../widgets/card_penduduk.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SupabaseClient supabase = SupabaseClient(
    SUPABASE_URL,
    SUPABASE_ANON_KEY,
  );
  List<Map<String, dynamic>> dataPenduduk = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDataPenduduk();
  }

  Future<void> fetchDataPenduduk() async {
    try {
      final response = await supabase.from(TABLE_PENDUDUK).select();
      setState(() {
        dataPenduduk = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal mengambil data: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Penduduk Randusari'),
        backgroundColor: const Color(PRIMARY_COLOR_HEX),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: fetchDataPenduduk,
              child: ListView.builder(
                itemCount: dataPenduduk.length,
                itemBuilder: (context, index) {
                  final item = dataPenduduk[index];
                  return CardPenduduk(
                    nama: item['nama'] ?? '-',
                    alamat: item['alamat'] ?? '-',
                    nik: item['nik'] ?? '-',
                    rtRw: item['rt_rw'],
                    status: item['status'],
                    onTap: () {
                      Navigator.pushNamed(context, '/detail', arguments: item);
                    },
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(PRIMARY_COLOR_HEX),
        child: const Icon(Icons.refresh),
        onPressed: fetchDataPenduduk,
      ),
    );
  }
}
