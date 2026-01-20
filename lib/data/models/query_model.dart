class QueryModel {
  final String id;
  final String name;

  QueryModel({required this.id, required this.name});

  factory QueryModel.fromDocument(Map<String, dynamic> doc, String id) {
    return QueryModel(
      id: id,
      name: doc['query_name'] ?? '',
    );
  }
}