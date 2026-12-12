import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/endpoints.dart';
import '../../../../core/utils/json_reader.dart';
import '../models/portfolio_model.dart';

class PortfolioRemoteDataSource {
  const PortfolioRemoteDataSource(this._client);

  final ApiClient _client;

  Future<PortfolioModel> fetchPortfolio() async {
    final data = await _client.get(Endpoints.portfolio);
    if (data is! Map<String, dynamic>) {
      throw const ApiException('Portfolio response has no data object');
    }
    return PortfolioModel.fromJson(JsonReader(data));
  }
}
