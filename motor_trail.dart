import 'kendaraan.dart';
import 'tarif_rental.dart';

class MotorTrail extends Kendaraan with TarifRental {
  int? _kapasitascc;

  get getkapasitascc {
    return _kapasitascc;
  }

  set setkapasitascc(inputcc) {
    _kapasitascc = inputcc;
  }

  MotorTrail({
    super.platnomor,
    super.merkkendaraan,
    super.hargasewaperhari,
    super.jumlahunit,
    int? kapasitascc,
  }) {
    _kapasitascc = kapasitascc;
  }

  @override
  void cetakkendaraan() {
    var totalsimulasi = hitungtotalrental(hargasewaperhari ?? 0, 2, jumlahunit ?? 0);
    print("Plat : $platnomor || Merk : $merkkendaraan [Motor Trail] || Harga/Hari : $hargasewaperhari || Unit : $jumlahunit || Mesin : $getkapasitascc CC || Total Simulasi 2 Hari : $totalsimulasi");
  }
}
