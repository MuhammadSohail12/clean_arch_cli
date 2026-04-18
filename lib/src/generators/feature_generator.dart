import 'dart:io';
import 'package:mason_logger/mason_logger.dart';
import 'package:clean_arch_cli/src/generators/project_generator.dart';
import 'package:clean_arch_cli/src/templates/feature_templates.dart';

class FeatureGenerator {
  final String featureName;
  final StateManagement stateManagement;
  final Logger logger;

  FeatureGenerator({
    required this.featureName,
    required this.stateManagement,
    required this.logger,
  });

  /// Pascal case version of feature name (e.g. "auth" → "Auth")
  String get _pascal =>
      featureName[0].toUpperCase() + featureName.substring(1);

  String get _stateDir {
    switch (stateManagement) {
      case StateManagement.bloc:
        return 'bloc';
      case StateManagement.riverpod:
        return 'providers';
      case StateManagement.none:
        return 'controllers';
    }
  }

  Future<void> generate() async {
    final base = 'lib/features/$featureName';

    final dirs = [
      // Data layer
      '$base/data/datasources',
      '$base/data/models',
      '$base/data/repositories',
      // Domain layer
      '$base/domain/entities',
      '$base/domain/repositories',
      '$base/domain/usecases',
      // Presentation layer
      '$base/presentation/pages',
      '$base/presentation/widgets',
      '$base/presentation/$_stateDir',
    ];

    for (final dir in dirs) {
      await Directory(dir).create(recursive: true);
    }

    await _writeDataLayer(base);
    await _writeDomainLayer(base);
    await _writePresentationLayer(base);
  }

  Future<void> _writeDataLayer(String base) async {
    await _write(
      '$base/data/datasources/${featureName}_remote_datasource.dart',
      FeatureTemplates.remoteDatasource(featureName, _pascal),
    );
    await _write(
      '$base/data/datasources/${featureName}_local_datasource.dart',
      FeatureTemplates.localDatasource(featureName, _pascal),
    );
    await _write(
      '$base/data/models/${featureName}_model.dart',
      FeatureTemplates.model(featureName, _pascal),
    );
    await _write(
      '$base/data/repositories/${featureName}_repository_impl.dart',
      FeatureTemplates.repositoryImpl(featureName, _pascal),
    );
  }

  Future<void> _writeDomainLayer(String base) async {
    await _write(
      '$base/domain/entities/${featureName}_entity.dart',
      FeatureTemplates.entity(featureName, _pascal),
    );
    await _write(
      '$base/domain/repositories/${featureName}_repository.dart',
      FeatureTemplates.repository(featureName, _pascal),
    );
    await _write(
      '$base/domain/usecases/get_${featureName}_usecase.dart',
      FeatureTemplates.usecase(featureName, _pascal),
    );
  }

  Future<void> _writePresentationLayer(String base) async {
    await _write(
      '$base/presentation/pages/${featureName}_page.dart',
      FeatureTemplates.page(featureName, _pascal),
    );
    await _write(
      '$base/presentation/widgets/${featureName}_widget.dart',
      FeatureTemplates.widget(featureName, _pascal),
    );

    switch (stateManagement) {
      case StateManagement.bloc:
        await _write(
          '$base/presentation/bloc/${featureName}_bloc.dart',
          FeatureTemplates.bloc(featureName, _pascal),
        );
        await _write(
          '$base/presentation/bloc/${featureName}_event.dart',
          FeatureTemplates.blocEvent(featureName, _pascal),
        );
        await _write(
          '$base/presentation/bloc/${featureName}_state.dart',
          FeatureTemplates.blocState(featureName, _pascal),
        );
        break;
      case StateManagement.riverpod:
        await _write(
          '$base/presentation/providers/${featureName}_provider.dart',
          FeatureTemplates.riverpodProvider(featureName, _pascal),
        );
        break;
      case StateManagement.none:
        await _write(
          '$base/presentation/controllers/${featureName}_controller.dart',
          FeatureTemplates.controller(featureName, _pascal),
        );
        break;
    }
  }

  Future<void> _write(String path, String content) async {
    final file = File(path);
    await file.create(recursive: true);
    await file.writeAsString(content);
  }
}
