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
    "Automatic (Mac language)": "Автоматично (мова Mac)",
    "Each module switches on or off here; its options live on its own page in the sidebar.": "Тут можна вмикати й вимикати модулі. Їхні параметри розміщені на відповідних сторінках бічної панелі.",
    "So the modules are always available.": "Так модулі завжди будуть доступні.",
    "Check now for a new version.": "Перевірити, чи доступна нова версія.",
    "The app takes up": "Застосунок займає",
    "Once a day, without you noticing. Everything regenerates when needed.": "Раз на день, непомітно для вас. Усе відновлюється автоматично за потреби.",
    "It's free, with no ads or accounts. If you want to support development, buy me a coffee.": "Застосунок безкоштовний, без реклами та облікових записів. Якщо хочете підтримати розробку, пригостіть мене кавою.",
    "Buy me a coffee": "Пригостити кавою",
    "Your last session didn't stop on your say-so": "Попередній сеанс завершився не за вашою командою",
    "Indefinitely or with a timer.": "Без обмеження часу або за таймером.",
    "If you turn this off, the display may sleep but the Mac stays awake.": "Якщо вимкнути цю опцію, дисплей може згаснути, але Mac не перейде в режим сну.",
    "Close the MacBook and the music keeps playing. Turning it on explains the administrator permission it needs; macOS asks for your password at most once.": "Закрийте MacBook, і музика продовжить грати. Під час увімкнення буде пояснено, навіщо потрібен дозвіл адміністратора. macOS попросить пароль не більше одного разу.",
    "Next to the icon, when the session has a timer.": "Біля іконки, якщо для сеансу встановлено таймер.",
    "A notification when the timer ends or the session stops because of the battery.": "Сповіщення після завершення таймера або зупинки сеансу через низький заряд акумулятора.",
    "Without the charger connected, the session ends so the battery isn't drained.": "Якщо зарядний пристрій не під'єднано, сеанс завершиться, щоб не розряджати акумулятор.",
    "Turns on when you plug it in and off when you unplug it.": "Вмикається після під'єднання зарядного пристрою та вимикається після від'єднання.",
    "Ideal with a monitor: it never sleeps halfway through something.": "Зручно під час роботи з монітором: Mac не засне посеред роботи.",
    "You can also turn it on from the menu-bar icon or from the notch.": "Також можна ввімкнути через іконку в рядку меню або динамічний виріз.",
    "A real preview of every window, like AltTab. Needs Screen Recording.": "Справжній попередній перегляд кожного вікна, як в AltTab. Потрібен дозвіл на запис екрана.",
    "Opens the switcher with ⌥Tab as well as ⌘Tab (confirmed when you release ⌥).": "Відкриває перемикач за ⌥Tab так само, як за ⌘Tab (підтвердження після відпускання ⌥).",
    "They appear last with an orange badge and are restored when chosen.": "Вони з'являються наприкінці з помаранчевою позначкою та відновлюються після вибору.",
    "opens the switcher and moves forward": "відкриває перемикач і переходить уперед",
    "moves backwards": "переходить назад",
    "⌘ + arrows": "⌘ + стрілки",
    "move around the grid": "переміщення сіткою",
    "Type": "Введення",
    "searches by window or app title": "пошук за назвою вікна або застосунку",
    "closes / minimizes the selected window": "закриває / згортає вибране вікно",
    "hides / quits the selected window's app": "приховує / завершує вибраний застосунок",
    "Release ⌘": "Відпустити ⌘",
    "switches to the selected window": "перемикається на вибране вікно",
    "cancels": "скасовує",
    "While this module is on, the native macOS switcher is replaced.": "Коли цей модуль увімкнено, він замінює стандартний перемикач macOS.",
    "How long the mouse must hover (the animation adds ~0.1 s).": "Скільки часу потрібно утримувати вказівник над елементом (анімація додає приблизно 0,1 с).",
    "A tap on the trackpad when it expands.": "Легкий відгук трекпада під час розгортання.",
    "Turns keep-awake on or off with one click.": "Вмикає або вимикає режим без сну одним натисканням.",
    "Opens this window.": "Відкриває це вікно.",
    "Percentage and state; click to open System Settings › Battery.": "Рівень заряду та стан; натисніть, щоб відкрити Системні параметри › Акумулятор.",
    "The one the notch controls and can launch to play even if it's closed.": "Застосунок, яким керує виріз і який він може запустити для відтворення, навіть якщо той закритий.",
    "Title and artist by the notch for a few seconds.": "Назва композиції та виконавець біля вирізу протягом кількох секунд.",
    "“Text copied”, “Microphone muted”, the timer…": "«Текст скопійовано», «Мікрофон вимкнено», таймер…",
    "The charger's watts and the charge level, for a few seconds in the notch.": "Потужність зарядного пристрою та рівень заряду на кілька секунд у вирізі.",
    "This is what notices look like": "Так виглядають сповіщення",
    "With the notch open or hidden (full screen), the notice appears at the bottom.": "Коли виріз відкритий або прихований (повноекранний режим), сповіщення з'являється внизу.",
    "Pomodoros in a row before a long break (0 = never).": "Кількість циклів Pomodoro перед довгою перервою (0 = ніколи).",
    "never": "ніколи",
    "The notch buttons, in minutes, separated by commas (up to 6).": "Кнопки у вирізі, у хвилинах, через кому (до 6 значень).",
    "Press Return in the quick times to save them.": "Натисніть Return у полі швидких інтервалів, щоб зберегти їх.",
    "Animation when AirPods or Beats connect": "Анімація під час під'єднання AirPods або Beats",
    "The notch expands for a moment with the model and each piece's battery, like on iPhone, and folds away by itself.": "Виріз на мить розгортається, показує модель і заряд кожного навушника, як на iPhone, а потім автоматично згортається.",
    "No extra permissions: the app hears about the headphones through CoreAudio as soon as they appear and reads the battery from System Information. Works with all AirPods, AirPods Max and Beats.": "Додаткові дозволи не потрібні: застосунок виявляє навушники через CoreAudio та зчитує заряд із системної інформації. Працює з усіма AirPods, AirPods Max і Beats.",
    "Other": "Інше",
    "Hide in full-screen apps": "Приховувати в повноекранних застосунках",
    "Video, games, presentations… the notch stays out of the way.": "Відео, ігри, презентації… виріз не заважатиме.",
    "Show on Macs without a notch too": "Показувати також на Mac без вирізу",
    "On displays without a notch, a small black island appears at the top centre.": "На дисплеях без вирізу вгорі по центру з'явиться невеликий чорний острівець.",
    "Snap by dragging to the edges": "Прив'язувати вікна перетягуванням до країв",
    "Cycle sizes on repeat": "Перемикати розміри під час повтору",
    "Name, e.g. “Work” or “Monitor”": "Назва, наприклад «Робота» або «Монітор»",
    "Apply": "Застосувати",
    "Update": "Оновити",
    "Delete": "Видалити",
    "Apply automatically when displays change": "Автоматично застосовувати після зміни дисплеїв",
    "Layouts": "Розташування",
    "No shortcut": "Без комбінації",
    "built in": "вбудовано",
    "Not installed": "Не встановлено",
    "Remove from the list": "Вилучити зі списку",
    "What's included": "Що входить",
    "Capture an area": "Захопити ділянку екрана",
    "Scrolling capture": "Захоплення з прокручуванням",
    "Copy text from the screen": "Скопіювати текст з екрана",
    "Copy a colour from the screen": "Скопіювати колір з екрана",
    "Lock the keyboard to clean it": "Заблокувати клавіатуру для очищення",
    "Lock for 30 s": "Заблокувати на 30 с",
    "Prevent quitting apps by accident": "Захист від випадкового закриття застосунків",
    "Hide desktop icons": "Приховати іконки робочого столу",
    "Install apps you download as .dmg": "Встановлювати завантажені застосунки з .dmg",
    "Brightness below the minimum": "Яскравість нижче мінімуму",
    "Quit the app only if you hold it for half a second": "Закривати застосунок, лише якщо утримувати пів секунди",
    "Open it": "Відкрити",
    "searches what you copied": "шукає серед скопійованого",
    "selects an item": "вибирає елемент",
    "pastes it where you were typing": "вставляє туди, де ви вводили текст",
    "pins the item (always on top and saved to disk)": "закріплює елемент (завжди зверху та збережений на диску)",
    "deletes the selected item": "видаляє вибраний елемент",
    "Never save": "Ніколи не зберігати",
    "Save the current layout": "Зберегти поточне розташування",
    "Show hidden icons": "Показати приховані іконки",
    "Hide the icons": "Приховати іконки",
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
    guard Localization.isUkrainian else { return english }

    if let translated = ukrainianTranslations[english] { return translated }

    // Preserve runtime values in the few frequently used interpolated labels.
    if english.hasPrefix("Version "), english.hasSuffix(" · free and open source") {
        let version = english
            .replacingOccurrences(of: "Version ", with: "")
            .replacingOccurrences(of: " · free and open source", with: "")
        return "Версія \(version) · безкоштовний застосунок із відкритим кодом"
    }
    if english.hasPrefix("Active · "), english.hasSuffix(" left") {
        let remaining = english
            .replacingOccurrences(of: "Active · ", with: "")
            .replacingOccurrences(of: " left", with: "")
        return "Активно · залишилося \(remaining)"
    }
    if english.hasPrefix("Output: ") {
        return "Вихід: " + english.replacingOccurrences(of: "Output: ", with: "")
    }
    if english.hasPrefix("Input: ") {
        return "Вхід: " + english.replacingOccurrences(of: "Input: ", with: "")
    }
    return english
}

/// Keep the locale-specific spacing convention for percentages.
func percentText(_ value: Int) -> String {
    if Localization.isUkrainian { return "\(value) %" }
    return L("\(value)\u{00A0}%", "\(value)%")
}
