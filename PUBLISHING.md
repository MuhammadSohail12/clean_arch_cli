# Publishing to pub.dev

Follow these steps exactly before and during publish.

---

## 1. Update pubspec.yaml

Replace all placeholder URLs with your real GitHub repo:

```yaml
homepage: https://github.com/YOUR_USERNAME/clean_arch_cli
repository: https://github.com/YOUR_USERNAME/clean_arch_cli
issue_tracker: https://github.com/YOUR_USERNAME/clean_arch_cli/issues
```

---

## 2. Install dependencies

```bash
dart pub get
```

---

## 3. Run static analysis (must be zero issues)

```bash
dart analyze
```

Fix every warning. pub.dev scores you on this.

---

## 4. Run formatter

```bash
dart format .
```

---

## 5. Run tests

```bash
dart test
```

All tests must pass.

---

## 6. Dry run publish (catches issues before real upload)

```bash
dart pub publish --dry-run
```

Check the output carefully. Common issues:
- Missing LICENSE file
- README too short
- Files accidentally excluded by `.gitignore`

---

## 7. Publish

```bash
dart pub publish
```

You'll be prompted to authenticate with your Google account (pub.dev uses OAuth).

---

## pub.dev scoring checklist

pub.dev gives packages a score out of 160 points across three categories:

| Category | Points | How to maximize |
|---|---|---|
| Likes | 0–130 | Good README, useful package, community adoption |
| Pub points | 0–130 | Pass analysis, have example/, have docs, valid pubspec |
| Popularity | 0–100% | Downloads and usage over time |

**To maximize pub points specifically:**
- ✅ Valid `pubspec.yaml` with `description`, `homepage`, `repository`
- ✅ `LICENSE` file present
- ✅ `CHANGELOG.md` present and follows Keep a Changelog format
- ✅ `example/` directory with at least one Dart file
- ✅ `dart analyze` with zero issues
- ✅ `dart format` applied
- ✅ SDK constraint set (e.g. `>=3.0.0 <4.0.0`)
- ✅ Dependencies are not overly constrained

---

## After publishing

Activate your own package globally to test it end-to-end:

```bash
dart pub global activate clean_arch_cli

# Create a test Flutter project
flutter create test_app
cd test_app

# Run your tool
clean_arch create --feature auth --bloc
```

Verify the full folder structure was generated correctly.

---

## Versioning

Follow semantic versioning: `MAJOR.MINOR.PATCH`

- `PATCH` — bug fixes, no API changes
- `MINOR` — new features, backward compatible
- `MAJOR` — breaking changes
