# Contributing

Contributions are welcome. Here's the process:

## Setup

```bash
git clone https://github.com/yourusername/clean_arch_cli
cd clean_arch_cli
dart pub get
```

## Running tests

```bash
dart test
```

## Running locally

```bash
dart run bin/clean_arch.dart create --feature auth --bloc
```

## Adding a new state management option

1. Add a value to the `StateManagement` enum in `project_generator.dart`
2. Add the flag to `create_command.dart` and `feature_command.dart`
3. Add template methods in `feature_templates.dart`
4. Wire it up in `feature_generator.dart` under `_writePresentationLayer`
5. Add tests in `test/generators_test.dart`

## Adding new core layer files

Add a static `String` constant to `CoreTemplates` in `core_templates.dart`, then create and write the file inside `ProjectGenerator._createCoreStructure()`.

## Pull Request checklist

- [ ] Tests added or updated
- [ ] `dart analyze` passes with no issues
- [ ] `dart format .` run before committing
- [ ] `CHANGELOG.md` updated
