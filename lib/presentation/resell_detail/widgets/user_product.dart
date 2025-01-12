import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

class ProductUser extends StatefulWidget {
  final ResellEntity productEntity;

  const ProductUser({required this.productEntity, super.key});

  @override
  _ProductUserState createState() => _ProductUserState();
}

class _ProductUserState extends State<ProductUser> {
  String? sellerEmail; // To store the email
  bool isLoading = true; // To indicate loading state

  @override
  void initState() {
    super.initState();
    fetchSellerEmail(); // Fetch seller's email when the widget is initialized
  }

  Future<void> fetchSellerEmail() async {
    try {
      // Get Firestore instance
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Fetch the user document by the seller's userId
      DocumentSnapshot<Map<String, dynamic>> userDoc = await firestore
          .collection('Users')
          .doc(widget.productEntity.seller)
          .get();

      if (userDoc.exists) {
        // Extract the email field
        setState(() {
          sellerEmail = userDoc.data()?['email'] ?? 'No email available';
          isLoading = false;
        });
      } else {
        setState(() {
          sellerEmail = 'User not found';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        sellerEmail = 'Error fetching email';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        isLoading
            ? 'Loading...' // Show loading state
            : sellerEmail ?? 'No email available', // Display email
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }
}
