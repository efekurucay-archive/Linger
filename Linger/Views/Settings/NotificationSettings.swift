import SwiftUI

struct NotificationSettings: View {
    @AppStorage("quietHoursEnabled") private var quietHoursEnabled = false
    @AppStorage("quietHoursStart") private var quietHoursStart = 22
    @AppStorage("quietHoursEnd") private var quietHoursEnd = 8

    var body: some View {
        List {
            Section {
                Toggle(isOn: $quietHoursEnabled) {
                    Text("settings_quiet_hours")
                        .foregroundStyle(Color.textPrimary)
                }
                .tint(Color.accent)

                if quietHoursEnabled {
                    Stepper(value: $quietHoursStart, in: 0...23) {
                        Text(String(format: String(localized: "settings_quiet_start"), quietHoursStart))
                            .foregroundStyle(Color.textPrimary)
                    }

                    Stepper(value: $quietHoursEnd, in: 0...23) {
                        Text(String(format: String(localized: "settings_quiet_end"), quietHoursEnd))
                            .foregroundStyle(Color.textPrimary)
                    }
                }
            } header: {
                Text("settings_quiet_hours_section")
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.backgroundPrimary)
        .navigationTitle(Text("settings_notifications"))
        .navigationBarTitleDisplayMode(.inline)
    }
}
