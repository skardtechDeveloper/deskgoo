import 'package:flutter/material.dart';

class ListTileIconsCard extends StatelessWidget {
  const ListTileIconsCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: onTap,
          leading: CircleAvatar(backgroundColor: iconColor, child: Icon(icon)),
          title: Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          trailing: Icon(Icons.keyboard_arrow_right_sharp),
        ),
      ),
    );
  }
}
