import WidgetKit
import SwiftUI

struct AyahEntry: TimelineEntry {
    let date: Date
    let surahId: Int
    let surahName: String
    let ayahNumber: Int
    let arabicText: String
    let mealText: String
    let glassOpacity: Double
    let showArabic: Bool
    let lockShowArabic: Bool
}

struct AyahProvider: TimelineProvider {
    private let suiteName = "group.com.kuranisiginda.shared"

    func placeholder(in context: Context) -> AyahEntry {
        AyahEntry(
            date: Date(),
            surahId: 103,
            surahName: "Asr",
            ayahNumber: 3,
            arabicText: "إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ",
            mealText: "Ancak iman edip salih ameller işleyenler, birbirlerine hakkı ve sabrı tavsiye edenler hariç.",
            glassOpacity: 0.14,
            showArabic: true,
            lockShowArabic: false
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (AyahEntry) -> Void) {
        completion(loadEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<AyahEntry>) -> Void) {
        let entry = loadEntry()
        let nextRefresh = Calendar.current.date(byAdding: .hour, value: 4, to: Date()) ?? Date()
        completion(Timeline(entries: [entry], policy: .after(nextRefresh)))
    }

    private func loadEntry() -> AyahEntry {
        let ud = UserDefaults(suiteName: suiteName)
        return AyahEntry(
            date: Date(),
            surahId: ud?.integer(forKey: "surah_id") ?? 103,
            surahName: ud?.string(forKey: "surah_name") ?? "Asr",
            ayahNumber: ud?.integer(forKey: "ayah_number") ?? 3,
            arabicText: ud?.string(forKey: "arabic_text") ?? "إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ",
            mealText: ud?.string(forKey: "meal_text") ?? "Ancak iman edip salih ameller işleyenler, birbirlerine hakkı ve sabrı tavsiye edenler hariç.",
            glassOpacity: ud?.double(forKey: "glass_opacity") ?? 0.14,
            showArabic: ud?.object(forKey: "show_arabic") as? Bool ?? true,
            lockShowArabic: ud?.object(forKey: "lock_show_arabic") as? Bool ?? false
        )
    }
}

struct KuranIsigindaWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: AyahEntry

    var body: some View {
        Group {
            switch family {
            case .accessoryInline:
                // Kilit Ekranı ince tek satırlık şeffaf şerit (sadece Kur'an ayeti)
                Label {
                    Text(entry.lockShowArabic ? entry.arabicText : "\(entry.mealText) · \(entry.surahName) \(entry.ayahNumber)")
                        .lineLimit(1)
                } icon: {
                    Image(systemName: "book.closed")
                }

            case .systemSmall:
                VStack(alignment: .leading, spacing: 6) {
                    Text("\(entry.surahName) · \(entry.ayahNumber)")
                        .font(.caption2.bold())
                        .opacity(0.85)
                    Text(entry.mealText)
                        .font(.caption)
                        .lineLimit(5)
                }
                .foregroundStyle(.white)
                .shadow(color: .black.opacity(0.45), radius: 4, y: 1)

            default:
                // systemMedium (4x2) & systemLarge (4x4) — şeffaf buzlu cam görünümü
                VStack(alignment: .trailing, spacing: 8) {
                    HStack {
                        Text("Günün Ayeti · \(entry.surahName) \(entry.ayahNumber)")
                            .font(.caption2.bold())
                            .opacity(0.85)
                        Spacer()
                        Text("Sadece Ayet")
                            .font(.system(size: 9, weight: .semibold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(.white.opacity(0.15), in: Capsule())
                    }
                    if entry.showArabic {
                        Text(entry.arabicText)
                            .font(.title3)
                            .multilineTextAlignment(.trailing)
                            .foregroundStyle(Color(red: 0.99, green: 0.90, blue: 0.65))
                    }
                    Text(entry.mealText)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .lineLimit(family == .systemLarge ? 6 : 3)
                }
                .foregroundStyle(.white)
                .shadow(color: .black.opacity(0.45), radius: 4, y: 1)
            }
        }
        .widgetURL(URL(string: "kuranisiginda://ayah/\(entry.surahId)/\(entry.ayahNumber)"))
        .containerBackground(for: .widget) {
            Color.white.opacity(entry.glassOpacity)
        }
    }
}

@main
struct KuranIsigindaWidget: Widget {
    let kind: String = "KuranIsigindaWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: AyahProvider()) { entry in
            KuranIsigindaWidgetView(entry: entry)
        }
        .configurationDisplayName("Kur'an Işığında")
        .description("Ana ekran ve kilit ekranında yalnızca doğrulanmış Kur'an ayetleri.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .accessoryInline])
    }
}
