import 'package:flutter/material.dart';

import '../models/nav_item_model.dart';

class NavBarItemWidget extends StatelessWidget {
  final NavItemModel item;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;

  const NavBarItemWidget({
    required this.item, required this.isSelected, required this.onTap, required this.selectedColor, required this.unselectedColor, super.key,
  });

  @override
  Widget build(BuildContext context) {
    final rippleColor = selectedColor.withValues(alpha: 0.2);
    final highlightColor = selectedColor.withValues(alpha: 0.1);
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: rippleColor,
          highlightColor: highlightColor,
          customBorder:  const StadiumBorder(),// Makes ripple effect contained
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image(image: AssetImage(item.iconData),color: isSelected ? selectedColor : unselectedColor, height: 24.0,width: 24,),
                const SizedBox(height: 4.0),
                Text(
                  item.label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? selectedColor : unselectedColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}