import 'package:flutter/material.dart';

class FiltersBadgeButton extends StatelessWidget {
  final Color primaryColor;
  final bool hasActiveFilters;
  final int activeCount;
  final VoidCallback onTap;

  const FiltersBadgeButton({
    super.key,
    required this.primaryColor,
    required this.hasActiveFilters,
    required this.activeCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(Icons.tune, color: primaryColor),
          onPressed: onTap,
        ),
        if (hasActiveFilters)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              child: Text(
                activeCount.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }
}
