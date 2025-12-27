import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  // CART
  Future<void> addToCart(String uid, Product p) async {
    final ref = _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(p.id.toString());

    final doc = await ref.get();

    if (doc.exists) {
      await ref.update({'quantity': FieldValue.increment(1)});
    } else {
      await ref.set({
        'id': p.id,
        'title': p.title,
        'price': p.price,
        'image': p.image,
        'quantity': 1,
      });
    }
  }

  Future<void> removeFromCart(String uid, int productId) async {
    await _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(productId.toString())
        .delete();
  }

  Stream<QuerySnapshot> cartStream(String uid) {
    return _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .snapshots();
  }

  Future<void> clearCart(String uid) async {
    final items =
        await _db.collection('carts').doc(uid).collection('items').get();

    for (var doc in items.docs) {
      await doc.reference.delete();
    }
  }

  // FAVORITES
  Future<void> addToFavorites(String uid, Product p) async {
    await _db
        .collection('favorites')
        .doc(uid)
        .collection('items')
        .doc(p.id.toString())
        .set({
      'id': p.id,
      'title': p.title,
      'price': p.price,
      'image': p.image,
    });
  }

  Future<void> removeFromFavorites(String uid, int productId) async {
    await _db
        .collection('favorites')
        .doc(uid)
        .collection('items')
        .doc(productId.toString())
        .delete();
  }

  Stream<QuerySnapshot> favoritesStream(String uid) {
    return _db
        .collection('favorites')
        .doc(uid)
        .collection('items')
        .snapshots();
  }

  Future<bool> isFavorite(String uid, int productId) async {
    final doc = await _db
        .collection('favorites')
        .doc(uid)
        .collection('items')
        .doc(productId.toString())
        .get();
    return doc.exists;
  }
}