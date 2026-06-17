import Foundation
import PerfectNIO

// Set up the database schema on startup. If MySQL is unreachable the server
// still starts — database routes will return errors until a connection is available.
let _ = setupSchema()

let routes = try allRoutes()
print("Serving on http://localhost:\(Config.port)")
try await Server(routes: routes, port: Config.port).run()

// ── Route composition ─────────────────────────────────────────────────────────

func allRoutes() throws -> Routes<HTTPRequest, HTTPOutput> {
    let web = try webRoutes()
    let api = try apiRoutes()
    return try root().dir(web, api)
}
