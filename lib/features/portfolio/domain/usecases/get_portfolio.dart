import '../entities/portfolio.dart';
import '../repositories/portfolio_repository.dart';

class GetPortfolio {
  const GetPortfolio(this._repository);

  final PortfolioRepository _repository;

  Future<Portfolio> call() => _repository.getPortfolio();
}
