import Foundation

/// App configuration sourced from environment variables with sane defaults.
/// Set these before launching or pass them via the shell:
///   PORT=9090 DB_NAME=myapp DB_USER=root swift run
enum Config {
    static let port   = env("PORT").flatMap(Int.init) ?? 9191
    static let dbHost = env("DB_HOST")      ?? "127.0.0.1"
    static let dbName = env("DB_NAME")      ?? "perfect_template"
    static let dbUser = env("DB_USER")      ?? "root"
    static let dbPass = env("DB_PASS")      ?? ""

    private static func env(_ key: String) -> String? {
        ProcessInfo.processInfo.environment[key]
    }
}
