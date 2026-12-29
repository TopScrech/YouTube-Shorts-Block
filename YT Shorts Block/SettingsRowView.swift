import ScrechKit

struct SettingsRowView<Icon: View>: View {
    private let title: LocalizedStringKey
    private let icon: Icon
    
    init(_ title: LocalizedStringKey, @ViewBuilder icon: () -> Icon) {
        self.title = title
        self.icon = icon()
    }
    
    var body: some View {
        HStack(spacing: 12) {
            icon
                .frame(24)
                .accessibilityHidden(true)
            
            Text(title)
                .foregroundStyle(.primary)
            
            Spacer()
            
            Image(systemName: "arrow.up.right")
                .footnote()
                .secondary()
                .accessibilityHidden(true)
        }
        .contentShape(.rect)
    }
}
