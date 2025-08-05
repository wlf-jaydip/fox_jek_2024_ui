import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:url_launcher/url_launcher.dart';

class SignUpBloc {
  final mobileController = TextEditingController();
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final refCodeController = TextEditingController();
  final isCheckSubject = BehaviorSubject<bool?>.seeded(false);

  changeAgree(bool? val) {
    isCheckSubject.sink.add((val ?? false));
  }

  Future<void> launchTermAndCondition(String url) async {
    Uri uri = Uri.parse(url);
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
