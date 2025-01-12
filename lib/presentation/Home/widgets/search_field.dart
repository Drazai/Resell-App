// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:testing/common/helper/navigator/app_navigator.dart';
// import 'package:testing/core/configs/assets/app_vectors.dart';
// import 'package:testing/presentation/search/pages/search.dart';
//
// class SearchFieldd extends StatelessWidget {
//   const SearchFieldd({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 5,
//       ),
//       child: TextField(
//         readOnly: true,
//         onTap: () {
//           AppNavigator.push(context, const SearchPage());
//         },
//         decoration: InputDecoration(
//             contentPadding: const EdgeInsets.all(7),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50),
//             ),
//             prefixIcon: SvgPicture.asset(
//               Vectors.search,
//               fit: BoxFit.none,
//             ),
//             hintText: 'searccch'),
//       ),
//     );
//   }
// }
