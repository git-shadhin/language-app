
import SwiftUI

struct ContentView: View {
    @AppStorage("selectedLangCode") private var selectedLangCode = "en"
    @State private var showPicker = false
    @State private var selectedLang: LangTag? = LanguageCatalog.first(where: { $0.code == "en" })

    var body: some View {
        VStack(spacing: 24) {
            Text("Translation Language")
                .font(.largeTitle.bold())

            if let lang = selectedLang {
                VStack(spacing: 8) {
                    Text(lang.name).font(.title2)
                    HStack(spacing: 8) {
                        Label(lang.region.rawValue, systemImage: "globe.asia.australia")
                        if let itc = ITCByLangCode[lang.code] {
                            TagPill(text: "ITC \(itc)")
                        }
                    }.font(.footnote).foregroundStyle(.secondary)
                }
            }

            Button {
                showPicker = true
            } label: {
                Text("Change Language")
                    .padding(.vertical, 12).padding(.horizontal, 18)
                    .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 12))
                    .foregroundStyle(.white)
            }

            Spacer()
            Text("Use the code to configure Google Input Tools transliteration.\nSelected: \(selectedLang?.code ?? "-")")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
        .sheet(isPresented: $showPicker, onDismiss: persistSelection) {
            LanguagePickerView(selected: $selectedLang)
        }
        .onAppear {
            if let found = (AllInputToolsLanguages + LanguageCatalog).first(where: { $0.code == selectedLangCode }) {
                selectedLang = found
            }
        }
    }

    private func persistSelection() {
        if let code = selectedLang?.code {
            selectedLangCode = code
        }
    }
}
