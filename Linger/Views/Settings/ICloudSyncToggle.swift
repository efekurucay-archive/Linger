import SwiftUI

struct ICloudSyncToggle: View {
    @AppStorage("icloudSyncEnabled") private var icloudSyncEnabled = false

    var body: some View {
        Toggle("", isOn: $icloudSyncEnabled)
            .labelsHidden()
            .tint(Color.accent)
    }
}
