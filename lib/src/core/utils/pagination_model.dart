
class PaginateModel {
  final int currentPage;
  final String? firstPageUrl;
  final int? from;
  final int lastPage;
  final String? lastPageUrl;
  final List<LinkModel> links;
  final String? nextPageUrl;
  final String path;
  final String? prevPageUrl;
  final int? to;
  final int total;

  PaginateModel({
    required this.currentPage,
    this.firstPageUrl,
    this.from,
    required this.lastPage,
    this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    this.prevPageUrl,
    this.to,
    required this.total,
  });
factory PaginateModel.fromJson(Map<String, dynamic> json) {
  return PaginateModel(
    currentPage: json['current_page'] ?? 1,
    firstPageUrl: json['first_page_url'],
    from: json['from'],
    lastPage: json['last_page'] ?? 1,
    lastPageUrl: json['last_page_url'],
    links: (json['links'] as List?)?.map((e) => LinkModel.fromJson(e)).toList() ?? [],
    nextPageUrl: json['next_page_url'],
    path: json['path'] ?? '',
    prevPageUrl: json['prev_page_url'],
    to: json['to'],
    total: json['total'] ?? 0,
  );
}

}
class LinkModel {
  final String? url;
  final String label;
  final bool active;

  LinkModel({
    this.url,
    required this.label,
    required this.active,
  });

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    return LinkModel(
      url: json['url'],
      label: json['label'],
      active: json['active'],
    );
  }
}
