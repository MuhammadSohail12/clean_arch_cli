import 'dart:io';
import 'package:args/command_runner.dart';
import 'package:clean_arch_cli/src/commands/create_command.dart';
import 'package:clean_arch_cli/src/commands/feature_command.dart';
import 'package:mason_logger/mason_logger.dart';

Future<void> main(List<String> arguments) async {
  final logger = Logger();

  final runner = CommandRunner<int>(
    'clean_arch',
    '🏗️  Flutter Clean Architecture generator.\n'
        'Scaffold your project structure in seconds.',
  )
    ..addCommand(CreateCommand(logger))
    ..addCommand(FeatureCommand(logger));

  try {
    final exitCode = await runner.run(arguments) ?? 0;
    exit(exitCode);
  } on UsageException catch (e) {
    logger.err(e.message);
    logger.info(e.usage);
    exit(64);
  } catch (e) {
    logger.err('Unexpected error: $e');
    exit(1);
  }
}
