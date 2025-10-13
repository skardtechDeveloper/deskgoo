import 'package:flutter/material.dart';

class ListTileText extends StatelessWidget {
  const ListTileText({
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.trailingColor,
    super.key});

  final String title;
  final String subtitle;
  final String trailing;
  final Color? trailingColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      elevation: 1,
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(
          trailing,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: trailingColor),
        ),
      ),
    );
  }
}
