import 'dart:io';
import 'package:args/command_runner.dart';
import 'package:mason_logger/mason_logger.dart';
import 'package:clean_arch_cli/src/generators/project_generator.dart';

class CreateCommand extends Command<int> {
  final Logger _logger;

  CreateCommand(this._logger) {
    argParser
      ..addOption(
        'feature',
        abbr: 'f',
        help: 'Initial feature name to scaffold (e.g. auth, home)',
        defaultsTo: 'example',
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
  String get name => 'create';

  @override
  String get description =>
      'Scaffold the full clean architecture structure in the current Flutter project.';

  @override
  Future<int> run() async {
    final featureName = argResults!['feature'] as String;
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

    final stateManagement = useBloc
        ? StateManagement.bloc
        : useRiverpod
            ? StateManagement.riverpod
            : StateManagement.none;

    final progress = _logger.progress('Generating clean architecture structure');

    try {
      final generator = ProjectGenerator(
        logger: _logger,
        featureName: featureName,
        stateManagement: stateManagement,
      );

      await generator.generate();

      progress.complete('Structure generated successfully!');

      _logger.success('\n✅ Clean architecture scaffold created!\n');
      _logger.info('📁 lib/');
      _logger.info('  ├── core/          → shared utilities, errors, usecases');
      _logger.info('  ├── config/        → routes, themes, constants');
      _logger.info('  └── features/');
      _logger.info('      └── $featureName/');
      _logger.info('          ├── data/');
      _logger.info('          ├── domain/');
      _logger.info('          └── presentation/');
      _logger.info(
          '\n👉 Add more features with: clean_arch feature --name <feature_name>');

      return 0;
    } catch (e) {
      progress.fail('Generation failed');
      _logger.err(e.toString());
      return 1;
    }
  }
}
