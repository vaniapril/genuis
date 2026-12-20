import 'package:genuis/src/core/models/code/value.dart';
import 'package:genuis/src/utils/imports.dart';

class GradientValue extends Value {
  final List<Value> colors;

  GradientValue({
    required this.colors,
  });

  //TODO: lerp 
  // @override
  // String lerpCode(String arg1, String arg2) => 'LinearGradient.lerp($arg1, $arg2, t) ?? $arg2';

  @override
  String get type => 'List<Color>';

  @override
  Set<String> get imports => {
    Imports.material,
    ...colors.expand((e) => e.imports),
  };

  @override
  String toString() => "const [${colors.map((e) => '$e,').join()}]";
}
