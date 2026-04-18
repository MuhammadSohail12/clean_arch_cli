import 'dart:io';
import 'package:args/command_runner.dart';
import 'package:mason_logger/mason_logger.dart';
import 'package:clean_arch_cli/src/generators/feature_generator.dart';
import 'package:clean_arch_cli/src/generators/project_generator.dart';

class FeatureCommand extends Command<int> {
  final Logger _logger;

  FeatureCommand(this._logger) {
    argParser
      ..addOption(
        'name',
        abbr: 'n',
        help: 'Name of the feature to create (e.g. auth, profile, home)',
        mandatory: true,
      )
      ..addFlag(
        'riverpod',
        help: 'Include Riverpod state management boilerplate',
        defaultsTo: false,
        negatable: false,
      )
      ..addFlag(
        'bloc',
        help: 'Include BLoC state management boilerplate',
        defaultsTo: false,
        negatable: false,
      );
  }

  @override
  String get name => 'feature';

  @override
  String get description => 'Add a new feature module to an existing clean architecture project.';

  @override
  Future<int> run() async {
    final featureName = argResults!['name'] as String;
    final useRiverpod = argResults!['riverpod'] as bool;
    final useBloc = argResults!['bloc'] as bool;

    // Validate we're inside a Flutter project
    final pubspecFile = File('pubspec.yaml');
    if (!pubspecFile.existsSync()) {
      _logger.err(
        'No pubspec.yaml found. Run this command from the root of a Flutter project.',
      );
      return 1;
    }

    // Validate features folder exists (created by `create`)
    final featuresDir = Directory('lib/features');
    if (!featuresDir.existsSync()) {
      _logger.err(
        'No lib/features directory found.\n'
        'Run "clean_arch create" first to scaffold the base structure.',
      );
      return 1;
    }

    final featureDir = Directory('lib/features/$featureName');
    if (featureDir.existsSync()) {
      _logger.err('Feature "$featureName" already exists.');
      return 1;
    }

    final stateManagement = useBloc
        ? StateManagement.bloc
        : useRiverpod
            ? StateManagement.riverpod
            : StateManagement.none;

    final progress = _logger.progress('Creating feature: $featureName');

    try {
      final generator = FeatureGenerator(
        featureName: featureName,
        stateManagement: stateManagement,
        logger: _logger,
      );

      await generator.generate();

      progress.complete('Feature "$featureName" created!');

      _logger.success('\n✅ Feature "$featureName" added!\n');
      _logger.info('📁 lib/features/$featureName/');
      _logger.info('  ├── data/');
      _logger.info('  │   ├── datasources/');
      _logger.info('  │   ├── models/');
      _logger.info('  │   └── repositories/');
      _logger.info('  ├── domain/');
      _logger.info('  │   ├── entities/');
      _logger.info('  │   ├── repositories/');
      _logger.info('  │   └── usecases/');
      _logger.info('  └── presentation/');
      _logger.info('      ├── pages/');
      _logger.info('      ├── widgets/');
      _logger.info('      └── ${_stateFolder(stateManagement)}/');

      return 0;
    } catch (e) {
      progress.fail('Failed to create feature');
      _logger.err(e.toString());
      return 1;
    }
  }

  String _stateFolder(StateManagement sm) {
    switch (sm) {
      case StateManagement.bloc:
        return 'bloc';
      case StateManagement.riverpod:
        return 'providers';
      case StateManagement.none:
        return 'controllers';
    }
  }
}
