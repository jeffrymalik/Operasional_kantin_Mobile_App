import 'package:cloud_firestore/cloud_firestore.dart';

class MenuService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Ambil menu berdasarkan uid penjual
  Stream<List<Map<String, dynamic>>> getMenuStream(String kantinId) {
    return _firestore
        .collection('menus')
        .where('kantinId', isEqualTo: kantinId)
        .where('tersedia', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => {'id': doc.id, ...doc.data()})
            .toList());
  }

  // Tambah menu
  Future<bool> tambahMenu({
    required String kantinId,
    required String nama,
    required String kategori,
    required int harga,
    required int stok,
    required bool tersedia,
    String deskripsi = '',
  }) async {
    try {
      await _firestore.collection('menus').add({
        'kantinId': kantinId,
        'nama': nama,
        'kategori': kategori,
        'harga': harga,
        'stok': stok,
        'tersedia': tersedia,
        'deskripsi': deskripsi,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  // Edit menu
  Future<bool> editMenu({
    required String menuId,
    required String nama,
    required String kategori,
    required int harga,
    required int stok,
    required bool tersedia,
  }) async {
    try {
      await _firestore.collection('menus').doc(menuId).update({
        'nama': nama,
        'kategori': kategori,
        'harga': harga,
        'stok': stok,
        'tersedia': tersedia,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  // Hapus menu
  Future<bool> hapusMenu(String menuId) async {
    try {
      await _firestore.collection('menus').doc(menuId).delete();
      return true;
    } catch (e) {
      return false;
    }
  }
}