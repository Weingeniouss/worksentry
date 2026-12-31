class AppUrl {
  // --- Base Server & GraphQL API Endpoints ---
  static const String baseUrl = 'http://192.168.1.170:4400';
  static const String graphQlUrl = '$baseUrl/gql';

  // --- Sub-Endpoints ---
  static const String authEndpoint = '$baseUrl/auth';
  static const String downloadAppUrl = '$baseUrl/download';
}
