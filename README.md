# clean_arch_cli

A CLI tool that generates a complete **Flutter Clean Architecture** folder structure with boilerplate files — in seconds.

No mason, no manual folder creation. Just run one command.

---

## Installation

```bash
dart pub global activate clean_arch_cli
```

Make sure your Dart global bin is on your PATH:

```bash
export PATH="$PATH:$HOME/.pub-cache/bin"
```

---

## Commands

### `clean_arch create`

Scaffolds the full clean architecture structure inside your existing Flutter project.

```bash
# Basic (no state management)
clean_arch create

# With a named initial feature
clean_arch create --feature auth

# With BLoC
clean_arch create --feature auth --bloc

# With Riverpod
clean_arch create --feature home --riverpod
```

**Generated structure:**

```
lib/
├── config/
│   ├── constants/
│   │   └── app_constants.dart
│   └── routes/
│       └── app_router.dart
├── core/
│   ├── error/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/
│   │   └── network_info.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── usecases/
│   │   └── usecase.dart
│   └── utils/
│       └── typedef.dart
└── features/
    └── auth/
        ├── data/
        │   ├── datasources/
        │   │   ├── auth_local_datasource.dart
        │   │   └── auth_remote_datasource.dart
        │   ├── models/
        │   │   └── auth_model.dart
        │   └── repositories/
        │       └── auth_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   │   └── auth_entity.dart
        │   ├── repositories/
        │   │   └── auth_repository.dart
        │   └── usecases/
        │       └── get_auth_usecase.dart
        └── presentation/
            ├── bloc/              # or providers/ or controllers/
            ├── pages/
            │   └── auth_page.dart
            └── widgets/
                └── auth_widget.dart
```

---

### `clean_arch feature`

Adds a new feature to an existing scaffold (run `create` first).

```bash
# Add a profile feature with BLoC
clean_arch feature --name profile --bloc

# Add a settings feature with Riverpod
clean_arch feature --name settings --riverpod
```

---

## What gets generated

Each feature follows the **data → domain → presentation** separation:

| Layer | Responsibility |
|---|---|
| `domain` | Entities, repository contracts, use cases — pure Dart, no Flutter |
| `data` | Models, datasources (remote + local), repository implementations |
| `presentation` | Pages, widgets, state (BLoC / Riverpod / ChangeNotifier) |

The `core/` layer is shared across all features — errors, network info, use case base class, typedefs.

---

## Requirements

- Dart SDK `>=3.0.0`
- Run from the root of a Flutter project (where `pubspec.yaml` lives)

---

## License

MIT
