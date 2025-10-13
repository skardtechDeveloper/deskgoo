import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/support/controller/support_controller.dart';
import 'package:ticketing_system/app/modeuls/support/widgets/business_hour_card.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/utils/list_tile/list_tile_icons.dart';
import 'package:ticketing_system/app/utils/snackbar_utils.dart';
import 'package:ticketing_system/app/widgets/appbar/custom_appbar.dart';

import '../../../widgets/appbar/standard_appbar.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar:
      // standardAppBar(context: context, title: 'Support', automaticallyImplyLeading: true),
      body: Consumer<SupportController>(
        builder: (context, support, _) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  CustomAppbar(title: 'Support'),
                  SizedBox(height: 28,),
                  _contactUs(context),
                    SizedBox(height: 16,),
                    BusinessHourCard(),
                    SizedBox(height: 16,),
                    Text('Other Options', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),),
                    const SizedBox(height: 12,),
                    ListTileIconsCard(icon: FontAwesomeIcons.whatsapp, iconColor: CustomColors.jadeGreen, title: 'Whatsapp', onTap: () async {
                      await support.openWhatsApp(context);
                    }),
                    ListTileIconsCard(icon: Icons.mail_outline, iconColor: CustomColors.darkBlue, title: 'Email', onTap: () async {
                      await support.openEmail(context);
                    }),
                    ListTileIconsCard(icon: Icons.chat_bubble_outline_sharp , iconColor: CustomColors.lightRed, title: 'Live Chat', onTap: (){
                      SnackBarUtils.showErrorSnackbar(context, message: 'Live Chat support coming soon...');
                    }),
                ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  ////////////////////////////// Contact Us //////////////////////////////

  Widget _contactUs(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Contact Us', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),),
        const SizedBox(height: 12,),
        _contactSupportCard(),
      ],
    );
  }

  Widget _contactSupportCard() {
    return Card(
      elevation: 4,
      child: Consumer<SupportController>(
        builder: (context, support, _) {
          return Column(
            children: [
              _contactSupportDetailCard(title: 'Technical Support', phone: support.technicalSupportNumber, onTap: () {
                support.openDialer(number: support.technicalSupportNumber);
              }),
              const Divider(),
              _contactSupportDetailCard(title: 'Billing Support', phone: support.billSupportNumber, onTap: () {
                support.openDialer(number: support.billSupportNumber);
              }),
              const Divider(),
              _contactSupportDetailCard(title: 'Sales Support', phone: support.salesSupportNumber, onTap: () {
                support.openDialer(number: support.salesSupportNumber);
              }),
            ],
          );
        }
      ),
    );
  }

  Widget _contactSupportDetailCard({required String title, required String phone, required Function() onTap}){
    return ListTile(
      onTap: onTap,
      title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),),
      subtitle: Text(phone, style: TextStyle(fontSize: 15),),
      trailing: Icon(Icons.phone_outlined, color: CustomColors.primaryColor,),
    );
  }
}
