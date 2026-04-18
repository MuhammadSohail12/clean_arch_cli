// This file shows how clean_arch_cli works programmatically.
// In normal usage, you just run the CLI commands — you don't need to write code.
//
// CLI usage (most common):
//
//   dart pub global activate clean_arch_cli
//
//   # Scaffold full project with BLoC
//   clean_arch create --feature auth --bloc
//
//   # Add another feature with Riverpod
//   clean_arch feature --name profile --riverpod
//
// ─────────────────────────────────────────────────────────────────────────────
// Programmatic usage (if you want to use the generators in your own tool):

import 'package:clean_arch_cli/clean_arch_cli.dart';
import 'package:mason_logger/mason_logger.dart';

Future<void> main() async {
  final logger = Logger();

  // Generate a full project scaffold with 'auth' as the first feature
  final projectGenerator = ProjectGenerator(
    logger: logger,
    featureName: 'auth',
    stateManagement: StateManagement.bloc,
  );

  await projectGenerator.generate();

  // Later, add another feature to the same project
  final featureGenerator = FeatureGenerator(
    featureName: 'profile',
    stateManagement: StateManagement.riverpod,
    logger: logger,
  );

  await featureGenerator.generate();
}
