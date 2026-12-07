import 'package:flutter/material.dart';
import '../models/surat_model.dart';
import 'detail_page.dart';
import 'form_page.dart';
import 'login_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  final String userEmail;

  const HomePage({super.key, required this.userEmail});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedNavIndex = 0;

  final List<SuratModel> _daftarSurat = [
    SuratModel(
      id: 'SRT-001',
      namaPemohon: 'Budi Santoso',
      kategori: 'Surat Keterangan Domisili',
      deskripsi:
          'Pengajuan surat domisili untuk keperluan administrasi pembukaan rekening dan pendataan warga desa.',
      status: 'Menunggu Verifikasi',
      tanggal: '07 Des 2026',
      iconIndex: 0,
    ),
    SuratModel(
      id: 'SRT-002',
      namaPemohon: 'Siti Rahmah',
      kategori: 'Surat Keterangan Usaha',
      deskripsi:
          'Usulan surat keterangan usaha mikro pengolahan hasil kebun dan camilan rumahan di wilayah desa.',
      status: 'Diproses',
      tanggal: '06 Des 2026',
      iconIndex: 1,
    ),
    SuratModel(
      id: 'SRT-003',
      namaPemohon: 'Rizky Pratama',
      kategori: 'Surat Keterangan Tidak Mampu',
      deskripsi:
          'Permohonan surat keterangan ekonomi keluarga untuk kelengkapan berkas persyaratan pendidikan.',
      status: 'Selesai',
      tanggal: '05 Des 2026',
      iconIndex: 2,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _tampilkanNotifikasiUsulanBaru(SuratModel surat) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF0D3B2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_active_rounded,
                color: Colors.amber,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Usulan Baru: ${surat.kategori} dari ${surat.namaPemohon} berhasil masuk!',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _bukaFormTambah() async {
    final hasil = await Navigator.push<SuratModel>(
      context,
      MaterialPageRoute(builder: (_) => const FormPage()),
    );

    if (hasil != null) {
      setState(() {
        _daftarSurat.insert(0, hasil);
      });
      _tampilkanNotifikasiUsulanBaru(hasil);
    }
  }

  Future<void> _bukaDetail(SuratModel surat) async {
    final aksi = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(surat: surat)),
    );

    if (aksi == null) return;

    if (aksi['action'] == 'delete') {
      setState(() {
        _daftarSurat.removeWhere((item) => item.id == surat.id);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data usulan surat berhasil dihapus.')),
      );
    } else if (aksi['action'] == 'update' && aksi['data'] is SuratModel) {
      final updated = aksi['data'] as SuratModel;
      setState(() {
        final index = _daftarSurat.indexWhere((item) => item.id == surat.id);
        if (index != -1) {
          _daftarSurat[index] = updated;
        }
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data usulan surat berhasil diperbarui.')),
      );
    }
  }

  void _onNavTap(int index) async {
    if (index == 0) {
      setState(() => _selectedNavIndex = 0);
    } else if (index == 1) {
      await _bukaFormTambah();
      setState(() => _selectedNavIndex = 0);
    } else if (index == 2) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfilePage(
            userEmail: widget.userEmail,
            totalUsulan: _daftarSurat.length,
          ),
        ),
      );
      setState(() => _selectedNavIndex = 0);
    }
  }

  IconData _getIcon(int index) {
    switch (index) {
      case 1:
        return Icons.storefront_rounded;
      case 2:
        return Icons.description_rounded;
      default:
        return Icons.home_work_rounded;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Selesai':
        return const Color(0xFF2E7D32);
      case 'Diproses':
        return const Color(0xFF1565C0);
      default:
        return const Color(0xFFEF6C00);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = _daftarSurat.where((item) {
      final query = _searchQuery.toLowerCase();
      return item.namaPemohon.toLowerCase().contains(query) ||
          item.kategori.toLowerCase().contains(query) ||
          item.status.toLowerCase().contains(query);
    }).toList();

    final menungguCount = _daftarSurat
        .where((e) => e.status == 'Menunggu Verifikasi')
        .length;
    final selesaiCount =
        _daftarSurat.where((e) => e.status == 'Selesai').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F4),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 44, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0D3B2E), Color(0xFF1B5E20)],
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Beranda',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Kantor Desa • Layanan Pengusulan Surat',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      tooltip: 'Keluar',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.15),
                      ),
                      icon: const Icon(Icons.logout_rounded, color: Colors.white),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildStatCard(
                      'Total Usulan',
                      '${_daftarSurat.length}',
                      Icons.folder_copy_rounded,
                    ),
                    const SizedBox(width: 10),
                    _buildStatCard(
                      'Menunggu',
                      '$menungguCount',
                      Icons.hourglass_top_rounded,
                    ),
                    const SizedBox(width: 10),
                    _buildStatCard(
                      'Selesai',
                      '$selesaiCount',
                      Icons.check_circle_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() => _searchQuery = value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari nama warga, jenis surat, atau status...',
                    hintStyle: const TextStyle(fontSize: 13.5),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: Color(0xFF1B5E20),
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredList.isEmpty
                ? const Center(
                    child: Text('Belum ada data usulan surat yang cocok.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      final statusColor = _getStatusColor(item.status);
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          leading: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              _getIcon(item.iconIndex),
                              color: const Color(0xFF1B5E20),
                              size: 28,
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.namaPemohon,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Text(
                                item.tanggal,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                item.kategori,
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  item.status,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.bold,
                                    color: statusColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          trailing: const Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.black45,
                          ),
                          onTap: () => _bukaDetail(item),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        selectedItemColor: const Color(0xFF1B5E20),
        unselectedItemColor: Colors.black45,
        backgroundColor: Colors.white,
        elevation: 12,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_rounded),
            label: 'Tambah',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}