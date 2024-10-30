import 'package:flutter/material.dart';
import 'package:testing/presentation/Home/widgets/categories.dart';
import 'package:testing/presentation/Home/widgets/header.dart';
import 'package:testing/presentation/Home/widgets/search_field.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Header(),
            SizedBox(
              height: 24,
            ),
            SearchField(),
            SizedBox(
              height: 24,
            ),
            Categories()
          ],
        ),
      ),
    );
  }
}
