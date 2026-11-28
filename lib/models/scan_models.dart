import 'dart:convert';

import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

class Scan_model {
  Scan_model({
    this.id,
    this.tipus,
    required this.valor,
  }){
    this.tipus = this.valor.contains("http") ? "http" : "geo";
  }

  int? id;
  String? tipus;
  String valor;

  LatLng getLatLng() {
    final Latlng = this.valor.substring(4).split(",");
    final latitude = double.parse(Latlng[0]);
    final long = double.parse(Latlng[1]);
  
    return LatLng(latitude, long);
  }

  factory Scan_model.fromJson(String str) => Scan_model.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Scan_model.fromMap(Map<String, dynamic> json) => Scan_model(
    id: json["id"],
    tipus: json["tipus"],
    valor: json["valor"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "tipus": tipus,
    "valor": valor,
  };

}