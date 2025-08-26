
import SwiftUI

struct LanguagePickerView: View {
    @Environment(\.self.dismiss) private var dismiss
    @Binding var selected: LangTag?
    @State private var query = ""

    private var all: [LangTag] {
        let base = Dictionary(uniqueKeysWithValues: LanguageCatalog.map { ($0.code, $0) })
        let merged = AllInputToolsLanguages.reduce(into: base) { dict, item in
            dict[item.code] = item
        }
        return Array(merged.values)
            .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    private var filtered: [LangTag] {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else { return all }
        let q = query.lowercased()
        return all.filter { l in
            l.name.lowercased().contains(q) ||
            l.code.lowercased().contains(q) ||
            l.aliases.contains(where: { $0.lowercased().contains(q) }) ||
            l.region.rawValue.lowercased().contains(q)
        }
    }

    private var sections: [(Region, [LangTag])] {
        Dictionary(grouping: filtered, by: { $0.region })
            .sorted { $0.key.rawValue < $1.key.rawValue }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Search language, code, or region", text: $query)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                }
                ForEach(sections, id: \.00) { region, langs in
                    Section(region.rawValue) {
                        ForEach(langs) { lang in
                            Button {
                                selected = lang
                                dismiss()
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(lang.name)
                                        Text(lang.code)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer(minLength: 12)
                                    if let itc = ITCByLangCode[lang.code] {
                                        TagPill(text: "ITC: \(itc)")
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Choose Language")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}

struct TagPill: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.caption2)
            .padding(.vertical, 3).padding(.horizontal, 6)
            .background(.thinMaterial, in: Capsule())
    }
}
