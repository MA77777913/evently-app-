import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../models/even_model.dart';

class EventProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<EvenModel> events = [];

  bool isLoading = false;

  Future<void> addEvent(EvenModel event) async {
    try {
      isLoading = true;
      notifyListeners();

      final doc = await _firestore.collection('events').add(event.toJson());
      event.id = doc.id;
      events.add(event);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateEvent(EvenModel event) async {
    try {
      isLoading = true;
      notifyListeners();

      await _firestore
          .collection('events')
          .doc(event.id)
          .update(event.toJson());

      final index = events.indexWhere((element) => element.id == event.id);

      if (index != -1) {
        events[index] = event;
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> daletEvent(String docId) async {
    try {
      await _firestore.collection("events").doc(docId).delete();
      notifyListeners();
      events.removeWhere((event) => event.id == docId);
    } catch (e) {
      print("Error deleting document: $e");
    }
  }

  Future<void> getEventsByCategory(String category) async {
    try {
      isLoading = true;
      notifyListeners();

      Query query = _firestore.collection('events');

      if (category != 'All') {
        query = query.where('eventType', isEqualTo: category);
      }

      final snapshot = await query.get();

      events = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return EvenModel.fromJson(data, doc.id);
      }).toList();

      notifyListeners();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getEvents() async {
    try {
      isLoading = true;
      notifyListeners();

      final snapshot = await _firestore.collection('events').get();

      events = snapshot.docs.map((doc) {
        final data = doc.data();
        return EvenModel.fromJson(data, doc.id);
      }).toList();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
