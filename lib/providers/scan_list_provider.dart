import 'package:flutter/widgets.dart';
import 'package:qr_scan/models/scan_models.dart';
import 'package:qr_scan/providers/db_provider.dart';

class ScanListProvider extends ChangeNotifier{
  List<Scan_model> scans = [];
  String tipusSeleccionat = "http";

  Future<Scan_model> nouScan(String valor) async{
    final nouScan = Scan_model(valor: valor);
    final id = await DbProvider.db.insertScan(nouScan);
    nouScan.id = id;

    if (nouScan.tipus == tipusSeleccionat) {
      this.scans.add(nouScan);
      notifyListeners();
    }

    return nouScan;
  }

  carregaScans() async{
    final scans = await DbProvider.db.getAllScans();
    this.scans = [...scans];
    notifyListeners();
  }

  carregaScansPerTipus(String tipus) async{
    final scans = await DbProvider.db.getScansByTipus(tipus);
    this.scans = [...scans];
    notifyListeners();
  }

  esborraTots() async{
    await DbProvider.db.deleteAllScans();
    scans = [];
  }

  esborraPerId(int id) async {
    await DbProvider.db.deleteScan(id);
    scans.retainWhere((scan) => scan.id != id);
  }
}