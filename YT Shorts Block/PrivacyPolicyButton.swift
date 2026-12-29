import ScrechKit

#if canImport(SafariCover)
import SafariCover
#endif

struct PrivacyPolicyButton: View {
#if os(macOS)
    @Environment(\.openURL) private var openURL
#else
    @State private var safariCover = false
#endif
    
    private let url = URL(string: "https://topscrech.dev/privacy.pdf")!
    
    var body: some View {
        Button(action: openPolicy) {
            SettingsRowView("Privacy Policy") {
                Image(systemName: "doc.text")
                    .title3()
                    .foregroundStyle(.tint)
            }
        }
        .buttonStyle(.plain)
#if !os(macOS)
        .safariCover($safariCover, url: url)
#endif
    }
    
    private func openPolicy() {
#if os(macOS)
        openURL(url)
#else
        safariCover = true
#endif
    }
}

#Preview {
    List {
        PrivacyPolicyButton()
    }
}
