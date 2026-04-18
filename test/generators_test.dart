import 'dart:io';
import 'package:test/test.dart';
import 'package:mason_logger/mason_logger.dart';
import 'package:clean_arch_cli/src/generators/feature_generator.dart';
import 'package:clean_arch_cli/src/generators/project_generator.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('clean_arch_test_');
    Directory.current = tempDir.path;

    // Create a mock pubspec.yaml so generators think we're in a Flutter project
    await File('pubspec.yaml').writeAsString('name: test_app\n');
  });

  tearDown(() async {
    Directory.current = Directory.systemTemp.path;
    await tempDir.delete(recursive: true);
  });

  group('FeatureGenerator', () {
    test('creates all expected directories and files for a basic feature',
        () async {
      final gen = FeatureGenerator(
        featureName: 'auth',
        stateManagement: StateManagement.none,
        logger: Logger(),
      );

      await gen.generate();

      final base = 'lib/features/auth';
      _expectExists('$base/data/datasources/auth_remote_datasource.dart');
      _expectExists('$base/data/datasources/auth_local_datasource.dart');
      _expectExists('$base/data/models/auth_model.dart');
      _expectExists('$base/data/repositories/auth_repository_impl.dart');
      _expectExists('$base/domain/entities/auth_entity.dart');
      _expectExists('$base/domain/repositories/auth_repository.dart');
      _expectExists('$base/domain/usecases/get_auth_usecase.dart');
      _expectExists('$base/presentation/pages/auth_page.dart');
      _expectExists('$base/presentation/widgets/auth_widget.dart');
      _expectExists('$base/presentation/controllers/auth_controller.dart');
    });

    test('creates bloc files when StateManagement.bloc is selected', () async {
      final gen = FeatureGenerator(
        featureName: 'home',
        stateManagement: StateManagement.bloc,
        logger: Logger(),
      );

      await gen.generate();

      _expectExists('lib/features/home/presentation/bloc/home_bloc.dart');
      _expectExists('lib/features/home/presentation/bloc/home_event.dart');
      _expectExists('lib/features/home/presentation/bloc/home_state.dart');
    });

    test('creates riverpod provider when StateManagement.riverpod is selected',
        () async {
      final gen = FeatureGenerator(
        featureName: 'profile',
        stateManagement: StateManagement.riverpod,
        logger: Logger(),
      );

      await gen.generate();

      _expectExists(
          'lib/features/profile/presentation/providers/profile_provider.dart');
    });
  });

  group('ProjectGenerator', () {
    test('creates core and config structure', () async {
      final gen = ProjectGenerator(
        logger: Logger(),
        featureName: 'example',
        stateManagement: StateManagement.none,
      );

      await gen.generate();

      _expectExists('lib/core/error/failures.dart');
      _expectExists('lib/core/error/exceptions.dart');
      _expectExists('lib/core/usecases/usecase.dart');
      _expectExists('lib/core/network/network_info.dart');
      _expectExists('lib/core/utils/typedef.dart');
      _expectExists('lib/core/theme/app_theme.dart');
      _expectExists('lib/config/routes/app_router.dart');
      _expectExists('lib/config/constants/app_constants.dart');
    });
  });
}

void _expectExists(String path) {
  expect(
    File(path).existsSync(),
    isTrue,
    reason: 'Expected file to exist: $path',
  );
}
