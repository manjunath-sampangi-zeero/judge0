@languages ||= []
@languages +=
[
  {
    id: 1,
    name: "C (Clang 10.0.1)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/bin/clang-10 %s main.c",
    run_cmd: "./a.out %s"
  },
  {
    id: 2,
    name: "C++ (Clang 10.0.1)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/clang++-10 %s main.cpp",
    run_cmd: "./a.out %s"
  },
  {
    id: 3,
    name: "C3 (latest)",
    is_archived: false,
    source_file: "main.c3",
    compile_cmd: "/usr/local/c3/c3c %s compile main.c3; /usr/bin/clang-10 main.o",
    run_cmd: "./a.out %s"
  },
  {
    id: 4,
    name: "Java (OpenJDK 14.0.1)",
    is_archived: false,
    source_file: "Main.java",
    compile_cmd: "/usr/local/openjdk14/bin/javac %s Main.java",
    run_cmd: "/usr/local/openjdk14/bin/java Main %s"
  },
  {
    id: 5,
    name: "Java Test (OpenJDK 14.0.1, JUnit Platform Console Standalone 1.6.2)",
    is_archived: false,
    source_file: "MainTest.java",
    compile_cmd: "/usr/local/openjdk14/bin/javac -cp /usr/local/junit-platform-console-standalone-1.6.2/launcher.jar %s MainTest.java",
    run_cmd: "/usr/local/openjdk14/bin/java -jar /usr/local/junit-platform-console-standalone-1.6.2/launcher.jar --disable-ansi-colors --disable-banner -cp . -c MainTest %s"
  },
  {
    id: 6,
    name: "MPI (OpenRTE 3.1.3) with C (GCC 8.4.0)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/bin/mpicc %s main.c",
    run_cmd: "/usr/bin/mpiexec --allow-run-as-root --oversubscribe %s ./a.out"
  },
  {
    id: 7,
    name: "MPI (OpenRTE 3.1.3) with C++ (GCC 8.4.0)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/mpicxx %s main.cpp",
    run_cmd: "/usr/bin/mpiexec --allow-run-as-root --oversubscribe %s ./a.out"
  },
  {
    id: 8,
    name: "MPI (OpenRTE 3.1.3) with Python (3.7.7)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/bin/mpiexec --allow-run-as-root --oversubscribe %s /usr/bin/python3 script.py"
  },
  {
    id: 9,
    name: "Nim (stable)",
    is_archived: false,
    source_file: "main.nim",
    compile_cmd: "/usr/local/nim/bin/nim compile --nimcache:.cache/nim %s main.nim",
    run_cmd: "./main %s"
  },
  {
    id: 10,
    name: "Python for ML (3.7.7)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/bin/python3 script.py %s"
  },
  {
    id: 11,
    name: "Bosque (latest)",
    is_archived: false,
    source_file: "main.bsq",
    compile_cmd: "/usr/bin/node /usr/local/BosqueLanguage/impl/bin/runtimes/exegen/exegen.js -c g++-10 %s main.bsq",
    run_cmd:"./a.out %s"
  },
  {
    id: 12,
    name: "C++ Test (GCC 8.4.0, Google Test 1.8.1)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/g++ %s main.cpp -lgtest -lgtest_main -lpthread",
    run_cmd: "GTEST_COLOR=no ./a.out %s"
  },
  {
    id: 13,
    name: "C (Clang 9.0.1)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/bin/clang-9 %s main.c",
    run_cmd: "./a.out %s"
  },
  {
    id: 14,
    name: "C++ (Clang 9.0.1)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/clang++-9 %s main.cpp",
    run_cmd: "./a.out %s"
  },
  {
    id: 15,
    name: "C++ Test (Clang 10.0.1, Google Test 1.8.1)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/clang++-10 %s main.cpp -lgtest -lgtest_main -lpthread",
    run_cmd: "GTEST_COLOR=no ./a.out %s"
  },
  {
    id: 20,
    name: "Visual Basic.Net (vbnc 0.0.0.5943)",
    is_archived: false,
    source_file: "Main.vb",
    compile_cmd: "/usr/bin/vbnc %s Main.vb",
    run_cmd: "/usr/bin/mono Main.exe %s"
  },
  {
    id: 89,
    name: "Multi-file program",
    is_archived: false,
  },
  {
    id: 21,
    name: "C# (.NET Core SDK 3.1.406)",
    is_archived: false,
    source_file: "Main.cs",
    compile_cmd: "cp /files/c#-dotnet/* . && mkdir -p ~/.dotnet && touch ~/.dotnet/3.1.406.dotnetFirstUseSentinel && /usr/bin/dotnet build %s Main.csproj",
    run_cmd: "/usr/bin/dotnet run --no-build Main.csproj %s"
  },
  {
    id: 22,
    name: "C# (Mono 6.12.0.122)",
    is_archived: false,
    source_file: "Main.cs",
    compile_cmd: "/usr/bin/mcs %s Main.cs",
    run_cmd: "/usr/bin/mono Main.exe %s"
  },
  {
    id: 23,
    name: "C# Test (.NET Core SDK 3.1.406, NUnit 3.12.0)",
    is_archived: false,
    source_file: "Test.cs",
    compile_cmd: "cp /files/nunit/* . && mkdir -p ~/.dotnet && touch ~/.dotnet/3.1.406.dotnetFirstUseSentinel && dotnet restore --source /NuGet/packages && dotnet build --no-restore %s Test.csproj",
    run_cmd: "/usr/bin/dotnet test --no-build Test.csproj %s"
  },
  {
    id: 24,
    name: "F# (.NET Core SDK 3.1.406)",
    is_archived: false,
    source_file: "script.fsx",
    run_cmd: "mkdir -p ~/.dotnet && touch ~/.dotnet/3.1.406.dotnetFirstUseSentinel && /usr/bin/dotnet fsi script.fsx %s"
  },
  {
    id: 60,
    name: "Go (1.13.5)",
    is_archived: false,
    source_file: "main.go",
    compile_cmd: "GOCACHE=/tmp/.cache/go-build /usr/local/go-1.13.5/bin/go build %s main.go",
    run_cmd: "./main %s"
  },
  {
    id: 63,
    name: "JavaScript (Node.js 12.14.0)",
    is_archived: false,
    source_file: "script.js",
    run_cmd: "/usr/local/node-12.14.0/bin/node script.js %s"
  },
  {
    id: 68,
    name: "PHP (7.4.1)",
    is_archived: false,
    source_file: "script.php",
    run_cmd: "/usr/local/php-7.4.1/bin/php script.php %s"
  },
  {
    id: 71,
    name: "Python (3.8.1)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/local/python-3.8.1/bin/python3 script.py %s"
  },
  {
    id: 72,
    name: "Ruby (2.7.0)",
    is_archived: false,
    source_file: "script.rb",
    run_cmd: "/usr/local/ruby-2.7.0/bin/ruby script.rb %s"
  },
  {
    id: 73,
    name: "Rust (1.40.0)",
    is_archived: false,
    source_file: "main.rs",
    compile_cmd: "/usr/local/rust-1.40.0/bin/rustc %s main.rs",
    run_cmd: "./main %s"
  },
  {
    id: 74,
    name: "TypeScript (3.7.4)",
    is_archived: false,
    source_file: "script.ts",
    compile_cmd: "/usr/bin/tsc %s script.ts",
    run_cmd: "/usr/local/node-12.14.0/bin/node script.js %s"
  },
  {
    id: 78,
    name: "Kotlin (1.3.70)",
    is_archived: false,
    source_file: "Main.kt",
    compile_cmd: "/usr/local/kotlin-1.3.70/bin/kotlinc %s Main.kt",
    run_cmd: "/usr/local/kotlin-1.3.70/bin/kotlin MainKt %s"
  },
  {
    id: 82,
    name: "SQL (SQLite 3.27.2)",
    is_archived: false,
    source_file: "script.sql",
    run_cmd: "/bin/cat script.sql | /usr/bin/sqlite3 db.sqlite"
  },
  {
    id: 83,
    name: "Swift (5.2.3)",
    is_archived: false,
    source_file: "Main.swift",
    compile_cmd: "/usr/local/swift-5.2.3/bin/swiftc %s Main.swift",
    run_cmd: "./Main %s"
  },
  {
    id: 90,
    name: "Dart (Zeero)",
    is_archived: false,
    source_file: "main.dart",
    run_cmd: "/usr/local/dart-sdk/bin/dart main.dart %s"
  },
  {
    id: 901,
    name: "React.js Project (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 902,
    name: "Angular Project (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 903,
    name: "Flutter Project (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 904,
    name: "Android Project (Java/Kotlin) (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 905,
    name: "iOS Swift Project (External macOS Runner) (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 906,
    name: "Frappe Framework Project (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 907,
    name: "SQL (MySQL) (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 908,
    name: "SQL (PostgreSQL) (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
  {
    id: 909,
    name: "SQL Server (Zeero)",
    is_archived: false,
    source_file: "project.zip",
    is_project: true
  },
]
