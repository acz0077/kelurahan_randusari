class Penduduk {
  final String id;
  final String nama;
  final String nik;
  final String alamat;
  final int rt;
  final int rw;
  final double lat;
  final double lng;

  Penduduk({
    required this.id,
    required this.nama,
    required this.nik,
    required this.alamat,
    required this.rt,
    required this.rw,
    required this.lat,
    required this.lng,
  });

  factory Penduduk.fromJson(Map<String, dynamic> json) {
    return Penduduk(
      id: json['id'],
      nama: json['nama'],
      nik: json['nik'],
      alamat: json['alamat'],
      rt: json['rt'],
      rw: json['rw'],
      lat: json['lat'],
      lng: json['lng'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'nik': nik,
    'alamat': alamat,
    'rt': rt,
    'rw': rw,
    'lat': lat,
    'lng': lng,
  };
}
