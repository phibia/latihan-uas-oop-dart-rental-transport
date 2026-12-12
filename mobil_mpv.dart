import 'kendaraan.dart';
import 'tarif_rental.dart';

class MobilMpv extends Kendaraan with TarifRental {
  int? _kapasitaskursi;

  get getkapasitaskursi {
    return _kapasitaskursi;
  }

  set setkapasitaskursi(inputkursi) {
    _kapasitaskursi = inputkursi;
  }

  MobilMpv({
    super.platnomor,
    super.merkkendaraan,
    super.hargasewaperhari,
    super.jumlahunit,
    int? kapasitaskursi,
  }) {
    _kapasitaskursi = kapasitaskursi;
  }

  @override
  void cetakkendaraan() {
    var totalsimulasi = hitungtotalrental(hargasewaperhari ?? 0, 2, jumlahunit ?? 0);
    print("Plat : $platnomor || Merk : $merkkendaraan [Mobil MPV] || Harga/Hari : $hargasewaperhari || Unit : $jumlahunit || Kursi : $getkapasitaskursi Orang || Total Simulasi 2 Hari : $totalsimulasi");
  }
}