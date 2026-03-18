class Biodata {
  String nama;
  String jurusan;
  String nim;
  String umur;
  String foto;

  Biodata({
    required this.nama,
    required this.jurusan,
    required this.nim,
    required this.umur,
    required this.foto,
  });
  static Biodata getBiodata() {
    return Biodata(
      nama: "Rahmatul Azizah",
      jurusan: "Pjj Informatika",
      nim: "A18.2024.00106",
      umur: "21",
      foto: "assets/image/Rahma.jpeg",
    );
  }
}
