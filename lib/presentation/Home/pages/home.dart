import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testing/presentation/Home/bloc/user_info_display_state.dart';
import 'package:testing/presentation/Home/widgets/categories.dart';
import 'package:testing/presentation/Home/widgets/resell_product.dart';
import 'package:testing/presentation/cart/pages/cart.dart';
import 'package:testing/presentation/profile/pages/settings.dart';
import 'package:testing/presentation/profile/widgets/my_orders_tile.dart';
import 'package:testing/presentation/sell/pages/sell_page.dart';

import '../../../common/helper/navigator/app_navigator.dart';
import '../../../core/configs/assets/app_vectors.dart';
import '../../../core/configs/theme/app_colors.dart';
import '../../search/pages/search.dart';
import '../bloc/user_info_display_cubit.dart';

class HomePage extends StatefulWidget {
  // final UserEntity email;
  const HomePage({
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  final List<Widget> _pages = [
    //  homepage content
    const Center(
      child: Column(
        children: [
          Categories(),
          SizedBox(height: 24),
          ResellProduct(),
        ],
      ),
    ),
    // Page for currentIndex 1
    const SellPage(),
    // Page for currentIndex 2
    const Padding(
      padding: EdgeInsets.only(top: 120.0),
      child: MyOrdersTile(),
    ),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: currentIndex == 0 // Conditionally show Header as AppBar
          ? const PreferredSize(
              preferredSize: Size.fromHeight(
                  kToolbarHeight + 29), // Adjust height as needed
              child: Header(),
            )
          : null, // Set appBar to null for other pages
      body: SingleChildScrollView(
        child: _pages[currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: 'Sell',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserInfoDisplayCubit()..displayUserInfo(),
      child: Padding(
        padding:
            const EdgeInsets.only(top: 70, right: 16, left: 16, bottom: 10),
        child: BlocBuilder<UserInfoDisplayCubit, UserInfoDisplayState>(
          builder: (context, state) {
            if (state is UserInfoLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is UserInfoLoaded) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(child: SearchField()),
                  // _searchField(context),
                  // _profileImage(state.user,context),
                  // _gender(state.user),
                  _card(context)
                ],
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _card(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(context, const CartPage());
      },
      child: Container(
        height: 40,
        width: 40,
        decoration: const BoxDecoration(
            color: AppColors.primary, shape: BoxShape.circle),
        child: SvgPicture.asset(
          Vectors.bag,
          fit: BoxFit.none,
        ),
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        readOnly: true,
        onTap: () {
          AppNavigator.push(context, const SearchPage());
        },
        decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(12),
            focusedBorder:
                OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
            enabledBorder:
                OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
            prefixIcon: SvgPicture.asset(
              Vectors.search,
              fit: BoxFit.none,
            ),
            hintText: 'search'),
      ),
    );
  }
}
