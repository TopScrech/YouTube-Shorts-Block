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
        Button("Privacy Policy", systemImage: "doc.text") {
#if os(macOS)
            openURL(url)
#else
            safariCover = true
#endif
        }
#if os(macOS)
        .buttonStyle(.plain)
#else
        .foregroundStyle(.foreground)
        .safariCover($safariCover, url: url)
#endif
    }
}

#Preview {
    List {
        PrivacyPolicyButton()
    }
}
