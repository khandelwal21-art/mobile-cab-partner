class User {
  final int id;
  final int? userId;
  final String? fullName;
  final String? gender;
  final String? emailId;
  final String phone;
  final String? kyc;
  final int? kycId;         // Changed to int? to match your JSON (8)
  final double? wallet;     // double? is fine here
  final String status;
  final int? subscriptionId;
  final String subscriptionStatus;
  final String createdAt;
  final String usersTokens;
  final String usersTokensCreatedAt;

  User({
    required this.id,
    this.userId,
    this.fullName,
    this.gender,
    this.emailId,
    required this.phone,
    this.kyc,
    this.kycId,
    this.wallet,
    required this.status,
    this.subscriptionId,
    required this.subscriptionStatus,
    required this.createdAt,
    required this.usersTokens,
    required this.usersTokensCreatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      userId: json['user_id'] == null ? null : (json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id'].toString())),
      fullName: json['full_name'] as String?,
      gender: json['gender'] as String?,
      emailId: json['email_id'] as String?,
      phone: json['phone'] ?? '',
      kyc: json['kyc'] as String?,
      kycId: json['kyc_id'] == null ? null : (json['kyc_id'] is int ? json['kyc_id'] : int.tryParse(json['kyc_id'].toString())),
      wallet: json['wallet'] == null ? null : double.tryParse(json['wallet'].toString()),
      status: json['status']?.toString() ?? '',
      subscriptionId: json['subscription_id'] == null ? null : (json['subscription_id'] is int ? json['subscription_id'] : int.tryParse(json['subscription_id'].toString())),
      subscriptionStatus: json['subscription_status']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      usersTokens: json['users_tokens']?.toString() ?? '',
      usersTokensCreatedAt: json['users_tokens_created_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'full_name': fullName,
      'gender': gender,
      'email_id': emailId,
      'phone': phone,
      'kyc': kyc,
      'kyc_id': kycId,
      'wallet': wallet,
      'status': status,
      'subscription_id': subscriptionId,
      'subscription_status': subscriptionStatus,
      'created_at': createdAt,
      'users_tokens': usersTokens,
      'users_tokens_created_at': usersTokensCreatedAt,
    };
  }
}
