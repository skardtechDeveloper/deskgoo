import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/snackbar_utils.dart';

class SupportController extends ChangeNotifier {
  String _technicalSupportNumber = '+9779841836243';
  String _billSupportNumber = '+9779705430717';
  String _salesSupportNumber = '+9779823058859';
  String _whatsAppNumber = '+9779841836243';
  String _supportEmail = 'deskgoo2024@gmail.com';
  String _text = 'Welcome to Telemko whatsapp support';

  String get technicalSupportNumber => _technicalSupportNumber;
  String get billSupportNumber => _billSupportNumber;
  String get salesSupportNumber => _salesSupportNumber;
  String get whatsAppNumber => _whatsAppNumber;
  String get supportEmail => _supportEmail;
  String get text => _text;

  Future<void> openWhatsApp(BuildContext context) async {
    final encodedText = Uri.encodeComponent(_text);
    final url = Platform.isAndroid
        ? 'whatsapp://send?phone=$_whatsAppNumber&text=$encodedText'
        : 'https://wa.me/$_whatsAppNumber?text=$encodedText';

    final uri = Uri.parse(url);

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      // WhatsApp likely not installed
      SnackBarUtils.showErrorSnackbar(
        context,
        message: 'WhatsApp not installed on this device.',
      );
    }
  }

  Future<void> openDialer({required String number}) async {
    // await FlutterPhoneDirectCaller.callNumber(number);
    await launchUrl(Uri.parse('tel:$number'));
  }

  Future<void> openEmail(BuildContext context) async {
    String? encodeQueryParameters(Map<String, String> params) {
      return params.entries
          .map((MapEntry<String, String> e) =>
      '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&');
    }
    
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
      query: encodeQueryParameters(<String,String>{
        'subject': 'Technical Query',
        'body': 'Test body for technical query',
      })
    );
    try{
      await launchUrl(emailUri, mode: LaunchMode.externalApplication,);
    }catch (e){
      SnackBarUtils.showErrorSnackbar(
        context,
        message: 'Something with wrong while launching email app.',
      );
    }
    // if(await canLaunchUrl(emailUri)){
    // await launchUrl(emailUri);
    // }else{
    //   throw Exception('Cannot launch email app.');
    // }
  }
}
