import 'package:flutter/material.dart';
import 'package:odev3/theme/app_colors.dart' as color;

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.AppColors.peachColor,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
          child: Icon(icon, size: 28, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12 ,fontWeight: FontWeight.bold, color: color.AppColors.peachColor)),
      ],
    );
  }
}
