import 'package:flutter/material.dart';
import '../models/surat_model.dart';

class FormPage extends StatefulWidget {
  final SuratModel? existingSurat;

  const FormPage({super.key, this.existingSurat});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _deskripsiController;

  final List<String> _kategoriList = [
    'Surat Keterangan Domisili',
    'Surat Keterangan Usaha',
    'Surat Keterangan Tidak Mampu',
    'Surat Pengantar SKCK',
  ];

  final List<String> _statusList = [
    'Menunggu Verifikasi',
    'Diproses',
    'Selesai',
  ];

  late String _selectedKategori;
  late String _selectedStatus;
  late int _selectedIconIndex;

  bool get _isEdit => widget.existingSurat != null;

  @override
  void initState() {
    super.initState();
    _namaController =
        TextEditingController(text: widget.existingSurat?.namaPemohon ?? '');
    _deskripsiController =
        TextEditingController(text: widget.existingSurat?.deskripsi ?? '');

    final initialKategori = widget.existingSurat?.kategori;
    _selectedKategori =
        (initialKategori != null && _kategoriList.contains(initialKategori))
            ? initialKategori
            : _kategoriList.first;

    final initialStatus = widget.existingSurat?.status;
    _selectedStatus =
        (initialStatus != null && _statusList.contains(initialStatus))
            ? initialStatus
            : _statusList.first;

    _selectedIconIndex = widget.existingSurat?.iconIndex ?? 0;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final suratHasil = SuratModel(
      id: widget.existingSurat?.id ??
          'SRT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      namaPemohon: _namaController.text.trim(),
      kategori: _selectedKategori,
      deskripsi: _deskripsiController.text.trim(),
      status: _selectedStatus,
      tanggal: widget.existingSurat?.tanggal ?? '07 Des 2026',
      iconIndex: _selectedIconIndex,
    );

    Navigator.pop(context, suratHasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F4),
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Data' : 'Tambah Data'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Pilih Gambar / Ikon Jenis Berkas',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildIconChoice(0, Icons.home_work_rounded, 'Domisili'),
                        _buildIconChoice(1, Icons.storefront_rounded, 'Usaha'),
                        _buildIconChoice(2, Icons.description_rounded, 'Umum'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Pemohon',
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama pemohon wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _selectedKategori,
                decoration: InputDecoration(
                  labelText: 'Kategori / Jenis Surat',
                  prefixIcon: const Icon(Icons.category_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: _kategoriList
                    .map(
                      (kat) => DropdownMenuItem(
                        value: kat,
                        child: Text(kat),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedKategori = value);
                  }
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: InputDecoration(
                  labelText: 'Status Pengusulan',
                  prefixIcon: const Icon(Icons.verified_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: _statusList
                    .map(
                      (st) => DropdownMenuItem(
                        value: st,
                        child: Text(st),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedStatus = value);
                  }
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Deskripsi / Keperluan Surat',
                  alignLabelWithHint: true,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi keperluan wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _simpan,
                  icon: const Icon(Icons.save_rounded),
                  label: const Text(
                    'Simpan',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B5E20),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconChoice(int index, IconData icon, String label) {
    final isSelected = _selectedIconIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIconIndex = index),
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : const Color(0xFFF7F9F8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF1B5E20) : Colors.black12,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF1B5E20) : Colors.black54,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? const Color(0xFF1B5E20) : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}