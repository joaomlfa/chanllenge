class HttpRequestDefault {
  static const List<int> validStatusCodes = [200, 201, 204, 404];
  static const List<int> serverErrorStatusCodes = [500, 502];
  static const int paginatedListDefaultPageSize = 50;
  static const int paginatedListDefaultCursorAfter = 0;
}
