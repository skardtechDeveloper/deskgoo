import 'package:flutter/cupertino.dart';
import 'package:ticketing_system/app/modeuls/transaction/model/tansaction_model.dart';

class TransactionController extends ChangeNotifier {
  final List<TransactionModel> _transactions = [
    TransactionModel(
      title: 'Wallet Load',
      description: 'Wallet loaded via mobile banking',
      date: 'July 1, 2021',
      amount: 4000.0,
      remarks: 'esewa wallet',
      balance: 4000.0,
    ),
    TransactionModel(
      title: 'Service Payment',
      description: 'Payment for movie ticket booking',
      date: 'July 3, 2021',
      amount: -500.0,
      remarks: 'Cineplex',
      balance: 3500.0,
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Top-up via debit card',
      date: 'July 5, 2021',
      amount: 2000.0,
      remarks: 'Nabil Bank',
      balance: 5500.0,
    ),
    TransactionModel(
      title: 'Bill Payment',
      description: 'Electricity bill payment',
      date: 'July 7, 2021',
      amount: -1500.0,
      remarks: 'NEA payment',
      balance: 4000.0,
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Loaded wallet using Khalti',
      date: 'July 9, 2021',
      amount: 1000.0,
      remarks: 'Khalti wallet',
      balance: 5000.0,
    ),
    TransactionModel(
      title: 'Service Payment',
      description: 'Bus ticket purchase',
      date: 'July 10, 2021',
      amount: -800.0,
      remarks: 'OnlineBus Nepal',
      balance: 4200.0,
    ),
    TransactionModel(
      title: 'Refund',
      description: 'Movie booking cancelled, refund issued',
      date: 'July 11, 2021',
      amount: 500.0,
      remarks: 'Refund processed',
      balance: 4700.0,
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Loaded wallet from IME Pay',
      date: 'July 12, 2021',
      amount: 3000.0,
      remarks: 'IME Pay wallet',
      balance: 7700.0,
    ),
    TransactionModel(
      title: 'Payment Sent',
      description: 'Sent money to friend',
      date: 'July 14, 2021',
      amount: -1200.0,
      remarks: 'Transfer to Ram',
      balance: 6500.0,
    ),
    TransactionModel(
      title: 'Cashback',
      description: 'Cashback received for utility payment',
      date: 'July 15, 2021',
      amount: 150.0,
      remarks: 'Reward cashback',
      balance: 6650.0,
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Wallet loaded via mobile banking',
      date: 'July 1, 2025',
      amount: 4000.0,
      remarks: 'eSewa wallet load',
      balance: 4000.0, // 0 + 4000
    ),
    TransactionModel(
      title: 'Electricity Bill Payment',
      description: 'Paid electricity bill for June 2025',
      date: 'July 3, 2025',
      amount: -1500.0,
      remarks: 'Nepal Electricity Authority',
      balance: 2500.0, // 4000 - 1500
    ),
    TransactionModel(
      title: 'Mobile Top-up',
      description: 'NTC prepaid recharge',
      date: 'July 5, 2025',
      amount: -200.0,
      remarks: 'Recharge via eSewa',
      balance: 2300.0, // 2500 - 200
    ),
    TransactionModel(
      title: 'Fund Transfer',
      description: 'Transferred to friend’s wallet',
      date: 'July 7, 2025',
      amount: -1000.0,
      remarks: 'Sent to @ramshrestha',
      balance: 1300.0, // 2300 - 1000
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Loaded wallet using bank card',
      date: 'July 9, 2025',
      amount: 2500.0,
      remarks: 'Nabil Bank Card',
      balance: 3800.0, // 1300 + 2500
    ),
    TransactionModel(
      title: 'Internet Bill Payment',
      description: 'Paid WorldLink bill for July',
      date: 'July 10, 2025',
      amount: -1800.0,
      remarks: 'WorldLink Internet',
      balance: 2000.0, // 3800 - 1800
    ),
    TransactionModel(
      title: 'Movie Ticket Purchase',
      description: 'Booked tickets at QFX Cinemas',
      date: 'July 13, 2025',
      amount: -800.0,
      remarks: 'Avengers: Endgame (2 tickets)',
      balance: 1200.0, // 2000 - 800
    ),
    TransactionModel(
      title: 'Wallet Load',
      description: 'Wallet loaded via ConnectIPS',
      date: 'July 15, 2025',
      amount: 5000.0,
      remarks: 'From Global IME Bank',
      balance: 6200.0, // 1200 + 5000
    ),
    TransactionModel(
      title: 'Online Shopping',
      description: 'Purchased shoes from Daraz',
      date: 'July 18, 2025',
      amount: -2300.0,
      remarks: 'Daraz Order #DZ12054',
      balance: 3900.0, // 6200 - 2300
    ),
    TransactionModel(
      title: 'Salary Deposit',
      description: 'Monthly salary credited',
      date: 'July 20, 2025',
      amount: 35000.0,
      remarks: 'Company Payroll',
      balance: 38900.0, // 3900 + 35000
    ),
    TransactionModel(
      title: 'Food Order',
      description: 'Ordered food via Foodmandu',
      date: 'July 23, 2025',
      amount: -950.0,
      remarks: 'Lunch order - Pizza Hut',
      balance: 37950.0, // 38900 - 950
    ),
  ];

  List<TransactionModel> get transactions => _transactions;
}
