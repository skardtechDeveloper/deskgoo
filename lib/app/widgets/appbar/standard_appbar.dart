import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

AppBar standardAppBar({required BuildContext context, required String title, bool automaticallyImplyLeading = false}) {
  return AppBar(
    title: Text(
      title,
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    automaticallyImplyLeading: automaticallyImplyLeading,
    leading: automaticallyImplyLeading ? InkWell(
      onTap: (){
        GoRouter.of(context).pop();
      },
      child: Icon(Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios),) : null
  );
}
