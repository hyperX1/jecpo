class PaginationModel {
  final int page;
  final int perPage;
  const PaginationModel({required this.page, required this.perPage});

  PaginationModel copyWith({int? page, int? perPage}) {
    return PaginationModel(
      page: page ?? 0,
      perPage: perPage ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "page": page,
      "per_page": perPage,
    };
  }
}
