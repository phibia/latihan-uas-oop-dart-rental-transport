import 'dart:io';

import 'kendaraan.dart';
import 'mobil_mpv.dart';
import 'motor_trail.dart';

void main(){
  List<Kendaraan> daftarpoolA = [];
  List<Kendaraan> daftarpoolB = [];
  List<Kendaraan> daftarpoolC = [];
  List<Kendaraan> daftarpoolD = [];
  var pin = 456;
  var sistemjalan = false;

  void menukeluar_selesai(){
    exit(0);
  }

  void menuutama(){
    print("=========================================");
    print("   RENTAL KENDARAAN CAHAYA CEMERLANG     ");
    print("=========================================");
    print("1. Tambah Data Kendaraan");
    print("2. Lihat Kondisi Kendaraan & Pendapatan");
    print("3. Cek Simulasi Tarif Rental");
    print("4. Hapus Data Kendaraan");
    print("5. Keluar");
    print("=========================================");
    stdout.write("Pilih Opsi Menu Di Atas (1/2/3/4/5) = ");
    int pilihopsi = int.parse(stdin.readLineSync()!);

    switch(pilihopsi){
      case 1 :
        print("=========================================");
        print("        MENU OPSI TAMBAH KENDARAAN       ");
        print("=========================================");
        print("1. Tambah Kendaraan di Pool A");
        print("2. Tambah Kendaraan di Pool B");
        print("3. Tambah Kendaraan di Pool C");
        print("4. Tambah Kendaraan di Pool D");
        print("=========================================");
        stdout.write("Pilih Opsi Menu Di Atas (A/B/C/D) = ");
        var pilihpool = stdin.readLineSync()?.toUpperCase();

        if(pilihpool == 'A' || pilihpool == 'B' || pilihpool == 'C' || pilihpool == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Pool!!");
        }

        switch(pilihpool){
          case 'A' :
            print("Masukkan Plat Nomor = ");
            var masukplat = stdin.readLineSync();

            print("Masukkan Merk Kendaraan = ");
            var masukmerk = stdin.readLineSync();

            print("Masukkan Harga Sewa Per Hari = ");
            var masukharga = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Kendaraan = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Kendaraan (1. Mobil MPV / 2. Motor Trail) = ");
            var jeniskendaraan = int.parse(stdin.readLineSync()!);

            if(jeniskendaraan == 1){
              print("Masukkan Kapasitas Kursi = ");
              var kapKursi = int.parse(stdin.readLineSync()!);
              daftarpoolA.add(MobilMpv(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitaskursi: kapKursi));
            }else{
              print("Masukkan Kapasitas Mesin (CC) = ");
              var kapCc = int.parse(stdin.readLineSync()!);
              daftarpoolA.add(MotorTrail(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitascc: kapCc));
            }

            print("Anda Sudah Memasukkan Kendaraan di Pool A");
            break;

          case 'B' :
            print("Masukkan Plat Nomor = ");
            var masukplat = stdin.readLineSync();

            print("Masukkan Merk Kendaraan = ");
            var masukmerk = stdin.readLineSync();

            print("Masukkan Harga Sewa Per Hari = ");
            var masukharga = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Kendaraan = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Kendaraan (1. Mobil MPV / 2. Motor Trail) = ");
            var jeniskendaraan = int.parse(stdin.readLineSync()!);

            if(jeniskendaraan == 1){
              print("Masukkan Kapasitas Kursi = ");
              var kapKursi = int.parse(stdin.readLineSync()!);
              daftarpoolB.add(MobilMpv(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitaskursi: kapKursi));
            }else{
              print("Masukkan Kapasitas Mesin (CC) = ");
              var kapCc = int.parse(stdin.readLineSync()!);
              daftarpoolB.add(MotorTrail(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitascc: kapCc));
            }

            print("Anda Sudah Memasukkan Kendaraan di Pool B");
            break;

          case 'C' :
            print("Masukkan Plat Nomor = ");
            var masukplat = stdin.readLineSync();

            print("Masukkan Merk Kendaraan = ");
            var masukmerk = stdin.readLineSync();

            print("Masukkan Harga Sewa Per Hari = ");
            var masukharga = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Kendaraan = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Kendaraan (1. Mobil MPV / 2. Motor Trail) = ");
            var jeniskendaraan = int.parse(stdin.readLineSync()!);

            if(jeniskendaraan == 1){
              print("Masukkan Kapasitas Kursi = ");
              var kapKursi = int.parse(stdin.readLineSync()!);
              daftarpoolC.add(MobilMpv(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitaskursi: kapKursi));
            }else{
              print("Masukkan Kapasitas Mesin (CC) = ");
              var kapCc = int.parse(stdin.readLineSync()!);
              daftarpoolC.add(MotorTrail(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitascc: kapCc));
            }

            print("Anda Sudah Memasukkan Kendaraan di Pool C");
            break;

          case 'D' :
            print("Masukkan Plat Nomor = ");
            var masukplat = stdin.readLineSync();

            print("Masukkan Merk Kendaraan = ");
            var masukmerk = stdin.readLineSync();

            print("Masukkan Harga Sewa Per Hari = ");
            var masukharga = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Kendaraan = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Kendaraan (1. Mobil MPV / 2. Motor Trail) = ");
            var jeniskendaraan = int.parse(stdin.readLineSync()!);

            if(jeniskendaraan == 1){
              print("Masukkan Kapasitas Kursi = ");
              var kapKursi = int.parse(stdin.readLineSync()!);
              daftarpoolD.add(MobilMpv(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitaskursi: kapKursi));
            }else{
              print("Masukkan Kapasitas Mesin (CC) = ");
              var kapCc = int.parse(stdin.readLineSync()!);
              daftarpoolD.add(MotorTrail(platnomor: masukplat, merkkendaraan: masukmerk,
              hargasewaperhari: masukharga, jumlahunit: masukunit, kapasitascc: kapCc));
            }

            print("Anda Sudah Memasukkan Kendaraan di Pool D");
            break;
        }
        break;

      case 2:
        print("=========================================");
        print("      PENGECEKAN KENDARAAN TERSIMPAN     ");
        print("=========================================");
        print("1. Pool A");
        print("2. Pool B");
        print("3. Pool C");
        print("4. Pool D");
        print("Cek Pool yang Ingin Dikunjungi");
        print("=========================================");
        stdout.write("Pilih Pool (A/B/C/D) = ");
        var poolpengecekan = stdin.readLineSync()!.toUpperCase();

        if(poolpengecekan == 'A' || poolpengecekan == 'B' || poolpengecekan == 'C' || poolpengecekan == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Pool!!");
        }

        switch(poolpengecekan){
          case 'A':
            print("=========================================");
            print("       PENGECEKAN KENDARAAN POOL-A       ");
            print("=========================================");

            if(daftarpoolA.isEmpty){
              print("Kendaraan yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarpoolA.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolA[i].cetakkendaraan();
                totalpendapatan = totalpendapatan + ((daftarpoolA[i].hargasewaperhari ?? 0) * (daftarpoolA[i].jumlahunit ?? 0));
              }
              print("Total Pendapatan Harian Pool A = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'B':
            print("=========================================");
            print("       PENGECEKAN KENDARAAN POOL-B       ");
            print("=========================================");

            if(daftarpoolB.isEmpty){
              print("Kendaraan yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarpoolB.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolB[i].cetakkendaraan();
                totalpendapatan = totalpendapatan + ((daftarpoolB[i].hargasewaperhari ?? 0) * (daftarpoolB[i].jumlahunit ?? 0));
              }
              print("Total Pendapatan Harian Pool B = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'C':
            print("=========================================");
            print("       PENGECEKAN KENDARAAN POOL-C       ");
            print("=========================================");

            if(daftarpoolC.isEmpty){
              print("Kendaraan yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarpoolC.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolC[i].cetakkendaraan();
                totalpendapatan = totalpendapatan + ((daftarpoolC[i].hargasewaperhari ?? 0) * (daftarpoolC[i].jumlahunit ?? 0));
              }
              print("Total Pendapatan Harian Pool C = $totalpendapatan");
            }
            print("=========================================");
            break;

          case 'D':
            print("=========================================");
            print("       PENGECEKAN KENDARAAN POOL-D       ");
            print("=========================================");

            if(daftarpoolD.isEmpty){
              print("Kendaraan yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalpendapatan = 0.0;
              for(int i = 0; i < daftarpoolD.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolD[i].cetakkendaraan();
                totalpendapatan = totalpendapatan + ((daftarpoolD[i].hargasewaperhari ?? 0) * (daftarpoolD[i].jumlahunit ?? 0));
              }
              print("Total Pendapatan Harian Pool D = $totalpendapatan");
            }
            print("=========================================");
            break;
        }
        break;

      case 3:
        print("=========================================");
        print("      SIMULASI TARIF RENTAL KENDARAAN    ");
        print("=========================================");
        print("1. Tarif Mobil MPV");
        print("2. Tarif Motor Trail");
        print("=========================================");
        stdout.write("Pilih Jenis Kendaraan (1/2) = ");
        var pilihtarif = int.parse(stdin.readLineSync()!);

        print("Masukkan Harga Sewa Per Hari = ");
        var masukharga = double.parse(stdin.readLineSync()!);

        print("Masukkan Lama Sewa (Hari) = ");
        var masukhari = int.parse(stdin.readLineSync()!);

        print("Masukkan Jumlah Unit = ");
        var masukunit = int.parse(stdin.readLineSync()!);

        if(pilihtarif == 1){
          var mpv = MobilMpv();
          var totaltarif = mpv.hitungtotalrental(masukharga, masukhari, masukunit);
          print("Total Tarif Mobil MPV ($masukhari Hari, $masukunit Unit) = $totaltarif");
        }else{
          var trail = MotorTrail();
          var totaltarif = trail.hitungtotalrental(masukharga, masukhari, masukunit);
          print("Total Tarif Motor Trail ($masukhari Hari, $masukunit Unit) = $totaltarif");
        }
        print("=========================================");
        break;

      case 4:
        print("=========================================");
        print("          MENU HAPUS KENDARAAN           ");
        print("=========================================");
        print("1. Pool A");
        print("2. Pool B");
        print("3. Pool C");
        print("4. Pool D");
        print("=========================================");
        stdout.write("Pilih Pool (A/B/C/D) = ");
        var poolhapus = stdin.readLineSync()!.toUpperCase();

        if(poolhapus == 'A' || poolhapus == 'B' || poolhapus == 'C' || poolhapus == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Pool!!");
        }

        switch(poolhapus){
          case 'A':
            if(daftarpoolA.isEmpty){
              print("Kendaraan di Pool A Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarpoolA.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolA[i].cetakkendaraan();
              }
              stdout.write("Masukkan Plat Nomor yang Ingin Dihapus = ");
              var plathapus = stdin.readLineSync();

              bool ada = daftarpoolA.any((element) => element.platnomor == plathapus);
              if(ada){
                daftarpoolA.removeWhere((element) => element.platnomor == plathapus);
                print("Kendaraan Berhasil Dihapus dari Pool A!");
              }else{
                print("Plat Nomor Tidak Ditemukan!");
              }
            }
            break;

          case 'B':
            if(daftarpoolB.isEmpty){
              print("Kendaraan di Pool B Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarpoolB.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolB[i].cetakkendaraan();
              }
              stdout.write("Masukkan Plat Nomor yang Ingin Dihapus = ");
              var plathapus = stdin.readLineSync();

              bool ada = daftarpoolB.any((element) => element.platnomor == plathapus);
              if(ada){
                daftarpoolB.removeWhere((element) => element.platnomor == plathapus);
                print("Kendaraan Berhasil Dihapus dari Pool B!");
              }else{
                print("Plat Nomor Tidak Ditemukan!");
              }
            }
            break;

          case 'C':
            if(daftarpoolC.isEmpty){
              print("Kendaraan di Pool C Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarpoolC.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolC[i].cetakkendaraan();
              }
              stdout.write("Masukkan Plat Nomor yang Ingin Dihapus = ");
              var plathapus = stdin.readLineSync();

              bool ada = daftarpoolC.any((element) => element.platnomor == plathapus);
              if(ada){
                daftarpoolC.removeWhere((element) => element.platnomor == plathapus);
                print("Kendaraan Berhasil Dihapus dari Pool C!");
              }else{
                print("Plat Nomor Tidak Ditemukan!");
              }
            }
            break;

          case 'D':
            if(daftarpoolD.isEmpty){
              print("Kendaraan di Pool D Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarpoolD.length; i++){
                stdout.write("${i + 1}. ");
                daftarpoolD[i].cetakkendaraan();
              }
              stdout.write("Masukkan Plat Nomor yang Ingin Dihapus = ");
              var plathapus = stdin.readLineSync();

              bool ada = daftarpoolD.any((element) => element.platnomor == plathapus);
              if(ada){
                daftarpoolD.removeWhere((element) => element.platnomor == plathapus);
                print("Kendaraan Berhasil Dihapus dari Pool D!");
              }else{
                print("Plat Nomor Tidak Ditemukan!");
              }
            }
            break;
        }
        break;

      case 5:
        menukeluar_selesai();
        break;
    }
  }

  void menumasukpin(){
    print("=============================");
    print("        MASUK PIN ANDA       ");
    print("=============================");
    stdout.write("Masukkan PIN Anda (Angka) = ");
    var masukpinn = int.parse(stdin.readLineSync()!);

    if(masukpinn == pin){
      print("Selamat Anda Berhasil Memasukkan PIN yang Benar!!!");
      sistemjalan = true;
    }else{
      print("PIN Salah! Mohon untuk Mencoba Lagi");
    }
  }

  while(sistemjalan == false){
    menumasukpin();
  }

  while(sistemjalan == true){
    menuutama();
  }
}