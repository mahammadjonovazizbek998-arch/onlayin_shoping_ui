import 'dart:ui';

class Mahsulot{
  String nomi;
  Color fonRangi;
  String rasim;
  String rang;
  List<Fkir>list;
  double narhi;
  Mahsulot({required this.nomi,required this.list,required this.rasim,required this.fonRangi,required this.narhi,required this.rang});
}
class Fkir{
  String ism;
  String? avatar;
  String qisqa_fikir;
  String fikir;
  String vaqt;
  int darja;
  Fkir({required this.ism,this.avatar,required this.darja,required this.fikir,required this.qisqa_fikir,required this.vaqt});
}