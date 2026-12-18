import 'package:genuis/src/core/models/code/value.dart';

class StringValue extends Value {
  final String value;

  const StringValue({
    required this.value,
  });

  @override
  String get type => 'String';

  @override
  Set<String> get imports => {};

  @override
  String toString() => "'$_escaped'";

  String get _escaped => value
      .replaceAll('\\', '\\\\')
      .replaceAll("'", "\\'")
      .replaceAll('\$', '\\\$')
      .replaceAll('\n', '\\n')
      .replaceAll('\r', '\\r')
      .replaceAll('\t', '\\t')
      .replaceAll('\b', '\\b')
      .replaceAll('\f', '\\f');
}
