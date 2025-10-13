import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/transaction/controller/transaction_controller.dart';
import 'package:ticketing_system/app/modeuls/transaction/model/tansaction_model.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/widgets/appbar/custom_appbar.dart';

import '../../../widgets/appbar/standard_appbar.dart';

class TransactionsListScreen extends StatelessWidget {
  const TransactionsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      standardAppBar(context: context, title: 'Transactions', automaticallyImplyLeading: true),
      body: SafeArea(
        child: Consumer<TransactionController>(
          builder: (context, transactionController, _) {
            return ListView.builder(
              shrinkWrap: true,
              primary: false,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              itemCount: transactionController.transactions.length,
              itemBuilder: (context, index) {
                TransactionModel transaction = transactionController.transactions[index];
                String title = transaction.title;
                String date = transaction.date;
                double amount = transaction.amount;
                double balance = transaction.balance;
                Color color = transaction.amount < 0 ? CustomColors.primaryColor : CustomColors.jadeGreen;
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 4),
                  elevation: 1,
                  child: ListTile(
                    title: Text(title),
                    subtitle: Text(date),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(amount.toString(), style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w500),),
                        Text(balance.toString(), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        ),
      ),
    );
  }
}
