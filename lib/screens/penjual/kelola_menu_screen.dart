import 'package:flutter/material.dart';

class KelolaMenuScreen extends StatefulWidget {
  const KelolaMenuScreen({super.key});

  @override
  State<KelolaMenuScreen> createState() => _KelolaMenuScreenState();
}

class _KelolaMenuScreenState extends State<KelolaMenuScreen> {
  // Data dummy sementara
  final List<Map<String, dynamic>> _menuList = [
    {
      'nama': 'Nasi Goreng',
      'kategori': 'Makanan',
      'harga': 15000,
      'stok': 10,
      'tersedia': true,
    },
    {
      'nama': 'Mie Ayam',
      'kategori': 'Makanan',
      'harga': 12000,
      'stok': 8,
      'tersedia': true,
    },
    {
      'nama': 'Es Teh',
      'kategori': 'Minuman',
      'harga': 5000,
      'stok': 20,
      'tersedia': true,
    },
    {
      'nama': 'Jus Jeruk',
      'kategori': 'Minuman',
      'harga': 8000,
      'stok': 0,
      'tersedia': false,
    },
  ];

  String _selectedKategori = 'Semua';
  final List<String> _kategoriList = ['Semua', 'Makanan', 'Minuman', 'Snack'];

  List<Map<String, dynamic>> get _filteredMenu {
    if (_selectedKategori == 'Semua') return _menuList;
    return _menuList
        .where((m) => m['kategori'] == _selectedKategori)
        .toList();
  }

  void _showFormMenu({Map<String, dynamic>? menu, int? index}) {
    final namaController =
        TextEditingController(text: menu?['nama'] ?? '');
    final hargaController =
        TextEditingController(text: menu?['harga']?.toString() ?? '');
    final stokController =
        TextEditingController(text: menu?['stok']?.toString() ?? '');
    String selectedKategori = menu?['kategori'] ?? 'Makanan';
    bool tersedia = menu?['tersedia'] ?? true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar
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
                Text(
                  menu == null ? 'Tambah Menu' : 'Edit Menu',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 20),

                // Nama Menu
                TextField(
                  controller: namaController,
                  decoration: InputDecoration(
                    labelText: 'Nama Menu',
                    prefixIcon: const Icon(Icons.restaurant_menu_outlined,
                        color: Color(0xFFFF6B35)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFFFF6B35), width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Kategori
                DropdownButtonFormField<String>(
                  value: selectedKategori,
                  decoration: InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon: const Icon(Icons.category_outlined,
                        color: Color(0xFFFF6B35)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFFFF6B35), width: 2),
                    ),
                  ),
                  items: ['Makanan', 'Minuman', 'Snack']
                      .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                      .toList(),
                  onChanged: (val) =>
                      setModalState(() => selectedKategori = val!),
                ),
                const SizedBox(height: 14),

                // Harga & Stok
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: hargaController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Harga (Rp)',
                          prefixIcon: const Icon(Icons.payments_outlined,
                              color: Color(0xFFFF6B35)),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Color(0xFFFF6B35), width: 2),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: stokController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Stok',
                          prefixIcon: const Icon(Icons.inventory_outlined,
                              color: Color(0xFFFF6B35)),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Color(0xFFFF6B35), width: 2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Toggle Tersedia
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Menu Tersedia',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                      Switch(
                        value: tersedia,
                        activeColor: const Color(0xFFFF6B35),
                        onChanged: (val) =>
                            setModalState(() => tersedia = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Tombol Simpan
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (namaController.text.isEmpty ||
                          hargaController.text.isEmpty ||
                          stokController.text.isEmpty) {
                        return;
                      }
                      final data = {
                        'nama': namaController.text,
                        'kategori': selectedKategori,
                        'harga': int.tryParse(hargaController.text) ?? 0,
                        'stok': int.tryParse(stokController.text) ?? 0,
                        'tersedia': tersedia,
                      };
                      setState(() {
                        if (index != null) {
                          _menuList[index] = data;
                        } else {
                          _menuList.add(data);
                        }
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B35),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      menu == null ? 'Tambah Menu' : 'Simpan Perubahan',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _hapusMenu(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Menu'),
        content: Text(
            'Yakin ingin menghapus "${_menuList[index]['nama']}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal',
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _menuList.removeAt(index));
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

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
        title: const Text(
          'Kelola Menu',
          style: TextStyle(
            color: Color(0xFF333333),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showFormMenu(),
        backgroundColor: const Color(0xFFFF6B35),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Menu',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          // Filter Kategori
          Container(
            color: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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

          // Jumlah Menu
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredMenu.length} Menu',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ],
            ),
          ),

          // List Menu
          Expanded(
            child: _filteredMenu.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.restaurant_menu,
                            size: 60, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('Belum ada menu',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: _filteredMenu.length,
                    itemBuilder: (context, index) {
                      final menu = _filteredMenu[index];
                      final realIndex = _menuList.indexOf(menu);
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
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
                        child: Row(
                          children: [
                            // Icon Menu
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: menu['tersedia']
                                    ? const Color(0xFFFFF3EE)
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                menu['kategori'] == 'Minuman'
                                    ? Icons.local_drink_outlined
                                    : Icons.restaurant_outlined,
                                color: menu['tersedia']
                                    ? const Color(0xFFFF6B35)
                                    : Colors.grey,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Info Menu
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        menu['nama'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      if (!menu['tersedia'])
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(4),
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
                                  const SizedBox(height: 4),
                                  Text(
                                    menu['kategori'],
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Text(
                                        _formatHarga(menu['harga']),
                                        style: const TextStyle(
                                          color: Color(0xFFFF6B35),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        'Stok: ${menu['stok']}',
                                        style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Aksi
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () => _showFormMenu(
                                      menu: menu, index: realIndex),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF3EE),
                                      borderRadius:
                                          BorderRadius.circular(8),
                                    ),
                                    child: const Icon(Icons.edit_outlined,
                                        color: Color(0xFFFF6B35), size: 18),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: () => _hapusMenu(realIndex),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.red[50],
                                      borderRadius:
                                          BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                        size: 18),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}