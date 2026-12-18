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
    "CPU, memory and network for the last minute.": "Процесор, пам'ять і мережа за останню хвилину.",
    "Needed for the ⌘Tab switcher, moving windows and auto-paste. macOS will ask you to tick OmniMac in the list.": "Потрібен для перемикача вікон ⌘Tab, переміщення вікон і автоматичного вставлення. macOS попросить позначити OmniMac у списку.",
    "Needed for live thumbnails and for copying text and colours from the screen.": "Потрібен для мініатюр вікон у реальному часі та копіювання тексту й кольорів з екрана.",
    "Once a day. \\(updater.lastCheckText).": "Раз на день. \\(updater.lastCheckText).",
    "If something got stuck, it closes OmniMac and opens it again in a couple of seconds. Your settings stay as they are. It's also in the menu bar menu (⌘R) and the command bar.": "Якщо OmniMac завис, застосунок закриється та знову відкриється за кілька секунд. Ваші параметри збережуться. Також доступно в меню рядка меню (⌘R) і на панелі команд.",
    "Couldn't change it: \\(error.localizedDescription)": "Не вдалося змінити: \\(error.localizedDescription)",
    "Active: the Mac won't sleep when you close the lid. Don't put it in a bag with keep-awake on.": "Активно: Mac не засинатиме із закритою кришкою. Не кладіть його в сумку, коли режим без сну ввімкнено.",
    "Stop if the battery drops below…": "Зупинити, якщо заряд акумулятора впаде нижче…",
    "Set in Settings › Performance: in the notch, in the menu bar or nowhere.": "Налаштовується в Параметри › Продуктивність: у вирізі, рядку меню або ніде.",
    "Drag the icons to change their order in the notch.": "Перетягніть іконки, щоб змінити їхній порядок у вирізі.",
    "Switch off what you don't use: its icon disappears from the notch at once. Performance always sits on the right.": "Вимкніть те, чим не користуєтеся: іконка одразу зникне з вирізу. Продуктивність завжди розташована праворуч.",
    "Keep awake (coffee)": "Режим без сну (кава)",
    "OmniMac settings (gear)": "Параметри OmniMac (шестерня)",
    "Now playing beside the notch": "Відтворюється біля вирізу",
    "While music plays, the artwork left of the notch and a waveform to its right. It goes away when paused.": "Під час відтворення обкладинка з'являється ліворуч від вирізу, а звукова хвиля праворуч. Після паузи вони зникають.",
    "Placement in the notch": "Розташування у вирізі",
    "Beside it nothing drops down: the icon sits left of the notch and the text to its right, level with the menu bar.": "Поруч із вирізом нічого не розгортається: іконка розташована ліворуч, а текст праворуч на рівні рядка меню.",
    "Notice when you plug in the charger": "Сповіщення під час під'єднання зарядного пристрою",
    "The volume and brightness keys show their bar in the notch instead of the macOS overlay. Follows the placement above, and ⌥⇧ for fine steps.": "Клавіші гучності та яскравості показують шкалу у вирізі замість системного індикатора macOS. Використовується розташування, вибране вище; ⌥⇧ змінює значення точніше.",
    "Needs the Accessibility permission. With the notch open, in full screen, on an external display or with an audio output that has no volume of its own, macOS still shows its own. Keyboard backlight is unchanged.": "Потрібен дозвіл на універсальний доступ. Якщо виріз відкритий, активний повноекранний режим, під'єднано зовнішній дисплей або аудіопристрій не має власного регулювання гучності, macOS усе одно покаже свій індикатор. Підсвічування клавіатури не змінюється.",
    "Hide the macOS banner": "Приховувати банер macOS",
    "Closes Control Center's “connected” banner as soon as it appears. Needs Accessibility; experimental.": "Закриває банер «під'єднано» в Центрі керування одразу після появи. Потрібен універсальний доступ; експериментальна функція.",
    "Preview": "Попередній перегляд",
    "Shows the card with sample AirPods Pro.": "Показує картку на прикладі AirPods Pro.",
    "Drag a window to a side (half), a corner (quarter) or the top (maximize); a footprint shows where it will land.": "Перетягніть вікно до краю (половина екрана), кута (чверть) або верху (розгорнути). Контур покаже майбутнє розташування.",
    "Repeating a half shortcut on the same window goes from ½ to ⅔ to ⅓.": "Повторне застосування комбінації для половини екрана до того самого вікна перемикає розміри: ½, ⅔, ⅓.",
    "Saves again where the windows are now": "Повторно зберігає поточне розташування вікон",
    "When you connect or remove a monitor, windows are placed following the last layout saved with that number of displays.": "Після під'єднання або від'єднання монітора вікна розташовуються за останнім збереженим макетом для відповідної кількості дисплеїв.",
    "Without opening Settings: ⌃⌥ + number saves the current layout if that number is free, or applies it if it already has one; hold the shortcut to free the number. ⌃⌥0 undoes the last one applied.": "Без відкриття параметрів: ⌃⌥ + цифра зберігає поточне розташування, якщо цифра вільна, або застосовує його, якщо макет уже призначено. Утримуйте комбінацію, щоб звільнити цифру. ⌃⌥0 скасовує останнє застосування.",
    "Click a shortcut and type the one you want; ⎋ cancels and ⌫ leaves it with none. If you have Rectangle or Magnet, the ones in yellow are those OmniMac couldn't claim. “Restore” returns the window to how it was before the first snap.": "Натисніть поле комбінації та введіть потрібну. ⎋ скасовує, ⌫ очищує комбінацію. Якщо встановлено Rectangle або Magnet, жовтим позначено комбінації, які OmniMac не зміг зайняти. «Відновити» повертає вікно до стану перед першим припасуванням.",
    "Layout shortcuts": "Комбінації розташування",
    "Items kept": "Кількість збережених елементів",
    "How many copies to remember at most.": "Максимальна кількість копій, які потрібно зберігати.",
    "Kept when the app quits (in your Application Support folder, unencrypted). Off, it lives only in memory; pinned items are always saved, which is the point of pinning.": "Зберігається після виходу із застосунку (у теці Application Support, без шифрування). Якщо вимкнути, історія існуватиме лише в пам'яті; закріплені елементи зберігаються завжди.",
    "While paused, nothing you copy is saved.": "Поки історію призупинено, скопійоване не зберігається.",
    "Pastes just the text, without the fonts and colours of wherever you copied it from.": "Вставляє лише текст, без шрифтів і кольорів із джерела копіювання.",
    "Removes utm_source, fbclid, Spotify's si and the like. Only when what you copied is a whole link, and it never touches parameters it doesn't know.": "Видаляє utm_source, fbclid, параметр si від Spotify тощо. Лише якщо скопійовано ціле посилання; невідомі параметри не змінюються.",
    "\\(feature.items.count) items in the history": "Елементів в історії: \\(feature.items.count)",
    "Saves text, images and files.": "Зберігає текст, зображення та файли.",
    "Add the apps whose copies should never be saved: your bank, work, whatever it is.": "Додайте застосунки, скопійовані дані з яких не можна зберігати: банківські, робочі тощо.",
    "Apps that are never saved": "Застосунки, дані з яких не зберігаються",
    "When you copy, it looks at which app is in front. Anything an app marks as confidential is never saved, list or no list; but when you copy from your manager's browser extension, the app in front is the browser.": "Під час копіювання перевіряється активний застосунок. Дані, позначені ним як конфіденційні, ніколи не зберігаються незалежно від списку. Якщо копіювати через розширення менеджера паролів у браузері, активним застосунком вважається браузер.",
    "Inside the panel": "У панелі",
    "↑ ↓ or ⌘1–⌘9": "↑ ↓ або ⌘1–⌘9",
    "1Password, Bitwarden, KeePassXC, Enpass, Dashlane, LastPass, Strongbox, Keychain Access and Passwords.": "1Password, Bitwarden, KeePassXC, Enpass, Dashlane, LastPass, Strongbox, Keychain Access і «Паролі».",
    "Below, the ones you have installed.": "Нижче показано встановлені у вас.",
    "Choose the apps whose copies should never be saved to the history": "Виберіть застосунки, скопійовані дані з яких не слід зберігати в історії.",
    "⇧⌘7: select an area and the image goes to the clipboard, ready to paste.": "⇧⌘7: виділіть ділянку екрана, і зображення буде скопійовано в буфер обміну.",
    "⇧⌘8: select the area that scrolls (a web page, a long chat) and scroll through it yourself, down or up, at your own pace: OmniMac stitches it into one image. “Done” (or ⇧⌘8 again) to finish; Esc cancels. Needs Accessibility.": "⇧⌘8: виберіть ділянку з прокручуванням (вебсторінку або довгий чат) і прокручуйте її вгору чи вниз у власному темпі. OmniMac об'єднає все в одне зображення. Натисніть «Готово» або ⇧⌘8 ще раз, щоб завершити; Esc скасовує. Потрібен універсальний доступ.",
    "⇧⌘2: select any area (an image, a video, an app that won't let you copy) and the text goes to the clipboard.": "⇧⌘2: виділіть будь-яку ділянку (зображення, відео або застосунок, з якого не можна скопіювати текст), і текст потрапить у буфер обміну.",
    "⇧⌘6: click any point and its colour goes to the clipboard as hex (#3A7BD5).": "⇧⌘6: натисніть будь-яку точку, і її колір буде скопійовано в буфер обміну у форматі HEX (#3A7BD5).",
    "⌃⌥⌘M in any app (video calls). Changes the system's default microphone.": "⌃⌥⌘M у будь-якому застосунку (наприклад, під час відеодзвінка). Змінює системний мікрофон за замовчуванням.",
    "⌃⌥⌘L: 30 seconds during which no key does anything; a click unlocks it. Needs Accessibility.": "⌃⌥⌘L: клавіатура блокується на 30 секунд; натисніть мишею, щоб розблокувати. Потрібен універсальний доступ.",
    "⌘Q only quits the app if you hold it for half a second; a quick tap does nothing. Needs Accessibility.": "⌘Q закриває застосунок, лише якщо утримувати комбінацію пів секунди. Коротке натискання нічого не робить. Потрібен універсальний доступ.",
    "For presentations and clean screenshots. Finder restarts for an instant when you change it.": "Для презентацій і чистих знімків екрана. Після зміни Finder миттєво перезапуститься.",
    "When a download finishes, OmniMac asks whether to mount the image; before copying the app to Applications it shows you who signed it (its Team ID) and warns you if it isn't who signed the one you already have. Then it ejects the image and moves the .dmg to the Trash. It never acts without asking, and nothing is deleted — everything goes to the Trash.": "Після завершення завантаження OmniMac запитає, чи змонтувати образ. Перед копіюванням застосунку до Програм покаже підписанта (Team ID) і попередить, якщо він відрізняється від підписанта вже встановленої версії. Потім образ буде витягнуто, а файл .dmg переміщено до Смітника. Без запиту нічого не виконується, остаточного видалення немає.",
    "⌃⌥⌘− dims and ⌃⌥⌘+ brightens, from any app.": "⌃⌥⌘− зменшує яскравість, а ⌃⌥⌘+ збільшує її з будь-якого застосунку.",
    "At night, macOS's lowest brightness is still too much. This lays a black veil over everything: it doesn't touch the hardware or the backlight, so it costs no battery and doesn't wear the panel. Going above the maximum is a different matter: it can't be done without tricks, only works on XDR displays, and holding the panel above its ceiling heats the machine and draws considerably more power — which is exactly why Apple caps it. That's why it isn't here.": "Уночі навіть мінімальна яскравість macOS може бути надто високою. Ця функція накладає чорний шар на зображення, не змінюючи апаратне підсвічування, тому не витрачає заряд і не зношує дисплей. Підвищення яскравості понад максимум працює лише на дисплеях XDR і потребує обхідних методів, що нагрівають Mac та значно збільшують споживання енергії. Саме тому такої функції тут немає.",
    "Click a shortcut and type the one you want. ⎋ cancels and ⌫ leaves it with none, in case you'd rather keep that combination for another app.": "Натисніть поле комбінації та введіть потрібну. ⎋ скасовує, ⌫ очищує поле, якщо ви хочете залишити цю комбінацію для іншого застосунку.",
    "From any app. Type and hit Return.": "З будь-якого застосунку. Введіть запит і натисніть Return.",
    "It ships turned off for a reason: ⌥Space is Raycast's and Alfred's shortcut. If you use either, give OmniMac a different shortcut here before turning it on and they won't fight.": "За замовчуванням вимкнено не просто так: ⌥Space використовується Raycast і Alfred. Якщо ви користуєтеся одним із них, призначте OmniMac іншу комбінацію перед увімкненням, щоб вони не конфліктували.",
    "It matches letters in order, even scattered: “slmi” finds “Silence the microphone”. Case and accents don't matter.": "Пошук знаходить літери в заданому порядку, навіть якщо між ними є інші: «slmi» знайде «Silence the microphone». Регістр і діакритичні знаки не мають значення.",
    "With an empty search you only get OmniMac's own features. As soon as you type, your apps join in — always below, because this is OmniMac's search, not a launcher.": "Якщо поле пошуку порожнє, показуються лише функції OmniMac. Щойно ви почнете вводити текст, нижче з'являться також ваші застосунки. Це пошук OmniMac, а не лаунчер.",
    "Search for an app": "Знайти застосунок",
    "Uninstall an app": "Видалити застосунок",
    "Pick an app and you'll see what it leaves behind. Everything goes to the Trash, so it can always be recovered.": "Виберіть застосунок, щоб побачити залишкові файли. Усе переміщується до Смітника, звідки це можна відновити.",
    "Looking for apps…": "Пошук застосунків…",
    "No app with that name.": "Застосунку з такою назвою не знайдено.",
    "Searching your library…": "Пошук у бібліотеці…",
    "Leftovers from apps you no longer have": "Залишки застосунків, яких уже немає",
    "When you drag an app to the Trash its data stays behind. This finds it.": "Коли ви переміщуєте застосунок до Смітника, його дані залишаються. Ця функція знаходить їх.",
    "Search": "Пошук",
    "Finder only": "Лише Finder",
    "macOS won't let any app touch Containers folders, not even with Full Disk Access: only Finder can remove them. These \\(cleaner.protectedPaths.count) stayed put.": "macOS не дозволяє жодному застосунку змінювати теки Containers, навіть із повним доступом до диска. Видалити їх може лише Finder. Не змінено: \\(cleaner.protectedPaths.count).",
    "Show in Finder": "Показати у Finder",
    "Search again": "Шукати знову",
    "Measuring sizes…": "Визначення розміру…",
    "None are ticked, and for good reason: some may belong to helpers of apps you do have, or to things installed outside your Applications folder. Check the identifier before ticking.": "Нічого не позначено, і на це є причина: деякі файли можуть належати допоміжним компонентам установлених застосунків або програмам поза текою «Програми». Перш ніж позначати, перевірте ідентифікатор.",
    "Working out how much space they take means reading inside them, so macOS will ask for permission to access other apps' data. If you say no, the list still works — you just won't see the sizes.": "Щоб визначити розмір, потрібно прочитати вміст цих файлів, тому macOS попросить дозвіл на доступ до даних інших застосунків. Якщо відмовити, список працюватиме, але розміри не відображатимуться.",
    "Back": "Назад",
    "The app": "Застосунок",
    "Going to the Trash": "Переміщення до Смітника",
    "Looking for leftovers…": "Пошук залишкових файлів…",
    "It left nothing behind.": "Залишкових файлів не знайдено.",
    "Leftovers": "Залишкові файли",
    "The ones outside your home folder need an administrator password, so they start unticked.": "Для файлів поза домашньою текою потрібен пароль адміністратора, тому спочатку вони не позначені.",
    "Nothing is deleted for good: you can put it back from the Trash.": "Нічого не видаляється остаточно: усе можна повернути зі Смітника.",
    "Hide menu bar icons": "Приховування іконок рядка меню",
    "Adds an arrow to the menu bar. Everything to its left gets hidden.": "Додає стрілку до рядка меню. Усе ліворуч від неї приховується.",
    "It needs no permissions: OmniMac just places two icons of its own and uses the width of one of them to push the others out of sight.": "Дозволи не потрібні: OmniMac розміщує дві власні іконки та використовує ширину однієї з них, щоб приховати інші.",
    "Hold ⌘ and drag the icons you want hidden to the **left of the line** ❘.": "Утримуючи ⌘, перетягніть іконки, які потрібно приховати, **ліворуч від лінії** ❘.",
    "Click the arrow, or the shortcut below, to peek at them.": "Натисніть стрілку або використайте комбінацію нижче, щоб переглянути приховані іконки.",
    "macOS remembers where you left each icon, so you only do this once.": "macOS запам'ятовує розташування кожної іконки, тому це потрібно зробити лише один раз.",
    "State": "Стан",
    "Put the icons back": "Повернути іконки",
    "Puts the arrow and OmniMac's own icons back to the right of the line, in order. The line itself doesn't move: it's your boundary, and moving it would reveal whatever you had hidden.": "Повертає стрілку та власні іконки OmniMac праворуч від лінії у правильному порядку. Сама лінія не рухається: це ваша межа, і її переміщення відкрило б приховані іконки.",
    "Put back": "Повернути",
    "Hide them again on their own": "Автоматично приховувати знову",
    "After a peek, they close again after a while.": "Після перегляду іконки знову приховаються через певний час.",
    "After": "Через",
    "Seconds before they hide again.": "Кількість секунд до повторного приховування.",
    "Behaviour": "Поведінка",
    "Nothing playing": "Нічого не відтворюється",
    "Play something in Music or Spotify\\nand control it from here.": "Увімкніть відтворення в Музиці або Spotify\\nі керуйте ним звідси.",
    "Closed · press play and it starts": "Закрито · натисніть «Відтворити», щоб запустити",
    "Switch app": "Змінити застосунок",
    "Play in \\(player.displayName)": "Відтворити в \\(player.displayName)",
    "Which app do you listen to music with?": "У якому застосунку ви слухаєте музику?",
    "I can't find Spotify or Apple Music on this Mac.": "Не вдалося знайти Spotify або Apple Music на цьому Mac.",
    "You can change it any time in Settings › Notch": "Це можна будь-коли змінити в Параметри › Виріз",
    "Next output": "Наступний аудіовихід",
    "No app is playing": "Жоден застосунок не відтворює звук",
    "When one plays audio you can give it its own volume here.": "Коли застосунок відтворює звук, тут можна налаштувати для нього окрему гучність.",
    "Choose the files you want to keep at hand in the notch": "Виберіть файли, до яких хочете мати швидкий доступ у вирізі",
    "Drop files here or click\\nto choose them in Finder": "Перетягніть файли сюди або натисніть,\\nщоб вибрати їх у Finder",
    "Drop files or click to choose them": "Перетягніть файли або натисніть, щоб вибрати їх",
    "Add files from Finder": "Додати файли з Finder",
    "Send by AirDrop": "Надіслати через AirDrop",
    "Remove from tray": "Вилучити з панелі",
    "Empty tray": "Очистити панель",
    "Choose the files you want to send by AirDrop": "Виберіть файли для надсилання через AirDrop",
    "drop here or click": "перетягніть сюди або натисніть",
    "Drop files to send them or click to choose them": "Перетягніть файли для надсилання або натисніть, щоб вибрати їх",
    "All day": "Увесь день",
    "Nothing else today": "На сьогодні більше нічого",
    "Open Calendar": "Відкрити Календар",
    "No access to Calendar": "Немає доступу до Календаря",
    "Allow in System Settings": "Дозволити в Системних параметрах",
    "now": "зараз",
    "in \\(max(1, minutes)) min": "через \\(max(1, minutes)) хв",
    "in \\(minutes / 60) h": "через \\(minutes / 60) год",
    "Connected": "Під'єднано",
    "Output": "Вихід",
    "Device": "Пристрій",
    "Speakers, headphones, monitor, AirPods…": "Колонки, навушники, монітор, AirPods…",
    "Volume": "Гучність",
    "Left – right": "Ліворуч – праворуч",
    "Centre": "По центру",
    "Boost above 100%": "Підсилення понад 100%",
    "Raises an app up to four times its volume, for videos recorded too quietly. A limiter keeps it from crackling.": "Збільшує гучність застосунку до чотирьох разів. Зручно для відео з тихим звуком. Лімітер запобігає спотворенням.",
    "Per-app volume": "Гучність для кожного застосунку",
    "Captures that app's audio (macOS asks once for “record system audio”) and plays it at the chosen level; apps at 100% are left alone. Also from the notch's Sound tab.": "Перехоплює звук цього застосунку (macOS один раз попросить дозвіл на запис системного аудіо) і відтворює його з вибраною гучністю. Застосунки на 100% не змінюються. Також доступно у вкладці «Звук» вирізу.",
    "Ten bands for everything playing on the Mac. With any band moved, OmniMac captures system audio (the same permission as per-app volume) so it can filter it; with everything at zero it captures nothing.": "Десять смуг еквалайзера для всього звуку на Mac. Коли змінено будь-яку смугу, OmniMac перехоплює системний звук (потрібен той самий дозвіл, що й для гучності окремих застосунків), щоб застосувати фільтр. Якщо всі значення нульові, звук не перехоплюється.",
    "Microphone": "Мікрофон",
    "The one video calls and recordings use.": "Використовується для відеодзвінків і запису.",
    "Input volume": "Гучність входу",
    "The same as System Settings › Sound, one click away and also from OmniMac's menu. Balance only appears if the device supports it.": "Ті самі параметри, що й у Системні параметри › Звук, доступні одним натисканням і в меню OmniMac. Баланс показується, лише якщо пристрій його підтримує.",
    "No app is playing right now. When one plays audio it will appear here with its own volume.": "Зараз жоден застосунок не відтворює звук. Коли відтворення почнеться, він з'явиться тут зі своїм регулятором гучності.",
    "Everything": "Усе",
    "Nothing is playing right now.": "Зараз нічого не відтворюється.",
    "Boost is on: you can go past 100%.": "Підсилення ввімкнено: можна перевищити 100%.",
    "Switch to the next audio output": "Перемкнутися на наступний аудіовихід",
    "There is only one audio output": "Доступний лише один аудіовихід",
    "Moved to Trash: \\(CacheCleaner.format(outcome.freed))": "Переміщено до Смітника: \\(CacheCleaner.format(outcome.freed))",
    "\\(outcome.protected.count) container(s) are protected by macOS: only Finder can remove them.": "Теки Containers у кількості \\(outcome.protected.count) захищені macOS: видалити їх може лише Finder.",
    "\\(outcome.failed.count) needed an administrator password.": "Для \\(outcome.failed.count) елементів потрібен пароль адміністратора.",
    "\\(selected.name) is running. Quit it and try again; nothing was moved.": "\\(selected.name) зараз запущено. Закрийте його та спробуйте знову; нічого не переміщено.",
    "Preferences": "Налаштування",
    "Application support": "Підтримка програм",
    "Caches": "Кеші",
    "Containers": "Контейнери",
    "Group containers": "Групові контейнери",
    "Saved state": "Збережений стан",
    "Logs": "Журнали",
    "Web data": "Вебдані",
    "Cookies": "Файли cookie",
    "Scripts": "Сценарії",
    "Launch at login": "Запуск під час входу",
    "System support": "Системна підтримка",
    "System launch items": "Системні елементи запуску",
    "Background services": "Фонові служби",
    "Privileged helpers": "Привілейовані допоміжні компоненти",
    "⚠️ Accessibility permission missing…": "⚠️ Немає дозволу на універсальний доступ…",
    "☕️ Buy me a coffee…": "☕️ Пригостити кавою…",
    "Keep awake indefinitely": "Не давати Mac засинати без обмеження часу",
    "15 minutes": "15 хвилин",
    "30 minutes": "30 хвилин",
    "1 hour": "1 година",
    "2 hours": "2 години",
    "4 hours": "4 години",
    "8 hours": "8 годин",
    "Keep awake for": "Не давати Mac засинати протягом",
    "Keep awake until…": "Не давати Mac засинати до…",
    "This version has no release notes": "Для цієї версії немає опису змін",
    "Give it a name. Afterwards you can put every window back like this from this menu, from Settings or with ⌃⌥ + number.": "Задайте назву. Пізніше ви зможете відновити розташування всіх вікон через це меню, Параметри або комбінацію ⌃⌥ + цифра.",
    "Keep awake (on)": "Режим без сну (увімкнено)",
    "Battery at \\(level)%: keep awake will stop at \\(lowBatteryThreshold)%": "Заряд акумулятора \\(level)%: режим без сну вимкнеться за рівня \\(lowBatteryThreshold)%",
    "Battery at \\(level)%. The session will stop at \\(lowBatteryThreshold)%, and if your lid is closed your Mac will go to sleep. Connect the charger to keep going.": "Заряд акумулятора \\(level)%. Сеанс завершиться за рівня \\(lowBatteryThreshold)%; якщо кришку закрито, Mac перейде в режим сну. Під'єднайте зарядний пристрій, щоб продовжити.",
    "The session has ended: your Mac will sleep normally again.": "Сеанс завершено: Mac знову переходитиме в режим сну у звичайному режимі.",
    "Session stopped: battery at \\(battery.state.level)%. If your lid was closed, your Mac has gone to sleep. Connect the charger to continue.": "Сеанс зупинено: заряд акумулятора \\(battery.state.level)%. Якщо кришку було закрито, Mac перейшов у режим сну. Під'єднайте зарядний пристрій, щоб продовжити.",
    "Couldn't change the power setting.": "Не вдалося змінити параметр живлення.",
    "Closed-lid mode is missing your permission: turn it off and on again in Settings.": "Для режиму із закритою кришкою бракує дозволу: вимкніть і знову ввімкніть його в Параметрах.",
    "Couldn't restore the power setting. In Terminal: sudo pmset -a disablesleep 0": "Не вдалося відновити параметр живлення. Виконайте в Терміналі: sudo pmset -a disablesleep 0",
    "The user name contains characters that are not valid for sudoers.": "Ім'я користувача містить символи, неприпустимі для sudoers.",
    "Couldn't prepare the authorization.": "Не вдалося підготувати авторизацію.",
    "Authorization cancelled.": "Авторизацію скасовано.",
    "Couldn't authorize.": "Не вдалося авторизуватися.",
    "Music, AirDrop, battery and quick actions when you hover the notch.": "Музика, AirDrop, акумулятор і швидкі дії під час наведення вказівника на виріз.",
    "Nothing matches": "Нічого не знайдено",
    "Type to search…": "Введіть текст для пошуку…",
    "Nothing copied yet": "Ще нічого не скопійовано",
    "Copy something with ⌘C and it will appear here": "Скопіюйте щось за допомогою ⌘C, і воно з'явиться тут",
    "just now": "щойно",
    "1 day ago": "1 день тому",
    "Search a feature or an app…": "Знайти функцію або застосунок…",
    "Press ⌘Tab and see every window, not just apps. Type to search.": "Натисніть ⌘Tab, щоб побачити всі вікна, а не лише застосунки. Введіть текст для пошуку.",
    "Nothing is using the CPU right now.": "Зараз процесор нічим не завантажений.",
    "What's eating the CPU": "Що навантажує процесор",
    "Measuring…": "Вимірювання…",
    "What's using the most memory": "Що використовує найбільше пам'яті",
    "Maximum capacity": "Максимальна ємність",
    "Now": "Зараз",
    "Over time": "З часом",
    "One reading a day is saved. In a few weeks you'll see here how much it has changed.": "Зберігається одне вимірювання на день. За кілька тижнів тут буде видно, як змінилися показники.",
    "Charge limit": "Обмеження заряду",
    "macOS sets it (26.4 or later): Battery › Charging › ⓘ, from 80% to 100%. To stop earlier, use the “You can unplug now” alert.": "Його встановлює macOS (версія 26.4 або новіша): Акумулятор › Заряджання › ⓘ, від 80% до 100%. Щоб зупинити заряджання раніше, скористайтеся сповіщенням «Тепер можна від'єднати зарядний пристрій».",
    "Open Settings": "Відкрити параметри",
    "Everything is read without permissions. OmniMac doesn't control charging: that takes a helper with administrator privileges, and recent Macs offer no documented way to do it.": "Усі дані зчитуються без додаткових дозволів. OmniMac не керує заряджанням: для цього потрібен допоміжний компонент із правами адміністратора, а в нових Mac немає документованого способу це зробити.",
    "OmniMac needs permission to notify you": "OmniMac потрібен дозвіл на сповіщення",
    "OmniMac's notifications are turned off": "Сповіщення OmniMac вимкнено",
    "Without it, these alerts won't show.": "Без цього ці сповіщення не показуватимуться.",
    "macOS won't ask again: turn them on in System Settings › Notifications › OmniMac.": "macOS більше не запитуватиме дозвіл: увімкніть сповіщення в Системні параметри › Сповіщення › OmniMac.",
    "Allow": "Дозволити",
    "Memory": "Пам'ять",
    "Network": "Мережа",
    "Above \\(Int(settings.cpuThreshold))% for half a minute. Check Performance to see which app.": "Понад \\(Int(settings.cpuThreshold))% протягом 30 секунд. Перевірте в розділі «Продуктивність», який застосунок навантажує процесор.",
    "Your Mac is compressing memory to fit everything. Closing something would help.": "Mac стискає дані в пам'яті, щоб умістити все необхідне. Закрийте кілька застосунків.",
    "\\(Int(free)) GB free. The app cleaner can help you get space back.": "Вільно \\(Int(free)) ГБ. Очищення застосунків допоможе звільнити місце.",
    "macOS has started throttling to cool down.": "macOS почала обмежувати продуктивність, щоб охолодити Mac.",
    "\\(Int(level))% left.": "Залишилося \\(Int(level))%.",
    "The battery is at \\(Int(level))%. Unplugging now helps it last longer.": "Заряд акумулятора \\(Int(level))%. Якщо від'єднати зарядний пристрій зараз, це допоможе продовжити термін служби акумулятора.",
    "It's at \\(Int(celsius)) °C while plugged in. Unplugging for a while helps it last longer.": "Температура акумулятора становить \\(Int(celsius)) °C під час заряджання. Тимчасове від'єднання зарядного пристрою допоможе продовжити термін служби.",
    "Needs the Screen Recording permission": "Потрібен дозвіл на запис екрана",
    "No text found in that area": "У цій ділянці тексту не знайдено",
    "Text copied": "Текст скопійовано",
    "Text copied · \\(lines) lines": "Текст скопійовано · рядків: \\(lines)",
    "Couldn't capture the screen": "Не вдалося захопити зображення екрана",
    "Select the text to copy · Esc to cancel": "Виділіть текст для копіювання · Esc скасовує",
    "Scrolling capture needs Accessibility": "Для захоплення з прокручуванням потрібен універсальний доступ",
    "Select the area to capture · Esc to cancel": "Виберіть ділянку для захоплення · Esc скасовує",
    "Select the area that scrolls · Esc to cancel": "Виберіть ділянку з прокручуванням · Esc скасовує",
    "Couldn't copy the screenshot": "Не вдалося скопіювати знімок екрана",
    "Screenshot copied, \\(note)": "Знімок екрана скопійовано, \\(note)",
    "Screenshot copied · \\(image.width)×\\(image.height) px": "Знімок екрана скопійовано · \\(image.width)×\\(image.height) пікс.",
    "Couldn't put the screenshot together": "Не вдалося об'єднати знімки екрана",
    "you didn't scroll: visible part only": "ви не прокручували: лише видима частина",
    "Capture cancelled": "Захоплення скасовано",
    "Scroll through the area": "Прокрутіть вибрану ділянку",
    "Lost track: scroll back a little": "Втрачено позицію: прокрутіть трохи назад",
    "\\(status.pixels) px · Esc cancels": "\\(status.pixels) пікс. · Esc скасовує",
    "Done": "Готово",
    "\\(hex) copied · rgb(\\(color.r), \\(color.g), \\(color.b))": "\\(hex) скопійовано · rgb(\\(color.r), \\(color.g), \\(color.b))",
    "Couldn't read the colour": "Не вдалося зчитати колір",
    "Click a colour to copy it · Esc to cancel": "Натисніть на колір, щоб скопіювати його · Esc скасовує",
    "Needs the Accessibility permission": "Потрібен дозвіл на універсальний доступ",
    "Keyboard locked": "Клавіатуру заблоковано",
    "Clean away. Click anywhere to unlock.": "Можна чистити. Натисніть будь-де, щоб розблокувати.",
    "quit that app": "закрити цей застосунок",
    "the app": "застосунок",
    "Nothing matches “\\(controller.query)”": "За запитом «\\(controller.query)» нічого не знайдено",
    "Type to search · ⌘W close · ⌘M minimize · ⌘H hide app · ⌘Q quit": "Введіть текст для пошуку · ⌘W закрити · ⌘M згорнути · ⌘H приховати застосунок · ⌘Q завершити",
    "Only one audio output": "Доступний лише один аудіовихід",
    "Skip": "Пропустити",
    "Next": "Далі",
    "What's new in OmniMac": "Що нового в OmniMac",
    "1 fix in this version.": "У цій версії виправлено 1 помилку.",
    "\\(n) fixes in this version.": "У цій версії виправлено помилок: \\(n).",
    "1 new thing in this version.": "У цій версії додано 1 нову можливість.",
    "\\(n) new things in this version.": "У цій версії додано нових можливостей: \\(n).",
    "Version \\(notes.version)": "Версія \\(notes.version)",
    "Version \\(notes.version) · \\(pretty)": "Версія \\(notes.version) · \\(pretty)",
    "Windows": "Вікна",
    "Screenshots": "Знімки екрана",
    "Cleaner": "Очищення",
    "Alerts": "Сповіщення",
    "Temperature": "Температура",
    "New": "Нове",
    "Bottom of the screen": "Унизу екрана",
    "Expanding the notch": "Розгортання вирізу",
    "Left half": "Ліва половина",
    "Right half": "Права половина",
    "Top half": "Верхня половина",
    "Bottom half": "Нижня половина",
    "Maximize": "Розгорнути",
    "Almost maximize (with a margin)": "Майже на весь екран (із відступом)",
    "Top-left quarter": "Верхня ліва чверть",
    "Top-right quarter": "Верхня права чверть",
    "Bottom-left quarter": "Нижня ліва чверть",
    "Bottom-right quarter": "Нижня права чверть",
    "First third": "Перша третина",
    "Middle third": "Середня третина",
    "Last third": "Остання третина",
    "First two thirds": "Перші дві третини",
    "Last two thirds": "Останні дві третини",
    "Larger": "Збільшити",
    "Smaller": "Зменшити",
    "Restore the previous size": "Відновити попередній розмір",
    "Move to the next display": "Перемістити на наступний дисплей",
    "Move to the previous display": "Перемістити на попередній дисплей",
    "Places windows in halves, quarters, thirds or full screen with ⌃⌥ + keys, or by dragging them to the edges.": "Розташовує вікна в половинах, чвертях, третинах або на весь екран за допомогою ⌃⌥ + клавіші чи перетягуванням до країв.",
    "The Dynamic Island your Mac never had": "Динамічний острівець, якого бракувало вашому Mac",
    "Team meeting": "Робоча зустріч",
    "Lunch with Marta": "Обід із Мартою",
    "Gym": "Тренування",
    "tray": "панель",
    "Quarterly report.pdf": "Квартальний звіт.pdf",
    "Cover.png": "Обкладинка.png",
    "Meeting notes.txt": "Нотатки зустрічі.txt",
    "The session ended because the timer you set ran out.": "Сеанс завершився, оскільки сплив встановлений таймер.",
    "low battery": "низький заряд акумулятора",
    "The session stopped on its own when the battery dropped to \\(level). If your lid was closed, your Mac went to sleep right then.": "Сеанс автоматично зупинився, коли заряд акумулятора впав до \\(level). Якщо кришку було закрито, Mac одразу перейшов у режим сну.",
    "The session stopped because OmniMac quit (either you closed it or it updated itself).": "Сеанс зупинився, оскільки OmniMac завершив роботу (ви закрили застосунок або він оновився).",
    "The session stopped because you turned the Keep awake module off.": "Сеанс зупинився, оскільки ви вимкнули модуль «Не давати Mac засинати».",
    "The session stopped because the condition that started it — charger or external display — no longer holds.": "Сеанс зупинився, оскільки умова його запуску більше не виконується: зарядний пристрій від'єднано або зовнішній дисплей від'єднано.",
    "Couldn't read those files": "Не вдалося прочитати ці файли",
    "AirDrop isn't available": "AirDrop недоступний",
    "AirDrop can't send those files": "AirDrop не може надіслати ці файли",
    "Opening AirDrop…": "Відкриття AirDrop…",
    "Sent by AirDrop": "Надіслано через AirDrop",
    "Work · pomodoro \\(completedPomodoros + 1)": "Робота · Pomodoro \\(completedPomodoros + 1)",
    "Time's up": "Час вийшов",
    "The \\(Int(total / 60)) min timer has finished.": "Таймер на \\(Int(total / 60)) хв завершився.",
    "Pomodoro complete": "Pomodoro завершено",
    "Break over": "Перерву завершено",
    "Pick a time": "Виберіть час",
    "Pomodoro · \\(timer.workMinutes) min work, \\(timer.restMinutes) break": "Pomodoro · робота \\(timer.workMinutes) хв, перерва \\(timer.restMinutes) хв",
    "Times are set in Settings › Notch › Timer": "Час налаштовується в Параметри › Виріз › Таймер",
    "Muted": "Без звуку",
    "Brightness": "Яскравість",
    "Plugged in · charged": "Під'єднано · заряджено",
    "Normal": "Нормальний",
    "Nominal": "Нормальний",
    "Warning": "Попередження",
    "Critical": "Критичний",
    "Serious": "Серйозний",
    "Unknown": "Невідомо",
    "In the notch": "У вирізі",
    "In the menu bar": "У рядку меню",
    "Nowhere": "Ніде",
    "One more tab when the notch expands.": "Ще одна вкладка під час розгортання вирізу.",
    "A small graph next to the other icons, always visible.": "Невеликий графік поруч з іншими іконками, завжди видимий.",
    "Neither shown nor measured.": "Не показується й не вимірюється.",
    "CPU usage": "Завантаження процесора",
    "Flat": "Плоский",
    "More bass": "Більше басів",
    "Less bass": "Менше басів",
    "Voice and podcasts": "Голос і подкасти",
    "More treble": "Більше високих частот",
    "Rock": "Рок",
    "Electronic": "Електронна музика",
    "Laptop speakers": "Динаміки ноутбука",
    "Night mode": "Нічний режим",
    "Install \\(image.lastPathComponent)?": "Установити \\(image.lastPathComponent)?",
    "OmniMac can mount the image, check who signed the app, copy it to Applications, eject it and move the .dmg to the Trash. Before copying anything it shows you who signed it and asks you again.": "OmniMac може змонтувати образ, перевірити підписанта застосунку, скопіювати його до теки «Програми», витягти образ і перемістити .dmg до Смітника. Перед копіюванням буде показано підписанта та запитано підтвердження.",
    "Check it": "Перевірити",
    "Not now": "Не зараз",
    "Checking the app…": "Перевірка застосунку…",
    "The image changed after it was checked: nothing was installed.": "Образ змінився після перевірки: нічого не встановлено.",
    "Couldn't open the image.": "Не вдалося відкрити образ.",
    "Normal brightness": "Звичайна яскравість",
    "Microphone muted": "Мікрофон вимкнено",
    "Microphone on": "Мікрофон увімкнено",
    "Desktop icons hidden": "Іконки робочого столу приховано",
    "Desktop icons visible": "Іконки робочого столу показано",
    "Keep awake: on": "Режим без сну: увімкнено",
    "OmniMac settings": "Параметри OmniMac",
    " · click: Battery settings": " · натисніть: параметри акумулятора",
    "Battery at \\(state.level)% · charging": "Заряд акумулятора \\(state.level)% · заряджається",
    "Battery at \\(state.level)% · plugged in": "Заряд акумулятора \\(state.level)% · під'єднано до живлення",
    "Battery at \\(state.level)%": "Заряд акумулятора \\(state.level)%",
    "(Untitled)": "(Без назви)",
    "Input": "Вхід",
    "Image · \\(Int(image.size.width)) × \\(Int(image.size.height))": "Зображення · \\(Int(image.size.width)) × \\(Int(image.size.height))",
    "No tracked link to clean": "Немає посилання з параметрами відстеження для очищення",
    "Tracking removed from the link": "Параметри відстеження видалено з посилання",
    "Formatting removed, ready to paste": "Форматування видалено, можна вставляти",
    " · text trimmed": " · текст скорочено",
    "Below the notch": "Під вирізом",
    "Beside the notch": "Поруч із вирізом",
    "Open the clipboard history": "Відкрити історію буфера обміну",
    "Clipboard history": "Історія буфера обміну",
    "Saves what you copy (text, images and files) and pastes it whenever you want with ⇧⌘V.": "Зберігає скопійоване (текст, зображення та файли) і дає змогу вставити його будь-коли за допомогою ⇧⌘V.",
    "Open the command bar": "Відкрити панель команд",
    "⌥Space and type: any OmniMac feature and any app, without remembering shortcuts.": "Натисніть ⌥Space і введіть назву функції OmniMac або застосунку. Запам'ятовувати комбінації не потрібно.",
    "Let the Mac sleep": "Дозволити Mac засинати",
    "Keep the Mac awake": "Не давати Mac засинати",
    "Unmute the microphone": "Увімкнути мікрофон",
    "Lock the keyboard for 30 s": "Заблокувати клавіатуру на 30 с",
    "Show desktop icons": "Показати іконки робочого столу",
    "Strip tracking from the copied link": "Видалити параметри відстеження зі скопійованого посилання",
    "Volume mixer": "Мікшер гучності",
    "Switch speakers": "Перемкнути динаміки",
    "Open the app": "Відкрити застосунок",
    "Keeps your Mac awake, like Amphetamine. Indefinitely or with a timer.": "Не дає Mac засинати, як Amphetamine. Без обмеження часу або за таймером.",
    "Continue": "Продовжити",
    "Hide the icons you don't use every day and get the space back.": "Приховуйте іконки, якими не користуєтеся щодня, і звільняйте місце.",
    "Show or hide the icons on the left": "Показати або приховати іконки ліворуч",
    "Everything to the left of this line gets hidden": "Усе ліворуч від цієї лінії буде приховано",
    "Hold ⌘ and drag icons to the left of the arrow to hide them": "Утримуйте ⌘ і перетягніть іконки ліворуч від стрілки, щоб приховати їх",
    "Boundary: anything to the left gets hidden": "Межа: усе ліворуч буде приховано",
    "Settings": "Параметри",
    "A different volume for every app, instant switching of speakers or microphone, balance and mute per device, and a shortcut to cycle the output.": "Окрема гучність для кожного застосунку, миттєве перемикання динаміків або мікрофона, баланс і вимкнення звуку для кожного пристрою, а також комбінація для перемикання аудіовиходу.",
    "Mixer": "Мікшер",
    "Undo the last layout": "Скасувати останнє розташування",
    "No windows to save": "Немає вікон для збереження",
    "No layout to undo": "Немає розташування для скасування",
    "Undone · \\(count) windows back in place": "Скасовано · вікон повернуто на місце: \\(count)",
    "⌃⌥\\(key) was already free": "⌃⌥\\(key) уже було вільним",
    "Is OmniMac helping you?": "OmniMac вам допомагає?",
    "Sneak peek on track change": "Короткий показ під час зміни композиції",
    "Volume and brightness in the notch": "Гучність і яскравість у вирізі",
    "Volume and brightness": "Гучність і яскравість",
    "Timer and Pomodoro": "Таймер і Pomodoro",
    "Headphones": "Навушники",
    "Save the history to disk": "Зберігати історію на диску",
    "Pause the history": "Призупинити історію",
    "Paste as plain text": "Вставляти як звичайний текст",
    "Strip tracking from links when you copy them": "Видаляти параметри відстеження з копійованих посилань",
    "Clear history": "Очистити історію",
    "Ignore password managers": "Ігнорувати менеджери паролів",
    "Add app…": "Додати застосунок…",
    "Mute": "Вимкнути звук",
    "⌘Q held": "⌘Q утримується",
    "OmniMac (keep awake on)": "OmniMac (режим без сну ввімкнено)",
    "Move to Trash": "Перемістити до Смітника",
    "Show the icons": "Показати іконки",
    "Where to show them": "Де їх показувати",
    "Graphs": "Графіки",
    "Per-core CPU, GPU, memory, disk and network for the last minute, plus which apps are eating them. Sampled only while this page or the notch tab is visible; closed, it costs nothing.": "Завантаження кожного ядра процесора, графічного процесора, пам'яті, диска й мережі за останню хвилину, а також застосунки, які їх використовують. Дані збираються, лише коли ця сторінка або вкладка вирізу видима. Коли вони закриті, навантаження відсутнє.",
    "Cores": "Ядра",
    "Disk": "Диск",
    "solid line: read · dashed: write": "суцільна лінія: читання · пунктирна: запис",
    "solid line: download · dashed: upload": "суцільна лінія: завантаження · пунктирна: відвантаження",
    "The CPU has been maxed out": "Процесор тривалий час працює на максимумі",
    "Memory pressure critical": "Критичний тиск на пам'ять",
    "When your Mac starts compressing memory to fit everything.": "Коли Mac починає стискати дані в пам'яті, щоб умістити все необхідне.",
    "When macOS starts throttling to cool down.": "Коли macOS починає обмежувати продуктивність для охолодження.",
    "Low battery: plug in": "Низький заряд: під'єднайте живлення",
    "The battery gets hot while charging": "Акумулятор нагрівається під час заряджання",
    "Test the alerts": "Перевірити сповіщення",
    "Send a test alert": "Надіслати тестове сповіщення",
    "OmniMac test alert": "Тестове сповіщення OmniMac",
    "This is how Performance alerts will reach you.": "Так виглядатимуть сповіщення розділу «Продуктивність».",
    "Equalizer": "Еквалайзер",
    "Dim below the minimum": "Зменшити яскравість нижче мінімуму",
    "Back to normal brightness": "Повернути звичайну яскравість",
    "↑↓ or ⌘1–9 select · ↩ paste · ⌥P pin · ⌥⌫ delete": "↑↓ або ⌘1–9 вибрати · ↩ вставити · ⌥P закріпити · ⌥⌫ видалити",
    "Tray and AirDrop": "Панель файлів і AirDrop",
    "Calendar": "Календар",
    "Sound and per-app volume": "Звук і гучність окремих застосунків",
    "Add": "Додати",
    "Open": "Відкрити",
    "Mute or unmute the microphone": "Вимкнути або ввімкнути мікрофон",
    "Lock the keyboard for 30 seconds": "Заблокувати клавіатуру на 30 секунд",
    "Screenshots (scrolling ones too), copy text from the screen, mute the microphone, lock the keyboard to clean it and hide desktop icons.": "Знімки екрана (зокрема з прокручуванням), копіювання тексту з екрана, вимкнення мікрофона, блокування клавіатури для очищення та приховування іконок робочого столу.",
    "Open the volume mixer": "Відкрити мікшер гучності",
    "macOS hasn't granted permission to capture system audio (System Settings › Privacy › Screen & System Audio Recording)": "macOS не надала дозвіл на перехоплення системного аудіо (Системні параметри › Конфіденційність і безпека › Запис екрана й системного аудіо)",
    "unsupported audio format": "непідтримуваний аудіоформат",
    "OmniMac Mixer": "Мікшер OmniMac",
    "The cache was already empty": "Кеш уже порожній",
    "Cache cleaned · ": "Кеш очищено · ",
    "Not cleaned yet.": "Ще не очищено.",
    "The module is off.": "Модуль вимкнено.",
    "Menu bar icons": "Іконки рядка меню",
    "Each module can have its own icon, with its actions one click away. Careful not to fill the bar: on a Mac with a notch, the extra icons end up underneath it.": "Кожен модуль може мати власну іконку зі швидким доступом до його дій. Не заповнюйте весь рядок: на Mac із вирізом додаткові іконки можуть опинитися під ним.",
    "Keep awake for 1 hour": "Не давати Mac засинати протягом 1 години",
    "Custom": "Власний",
    "Reset": "Скинути",
    "Pick the output by priority": "Виберіть пріоритет аудіовиходів",
    "When a device connects or disconnects, the first available one on your list is selected. When you switch outputs by hand, nothing is touched.": "Коли пристрій під'єднується або від'єднується, вибирається перший доступний у вашому списку. Під час ручного перемикання аудіовиходів порядок не змінюється.",
    "Output priority": "Пріоритет аудіовиходів",
    "Drag to reorder, or right-click › Move up / Move down. Disconnected ones are remembered too.": "Перетягніть, щоб змінити порядок, або клацніть правою кнопкою миші › Перемістити вгору / Перемістити вниз. Від'єднані пристрої також запам'ятовуються.",
    "disconnected": "від'єднано",
    "Click it and type the shortcut you want. ⎋ cancels, ⌫ leaves it with none.": "Натисніть поле та введіть потрібну комбінацію. ⎋ скасовує, ⌫ очищує поле.",
    "Back to the default shortcut": "Повернути комбінацію за замовчуванням",
    "Type it…": "Введіть комбінацію…",
    "None": "Немає",
    "Another app already owns this shortcut, so OmniMac couldn't claim it. Give it a different one and it'll work.": "Цю комбінацію вже використовує інший застосунок, тому OmniMac не зміг її зайняти. Призначте іншу, і все працюватиме.",
    "Notch": "Виріз"
]

/// Localized interface text. Existing Spanish and English strings remain unchanged.
@inline(__always) func L(_ spanish: String, _ english: String) -> String {
    if Localization.isSpanish { return spanish }
    guard Localization.isUkrainian else { return english }

    if let translated = ukrainianTranslations[english] { return translated }

    if english.hasPrefix("Version "), english.hasSuffix(" · free and open source") {
        let version = english
            .replacingOccurrences(of: "Version ", with: "")
            .replacingOccurrences(of: " · free and open source", with: "")
        return "Версія \(version) · безкоштовний застосунок із відкритим кодом"
    }

    // Preserve runtime values in the few frequently used interpolated labels.
    // Dynamic labels are translated by shape so their runtime values remain intact.
    if english.hasSuffix(" Hz · double-click to reset") {
        return english.replacingOccurrences(of: " Hz · double-click to reset", with: " Гц · двічі клацніть, щоб скинути")
    }
    if english.hasPrefix("Clashes with “") && english.contains("”, inside OmniMac.") {
        return english.replacingOccurrences(of: "Clashes with “", with: "Конфліктує з «").replacingOccurrences(of: "”, inside OmniMac.", with: "» у межах OmniMac. Призначте одній із комбінацій іншу.")
    }
    if english.hasSuffix(" min"), english.first?.isNumber == true {
        return english.replacingOccurrences(of: " min", with: " хв")
    }
    if english.hasPrefix("Once a day. ") {
        return english.replacingOccurrences(of: "Once a day. ", with: "Раз на день. ")
    }
    if english.hasSuffix(" items in the history") {
        return english.replacingOccurrences(of: " items in the history", with: " елементів в історії")
    }
    if english.hasPrefix("macOS won't let any app touch Containers folders") {
        return english.replacingOccurrences(of: "macOS won't let any app touch Containers folders, not even with Full Disk Access: only Finder can remove them. These ", with: "macOS не дозволяє жодному застосунку змінювати теки Containers, навіть із повним доступом до диска: видалити їх може лише Finder. Не змінено: ").replacingOccurrences(of: " stayed put.", with: " залишено без змін.")
    }
    if english.contains(" efficiency · ") && english.hasSuffix(" performance") {
        return english.replacingOccurrences(of: " efficiency · ", with: " енергоефективних · ").replacingOccurrences(of: " performance", with: " продуктивних")
    }
    if english.hasSuffix(" mAh when new") {
        return english.replacingOccurrences(of: " of ", with: " із ").replacingOccurrences(of: " mAh when new", with: " мА·год у новому стані")
    }
    if english.hasSuffix(" fixes in this version.") {
        let count = english.replacingOccurrences(of: " fixes in this version.", with: "")
        return "У цій версії виправлено помилок: \(count)."
    }
    if english.hasSuffix(" new things in this version.") {
        let count = english.replacingOccurrences(of: " new things in this version.", with: "")
        return "У цій версії додано нових можливостей: \(count)."
    }
    if english.hasPrefix("Image · ") {
        return english.replacingOccurrences(of: "Image · ", with: "Зображення · ").replacingOccurrences(of: " ", with: " ")
    }
    if english.hasPrefix("· text trimmed") { return " · текст скорочено" }
    if english.hasSuffix(" · ⌃⌥0 undoes") { return " · ⌃⌥0 скасовує" }
    if english.hasPrefix("Downloaded artwork and update leftovers: ") {
        return english.replacingOccurrences(of: "Downloaded artwork and update leftovers: ", with: "Завантажені обкладинки та залишки оновлень: ")
    }
    if english.hasPrefix("Last cleaned ") && english.hasSuffix(" freed.") {
        return english.replacingOccurrences(of: "Last cleaned ", with: "Останнє очищення ").replacingOccurrences(of: " freed.", with: " звільнено.")
    }
    if english.hasPrefix("Cache cleaned · ") && english.hasSuffix(" freed") {
        return english.replacingOccurrences(of: "Cache cleaned · ", with: "Кеш очищено · ").replacingOccurrences(of: " freed", with: " звільнено")
    }
    if english.hasPrefix("Process ") { return english.replacingOccurrences(of: "Process ", with: "Процес ") }
    if english.hasPrefix("Per-app volume: ") { return english.replacingOccurrences(of: "Per-app volume: ", with: "Гучність окремого застосунку: ") }
    if english.hasPrefix("couldn't capture the app's audio ") { return english.replacingOccurrences(of: "couldn't capture the app's audio ", with: "не вдалося перехопити звук застосунку ") }
    if english.hasPrefix("couldn't create the mixer ") { return english.replacingOccurrences(of: "couldn't create the mixer ", with: "не вдалося створити мікшер ") }
    if english.hasPrefix("couldn't start the mixer ") { return english.replacingOccurrences(of: "couldn't start the mixer ", with: "не вдалося запустити мікшер ") }
    if english.hasPrefix("couldn't read the device ") { return english.replacingOccurrences(of: "couldn't read the device ", with: "не вдалося зчитати пристрій ") }
    if english.hasPrefix("couldn't read the audio format ") { return english.replacingOccurrences(of: "couldn't read the audio format ", with: "не вдалося зчитати аудіоформат ") }
    if english.hasPrefix("couldn't start the mixer ") { return english.replacingOccurrences(of: "couldn't start the mixer ", with: "не вдалося запустити мікшер ") }
    if english.hasSuffix(" · ⌘-drag to move it") {
        return english.replacingOccurrences(of: " · ⌘-drag to move it", with: " · перетягніть, утримуючи ⌘, щоб перемістити")
    }
    if english.hasPrefix("Brightness −") { return english.replacingOccurrences(of: "Brightness −", with: "Яскравість −") }
    if english.hasPrefix("Text copied · ") && english.hasSuffix(" lines") {
        return english.replacingOccurrences(of: "Text copied · ", with: "Текст скопійовано · рядків: ").replacingOccurrences(of: " lines", with: "")
    }
    if english.hasPrefix("Screenshot copied, ") { return english.replacingOccurrences(of: "Screenshot copied, ", with: "Знімок екрана скопійовано, ") }
    if english.hasPrefix("Screenshot copied · ") && english.hasSuffix(" px") {
        return english.replacingOccurrences(of: "Screenshot copied · ", with: "Знімок екрана скопійовано · ").replacingOccurrences(of: " px", with: " пікс.")
    }
    if english.hasSuffix(" px · Esc cancels") {
        return english.replacingOccurrences(of: " px · Esc cancels", with: " пікс. · Esc скасовує")
    }
    if english.contains(" copied · rgb(") {
        return english.replacingOccurrences(of: " copied · rgb(", with: " скопійовано · rgb(")
    }
    if english.hasPrefix("Hold ⌘Q to quit ") {
        return english.replacingOccurrences(of: "Hold ⌘Q to quit ", with: "Утримуйте ⌘Q, щоб закрити ")
    }
    if english.hasPrefix("⌃⌥") && english.hasSuffix(" was already free") {
        return english.replacingOccurrences(of: " was already free", with: " уже було вільним")
    }
    if english.hasPrefix("⌃⌥") && english.contains(" freed · ") {
        return english.replacingOccurrences(of: " freed · ", with: " звільнено · ").replacingOccurrences(of: " stays in Settings without a shortcut", with: " залишається в Параметрах без комбінації")
    }
    if english.hasPrefix("Undone · ") && english.hasSuffix(" windows back in place") {
        return english.replacingOccurrences(of: "Undone · ", with: "Скасовано · ").replacingOccurrences(of: " windows back in place", with: " вікон повернуто на місце")
    }
    if english.hasPrefix("Saved to ⌃⌥") {
        return english.replacingOccurrences(of: "Saved to ", with: "Збережено для ").replacingOccurrences(of: " · tap to apply, hold to free it", with: " · натисніть, щоб застосувати, утримуйте, щоб звільнити")
    }
    if english.hasPrefix("in ") && english.hasSuffix(" min") {
        return english.replacingOccurrences(of: "in ", with: "через ").replacingOccurrences(of: " min", with: " хв")
    }
    if english.hasPrefix("in ") && english.hasSuffix(" h") {
        return english.replacingOccurrences(of: "in ", with: "через ").replacingOccurrences(of: " h", with: " год")
    }
    if english.hasPrefix("Play in ") { return english.replacingOccurrences(of: "Play in ", with: "Відтворити в ") }
    if english.hasPrefix("Above ") && english.hasSuffix("% for half a minute.") {
        return english.replacingOccurrences(of: "Above ", with: "Понад ").replacingOccurrences(of: "% for half a minute.", with: "% протягом 30 секунд.")
    }
    if english.hasSuffix(" GB free. The app cleaner can help you get space back.") {
        return english.replacingOccurrences(of: " GB free. The app cleaner can help you get space back.", with: " ГБ вільного місця. Очищення застосунків допоможе звільнити простір.")
    }
    if english.hasSuffix("% left.") && english.first?.isNumber == true {
        return english.replacingOccurrences(of: " left.", with: "% залишилося.").replacingOccurrences(of: "%%", with: "%")
    }
    if english.hasPrefix("The battery is at ") && english.hasSuffix("%. Unplugging now helps it last longer.") {
        return english.replacingOccurrences(of: "The battery is at ", with: "Заряд акумулятора ").replacingOccurrences(of: "%. Unplugging now helps it last longer.", with: "%. Якщо від'єднати живлення зараз, це допоможе продовжити термін служби акумулятора.")
    }
    if english.hasPrefix("It's at ") && english.hasSuffix(" °C while plugged in. Unplugging for a while helps it last longer.") {
        return english.replacingOccurrences(of: "It's at ", with: "Температура становить ").replacingOccurrences(of: " °C while plugged in. Unplugging for a while helps it last longer.", with: " °C під час заряджання. Тимчасове від'єднання живлення допоможе продовжити термін служби акумулятора.")
    }
    if english.hasPrefix("On battery · ") && english.hasSuffix(" left") {
        return english.replacingOccurrences(of: "On battery · ", with: "Від акумулятора · залишилося ").replacingOccurrences(of: " left", with: "")
    }
    if english.hasPrefix("Active · ") && english.hasSuffix(" left") {
        return english.replacingOccurrences(of: "Active · ", with: "Активно · залишилося ").replacingOccurrences(of: " left", with: "")
    }
    if english.hasPrefix("Output: ") { return english.replacingOccurrences(of: "Output: ", with: "Вихід: ") }
    if english.hasPrefix("Input: ") { return english.replacingOccurrences(of: "Input: ", with: "Вхід: ") }
    if english.hasPrefix("Nothing matches “") {
        return english.replacingOccurrences(of: "Nothing matches “", with: "Нічого не знайдено за запитом «").replacingOccurrences(of: "”", with: "»")
    }
    if english.hasPrefix("The average covers the chip's ") {
        return english.replacingOccurrences(of: "The average covers the chip's ", with: "Середнє значення охоплює ").replacingOccurrences(of: " sensors. Apple silicon doesn't publish per-core temperature: the diodes are numbered and which sits next to which isn't documented.", with: " датчиків чипа. Apple silicon не показує температуру кожного ядра: діоди пронумеровані, але їхнє розташування не документовано.")
    }
    if english.hasPrefix("See all ") && english.hasSuffix(" sensors") {
        return english.replacingOccurrences(of: "See all ", with: "Переглянути всі ").replacingOccurrences(of: " sensors", with: " датчиків")
    }
    if english.hasPrefix("Warn if it goes above ") {
        return english.replacingOccurrences(of: "Warn if it goes above ", with: "Сповіщати, якщо значення перевищує ").replacingOccurrences(of: "% for half a minute straight.", with: "% протягом 30 секунд поспіль.")
    }
    if english.hasPrefix("Below ") && english.hasSuffix(" GB free.") {
        return english.replacingOccurrences(of: "Below ", with: "Менше ніж ").replacingOccurrences(of: " GB free.", with: " ГБ вільного місця.")
    }
    if english.hasPrefix("Below ") && english.hasSuffix("% and unplugged.") {
        return english.replacingOccurrences(of: "Below ", with: "Менше ніж ").replacingOccurrences(of: "% and unplugged.", with: "% і без під'єднаного живлення.")
    }
    if english.hasPrefix("When it reaches ") && english.contains("% while plugged in.") {
        return english.replacingOccurrences(of: "When it reaches ", with: "Коли заряд досягне ").replacingOccurrences(of: "% while plugged in. To stay below macOS's own limit, which starts at 80%.", with: "% під час заряджання. Це дає змогу не перевищувати системне обмеження macOS, яке починається з 80%.")
    }
    if english.hasPrefix("Above ") && english.contains(" °C while plugged in") {
        return english.replacingOccurrences(of: "Above ", with: "Понад ").replacingOccurrences(of: " °C while plugged in, which is when it wears the most.", with: " °C під час заряджання, коли акумулятор зношується найбільше.")
    }
    if english.hasPrefix("Sends one now so you can see where and how they arrive.") {
        return "Надсилає тестове сповіщення, щоб ви побачили, де й у якому вигляді вони з'являються. Якщо ввімкнено Фокусування (Не турбувати, Робота тощо), macOS залишить його в Центрі сповіщень без показу на екрані."
    }
    if english.hasPrefix("Checked every minute, and only the cheap things:") {
        return "Перевіряється щохвилини лише те, що не потребує значних ресурсів: процесор, пам'ять, диск, температура й акумулятор. Температура акумулятора перевіряється лише під час заряджання раз на дві хвилини. Кожне сповіщення надсилається один раз і не повторюється, доки показники не повернуться до норми. Якщо всі сповіщення вимкнено, вимірювання не проводяться."
    }
    if english.hasPrefix("Condition: ") { return english.replacingOccurrences(of: "Condition: ", with: "Стан: ") }
    if english.hasSuffix(" rated cycles") { return english.replacingOccurrences(of: " rated cycles", with: " циклів за паспортом") }
    if english.hasSuffix(" cycles") { return english.replacingOccurrences(of: " cycles", with: " циклів") }
    if english.hasSuffix(" W charger") { return english.replacingOccurrences(of: " W charger", with: " Вт зарядний пристрій") }
    if english.hasSuffix(" efficiency · ") && english.contains(" performance") {
        return english.replacingOccurrences(of: " efficiency · ", with: " енергоефективних · ").replacingOccurrences(of: " performance", with: " продуктивних")
    }
    if english.contains(" of ") && english.hasSuffix(" GB") && english.contains("%") == false {
        return english.replacingOccurrences(of: " of ", with: " із ")
    }
    if english.hasPrefix("Pressure: ") { return english.replacingOccurrences(of: "Pressure: ", with: "Тиск на пам'ять: ") }
    if english.hasPrefix("Thermal state: ") { return english.replacingOccurrences(of: "Thermal state: ", with: "Тепловий стан: ") }
    if english.hasPrefix("Equalizer just for ") { return english.replacingOccurrences(of: "Equalizer just for ", with: "Еквалайзер лише для ") }
    if english.hasPrefix("Version ") && english.contains(" · ") { return english.replacingOccurrences(of: "Version ", with: "Версія ") }
    if english.hasSuffix(" items") && english.contains(" · ") {
        return english.replacingOccurrences(of: " · ", with: " · ").replacingOccurrences(of: " items", with: " елементів")
    }
    if english.hasPrefix("Move to Trash · ") { return english.replacingOccurrences(of: "Move to Trash · ", with: "Перемістити до Смітника · ") }
    if english.hasPrefix("Couldn't open ") { return english.replacingOccurrences(of: "Couldn't open ", with: "Не вдалося відкрити ") }
    if english.hasPrefix("Battery at ") && english.contains("%: keep awake will stop at ") {
        return english.replacingOccurrences(of: "Battery at ", with: "Заряд акумулятора ").replacingOccurrences(of: "%: keep awake will stop at ", with: "%: режим без сну вимкнеться за рівня ").replacingOccurrences(of: "%", with: "%")
    }
    if english.hasPrefix("Battery at ") && english.contains("%. The session will stop at ") {
        return english.replacingOccurrences(of: "Battery at ", with: "Заряд акумулятора ").replacingOccurrences(of: "%. The session will stop at ", with: "%. Сеанс завершиться за рівня ").replacingOccurrences(of: ", and if your lid is closed your Mac will go to sleep. Connect the charger to keep going.", with: ", а якщо кришку закрито, Mac перейде в режим сну. Під'єднайте зарядний пристрій, щоб продовжити.")
    }
    if english.hasPrefix("Session stopped: battery at ") {
        return english.replacingOccurrences(of: "Session stopped: battery at ", with: "Сеанс зупинено: заряд акумулятора ").replacingOccurrences(of: "%. If your lid was closed, your Mac has gone to sleep. Connect the charger to continue.", with: "%. Якщо кришку було закрито, Mac перейшов у режим сну. Під'єднайте зарядний пристрій, щоб продовжити.")
    }
    if english.hasPrefix("Work · pomodoro ") { return english.replacingOccurrences(of: "Work · pomodoro ", with: "Робота · Pomodoro ") }
    if english.hasPrefix("Pomodoro · ") { return english.replacingOccurrences(of: "Pomodoro · ", with: "Pomodoro · ") }
    if english.hasPrefix("Pomodoro ") && english.contains(" complete · ") {
        return english.replacingOccurrences(of: " complete · ", with: " завершено · перерва ").replacingOccurrences(of: " min break", with: " хв")
    }
    if english.hasPrefix("Pomodoro ") && english.hasSuffix(" starts.") { return english.replacingOccurrences(of: " starts.", with: " починається.") }
    if english.hasPrefix("Break over · pomodoro ") { return english.replacingOccurrences(of: "Break over · pomodoro ", with: "Перерву завершено · Pomodoro ") }
    if english.hasPrefix("The ") && english.contains(" min timer has finished.") {
        return english.replacingOccurrences(of: "The ", with: "Таймер на ").replacingOccurrences(of: " min timer has finished.", with: " хв завершився.")
    }
    if english.hasPrefix("Version ") && english.hasSuffix(" · free and open source") {
        let version = english.replacingOccurrences(of: "Version ", with: "").replacingOccurrences(of: " · free and open source", with: "")
        return "Версія \(version) · безкоштовний застосунок із відкритим кодом"
    }
    if english.hasPrefix("The app takes up ") {
        return english.replacingOccurrences(of: "The app takes up ", with: "Застосунок займає ")
    }
    if english.hasPrefix("Couldn't change it: ") {
        return english.replacingOccurrences(of: "Couldn't change it: ", with: "Не вдалося змінити: ")
    }
    if english.hasPrefix("Active · ") && english.hasSuffix(" left") {
        return english.replacingOccurrences(of: "Active · ", with: "Активно · залишилося ").replacingOccurrences(of: " left", with: "")
    }
    if english.hasPrefix("Stop if the battery drops below") {
        return "Зупинити, якщо заряд акумулятора впаде нижче…"
    }
    if english.hasPrefix("Move to Trash · ") {
        return english.replacingOccurrences(of: "Move to Trash · ", with: "Перемістити до Смітника · ")
    }
    if english.hasPrefix("Move ") && english.contains(" items belonging to ") && english.hasSuffix(" to the Trash?") {
        return english.replacingOccurrences(of: "Move ", with: "Перемістити ").replacingOccurrences(of: " items belonging to ", with: " елементів застосунку ").replacingOccurrences(of: " to the Trash?", with: " до Смітника?")
    }
    if english.hasPrefix("Nothing matches “") {
        return english.replacingOccurrences(of: "Nothing matches “", with: "Нічого не знайдено за запитом «").replacingOccurrences(of: "”", with: "»")
    }
    if english.hasPrefix("Show the icons") { return "Показати іконки" }
    if english.hasSuffix("s") && english.first?.isNumber == true && english.contains("s") {
        return english.replacingOccurrences(of: "s", with: " с")
    }
    if english.hasPrefix("Version ") && english.contains(" · ") {
        return english.replacingOccurrences(of: "Version ", with: "Версія ")
    }
    if english.hasPrefix("The ") && english.contains(" fixes in this version.") {
        let count = english.replacingOccurrences(of: "The ", with: "").replacingOccurrences(of: " fixes in this version.", with: "")
        return "У цій версії виправлено помилок: \(count)."
    }
    if english.hasPrefix("The ") && english.contains(" new things in this version.") {
        let count = english.replacingOccurrences(of: "The ", with: "").replacingOccurrences(of: " new things in this version.", with: "")
        return "У цій версії додано нових можливостей: \(count)."
    }
    if english.hasSuffix(" s ago"), let value = english.split(separator: " ").first {
        return "\(value) с тому"
    }
    if english.hasSuffix(" min ago"), let value = english.split(separator: " ").first {
        return "\(value) хв тому"
    }
    if english.hasSuffix(" h ago"), let value = english.split(separator: " ").first {
        return "\(value) год тому"
    }
    if english.hasSuffix(" days ago"), let value = english.split(separator: " ").first {
        return "\(value) дн. тому"
    }
    if english.hasPrefix("Opening AirDrop with "), english.hasSuffix(" files…") {
        let count = english.replacingOccurrences(of: "Opening AirDrop with ", with: "").replacingOccurrences(of: " files…", with: "")
        return "Відкриття AirDrop із файлами: \(count)…"
    }
    if english.hasSuffix(" files sent by AirDrop") {
        let count = english.replacingOccurrences(of: " files sent by AirDrop", with: "")
        return "Надіслано через AirDrop файлів: \(count)"
    }
    if english.hasPrefix("Battery at "), english.hasSuffix("% · charging") {
        return english.replacingOccurrences(of: "Battery at ", with: "Заряд акумулятора ").replacingOccurrences(of: "% · charging", with: "% · заряджається")
    }
    if english.hasPrefix("Battery at "), english.hasSuffix("% · plugged in") {
        return english.replacingOccurrences(of: "Battery at ", with: "Заряд акумулятора ").replacingOccurrences(of: "% · plugged in", with: "% · під'єднано до живлення")
    }
    if english.hasPrefix("Battery at "), english.hasSuffix("%") {
        return english.replacingOccurrences(of: "Battery at ", with: "Заряд акумулятора ")
    }
    if english.hasPrefix("Charging · full in ") {
        return english.replacingOccurrences(of: "Charging · full in ", with: "Заряджається · до повного заряду ")
    }
    if english.hasPrefix("On battery · "), english.hasSuffix(" left") {
        return english.replacingOccurrences(of: "On battery · ", with: "Від акумулятора · залишилося ").replacingOccurrences(of: " left", with: "")
    }
    if english.hasPrefix("full in ") {
        return english.replacingOccurrences(of: "full in ", with: "до повного заряду за ")
    }
    if english.hasPrefix("Brightness −"), english.hasSuffix("%") {
        return english.replacingOccurrences(of: "Brightness −", with: "Яскравість −")
    }
    if english.hasPrefix("Layout “") && english.contains(" saved · ") {
        return english.replacingOccurrences(of: "Layout “", with: "Розташування «").replacingOccurrences(of: "” saved · ", with: "» збережено · ").replacingOccurrences(of: " windows", with: " вікон")
    }
    if english.hasPrefix("“") && english.contains("” updated · ") {
        return english.replacingOccurrences(of: "” updated · ", with: "» оновлено · ").replacingOccurrences(of: "“", with: "«").replacingOccurrences(of: " windows", with: " вікон")
    }
    if english.hasPrefix("Layout “") && english.hasSuffix(" deleted") {
        return english.replacingOccurrences(of: "Layout “", with: "Розташування «").replacingOccurrences(of: "” deleted", with: "» видалено")
    }
    if english.hasPrefix("“") && english.contains("” freed · ") {
        return english.replacingOccurrences(of: "“", with: "«").replacingOccurrences(of: "” freed · ", with: "» звільнено · ").replacingOccurrences(of: " stays in Settings without a shortcut", with: " залишається в Параметрах без комбінації")
    }
    if english.hasPrefix("“") && english.contains("”") && english.hasSuffix(" windows placed") {
        return english.replacingOccurrences(of: "“", with: "«").replacingOccurrences(of: "”:", with: "»:").replacingOccurrences(of: " windows placed", with: " вікон розташовано")
    }
    if english.hasPrefix("Charging · full in ") {
        return english.replacingOccurrences(of: "Charging · full in ", with: "Заряджається · до повного заряду ")
    }
    if english.hasPrefix("Output: ") {
        return "Вихід: " + english.replacingOccurrences(of: "Output: ", with: "")
    }
    if english.hasPrefix("Input: ") {
        return "Вхід: " + english.replacingOccurrences(of: "Input: ", with: "")
    }
    if english.hasPrefix("Layout ") {
        return english.replacingOccurrences(of: "Layout ", with: "Розташування ")
    }
    if english.hasPrefix("Saved to ⌃⌥"), english.contains(" · tap to apply, hold to free it") {
        return english.replacingOccurrences(of: "Saved to ", with: "Збережено для ").replacingOccurrences(of: " · tap to apply, hold to free it", with: " · натисніть, щоб застосувати, утримуйте, щоб звільнити")
    }
    if english.hasPrefix("Couldn't open ") {
        return english.replacingOccurrences(of: "Couldn't open ", with: "Не вдалося відкрити ")
    }
    if english.hasPrefix("Hold ⌘Q to quit ") {
        return english.replacingOccurrences(of: "Hold ⌘Q to quit ", with: "Утримуйте ⌘Q, щоб закрити ")
    }
    if english.hasPrefix("The ") && english.contains(" min timer has finished.") {
        return english.replacingOccurrences(of: "The ", with: "Таймер на ").replacingOccurrences(of: " min timer has finished.", with: " хв завершився.")
    }
    if english.hasPrefix("Pomodoro ") && english.contains(" complete · ") && english.hasSuffix(" min break") {
        return english.replacingOccurrences(of: "Pomodoro ", with: "Pomodoro ").replacingOccurrences(of: " complete · ", with: " завершено · перерва ").replacingOccurrences(of: " min break", with: " хв")
    }
    if english.hasPrefix("Pomodoro ") && english.hasSuffix(" starts.") {
        return english.replacingOccurrences(of: " starts.", with: " починається.")
    }
    if english.hasPrefix("Break over · pomodoro ") {
        return english.replacingOccurrences(of: "Break over · pomodoro ", with: "Перерву завершено · Pomodoro ")
    }
    if english.hasPrefix("Process ") {
        return english.replacingOccurrences(of: "Process ", with: "Процес ")
    }
    if english.hasPrefix("Per-app volume: ") {
        return english.replacingOccurrences(of: "Per-app volume: ", with: "Гучність окремого застосунку: ")
    }
    if english.hasPrefix("Switched to ") {
        return english.replacingOccurrences(of: "Switched to ", with: "Перемкнуто на ")
    }
    if english.hasPrefix("No window matches ") {
        return english.replacingOccurrences(of: "No window matches ", with: "Не знайдено вікон за запитом ")
    }
    if english.hasPrefix("Move to Trash · ") {
        return english.replacingOccurrences(of: "Move to Trash · ", with: "Перемістити до Смітника · ")
    }
    if english.hasPrefix("Move ") && english.contains(" items belonging to ") && english.hasSuffix(" to the Trash?") {
        return english.replacingOccurrences(of: "Move ", with: "Перемістити ").replacingOccurrences(of: " items belonging to ", with: " елементів застосунку ").replacingOccurrences(of: " to the Trash?", with: " до Смітника?")
    }
    if english.hasPrefix("Couldn't copy the app: ") {
        return english.replacingOccurrences(of: "Couldn't copy the app: ", with: "Не вдалося скопіювати застосунок: ")
    }
    if english.hasPrefix("Couldn't put the app in place: ") {
        return english.replacingOccurrences(of: "Couldn't put the app in place: ", with: "Не вдалося розмістити застосунок: ")
    }
    if english.hasPrefix("The app is no longer the one that was checked") {
        return "Застосунок більше не відповідає перевіреному: нічого не встановлено."
    }
    if english.hasPrefix("What the image holds isn't a real app") {
        return "Образ містить не справжній застосунок (а посилання): нічого не встановлено."
    }
    if english.hasPrefix("Couldn't keep the “downloaded from the Internet” mark") {
        return "Не вдалося зберегти позначку «завантажено з Інтернету»: нічого не встановлено."
    }
    if english.hasPrefix("The image changed after it was checked") {
        return "Образ змінився після перевірки: нічого не встановлено."
    }
    if english.hasPrefix("Couldn't read the whole app on the image") {
        return "Не вдалося прочитати весь застосунок в образі: відкриваємо його."
    }
    if english.hasPrefix("This image doesn't hold a single app") {
        return "В образі немає одного окремого застосунку: відкриваємо його."
    }
    if english.hasPrefix("Couldn't authorize") {
        return "Не вдалося авторизуватися."
    }
    if english.hasPrefix("Couldn't read the device ") || english.hasPrefix("couldn't read the device ") {
        return english.replacingOccurrences(of: "couldn't read the device ", with: "не вдалося зчитати пристрій ").replacingOccurrences(of: "Couldn't read the device ", with: "Не вдалося зчитати пристрій ")
    }
    if english.hasPrefix("couldn't read the audio format ") {
        return english.replacingOccurrences(of: "couldn't read the audio format ", with: "не вдалося зчитати аудіоформат ")
    }
    if english.hasPrefix("couldn't start the mixer ") {
        return english.replacingOccurrences(of: "couldn't start the mixer ", with: "не вдалося запустити мікшер ")
    }
    if english.hasPrefix("couldn't create the mixer ") {
        return english.replacingOccurrences(of: "couldn't create the mixer ", with: "не вдалося створити мікшер ")
    }
    if english.hasPrefix("couldn't capture the app's audio ") {
        return english.replacingOccurrences(of: "couldn't capture the app's audio ", with: "не вдалося перехопити звук застосунку ")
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
