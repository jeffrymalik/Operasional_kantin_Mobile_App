import 'package:flutter/material.dart';

class LaporanScreen extends StatefulWidget {
  const LaporanScreen({super.key});

  @override
  State<LaporanScreen> createState() => _LaporanScreenState();
}

class _LaporanScreenState extends State<LaporanScreen> {
  String _selectedPeriode = 'Hari Ini';
  final List<String> _periodeList = ['Hari Ini', 'Minggu Ini', 'Bulan Ini'];

  final List<Map<String, dynamic>> _transaksiList = [
    {
      'id': '#001',
      'waktu': '08:30',
      'items': 'Nasi Goreng x2, Es Teh x2',
      'total': 40000,
      'status': 'selesai',
    },
    {
      'id': '#002',
      'waktu': '08:45',
      'items': 'Mie Ayam x1, Jus Jeruk x1',
      'total': 20000,
      'status': 'selesai',
    },
    {
      'id': '#003',
      'waktu': '09:00',
      'items': 'Ayam Bakar x1',
      'total': 20000,
      'status': 'selesai',
    },
    {
      'id': '#004',
      'waktu': '09:15',
      'items': 'Nasi Goreng x1, Jus Jeruk x2',
      'total': 31000,
      'status': 'selesai',
    },
    {
      'id': '#005',
      'waktu': '10:00',
      'items': 'Mie Ayam x2, Es Teh x1',
      'total': 29000,
      'status': 'selesai',
    },
  ];

  // Menu terlaris (dummy)
  final List<Map<String, dynamic>> _menuTerlaris = [
    {'nama': 'Nasi Goreng', 'terjual': 18, 'pendapatan': 270000},
    {'nama': 'Mie Ayam', 'terjual': 14, 'pendapatan': 168000},
    {'nama': 'Es Teh', 'terjual': 22, 'pendapatan': 110000},
    {'nama': 'Jus Jeruk', 'terjual': 10, 'pendapatan': 80000},
    {'nama': 'Ayam Bakar', 'terjual': 8, 'pendapatan': 160000},
  ];

  int get _totalPendapatan =>
      _transaksiList.fold(0, (sum, t) => sum + (t['total'] as int));

  int get _totalTransaksi => _transaksiList.length;

  String _formatHarga(int harga) {
    return 'Rp ${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Laporan',
          style: TextStyle(
            color: Color(0xFF333333),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter Periode
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _periodeList.map((p) {
                  final isSelected = _selectedPeriode == p;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedPeriode = p),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFF6B35)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Text(
                        p,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.grey[600],
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Ringkasan
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B35), Color(0xFFFFB347)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B35).withOpacity(0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Pendapatan',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _formatHarga(_totalPendapatan),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _RingkasanItem(
                        icon: Icons.receipt_long,
                        label: 'Transaksi',
                        value: '$_totalTransaksi',
                      ),
                      const SizedBox(width: 24),
                      _RingkasanItem(
                        icon: Icons.trending_up,
                        label: 'Rata-rata',
                        value: _formatHarga(
                            _totalPendapatan ~/ _totalTransaksi),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Grafik Bar Sederhana
            const Text(
              'Pendapatan Per Jam',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 160,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _BarItem(label: '07', nilai: 0.2),
                        _BarItem(label: '08', nilai: 0.6),
                        _BarItem(label: '09', nilai: 1.0),
                        _BarItem(label: '10', nilai: 0.7),
                        _BarItem(label: '11', nilai: 0.8),
                        _BarItem(label: '12', nilai: 0.9),
                        _BarItem(label: '13', nilai: 0.5),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Menu Terlaris
            const Text(
              'Menu Terlaris',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: List.generate(_menuTerlaris.length, (index) {
                  final menu = _menuTerlaris[index];
                  final maxTerjual = _menuTerlaris
                      .map((m) => m['terjual'] as int)
                      .reduce((a, b) => a > b ? a : b);
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            // Ranking
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: index == 0
                                    ? const Color(0xFFFFD700)
                                    : index == 1
                                        ? const Color(0xFFC0C0C0)
                                        : index == 2
                                            ? const Color(0xFFCD7F32)
                                            : Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: index < 3
                                        ? Colors.white
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    menu['nama'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF333333),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: menu['terjual'] / maxTerjual,
                                      backgroundColor: Colors.grey[100],
                                      valueColor:
                                          const AlwaysStoppedAnimation(
                                              Color(0xFFFF6B35)),
                                      minHeight: 6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${menu['terjual']} terjual',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: Color(0xFFFF6B35),
                                  ),
                                ),
                                Text(
                                  _formatHarga(menu['pendapatan']),
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 11),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (index < _menuTerlaris.length - 1)
                        Divider(
                            height: 1,
                            color: Colors.grey[100],
                            indent: 56),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),

            // Riwayat Transaksi
            const Text(
              'Riwayat Transaksi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: List.generate(_transaksiList.length, (index) {
                  final t = _transaksiList[index];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF3EE),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.receipt_long,
                                  color: Color(0xFFFF6B35), size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pesanan ${t['id']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF333333),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    t['items'],
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _formatHarga(t['total']),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF333333),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  t['waktu'],
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 11),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (index < _transaksiList.length - 1)
                        Divider(height: 1, color: Colors.grey[100]),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _RingkasanItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _RingkasanItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style:
                    const TextStyle(color: Colors.white60, fontSize: 11)),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13)),
          ],
        ),
      ],
    );
  }
}

class _BarItem extends StatelessWidget {
  final String label;
  final double nilai;

  const _BarItem({required this.label, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 28,
          height: 130 * nilai,
          decoration: BoxDecoration(
            color: nilai == 1.0
                ? const Color(0xFFFF6B35)
                : const Color(0xFFFFD4C2),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}