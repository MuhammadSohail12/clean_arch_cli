class FeatureTemplates {
  FeatureTemplates._();

  // ─── DATA LAYER ────────────────────────────────────────────────────────────

  static String remoteDatasource(String name, String pascal) => '''
abstract class ${pascal}RemoteDatasource {
  /// Throws [ServerException] on failure.
  Future<${pascal}Model> get$pascal();
}

class ${pascal}RemoteDatasourceImpl implements ${pascal}RemoteDatasource {
  // final Dio dio; // inject your http client

  const ${pascal}RemoteDatasourceImpl(/* this.dio */);

  @override
  Future<${pascal}Model> get$pascal() {
    // TODO: implement API call
    throw UnimplementedError();
  }
}
''';

  static String localDatasource(String name, String pascal) => '''
abstract class ${pascal}LocalDatasource {
  /// Throws [CacheException] on failure.
  Future<${pascal}Model> getCached$pascal();

  Future<void> cache$pascal(${pascal}Model model);
}

class ${pascal}LocalDatasourceImpl implements ${pascal}LocalDatasource {
  // final Box box; // inject Hive box or SharedPreferences

  const ${pascal}LocalDatasourceImpl(/* this.box */);

  @override
  Future<${pascal}Model> getCached$pascal() {
    // TODO: implement cache read
    throw UnimplementedError();
  }

  @override
  Future<void> cache$pascal(${pascal}Model model) {
    // TODO: implement cache write
    throw UnimplementedError();
  }
}
''';

  static String model(String name, String pascal) => '''
import '../../domain/entities/${name}_entity.dart';

class ${pascal}Model extends ${pascal}Entity {
  const ${pascal}Model({
    required super.id,
    required super.name,
  });

  factory ${pascal}Model.fromJson(Map<String, dynamic> json) {
    return ${pascal}Model(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  ${pascal}Model copyWith({
    String? id,
    String? name,
  }) {
    return ${pascal}Model(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}
''';

  static String repositoryImpl(String name, String pascal) => '''
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/${name}_repository.dart';
import '../../domain/entities/${name}_entity.dart';
import '../datasources/${name}_remote_datasource.dart';
import '../datasources/${name}_local_datasource.dart';

class ${pascal}RepositoryImpl implements ${pascal}Repository {
  final ${pascal}RemoteDatasource remoteDatasource;
  final ${pascal}LocalDatasource localDatasource;
  final NetworkInfo networkInfo;

  const ${pascal}RepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, ${pascal}Entity>> get$pascal() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDatasource.get$pascal();
        await localDatasource.cache$pascal(result);
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        final cached = await localDatasource.getCached$pascal();
        return Right(cached);
      } on CacheException catch (e) {
        return Left(CacheFailure(e.message));
      }
    }
  }
}
''';

  // ─── DOMAIN LAYER ──────────────────────────────────────────────────────────

  static String entity(String name, String pascal) => '''
import 'package:equatable/equatable.dart';

class ${pascal}Entity extends Equatable {
  final String id;
  final String name;

  const ${pascal}Entity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}
''';

  static String repository(String name, String pascal) => '''
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/${name}_entity.dart';

abstract class ${pascal}Repository {
  Future<Either<Failure, ${pascal}Entity>> get$pascal();
}
''';

  static String usecase(String name, String pascal) => '''
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/${name}_entity.dart';
import '../repositories/${name}_repository.dart';

class Get${pascal}UseCase implements UseCase<${pascal}Entity, NoParams> {
  final ${pascal}Repository repository;

  const Get${pascal}UseCase(this.repository);

  @override
  Future<Either<Failure, ${pascal}Entity>> call(NoParams params) {
    return repository.get$pascal();
  }
}
''';

  // ─── PRESENTATION LAYER ────────────────────────────────────────────────────

  static String page(String name, String pascal) => '''
import 'package:flutter/material.dart';

class ${pascal}Page extends StatelessWidget {
  const ${pascal}Page({super.key});

  static const routeName = '/$name';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('$pascal')),
      body: const Center(
        child: Text('${pascal}Page — wire up your state here'),
      ),
    );
  }
}
''';

  static String widget(String name, String pascal) => '''
import 'package:flutter/material.dart';

class ${pascal}Widget extends StatelessWidget {
  const ${pascal}Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
''';

  // ─── BLoC ──────────────────────────────────────────────────────────────────

  static String bloc(String name, String pascal) => '''
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_${name}_usecase.dart';
import '../../../../core/usecases/usecase.dart';
import '${name}_event.dart';
import '${name}_state.dart';

class ${pascal}Bloc extends Bloc<${pascal}Event, ${pascal}State> {
  final Get${pascal}UseCase get$pascal;

  ${pascal}Bloc({required this.get$pascal}) : super(${pascal}Initial()) {
    on<Get${pascal}Event>(_onGet$pascal);
  }

  Future<void> _onGet$pascal(
    Get${pascal}Event event,
    Emitter<${pascal}State> emit,
  ) async {
    emit(${pascal}Loading());
    final result = await get$pascal(NoParams());
    result.fold(
      (failure) => emit(${pascal}Error(failure.message)),
      (data) => emit(${pascal}Loaded(data)),
    );
  }
}
''';

  static String blocEvent(String name, String pascal) => '''
import 'package:equatable/equatable.dart';

abstract class ${pascal}Event extends Equatable {
  const ${pascal}Event();

  @override
  List<Object?> get props => [];
}

class Get${pascal}Event extends ${pascal}Event {
  const Get${pascal}Event();
}
''';

  static String blocState(String name, String pascal) => '''
import 'package:equatable/equatable.dart';
import '../../domain/entities/${name}_entity.dart';

abstract class ${pascal}State extends Equatable {
  const ${pascal}State();

  @override
  List<Object?> get props => [];
}

class ${pascal}Initial extends ${pascal}State {}

class ${pascal}Loading extends ${pascal}State {}

class ${pascal}Loaded extends ${pascal}State {
  final ${pascal}Entity data;
  const ${pascal}Loaded(this.data);

  @override
  List<Object?> get props => [data];
}

class ${pascal}Error extends ${pascal}State {
  final String message;
  const ${pascal}Error(this.message);

  @override
  List<Object?> get props => [message];
}
''';

  // ─── Riverpod ──────────────────────────────────────────────────────────────

  static String riverpodProvider(String name, String pascal) => '''
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/${name}_entity.dart';
import '../../domain/usecases/get_${name}_usecase.dart';
import '../../../../core/usecases/usecase.dart';

// TODO: replace with your actual repository provider
// final ${name}RepositoryProvider = Provider<${pascal}Repository>((ref) => ...);

final ${name}UseCaseProvider = Provider<Get${pascal}UseCase>((ref) {
  throw UnimplementedError('Wire up repository provider');
});

final ${name}Provider = FutureProvider<${pascal}Entity>((ref) async {
  final useCase = ref.watch(${name}UseCaseProvider);
  final result = await useCase(NoParams());
  return result.fold(
    (failure) => throw Exception(failure.message),
    (data) => data,
  );
});
''';

  // ─── Plain Controller (no state mgmt) ──────────────────────────────────────

  static String controller(String name, String pascal) => '''
import 'package:flutter/foundation.dart';
import '../../domain/entities/${name}_entity.dart';
import '../../domain/usecases/get_${name}_usecase.dart';
import '../../../../core/usecases/usecase.dart';

class ${pascal}Controller extends ChangeNotifier {
  final Get${pascal}UseCase _get$pascal;

  ${pascal}Controller(this._get$pascal);

  ${pascal}Entity? _data;
  bool _isLoading = false;
  String? _error;

  ${pascal}Entity? get data => _data;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _get$pascal(NoParams());
    result.fold(
      (failure) => _error = failure.message,
      (data) => _data = data,
    );

    _isLoading = false;
    notifyListeners();
  }
}
''';
}
