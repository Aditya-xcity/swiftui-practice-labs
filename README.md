# SwiftUI Practice Labs

A collection of 39 small Xcode projects for learning SwiftUI through focused examples. Projects are grouped by concept and arranged in a recommended learning order. Each project stays self-contained so you can open an exercise and study its source directly.

## Screenshots

| State and bindings | Swift Charts |
| --- | --- |
| <img src="docs/screenshots/bindings.png" alt="Bindings app showing its list of exercises" width="240"> | <img src="docs/screenshots/charts.png" alt="Student enrollment displayed as grouped bars in Swift Charts" width="240"> |

| Shopping list | Student form |
| --- | --- |
| <img src="docs/screenshots/shopping-list.png" alt="Shopping list with editable names, bought toggles, and quantity steppers" width="240"> | <img src="docs/screenshots/student-form.png" alt="Student details form with cohort, team, name, roll number, and specialization controls" width="240"> |

## Learning path and exercise index

### 01. Stacks and layouts

- [GridExamples](Projects/01_StacksAndLayouts/GridExamples) — `Grid` and `GridRow`, uneven layouts, a calculator layout, and a reusable button modifier.
- [StoreGrid](Projects/01_StacksAndLayouts/StoreGrid) — app cards and a recommended-app grid.

### 02. Grids and lazy views

- [FlagGrid](Projects/02_GridsAndLazyViews/FlagGrid) — display flag assets with a `LazyVStack` and a `LazyVGrid`.

### 03. Dynamic views

- [CollectionExamples](Projects/03_DynamicViews/CollectionExamples) — add books to a state-backed collection.
- [DynamicListExamples](Projects/03_DynamicViews/DynamicListExamples) — learning categories, menu items, movie cards, and a workout schedule.

### 04. State and binding

- [BindingExercises](Projects/04_StateAndBinding/BindingExercises) — editable greetings and button- and Picker-based color selection.
- [ColorBinding](Projects/04_StateAndBinding/ColorBinding) — state-driven color changes.
- [FriendList](Projects/04_StateAndBinding/FriendList) — add names to a state-backed list.
- [SceneLifecycle](Projects/04_StateAndBinding/SceneLifecycle) — respond to scene lifecycle changes.

### 05. SwiftUI controls

- [ControlExercises](Projects/05_SwiftUIControls/ControlExercises) — greeting, light switch, counter, favorite color, password checker, tip calculator, coffee order, login, settings, profile editor, and quiz setup.

### 06. Lists and `ForEach`

- [ComprehensiveListExercises](Projects/06_ListsAndForEach/ComprehensiveListExercises) — contacts, names, shopping, expenses, movies, timetables, FAQs, controlled disclosure, and company hierarchy.
- [ForEachList](Projects/06_ListsAndForEach/ForEachList) — create list rows from collections with `ForEach`.
- [FriendsList](Projects/06_ListsAndForEach/FriendsList) — display a list of friends.
- [ListPracticalExercises](Projects/06_ListsAndForEach/ListPracticalExercises) — contacts, movies, student names, shopping, expenses, FAQs, controlled expansion, timetables, company hierarchy, and a book library.
- [MenuList](Projects/06_ListsAndForEach/MenuList) — organize menu items in a list.
- [SettingsList](Projects/06_ListsAndForEach/SettingsList) — build a settings-style list.
- [TaskList](Projects/06_ListsAndForEach/TaskList) — task tabs, completion state, profile editing, and local task storage.

### 07. Disclosure and outline groups

- [BookCollection](Projects/07_DisclosureAndOutlineGroup/BookCollection) — book collections, FAQ disclosure groups, and a folder outline.
- [FolderOutline](Projects/07_DisclosureAndOutlineGroup/FolderOutline) — expandable FAQs and a recursive folder hierarchy.

### 08. Observation and bindable

- [ObservationGallery](Projects/08_ObservationAndBindable/ObservationGallery) — observable models, bindable state, and connected views.

### 09. Navigation stack

- [NavigationGallery](Projects/09_NavigationStack/NavigationGallery) — navigation links, destinations, contacts, profiles, and a course explorer.
- [NotesApp](Projects/09_NavigationStack/NotesApp) — navigate between a notes list and note details.

### 10. Navigation path

- [NavigationPathExamples](Projects/10_NavigationPath/NavigationPathExamples) — typed and untyped navigation paths, push/pop controls, custom back behavior, and a full-screen photo.

### 11. Toolbars

- [NavigationBarDemo](Projects/11_Toolbars/NavigationBarDemo) — navigation bar and title examples.
- [NavigationBarExamples](Projects/11_Toolbars/NavigationBarExamples) — navigation bar appearance and behavior.
- [ToolbarExamples](Projects/11_Toolbars/ToolbarExamples) — toolbar items and placements.

### 12. Presentation styles

- [PresentationExamples](Projects/12_PresentationStyles/PresentationExamples) — common SwiftUI presentation styles.

### 13. `TabView`

- [ClockTabExamples](Projects/13_TabView/ClockTabExamples) — world clock, saved alarms, stopwatch, countdown timer, profile presentation, and page-style tabs.
- [TabViewActivities](Projects/13_TabView/TabViewActivities) — clock, task, and nested tab examples.
- [TabViewExamples](Projects/13_TabView/TabViewExamples) — page-style swiping and separate store, task, and profile tab layouts.

### 14. Charts

- [ChartsGallery](Projects/14_Charts/ChartsGallery) — chart-based data visualizations.
- [PieChartExamples](Projects/14_Charts/PieChartExamples) — pie chart data and presentation.

### 15. Forms

- [StudentAndEventForms](Projects/15_Forms/StudentAndEventForms) — student registration and event forms.

### 16. Data models and persistence

- [CounterExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/01_Counter) — model-backed counter state.
- [ShoppingExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/02_ShoppingList) — a model-backed shopping list.
- [ObservableObjectExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/03_ObservationMigration/Before) — the `ObservableObject` approach.
- [ObservationExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/03_ObservationMigration/After) — migrate the model to Observation.
- [PersistenceExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/04_JSONPersistence) — save and restore data with JSON.
- [NotesExample](Projects/16_DataModelsAndPersistence/DataModelsExamples/05_SwiftDataNotes) — persist notes with SwiftData.

## Open and run an exercise

You need macOS, Xcode, and an iOS simulator runtime compatible with the selected project.

1. Clone the repository and open `Endgame.xcworkspace` in Xcode.
2. Select the project and app target for the exercise you want to run.
3. Choose an available iPhone or iPad simulator, then build and run.

To work on one exercise alone, open its `.xcodeproj` from the linked folder instead. Projects have their own targets and may use different SwiftUI APIs, so choose an Xcode version and simulator runtime that support the selected project.

The `StudentAndEventForms` project bundle contains a `project.xcproj` manifest rather than the standard `project.pbxproj` file. Its compatibility should be checked in Xcode on macOS.

## Repository layout

- `Projects/` contains the numbered topic folders, source files, assets, Xcode projects, and shared schemes.
- `Endgame.xcworkspace` references all 39 retained project bundles.
- `docs/screenshots/` contains selected screenshots of example apps.

The examples use Apple frameworks such as SwiftUI, Swift Charts, Observation, Combine, and SwiftData. No third-party dependencies are required.
