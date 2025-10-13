import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/admin/dashboard/widgets/icon_title_card.dart';
import 'package:ticketing_system/app/modeuls/admin/dashboard/widgets/quick_links_card.dart';
import 'package:ticketing_system/app/modeuls/admin/dashboard/widgets/wallet_card.dart';
import 'package:ticketing_system/app/modeuls/support/controller/support_controller.dart';
import 'package:ticketing_system/app/modeuls/transaction/controller/transaction_controller.dart';
import 'package:ticketing_system/app/routes/app_route_names.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/utils/list_tile/list_tile_text.dart';
import 'package:ticketing_system/app/utils/snackbar_utils.dart';
import 'package:ticketing_system/app/widgets/appbar/standard_appbar.dart';

import '../../../../utils/bottom_navigation/widget/custom_buttom_navigation.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: standardAppBar(context: context,title: 'Home'),
      body: _buildUI(context),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildUI(context) {
    return SafeArea(
      child: Consumer<TransactionController>(
        builder: (context, transaction, _) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8,),
                  WalletCard(),
                  const SizedBox(height: 24,),
                  // Quick Links Section
                  Text(
                    'Quick Links',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Consumer<SupportController>(
                    builder: (_, support, _) {
                      return QuickLinksCard(
                        title: 'Customer Support',
                        icon: Icons.headset_mic_outlined,
                        onTap: () async {
                          GoRouter.of(
                            context,
                          ).pushNamed(AppRouteName.supportRouteName);
                        },
                      );
                    },
                  ),
                  QuickLinksCard(
                    title: 'Make a Payment',
                    icon: Icons.credit_card_sharp,
                    onTap: () async {
                      SnackBarUtils.showErrorSnackbar(
                        context,
                        message: 'Make a Payment coming soon...',
                      );
                    },
                  ),
                  QuickLinksCard(
                    title: 'New Device',
                    icon: FontAwesomeIcons.mobile,
                    onTap: () async {
                      SnackBarUtils.showErrorSnackbar(
                        context,
                        message: 'New Device coming soon...',
                      );
                    },
                  ),
                  const SizedBox(height: 12),
            
                  // Recent Transactions Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Transactions',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pushNamed(AppRouteName.transactionListRouteName);
                        },
                        child: Text(
                          'View All',
                          style: TextStyle(
                            color: CustomColors.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ListTileText(
                    title: transaction
                        .transactions[transaction.transactions.length - 1]
                        .title,
                    subtitle: transaction
                        .transactions[transaction.transactions.length - 1]
                        .date,
                    trailing: transaction
                        .transactions[transaction.transactions.length - 1]
                        .amount
                        .toString(),
                    trailingColor:
                        transaction
                                .transactions[transaction.transactions.length - 1]
                                .amount <
                            0
                        ? CustomColors.primaryColor
                        : CustomColors.jadeGreen,
                  ),
                  ListTileText(
                    title: transaction
                        .transactions[transaction.transactions.length - 2]
                        .title,
                    subtitle: transaction
                        .transactions[transaction.transactions.length - 2]
                        .date,
                    trailing: transaction
                        .transactions[transaction.transactions.length - 2]
                        .amount
                        .toString(),
                    trailingColor:
                        transaction
                                .transactions[transaction.transactions.length - 2]
                                .amount <
                            0
                        ? CustomColors.primaryColor
                        : CustomColors.jadeGreen,
                  ),
                  const SizedBox(height: 12),
            
                  // Recent Transactions Section
                  Text(
                    'Shortcuts',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconTitleCard(title: 'Book Technician', icon: FontAwesomeIcons.wrench, onTap: (){}),
                      IconTitleCard(title: 'Data Usage', icon: Icons.data_saver_off, onTap: (){}),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
