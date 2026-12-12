import 'package:dio/dio.dart';

import '../../../../core/config/icon_config.dart';

class IconRemoteDataSource {
  const IconRemoteDataSource(this._dio);

  final Dio _dio;

  static Dio createDio() {
    return Dio(
      BaseOptions(
        connectTimeout: IconConfig.timeout,
        receiveTimeout: IconConfig.timeout,
        responseType: ResponseType.plain,
        validateStatus: (_) => true,
      ),
    );
  }

  static final _svgElement = RegExp(r'<svg[\s\S]*</svg>', caseSensitive: false);
  static final _unsafeContent = RegExp(r'<script|<foreignObject|\son\w+\s*=|javascript:', caseSensitive: false);

  Future<String?> fetchSvg(String url) async {
    final uri = Uri.tryParse(url);
    final isRemoteSvg = uri != null && uri.hasScheme && uri.host.isNotEmpty && uri.path.toLowerCase().endsWith('.svg');
    if (!isRemoteSvg) return null;

    try {
      final response = await _dio.getUri<String>(uri);
      final body = response.data;
      if (response.statusCode != 200 || body == null) return null;
      return _sanitize(body);
    } on DioException {
      return null;
    }
  }

  String? _sanitize(String body) {
    final svg = _svgElement.firstMatch(body)?.group(0);
    if (svg == null || _unsafeContent.hasMatch(svg)) return null;
    return svg.replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');
  }
}
