import 'package:ecommerce/core/class/crud.dart';
import 'package:ecommerce/linkapi.dart';

class CartData {
  Crud crud;
  CartData(this.crud);
  addCart(String usersid, String itemsid) async {
    // ignore: avoid_print
    print("AppLink.cart = '${AppLink.cartadd}'");
    var response = await crud.postData(AppLink.cartadd, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  removeCart(String usersid, String itemsid) async {
    // ignore: avoid_print
    print("AppLink.cart = '${AppLink.cartdelete}'");
    var response = await crud.postData(AppLink.cartdelete, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  getcountitems(String usersid, String itemsid) async {
    // ignore: avoid_print
    print("AppLink.cart = '${AppLink.cartgetcountitems}'");
    var response = await crud.postData(AppLink.cartgetcountitems, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewCart(String usersid) async {
    // ignore: avoid_print
    print("AppLink.cart = '${AppLink.cartview}'");
    var response = await crud.postData(AppLink.cartview, {"usersid": usersid});
    return response.fold((l) => l, (r) => r);
  }

  checkCoupon(String couponname) async {
    // ignore: avoid_print
    print("AppLink.cart = '${AppLink.checkCoupon}'");
    var response = await crud.postData(AppLink.checkCoupon, {
      "couponname": couponname,
    });
    return response.fold((l) => l, (r) => r);
  }
}
