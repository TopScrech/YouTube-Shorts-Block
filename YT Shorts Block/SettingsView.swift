import ScrechKit

struct SettingsView: View {
    var body: some View {
        Group {
#if os(macOS)
            if #available(macOS 13, *) {
                Form {
                    SettingsContentView()
                }
                .formStyle(.grouped)
            } else {
                List {
                    SettingsContentView()
                }
            }
#else
            List {
                SettingsContentView()
            }
#endif
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    SettingsView()
}
