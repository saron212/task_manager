import 'package:flutter/material.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final VoidCallback onHomeTap;
  final VoidCallback onCompletedTap;
  final VoidCallback onAddTap;

  const AppBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onHomeTap,
    required this.onCompletedTap,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAECF2))),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 80,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _NavItem(
                        icon: Icons.home_rounded,
                        label: 'Home',
                        selected: selectedIndex == 0,
                        onTap: onHomeTap,
                      ),
                    ),
                    Expanded(
                      child: _NavItem(
                        icon: Icons.check_circle_outline_rounded,
                        label: 'Completed',
                        selected: selectedIndex == 1,
                        onTap: onCompletedTap,
                      ),
                    ),
                    const SizedBox(width: 58),
                    const Expanded(
                      child: _NavItem(
                        icon: Icons.calendar_month_rounded,
                        label: 'Calendar',
                        selected: false,
                      ),
                    ),
                    const Expanded(
                      child: _NavItem(
                        icon: Icons.person_outline_rounded,
                        label: 'Profile',
                        selected: false,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 19,
                child: Material(
                  color: Colors.transparent,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: onAddTap,
                    customBorder: const CircleBorder(),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0xFF7C5CFC),
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(
                          BorderSide(color: Colors.white, width: 4),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x4D7C5CFC),
                            blurRadius: 16,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? const Color(0xFF7C5CFC)
        : const Color(0xFF9AA0AE);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF7C5CFC) : Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
