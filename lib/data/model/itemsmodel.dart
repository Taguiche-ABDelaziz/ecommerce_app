class ItemsModel {
  String? itemsId;
  String? itemsName;
  String? itemsNameAr;
  String? itemsDesc;
  String? itemsDescAr;
  String? itemsImage;
  String? itemsCount;
  String? itemsActive;
  String? itemsPrice;
  String? itemsDiscount;
  String? itemsDate;
  String? itemsCategories;
  String? categoresId;
  String? categoresName;
  String? categoresNameAr;
  String? categoresImage;
  String? categoresDatetime;
  String? favorite;
  String? itemsPriceDisount;

  ItemsModel({
    this.itemsId,
    this.itemsName,
    this.itemsNameAr,
    this.itemsDesc,
    this.itemsDescAr,
    this.itemsImage,
    this.itemsCount,
    this.itemsActive,
    this.itemsPrice,
    this.itemsDiscount,
    this.itemsDate,
    this.itemsCategories,
    this.categoresId,
    this.categoresName,
    this.categoresNameAr,
    this.categoresImage,
    this.categoresDatetime,
    this.favorite,
    this.itemsPriceDisount,
  });

  ItemsModel.fromJson(Map<String, dynamic> json) {
    itemsId = json['items_id'];
    itemsName = json['items_name'];
    itemsNameAr = json['items_name_ar'];
    itemsDesc = json['items_desc'];
    itemsDescAr = json['items_desc_ar'];
    itemsImage = json['items_image'];
    itemsCount = json['items_count'];
    itemsActive = json['items_active'];
    itemsPrice = json['items_price'];
    itemsDiscount = json['items_discount'];
    itemsDate = json['items_date'];
    itemsCategories = json['items_categories'];
    categoresId = json['categores_id'];
    categoresName = json['categores_name'];
    categoresNameAr = json['categores_name_ar'];
    categoresImage = json['categores_image'];
    categoresDatetime = json['categores_datetime'];
    favorite = json['favorite'];
    itemsPriceDisount = json['itemspricedisount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['items_id'] = this.itemsId;
    data['items_name'] = this.itemsName;
    data['items_name_ar'] = this.itemsNameAr;
    data['items_desc'] = this.itemsDesc;
    data['items_desc_ar'] = this.itemsDescAr;
    data['items_image'] = this.itemsImage;
    data['items_count'] = this.itemsCount;
    data['items_active'] = this.itemsActive;
    data['items_price'] = this.itemsPrice;
    data['items_discount'] = this.itemsDiscount;
    data['items_date'] = this.itemsDate;
    data['items_categories'] = this.itemsCategories;
    data['categores_id'] = this.categoresId;
    data['categores_name'] = this.categoresName;
    data['categores_name_ar'] = this.categoresNameAr;
    data['categores_image'] = this.categoresImage;
    data['categores_datetime'] = this.categoresDatetime;
    data['favorite'] = this.favorite;
    data['itemspricedisount'] = this.itemsPriceDisount;
    return data;
  }
}
