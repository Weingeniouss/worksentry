class AppMutations {
  static const String loginUser = r'''
mutation LoginUser(
  $email: String!
  $password: String!
  $rememberMe: Boolean
  $tracker: Boolean
) {
  loginUser(
    email: $email
    password: $password
    rememberMe: $rememberMe
    tracker: $tracker
  ) {
    error
    token
    refreshToken
    sessionCookie
    _id
    role
    name
    hasWorkSpace
    isVerified
    isActive
    email
    twoFactorRequired
    twoFactorTicket
  }
}
''';
}
