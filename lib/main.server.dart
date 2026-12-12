import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'core/network/api_client.dart';
import 'features/portfolio/data/datasources/icon_remote_data_source.dart';
import 'features/portfolio/data/datasources/portfolio_remote_data_source.dart';
import 'features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'features/portfolio/domain/entities/portfolio.dart';
import 'features/portfolio/domain/usecases/get_portfolio.dart';
import 'main.server.options.dart';

const _siteUrl = 'https://arjunr50.github.io';

const _legacyHashRedirect =
    "if (/^#\\/[^/]/.test(location.hash)) location.replace(location.hash.slice(1) + location.search);";

Future<void> main() async {
  Jaspr.initializeApp(options: defaultServerOptions);

  final portfolio = await _loadPortfolio();
  final personal = portfolio.personal;

  runApp(
    Document(
      lang: 'en',
      title: '${personal.name} | Portfolio',
      meta: {
        'description': personal.description,
        'author': personal.name,
        'theme-color': '#0d1321',
      },
      head: [
        _openGraph('og:title', '${personal.name} | ${personal.titles.join(' · ')}'),
        _openGraph('og:description', personal.description),
        _openGraph('og:type', 'website'),
        _openGraph('og:image', '$_siteUrl/images/profile.webp'),
        _openGraph('og:url', _siteUrl),
        link(rel: 'icon', type: 'image/png', href: '/favicon.png'),
        link(rel: 'apple-touch-icon', href: '/icons/Icon-192.png'),
        link(rel: 'manifest', href: '/manifest.json'),
        link(rel: 'preload', href: '/fonts/OpenSans-Regular.ttf', attributes: {'as': 'font', 'crossorigin': ''}),
        link(rel: 'stylesheet', href: '/css/styles.css'),
        script(content: _legacyHashRedirect),
        script(content: "document.documentElement.dataset.theme = localStorage.getItem('theme') || 'dark';"),
        script(src: '/js/main.js', defer: true),
      ],
      body: App(portfolio: portfolio),
    ),
  );
}

Component _openGraph(String property, String content) =>
    meta(content: content, attributes: {'property': property});

Future<Portfolio> _loadPortfolio() async {
  final apiClient = ApiClient();
  final iconDio = IconRemoteDataSource.createDio();
  try {
    final repository = PortfolioRepositoryImpl(
      PortfolioRemoteDataSource(apiClient),
      IconRemoteDataSource(iconDio),
    );
    return await GetPortfolio(repository)();
  } finally {
    apiClient.close();
    iconDio.close();
  }
}
