import 'package:flutter/material.dart';
import 'keranjang_screen.dart';

class HomeScreen extends StatefulWidget {
  final String kodeKantin;
  final String namaKantin;
  final String kantinId;

  const HomeScreen({
    super.key,
    required this.kodeKantin,
    required this.namaKantin,
    required this.kantinId,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedKategori = 'Semua';
  final List<String> _kategoriList = ['Semua', 'Makanan', 'Minuman', 'Snack'];
  String _searchQuery = '';
  final List<Map<String, dynamic>> _keranjang = [];
  List<Map<String, dynamic>> _menuList = [];
  bool _isLoading = true;

  // Keranjang
  final List<Map<String, dynamic>> _keranjang = [];
  
  List<Map<String, dynamic>> get _filteredMenu {
    return _menuList.where((m) {
      final matchKategori =
          _selectedKategori == 'Semua' || m['kategori'] == _selectedKategori;
      final matchSearch = m['nama']
          .toString()
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      return matchKategori && matchSearch;
    }).toList();
  }

  int get _totalKeranjang =>
      _keranjang.fold(0, (sum, item) => sum + (item['jumlah'] as int));

  int get _totalHarga => _keranjang.fold(
      0,
      (sum, item) =>
          sum + (item['harga'] as int) * (item['jumlah'] as int));

  void _tambahKeKeranjang(Map<String, dynamic> menu) {
    setState(() {
      final index = _keranjang.indexWhere((k) => k['id'] == menu['id']);
      if (index != -1) {
        _keranjang[index]['jumlah']++;
      } else {
        _keranjang.add({...menu, 'jumlah': 1});
      }
    });
  }

  void _kurangiDariKeranjang(Map<String, dynamic> menu) {
    setState(() {
      final index = _keranjang.indexWhere((k) => k['id'] == menu['id']);
      if (index != -1) {
        if (_keranjang[index]['jumlah'] > 1) {
          _keranjang[index]['jumlah']--;
        } else {
          _keranjang.removeAt(index);
        }
      }
    });
  }

  int _jumlahDiKeranjang(String id) {
    final index = _keranjang.indexWhere((k) => k['id'] == id);
    return index != -1 ? _keranjang[index]['jumlah'] : 0;
  }

  String _formatHarga(int harga) {
    return 'Rp ${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }

  void _showDetailMenu(Map<String, dynamic> menu) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Icon Menu
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3EE),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    menu['kategori'] == 'Minuman'
                        ? Icons.local_drink_outlined
                        : menu['kategori'] == 'Snack'
                            ? Icons.cookie_outlined
                            : Icons.restaurant_outlined,
                    color: const Color(0xFFFF6B35),
                    size: 48,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  menu['nama'],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Center(
                child: Text(
                  menu['deskripsi'],
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _formatHarga(menu['harga']),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF6B35),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Stok: ${menu['stok']}',
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Kontrol Jumlah
              if (menu['tersedia'])
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        _kurangiDariKeranjang(menu);
                        setModalState(() {});
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.remove, color: Colors.grey),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      '${_jumlahDiKeranjang(menu['id'])}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {
                        _tambahKeKeranjang(menu);
                        setModalState(() {});
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B35),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 24),

              // Tombol Tambah
              if (menu['tersedia'])
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_jumlahDiKeranjang(menu['id']) == 0) {
                        _tambahKeKeranjang(menu);
                      }
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B35),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'Tambah ke Keranjang',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              else
                Container(
                  width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Menu Tidak Tersedia',
                      style: TextStyle(
                          color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Menu Kantin',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                          Text(
                            widget.namaKantin,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ],
                      ),
                      // Tombol Keranjang
                      GestureDetector(
                        onTap: () {
                          if (_keranjang.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => KeranjangScreen(
                                  keranjang: _keranjang,
                                  namaKantin: widget.namaKantin,
                                ),
                              ),
                            );
                          }
                        },
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF3EE),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.shopping_cart_outlined,
                                color: Color(0xFFFF6B35),
                              ),
                            ),
                            if (_totalKeranjang > 0)
                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFF6B35),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$_totalKeranjang',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Search Bar
                  TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: 'Cari menu...',
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ],
              ),
            ),

            // Filter Kategori
            Container(
              color: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _kategoriList.map((k) {
                    final isSelected = _selectedKategori == k;
                    return GestureDetector(
                      onTap: () =>
                          setState(() => _selectedKategori = k),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFFF6B35)
                              : Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          k,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.grey[600],
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Grid Menu
            Expanded(
              child: _filteredMenu.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off,
                              size: 60, color: Colors.grey),
                          SizedBox(height: 12),
                          Text('Menu tidak ditemukan',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.78,
                      ),
                      itemCount: _filteredMenu.length,
                      itemBuilder: (context, index) {
                        final menu = _filteredMenu[index];
                        final jumlah = _jumlahDiKeranjang(menu['id']);
                        return GestureDetector(
                          onTap: () => _showDetailMenu(menu),
                          child: Container(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Gambar/Icon Menu
                                Container(
                                  height: 110,
                                  decoration: BoxDecoration(
                                    color: menu['tersedia']
                                        ? const Color(0xFFFFF3EE)
                                        : Colors.grey[100],
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      menu['kategori'] == 'Minuman'
                                          ? Icons.local_drink_outlined
                                          : menu['kategori'] == 'Snack'
                                              ? Icons.cookie_outlined
                                              : Icons.restaurant_outlined,
                                      size: 52,
                                      color: menu['tersedia']
                                          ? const Color(0xFFFF6B35)
                                          : Colors.grey,
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        menu['nama'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Color(0xFF333333),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        menu['kategori'],
                                        style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 11),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            _formatHarga(menu['harga']),
                                            style: const TextStyle(
                                              color: Color(0xFFFF6B35),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),
                                          if (menu['tersedia'])
                                            jumlah == 0
                                                ? GestureDetector(
                                                    onTap: () =>
                                                        _tambahKeKeranjang(
                                                            menu),
                                                    child: Container(
                                                      width: 28,
                                                      height: 28,
                                                      decoration:
                                                          BoxDecoration(
                                                        color: const Color(
                                                            0xFFFF6B35),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: const Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                          size: 18),
                                                    ),
                                                  )
                                                : Row(
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () =>
                                                            _kurangiDariKeranjang(
                                                                menu),
                                                        child: Container(
                                                          width: 26,
                                                          height: 26,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors
                                                                .grey[200],
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        7),
                                                          ),
                                                          child: const Icon(
                                                              Icons.remove,
                                                              size: 14,
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 6),
                                                        child: Text(
                                                          '$jumlah',
                                                          style:
                                                              const TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ),
                                                      GestureDetector(
                                                        onTap: () =>
                                                            _tambahKeKeranjang(
                                                                menu),
                                                        child: Container(
                                                          width: 26,
                                                          height: 26,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: const Color(
                                                                0xFFFF6B35),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        7),
                                                          ),
                                                          child: const Icon(
                                                              Icons.add,
                                                              size: 14,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                          else
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.grey[200],
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: const Text(
                                                'Habis',
                                                style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: 10),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Bottom Bar Keranjang
            if (_keranjang.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => KeranjangScreen(
                            keranjang: _keranjang,
                            namaKantin: widget.namaKantin,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B35),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '$_totalKeranjang item',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13),
                          ),
                        ),
                        const Text(
                          'Lihat Keranjang',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        Text(
                          _formatHarga(_totalHarga),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}