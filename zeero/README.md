# Zeero Judge0 Runtime

This repo is the Zeero-owned Judge0 runtime. It is based on Judge0 Extra CE and adds the required Zeero language aliases, project-runner entries, and validation tooling.

## Rule of Ownership

- Zeero code engine generates coding questions.
- Zeero code engine owns test-case scoring, attempt persistence, and candidate-facing result shape.
- Judge0 only compiles/runs submitted code in a sandbox and returns execution output.
- Zeero FE should call Zeero code engine, not Judge0 directly.

## Language Registry

Use `zeero/languages.yml` as the public contract between the code engine and this Judge0 runtime. Frontend and engine code should use stable aliases such as `python`, `react`, `android-kotlin`, and `sql-postgresql`, then the code engine maps those aliases to Judge0 language IDs.

## Execution Modes

- `single_file`: send Judge0 `source_code`, `language_id`, and `stdin`.
- `project_zip`: send Judge0 `language_id` and `additional_files` zip. The zip root must contain executable `compile` and `run` scripts.
- `external_project_runner`: keep the alias in the same registry, but route from the code engine to a non-Linux or external runner.

## Supported Requirement Mapping

| Requirement | Alias | Judge0 ID | Mode | Status |
|---|---|---:|---|---|
| PHP | `php` | 68 | single_file | Image validation required |
| Ruby | `ruby` | 72 | single_file | Image validation required |
| Kotlin | `kotlin` | 78 | single_file | Image validation required |
| Swift | `swift` | 83 | single_file | Linux Swift CLI |
| Dart | `dart` | 90 | single_file | Dart SDK added in Dockerfile |
| Flutter | `flutter` | 903 | project_zip | Needs Flutter image/runtime |
| TypeScript | `typescript` | 74 | single_file | Image validation required |
| React.js | `react` | 901 | project_zip | Needs Node/browser test image |
| Angular | `angular` | 902 | project_zip | Needs Node/browser test image |
| Android Java | `android-java` | 904 | project_zip | Needs Android SDK image |
| Android Kotlin | `android-kotlin` | 904 | project_zip | Needs Android SDK image |
| iOS Swift | `ios-swift` | 905 | external_project_runner | Needs macOS runner |
| Frappe Framework | `frappe` | 906 | project_zip | Needs Frappe image |
| SQL MySQL | `sql-mysql` | 907 | project_zip | Needs DB-backed runner |
| SQL PostgreSQL | `sql-postgresql` | 908 | project_zip | Needs DB-backed runner |
| SQL Server | `sql-server` | 909 | external_project_runner | Needs SQL Server runner |
| Java | `java` | 4 | single_file | Ready |
| JavaScript Node.js | `javascript` | 63 | single_file | Image validation required |
| Python | `python` | 71 | single_file | Image validation required |
| C | `c` | 1 | single_file | Ready |
| C++ | `cpp` | 2 | single_file | Ready |
| C# .NET | `csharp` | 21 | single_file | Ready |
| Go | `go` | 60 | single_file | Image validation required |
| Rust | `rust` | 73 | single_file | Image validation required |

## Project Runner Packaging

For `project_zip`, the code engine should create a zip containing:

- candidate/project files
- generated visible/hidden tests
- root `compile` script
- root `run` script

Template scripts live under `zeero/project-runners/*`. The code engine can copy and customize these scripts before zipping.

## Validation

Run:

```bash
ruby zeero/scripts/validate_language_registry.rb
ruby -c db/languages/active.rb
```

Full runtime validation still requires building the Docker image and creating real Judge0 submissions for each alias.

## Next Code Engine Work

Add these pieces in `Zeero-Pro-Question-Generation-Engine`:

- `Judge0Client`
- language alias endpoint backed by `zeero/languages.yml`
- `/run` for visible sample tests
- `/submit` for hidden + visible test scoring
- attempt persistence
- coding-question schema fields for `supportedLanguages`, `starterCode`, `execution`, and visible/hidden `testCases`
