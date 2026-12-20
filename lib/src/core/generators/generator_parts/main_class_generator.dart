import 'package:genuis/src/config/config.dart';
import 'package:genuis/src/core/models/module.dart';
import 'package:genuis/src/core/models/token.dart';
import 'package:genuis/src/core/writers/assets_list_writer.dart';
import 'package:genuis/src/core/writers/module/module_writer.dart';
import 'package:genuis/src/core/models/code/code_entities/code_entity.dart';
import 'package:genuis/src/utils/string_extension.dart';

class MainClassGenerator {
  final List<Module> modules;
  final List<Token> tokens;

  const MainClassGenerator({
    required this.modules,
    required this.tokens,
  });

  void generate(StringBuffer buffer) {
    AssetsListWriter().write(buffer, modules, tokens);

    final tree = Class(
      name: Config.it.fieldName,
      path: [],
      classType: Config.it.className,
      themes: Config.it.themeNames,
      classes: modules
          .map(
            (e) => Class(
              name: e.config.name.asName,
              path: [],
              classType: e.rootClass.classType,
              themes: e.rootClass.themes,
              classes: [],
              fields: [],
            ),
          )
          .toList(),
      fields: [],
    );

    const ModuleWriter().writeMainClass(
      buffer,
      tree,
    );
  }
}
