import 'dart:typed_data';
//real 더블타입
class Eatplace {
int? seq;
double lat;
double long;
String name;
String phone;
Uint8List image;
String estimate;
String? date;

Eatplace(

  {
    this.seq,
    required this.image,
    required this.lat,
    required this.long,
    required this.name,
    required this.phone,
    required this.estimate,
    this.date

  }
);
Eatplace.fromMap(Map<String,dynamic> res)
: seq =res['seq'],
  image=res['image'],
  lat =res['lat'],
  long=res['long'],
  name=res['name'],
  phone=res['phone'],
  estimate=res['estimate'],
  date=res['date'];

}