class AddressModel {
  String? addressId;
  String? addressUsersid;
  String? addressName;
  String? addresCity;
  String? addresSteet;
  String? addressLat;
  String? addressLong;

  AddressModel({
    this.addressId,
    this.addressUsersid,
    this.addressName,
    this.addresCity,
    this.addresSteet,
    this.addressLat,
    this.addressLong,
  });

  AddressModel.fromJson(Map<String, dynamic> json) {
    addressId = json['address_id'];
    addressUsersid = json['address_usersid'];
    addressName = json['address_name'];
    addresCity = json['addres_city'];
    addresSteet = json['addres_steet'];
    addressLat = json['address_lat'];
    addressLong = json['address_long'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address_id'] = this.addressId;
    data['address_usersid'] = this.addressUsersid;
    data['address_name'] = this.addressName;
    data['addres_city'] = this.addresCity;
    data['addres_steet'] = this.addresSteet;
    data['address_lat'] = this.addressLat;
    data['address_long'] = this.addressLong;
    return data;
  }
}
