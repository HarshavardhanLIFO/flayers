import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onItemTapped;
  final bool useNavigation;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    this.onItemTapped,
    this.useNavigation = false,
  });

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF2B2C42);
    const activeColor = Colors.white;
    const inactiveColor = Color(0xFFD1D5E5);

    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _navItem(
                context: context,
                icon: Icons.home,
                label: 'Home',
                index: 0,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _navItem(
                context: context,
                icon: Icons.account_circle_outlined,
                label: 'Account',
                index: 1,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: Container(
              width: 72,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required int index,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          if (isSelected) {
            return;
          }

          final routeName = index == 0 ? '/home_page' : '/acc_page';
          Navigator.pushNamedAndRemoveUntil(
            context,
            routeName,
            (route) => false,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? activeColor : inactiveColor,
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? activeColor : inactiveColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                width: 44,
                height: 2,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
