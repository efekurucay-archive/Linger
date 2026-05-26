import SwiftUI
import SwiftData

enum HomeDestination: Hashable {
    case settings
    case stats
    case decision(PurchaseIntent)
}

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(
        filter: #Predicate<PurchaseIntent> { $0.decision == nil },
        sort: \PurchaseIntent.decisionDate
    ) private var pendingIntents: [PurchaseIntent]

    @Query private var allIntents: [PurchaseIntent]

    @State private var showingAddSheet = false
    @State private var notificationsDenied = false
    @State private var path: [HomeDestination] = []

    private let coordinator = NavigationCoordinator.shared

    private var savedThisMonth: Double {
        let startOfMonth = Date.startOfCurrentMonth()
        return allIntents
            .filter { $0.decidedAt ?? .distantPast >= startOfMonth }
            .reduce(0) { $0 + $1.savedAmount }
    }

    private var currencyCode: String {
        allIntents.first?.currencyCode ?? Double.defaultCurrencyCode
    }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack(alignment: .bottomTrailing) {
                mainContent
                fab
            }
            .background(Color.backgroundPrimary)
            .navigationTitle(Text("home_title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        path.append(.settings)
                    } label: {
                        Image(systemName: "gearshape")
                            .font(.body)
                            .fontWeight(.medium)
                            .foregroundStyle(Color.textSecondary)
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddIntentSheet()
            }
            .navigationDestination(for: HomeDestination.self) { destination in
                switch destination {
                case .settings:
                    SettingsView()
                case .stats:
                    StatsView()
                case .decision(let intent):
                    DecisionView(intent: intent)
                }
            }
            .task {
                await checkNotificationStatus()
                expireOldIntents()
            }
            .onChange(of: coordinator.pendingIntentID) {
                handleDeepLink()
            }
            .onAppear {
                handleDeepLink()
            }
        }
    }

    private var mainContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HeaderView(savedAmount: savedThisMonth, currencyCode: currencyCode) {
                    path.append(.stats)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.top, Spacing.md)

                if notificationsDenied {
                    notificationBanner
                        .padding(.horizontal, Spacing.lg)
                        .padding(.bottom, Spacing.md)
                }

                Rectangle()
                    .fill(Color.divider)
                    .frame(height: 0.5)
                    .padding(.horizontal, Spacing.lg)

                if pendingIntents.isEmpty {
                    EmptyStateView()
                        .frame(minHeight: 300)
                } else {
                    intentList
                }
            }
        }
        .refreshable {
            await checkNotificationStatus()
            expireOldIntents()
        }
    }

    private var intentList: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("home_pending_section")
                .font(.caption)
                .foregroundStyle(Color.textTertiary)
                .textCase(.uppercase)
                .padding(.horizontal, Spacing.lg)
                .padding(.top, Spacing.md)

            ForEach(pendingIntents) { intent in
                Button {
                    path.append(.decision(intent))
                } label: {
                    IntentRowView(intent: intent)
                }
                .buttonStyle(.plain)
                .contextMenu {
                    Button(role: .destructive) {
                        deleteIntent(intent)
                    } label: {
                        Label(String(localized: "action_delete"), systemImage: "trash")
                    }
                }
                .padding(.horizontal, Spacing.lg)
            }

            Spacer().frame(height: 80)
        }
    }

    private var fab: some View {
        Button {
            HapticsService.light()
            showingAddSheet = true
        } label: {
            Image(systemName: "plus")
                .font(.title2)
                .fontWeight(.medium)
                .foregroundStyle(.white)
                .frame(width: 56, height: 56)
                .background(Color.accent)
                .clipShape(Circle())
        }
        .accessibilityLabel(Text("add_submit"))
        .padding(.trailing, Spacing.lg)
        .padding(.bottom, Spacing.lg)
    }

    private var notificationBanner: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: "bell.slash")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            Text("home_notifications_disabled")
                .font(.subheadline)
                .foregroundStyle(Color.textSecondary)

            Spacer()

            Button {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            } label: {
                Text("home_notifications_open_settings")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(Color.accent)
            }
        }
        .padding(Spacing.md)
        .background(Color.backgroundSecondary)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func checkNotificationStatus() async {
        let status = await NotificationService.permissionStatus()
        notificationsDenied = status == .denied
    }

    private func deleteIntent(_ intent: PurchaseIntent) {
        NotificationService.cancelReminder(for: intent.id)
        modelContext.delete(intent)
    }

    private func expireOldIntents() {
        let sevenDaysAgo = Date().addingTimeInterval(-7 * 24 * 3600)
        for intent in pendingIntents where intent.decisionDate < sevenDaysAgo {
            intent.markDecision(.expired)
        }
    }

    private func handleDeepLink() {
        guard let intentID = coordinator.pendingIntentID else { return }
        coordinator.pendingIntentID = nil

        if let intent = pendingIntents.first(where: { $0.id == intentID }) {
            path.append(.decision(intent))
        }
    }
}
