class SubscriptionPlanModel{
  final int id;
  final String subscriptionType;
  final String status;
  final String activeDate;
  final String expiryDate;
  final double price;
  final double offerPrice;
  SubscriptionPlanModel({

    required this.id,
    required this.subscriptionType,
    required this.status,
    required this.activeDate,
    required this.expiryDate,
    required this.price,
    required this.offerPrice,

} );

  factory SubscriptionPlanModel.fromJson(Map<String,dynamic> json){
  return SubscriptionPlanModel(
    id: json['id'],
    subscriptionType: json['subscription_type'],
    status: json['status'],
    activeDate: json['active_date'],
    expiryDate: json['expiry_date'],
    price: double.tryParse(json['price'].toString()) ?? 0.0,
    offerPrice: double.tryParse(json['offer_price'].toString()) ?? 0.0,
  );
  }

}
