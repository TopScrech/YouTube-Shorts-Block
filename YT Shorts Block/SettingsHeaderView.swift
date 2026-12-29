import ScrechKit

struct SettingsHeaderView: View {
    private let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(.largeIcon)
                .resizable()
                .scaledToFit()
                .frame(64)
                .clipShape(.rect(cornerRadius: 14))
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Focus mode for YT")
                    .title2()
                
                if let version {
                    Text(verbatim: version)
                        .secondary()
                }
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}
