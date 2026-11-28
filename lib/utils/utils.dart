import 'package:flutter/widgets.dart';
import 'package:qr_scan/models/scan_models.dart';
import 'package:url_launcher/url_launcher.dart';

void utilsLaunchURL(BuildContext context, Scan_model scan) async {
  final url = Uri.parse(scan.valor);
  if (scan.tipus == "http") {
    if (!await launchUrl(url)) throw "Could not launch $url";
  } else {
    Navigator.pushNamed(context, "mapa", arguments: scan);
  }
}