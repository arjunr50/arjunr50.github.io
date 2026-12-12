import '../../domain/entities/portfolio.dart';
import '../../domain/entities/technology.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/icon_remote_data_source.dart';
import '../datasources/portfolio_remote_data_source.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  const PortfolioRepositoryImpl(this._portfolioDataSource, this._iconDataSource);

  final PortfolioRemoteDataSource _portfolioDataSource;
  final IconRemoteDataSource _iconDataSource;

  @override
  Future<Portfolio> getPortfolio() async {
    final portfolio = await _portfolioDataSource.fetchPortfolio();
    final technologies = await Future.wait(portfolio.technologies.map(_withInlineIcon));

    return Portfolio(personal: portfolio.personal, projects: portfolio.projects, technologies: technologies);
  }

  Future<Technology> _withInlineIcon(Technology technology) async {
    final svg = await _iconDataSource.fetchSvg(technology.iconUrl);
    return svg == null ? technology : technology.copyWith(iconSvg: svg);
  }
}
