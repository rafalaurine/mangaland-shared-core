import 'package:flutter_test/flutter_test.dart';
import 'package:shared_core/shared_core.dart';

void main() {
  test('AppDioClient exposes a configured singleton Dio instance', () {
    final first = AppDioClient();
    final second = AppDioClient();

    expect(identical(first, second), isTrue);
    expect(identical(first.client, second.client), isTrue);
    expect(first.client.options.baseUrl, AppConfig.baseUrl);
    expect(first.client.options.connectTimeout, const Duration(seconds: 10));
    expect(first.client.options.receiveTimeout, const Duration(seconds: 10));
  });
}
