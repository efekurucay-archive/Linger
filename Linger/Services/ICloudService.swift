import Foundation
import SwiftData

struct ICloudService {
    static let appGroupID = "group.com.efekurucay.linger"

    static var isSyncEnabled: Bool {
        UserDefaults.standard.bool(forKey: "icloudSyncEnabled")
    }

    static func makeModelContainer(syncEnabled: Bool) throws -> ModelContainer {
        let schema = Schema([PurchaseIntent.self])
        let url = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroupID)?
            .appending(path: "Linger.store")

        let config: ModelConfiguration
        if let url {
            config = ModelConfiguration(
                schema: schema,
                url: url,
                cloudKitDatabase: syncEnabled ? .automatic : .none
            )
        } else {
            config = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false,
                cloudKitDatabase: syncEnabled ? .automatic : .none
            )
        }

        return try ModelContainer(for: schema, configurations: [config])
    }

    static func makeWidgetContainer() throws -> ModelContainer {
        let schema = Schema([PurchaseIntent.self])
        let url = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroupID)?
            .appending(path: "Linger.store")

        let config: ModelConfiguration
        if let url {
            config = ModelConfiguration(schema: schema, url: url, cloudKitDatabase: .none)
        } else {
            config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false, cloudKitDatabase: .none)
        }

        return try ModelContainer(for: schema, configurations: [config])
    }
}
