import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
      return Row(
        children: [
          InkWell(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: Icon(
              Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
            ),
          ),
          Expanded(
            child: Align(
              alignment: AlignmentGeometry.center,
              child: Text(
                title,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      );
  }
}
