class Shopping {
  String counry;
  String town_city;
  int postcode;
  String street;

  Shopping({
    required this.street,
    required this.postcode,
    required this.town_city,
    required this.counry,
  });
}

class Payment {
  String Name;
  String Card_number;
  String Expiry_Date;
  String CVC;

  Payment(
      {required this.Name, required this.Card_number, required this.Expiry_Date, required this.CVC});
}