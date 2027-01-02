class LoginResponseModel {
  final String? error;
  final String? token;
  final String? refreshToken;
  final String? sessionCookie;
  final String? id;
  final String? role;
  final String? name;
  final bool? hasWorkSpace;
  final bool? isVerified;
  final bool? isActive;
  final String? email;
  final bool? twoFactorRequired;
  final String? twoFactorTicket;

  LoginResponseModel({
    this.error,
    this.token,
    this.refreshToken,
    this.sessionCookie,
    this.id,
    this.role,
    this.name,
    this.hasWorkSpace,
    this.isVerified,
    this.isActive,
    this.email,
    this.twoFactorRequired,
    this.twoFactorTicket,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      error: json['error'] as String?,
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
      sessionCookie: json['sessionCookie'] as String?,
      id: json['_id'] as String?,
      role: json['role'] as String?,
      name: json['name'] as String?,
      hasWorkSpace: json['hasWorkSpace'] as bool?,
      isVerified: json['isVerified'] as bool?,
      isActive: json['isActive'] as bool?,
      email: json['email'] as String?,
      twoFactorRequired: json['twoFactorRequired'] as bool?,
      twoFactorTicket: json['twoFactorTicket'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'error': error,
      'token': token,
      'refreshToken': refreshToken,
      'sessionCookie': sessionCookie,
      '_id': id,
      'role': role,
      'name': name,
      'hasWorkSpace': hasWorkSpace,
      'isVerified': isVerified,
      'isActive': isActive,
      'email': email,
      'twoFactorRequired': twoFactorRequired,
      'twoFactorTicket': twoFactorTicket,
    };
  }
}
