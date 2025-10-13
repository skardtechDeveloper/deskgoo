import 'package:flutter/material.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/widgets/text/custom_text.dart';

class QuickLinksCard extends StatelessWidget {
  const QuickLinksCard({
    required this.title,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String title;
  final IconData icon;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: SizedBox(
          width: 40,
          height: 40,
          child: CircleAvatar(
            backgroundColor: CustomColors.lightPrimaryColor,
            radius: 20,
            child: Icon(icon, size: 20, color: CustomColors.primaryColor,),
          ),
        ),
        title: CustomText(text: title),
        trailing: const Icon(Icons.keyboard_arrow_right),
      ),
    );
  }
}
