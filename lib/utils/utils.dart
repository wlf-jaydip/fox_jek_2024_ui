import 'package:flutter/material.dart';

navigateToPush(BuildContext context, Widget route) {
  return Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => route),
  );
}

navigateToPushReplacement(BuildContext context, Widget route) {
  return Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => route),
  );
}

navigateToPushAndRemoveUntil(BuildContext context, Widget route) {
  return Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => route),
    (route) => false,
  );
}
