import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:kelurahan_randusari/utils/app_constants.dart';

class DataPage extends StatefulWidget {
  final Map<String, dynamic>? penduduk; // data dikirim dari HomePage
  const DataPage({super.key, this.penduduk});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final SupabaseClient supabase = SupabaseClient(
    SUPABASE_URL,
    SUPABASE_ANON_KEY,
  );

  final _formKey = GlobalKey<FormState>();
  late TextEditingController namaController;
  late TextEditingController nikController;
  late TextEditingController alamatController;
  late TextEditingController rtRwController;
  String status = 'Aktif';

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    final data = widget.penduduk;
    namaController = TextEditingController(text: data?['nama'] ?? '');
    nikController = TextEditingController(text: data?['nik'] ?? '');
    alamatController = TextEditingController(text: data?['alamat'] ?? '');
    rtRwController = TextEditingController(text: data?['rt_rw'] ?? '');
    status = data?['status'] ?? 'Aktif';
  }

  Future<void> simpanData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSaving = true);
    final data = {
      'nama': namaController.text,
      'nik': nikController.text,
      'alamat': alamatController.text,
      'rt_rw': rtRwController.text,
      'status': status,
    };

    try {
      if (widget.penduduk != null && widget.penduduk!['id'] != null) {
        await supabase
            .from('penduduk')
            .update(data)
            .eq('id', widget.penduduk!['id']);
      } else {
        await supabase.from('penduduk').insert(data);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Gagal menyimpan data: $e')));
      }
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit =
        widget.penduduk != null && widget.penduduk!['id'] != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Data Penduduk')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Nama harus diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nikController,
                decoration: const InputDecoration(labelText: 'NIK'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'NIK harus diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: alamatController,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: rtRwController,
                decoration: const InputDecoration(labelText: 'RT/RW'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(value: 'Aktif', child: Text('Aktif')),
                  DropdownMenuItem(
                    value: 'Tidak Aktif',
                    child: Text('Tidak Aktif'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => status = v);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isSaving ? null : simpanData,
                child: isSaving
                    ? const CircularProgressIndicator()
                    : const Text('Simpan'),
              ),
              if (isEdit)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Konfirmasi Hapus'),
                        content: const Text('Yakin ingin menghapus data ini?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Batal'),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            child: const Text('Hapus'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      try {
                        await supabase
                            .from('penduduk')
                            .delete()
                            .eq('id', widget.penduduk!['id']);
                        if (mounted) {
                          // ignore: use_build_context_synchronously
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Data berhasil dihapus'),
                            ),
                          );
                          // ignore: use_build_context_synchronously
                          Navigator.pop(context, true);
                        }
                      } catch (e) {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Gagal menghapus data: $e')),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Hapus Data'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
