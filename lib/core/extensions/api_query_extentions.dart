extension BuildQueryStringExtension on Map<String, dynamic> {
  String get buildQueryString => entries
      .map((entry) => '${entry.key}=${entry.value}')
      .join('&');
}