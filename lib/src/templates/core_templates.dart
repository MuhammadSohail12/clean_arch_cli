class CoreTemplates {
  CoreTemplates._();

  static const String failures = '''
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
''';

  static const String exceptions = '''
class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error occurred']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache error occurred']);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection']);
}
''';

  static const String usecase = '''
import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Base class for all use cases.
/// [Type] is the return type on success.
/// [Params] is the input parameters type.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Use this when a use case requires no parameters.
class NoParams {}
''';

  static const String networkInfo = '''
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

// Example implementation using connectivity_plus:
//
// class NetworkInfoImpl implements NetworkInfo {
//   final Connectivity connectivity;
//   NetworkInfoImpl(this.connectivity);
//
//   @override
//   Future<bool> get isConnected async {
//     final result = await connectivity.checkConnectivity();
//     return result != ConnectivityResult.none;
//   }
// }
''';

  static const String typedef = '''
import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Shorthand for Either<Failure, T> — the standard return type for use cases.
typedef FutureEither<T> = Future<Either<Failure, T>>;

/// Shorthand for Either<Failure, void> — for operations with no return value.
typedef FutureVoid = FutureEither<void>;
''';

  static const String appTheme = '''
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(centerTitle: true),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(centerTitle: true),
      );
}
''';

  static const String appRouter = '''
import 'package:flutter/material.dart';

/// Define your named routes here.
class AppRouter {
  AppRouter._();

  static const String initial = '/';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case initial:
        // return MaterialPageRoute(builder: (_) => const HomePage());
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Home — replace me')),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404 — Page not found')),
          ),
        );
    }
  }
}
''';

  static const String appConstants = '''
class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://api.yourapp.com/v1';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Cache
  static const String cachedUserBox = 'cached_user';

  // Misc
  static const String appName = 'Your App';
}
''';
}
