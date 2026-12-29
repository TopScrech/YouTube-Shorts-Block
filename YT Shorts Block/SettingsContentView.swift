import ScrechKit

struct SettingsContentView: View {
    private let gitHubURL = URL(string: "https://github.com/TopScrech/YouTube-Shorts-Block")!
    
    var body: some View {
        Section {
            SettingsHeaderView()
        }
        
        Section {
            Link(destination: gitHubURL) {
                SettingsRowView("GitHub") {
                    Image(.gitHub)
                        .resizable()
                        .scaledToFit()
                        .clipShape(.circle)
                }
            }
            .buttonStyle(.plain)
        } footer: {
            Text("Bug reports, feature requests & contributions are always welcome!")
                .footnote()
                .secondary()
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        
        Section {
            PrivacyPolicyButton()
        }
    }
}
