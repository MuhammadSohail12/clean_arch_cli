import 'dart:io';
import 'package:mason_logger/mason_logger.dart';
import 'package:clean_arch_cli/src/generators/feature_generator.dart';
import 'package:clean_arch_cli/src/templates/core_templates.dart';

enum StateManagement { bloc, riverpod, none }

class ProjectGenerator {
  final Logger logger;
  final String featureName;
  final StateManagement stateManagement;

  ProjectGenerator({
    required this.logger,
    required this.featureName,
    required this.stateManagement,
  });

  Future<void> generate() async {
    await _createCoreStructure();
    await _createConfigStructure();

    final featureGen = FeatureGenerator(
      featureName: featureName,
      stateManagement: stateManagement,
      logger: logger,
    );
    await featureGen.generate();
  }

  Future<void> _createCoreStructure() async {
    final coreDirs = [
      'lib/core/error',
      'lib/core/network',
      'lib/core/usecases',
      'lib/core/utils',
      'lib/core/theme',
    ];

    for (final dir in coreDirs) {
      await Directory(dir).create(recursive: true);
    }

    // Core files
    await _writeFile(
      'lib/core/error/failures.dart',
      CoreTemplates.failures,
    );
    await _writeFile(
      'lib/core/error/exceptions.dart',
      CoreTemplates.exceptions,
    );
    await _writeFile(
      'lib/core/usecases/usecase.dart',
      CoreTemplates.usecase,
    );
    await _writeFile(
      'lib/core/network/network_info.dart',
      CoreTemplates.networkInfo,
    );
    await _writeFile(
      'lib/core/utils/typedef.dart',
      CoreTemplates.typedef,
    );
    await _writeFile(
      'lib/core/theme/app_theme.dart',
      CoreTemplates.appTheme,
    );
  }

  Future<void> _createConfigStructure() async {
    final configDirs = [
      'lib/config/routes',
      'lib/config/constants',
    ];

    for (final dir in configDirs) {
      await Directory(dir).create(recursive: true);
    }

    await _writeFile(
      'lib/config/routes/app_router.dart',
      CoreTemplates.appRouter,
    );
    await _writeFile(
      'lib/config/constants/app_constants.dart',
      CoreTemplates.appConstants,
    );
  }

  Future<void> _writeFile(String path, String content) async {
    final file = File(path);
    await file.create(recursive: true);
    await file.writeAsString(content);
  }
}
