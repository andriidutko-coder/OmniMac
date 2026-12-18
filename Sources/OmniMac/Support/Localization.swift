import AppKit
import Foundation

/// Interface language. The app relaunches after changing this preference.
enum AppLanguage: String, CaseIterable {
    case automatic = "auto"
    case spanish = "es"
    case english = "en"
    case ukrainian = "uk"

    var title: String {
        switch self {
        case .automatic: L("Automático (el del Mac)", "Automatic (Mac language)")
        case .spanish: "Español"
        case .english: "English"
        case .ukrainian: "Українська"
        }
    }
}

enum Localization {
    static let key = "app.language"
    static let reopenSettingsKey = "app.reopenSettingsAfterRelaunch"

    static var preference: AppLanguage {
        AppLanguage(rawValue: UserDefaults.standard.string(forKey: key) ?? "") ?? .automatic
    }

    static func setPreference(_ language: AppLanguage) {
        guard language != preference else { return }
        UserDefaults.standard.set(language.rawValue, forKey: key)
        UserDefaults.standard.set(true, forKey: reopenSettingsKey)
        relaunch()
    }

    private static var requestedLanguage: String {
        if let forced = ProcessInfo.processInfo.environment["OMNIMAC_LANG"] {
            return forced.lowercased()
        }
        let args = CommandLine.arguments
        if let i = args.firstIndex(of: "--lang"), i + 1 < args.count {
            return args[i + 1].lowercased()
        }
        switch preference {
        case .spanish: return "es"
        case .english: return "en"
        case .ukrainian: return "uk"
        case .automatic: return (Locale.preferredLanguages.first ?? "en").lowercased()
        }
    }

    static var isSpanish: Bool { requestedLanguage.hasPrefix("es") }
    static var isUkrainian: Bool { requestedLanguage.hasPrefix("uk") }
    static var code: String { isSpanish ? "es" : (isUkrainian ? "uk" : "en") }

    static func relaunch() {
        AppRelauncher.relaunch()
    }
}

/// Ukrainian translations for the shared interface strings.
/// Unknown entries deliberately fall back to English rather than showing Spanish.
private let ukrainianTranslations: [String: String] = [
    "Home": "Головна",
    "Keep awake": "Не давати Mac засинати",
    "⌘Tab by windows": "Перемикання між вікнами",
    "Dynamic notch": "Динамічний виріз",
    "Window shortcuts": "Комбінації вікон",
    "Clipboard": "Буфер обміну",
    "Tools": "Інструменти",
    "Sound": "Звук",
    "Performance": "Продуктивність",
    "Menu bar": "Рядок меню",
    "Command bar": "Панель команд",
    "App cleaner": "Очищення програм",
    "Drag to reorder": "Перетягніть, щоб змінити порядок",
    "Move up": "Перемістити вгору",
    "Move down": "Перемістити вниз",
    "Accessibility permission missing": "Немає дозволу на універсальний доступ",
    "Screen Recording permission missing": "Немає дозволу на запис екрана",
    "Grant permission…": "Надати дозвіл…",
    "Version": "Версія",
    "Modules": "Модулі",
    "Language": "Мова",
    "Follows the Mac's language by default. Changing it relaunches OmniMac.": "За замовчуванням використовується мова Mac. Після зміни OmniMac перезапуститься.",
    "Open OmniMac at login": "Відкривати OmniMac під час входу",
    "Check for updates automatically": "Автоматично перевіряти оновлення",
    "Updates": "Оновлення",
    "Check now": "Перевірити зараз",
    "Relaunch OmniMac": "Перезапустити OmniMac",
    "Relaunch": "Перезапустити",
    "Disk space": "Місце на диску",
    "Clean now": "Очистити зараз",
    "Clean the cache automatically": "Автоматично очищати кеш",
    "Storage": "Сховище",
    "Support the project": "Підтримати проєкт",
    "No limit": "Без обмежень",
    "Got it": "Зрозуміло",
    "Session": "Сеанс",
    "Active · no limit": "Активно · без обмежень",
    "Turn off": "Вимкнути",
    "Start": "Почати",
    "Timer": "Таймер",
    "Until a specific time": "До певного часу",
    "Turn on": "Увімкнути",
    "Keep the display on too": "Також не вимикати дисплей",
    "Stay awake with the lid closed": "Не засинати із закритою кришкою",
    "Time left in the menu bar": "Залишок часу в рядку меню",
    "Notify when the session ends": "Сповістити про завершення сеансу",
    "Options": "Параметри",
    "While the charger is connected": "Коли під'єднано зарядний пристрій",
    "While an external display is connected": "Коли під'єднано зовнішній дисплей",
    "Turn on automatically": "Вмикати автоматично",
    "Live thumbnails": "Мініатюри в реальному часі",
    "Also with ⌥Tab": "Також за допомогою ⌥Tab",
    "Include minimized windows": "Додавати згорнуті вікна",
    "How to use it": "Як користуватися",
    "Opening": "Відкриття",
    "Delay before opening": "Затримка перед відкриттям",
    "Haptic on open": "Вібровідгук під час відкриття",
    "Intensity": "Інтенсивність",
    "Minimal": "Мінімальна",
    "Soft": "Легка",
    "Tabs": "Вкладки",
    "Header buttons": "Кнопки заголовка",
    "Battery": "Акумулятор",
    "Music": "Музика",
    "Music app": "Музичний застосунок",
    "Not set": "Не вибрано",
    "Where notices appear": "Де показувати сповіщення",
    "Notices": "Сповіщення",
    "Try it": "Спробувати",
    "Show a notice": "Показати сповіщення",
    "Work": "Робота",
    "Break": "Перерва",
    "Long break": "Довга перерва",
    "Long break every": "Довга перерва кожні",
    "Quick times": "Швидкі інтервали",
    "Downloads": "Завантаження",
    "Shortcuts": "Комбінації клавіш",
    "What it finds": "Що знаходить",
    "Pause": "Призупинити",
    "Resume": "Продовжити",
    "Stop the timer": "Зупинити таймер",
    "Clipboard history…": "Історія буфера обміну…",
    "Pause the clipboard history": "Призупинити історію буфера обміну",
    "What's new…": "Що нового…",
    "Check for updates…": "Перевірити оновлення…",
    "Settings…": "Параметри…",
    "Quit OmniMac": "Вийти з OmniMac",
    "Capture an area…": "Захопити ділянку екрана…",
    "Scrolling capture…": "Захоплення з прокручуванням…",
    "Copy text from the screen…": "Скопіювати текст з екрана…",
    "Mute the microphone": "Вимкнути мікрофон",
    "Lock the keyboard for 30 s (to clean it)": "Заблокувати клавіатуру на 30 с (для очищення)",
    "Hide desktop icons": "Приховати іконки робочого столу",
    "Mute the output": "Вимкнути звук на виході",
    "Window layouts": "Розташування вікон",
    "Undo the last layout   ⌃⌥ 0": "Скасувати останнє розташування   ⌃⌥ 0",
    "Save the current layout…": "Зберегти поточне розташування…",
    "Save": "Зберегти",
    "Cancel": "Скасувати",
    "Work, Monitor, Presentation…": "Робота, Монітор, Презентація…",
    "No tabs enabled": "Немає активних вкладок",
    "Enable them in Settings › Dynamic notch": "Увімкніть їх у Параметри › Динамічний виріз",
    "Show or hide the icons": "Показати або приховати іконки",
    "Menu bar settings…": "Параметри рядка меню…",
    "Show hidden icons": "Показати приховані іконки",
    "Hide the icons": "Приховати іконки",
    "Charging": "Заряджається",
    "Plugged in": "Під'єднано до живлення",
    "Plugged in, not charging": "Під'єднано, не заряджається",
    "On battery": "Працює від акумулятора",
    "Fair": "Задовільний",
    "Poor": "Поганий",
    "Service recommended": "Рекомендовано перевірити",
    "The CPU has been maxed out for a while": "Процесор тривалий час працює на максимумі",
    "Memory pressure is critical": "Критичний рівень навантаження на пам'ять",
    "Running low on disk": "Закінчується місце на диску",
    "Your Mac is heating up": "Mac перегрівається",
    "Low battery": "Низький заряд акумулятора",
    "You can unplug now": "Тепер можна від'єднати зарядний пристрій",
    "The battery is getting hot": "Акумулятор нагрівається",
    "Countdown and Pomodoro; the time left shows next to the menu-bar icon.": "Зворотний відлік і Pomodoro; залишок часу показується біля іконки в рядку меню.",
    "Artwork, progress and controls for Spotify or Music.": "Обкладинка, прогрес і керування Spotify або Музикою.",
    "Files at hand and an AirDrop zone.": "Швидкий доступ до файлів і зона AirDrop.",
    "Today's events (asks for Calendar permission).": "Сьогоднішні події (потрібен дозвіл на Календар).",
    "Audio output and a different volume for every app.": "Аудіовихід і окрема гучність для кожного застосунку.",
    "CPU, memory and network for the last minute.": "Процесор, пам'ять і мережа за останню хвилину."
]

/// Localized interface text. Existing Spanish and English strings remain unchanged.
@inline(__always) func L(_ spanish: String, _ english: String) -> String {
    if Localization.isSpanish { return spanish }
    if Localization.isUkrainian { return ukrainianTranslations[english] ?? english }
    return english
}

/// Keep the locale-specific spacing convention for percentages.
func percentText(_ value: Int) -> String {
    if Localization.isUkrainian { return "\(value) %" }
    return L("\(value)\u{00A0}%", "\(value)%")
}
