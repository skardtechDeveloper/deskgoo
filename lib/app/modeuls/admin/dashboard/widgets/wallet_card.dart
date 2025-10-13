import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ticketing_system/app/themes/custom_colors.dart';
import 'package:ticketing_system/app/widgets/buttons/custom_elevated_button.dart';
import 'package:ticketing_system/app/widgets/text/custom_text.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(0),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text('Pending balance')),
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero, // 👈 removes internal horizontal padding
              minLeadingWidth: 0, // 👈 ensures trailing icon is close
              visualDensity: VisualDensity.compact, // 👈 reduces overall vertical space
              isThreeLine: false,
              title: Text('NPR. 21499', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),),
              subtitle: Text('Due by July 15 ● Bill period: June 15 - July 14'),
              trailing: CircleAvatar(
                backgroundColor: CustomColors.lightPrimaryColor,
                child: Icon(FontAwesomeIcons.wallet, color: CustomColors.primaryColor,size: 28,),
              ),
            ),
            const SizedBox(height: 4,),
            CustomElevatedButton(onPressed: () {}, width: 1, borderRadius: 16, widget: CustomText(text: 'Pay Now', isSubHeading: true,))
          ],
        ),
      ),
    );
  }
}
