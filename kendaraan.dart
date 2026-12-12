class Kendaraan {
  String? platnomor;
  String? merkkendaraan;
  double? hargasewaperhari;
  int? jumlahunit;

  Kendaraan({
    this.platnomor,
    this.merkkendaraan,
    this.hargasewaperhari,
    this.jumlahunit,
  });

  void cetakkendaraan() {
    print("Plat : $platnomor || Merk : $merkkendaraan || Harga/Hari : $hargasewaperhari || Unit : $jumlahunit");
  }
}