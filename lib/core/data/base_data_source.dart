import '../network/api_client.dart';

abstract class BaseDataSource<T> {
  const BaseDataSource(this.apiClient);

  final ApiClient apiClient;

  String get endpoint;

  T fromJson(Map<String, dynamic> json);

  Future<List<T>> getAll() async {
    final response = await apiClient.getJson(endpoint);
    if (response is! List) {
      throw const FormatException('Esperava uma lista na resposta da API.');
    }

    return response.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Esperava objetos JSON na lista.');
      }
      return fromJson(item);
    }).toList(growable: false);
  }
}
