import 'package:ecommerce/core/class/statusrquest.dart';
import 'package:ecommerce/core/function/handlingdatacontroller.dart';
import 'package:ecommerce/core/services/services.dart';
import 'package:ecommerce/data/datasource/remote/address_data.dart';
import 'package:ecommerce/data/model/addressmodel.dart';
import 'package:get/get.dart';

class AddressViewController extends GetxController {
  late StatusRequest statusRequest;

  AddressData addressData = AddressData(Get.find());

  MyServices myServices = Get.find();

  List<AddressModel> data = [];

  getAddress() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addressData.getData(
      myServices.sharedPreferences.getString("id")!,
    );
    // ignore: avoid_print
    print("=================== Controller $response");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => AddressModel.fromJson(e)));
        if (data.isEmpty) {
          statusRequest = StatusRequest.failure;
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  deleteAddress(String addressid) {
    addressData.deletData(addressid);
    data.removeWhere((element) => element.addressId == addressid);
    update();
  }

  @override
  void onInit() {
    getAddress();
    super.onInit();
  }
}
