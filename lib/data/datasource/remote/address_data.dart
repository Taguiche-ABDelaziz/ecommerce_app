import 'package:ecommerce/core/class/crud.dart';
import 'package:ecommerce/linkapi.dart';

class AddressData {
  Crud crud;
  AddressData(this.crud);
  getData(String usersid) async {
    // ignore: avoid_print
    print("AppLink.items = '${AppLink.addressView}'");
    var response = await crud.postData(AppLink.addressView, {
      "usersid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }

  addData(
    String name,
    String usersid,
    String city,
    String street,
    String lat,
    String long,
  ) async {
    // ignore: avoid_print
    print("AppLink.items = '${AppLink.addressAdd}'");
    var response = await crud.postData(AppLink.addressAdd, {
      "usersid": usersid,
      "name": name,
      "city": city,
      "street": street,
      "lat": lat,
      "long ": long,
    });
    return response.fold((l) => l, (r) => r);
  }

  deletData(String addressid) async {
    // ignore: avoid_print
    print("AppLink.items = '${AppLink.addressDelete}'");
    var response = await crud.postData(AppLink.addressDelete, {
      "addressid": addressid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
