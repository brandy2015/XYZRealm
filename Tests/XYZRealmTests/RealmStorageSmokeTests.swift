import Foundation
import RealmSwift
import XCTest
@testable import XYZRealm

final class MigrationFixtureRow: Object {
    @Persisted(primaryKey: true) var key: String
    @Persisted var text: String
}

final class RealmStorageSmokeTests: XCTestCase {
    @MainActor func testIsolatedDatabaseWriteAndReadOnlyReopen() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let url = root.appendingPathComponent("fixture.realm")
        let writable = Realm.Configuration(fileURL: url, schemaVersion: 3, objectTypes: [MigrationFixtureRow.self])
        try autoreleasepool {
            let store = try Realm(configuration: writable)
            try store.write {
                let item = MigrationFixtureRow()
                item.key = "fixture"
                item.text = "SPM"
                store.add(item)
            }
        }
        var readOnly = writable
        readOnly.readOnly = true
        let reopened = try Realm(configuration: readOnly)
        XCTAssertEqual(reopened.object(ofType: MigrationFixtureRow.self, forPrimaryKey: "fixture")?.text, "SPM")
        XCTAssertEqual(try schemaVersionAtURL(url), 3)
    }
}
