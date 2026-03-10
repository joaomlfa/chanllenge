class EndpointsHelper {
  static const String baseUrl = 'https://url-shortener-server.onrender.com';

  static String shortenLinkEndpoint = '$baseUrl/api/alias';
  static String retrieveLinkEndpoint(String id) => '$baseUrl/api/alias/$id';
}
