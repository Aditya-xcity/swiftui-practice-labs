# SwiftUI Practice Labs

A collection of **25 independent iOS example apps** for learning SwiftUI. The projects cover state and bindings, forms, lists, navigation, charts, Observation, and local data storage.

## Screenshots

A selection of screens captured from the running apps. The full-size images are available in [docs/screenshots](docs/screenshots).

| State and bindings | Swift Charts |
| --- | --- |
| <img src="docs/screenshots/bindings.png" alt="Bindings app showing its list of exercises" width="240"> | <img src="docs/screenshots/charts.png" alt="Student enrollment displayed as grouped bars in Swift Charts" width="240"> |

| Shopping list | Student form |
| --- | --- |
| <img src="docs/screenshots/shopping-list.png" alt="Shopping list with editable names, bought toggles, and quantity steppers" width="240"> | <img src="docs/screenshots/student-form.png" alt="Student details form with cohort, team, name, roll number, and specialization controls" width="240"> |

## Explore the projects

| Topic | Project folders |
| --- | --- |
| State, bindings, and basic controls | [SwiftUIPractice](Projects/SwiftUIPractice), [BindingExercises](Projects/BindingExercises), [StateAndBindings](Projects/StateAndBindings) |
| Lists, disclosure groups, and hierarchies | [Lists](Projects/Lists), [DisclosureGroups](Projects/DisclosureGroups) |
| Forms and input | [Forms](Projects/Forms) |
| Navigation and toolbars | [Navigation](Projects/Navigation), [NavigationBars](Projects/NavigationBars), [Toolbars](Projects/Toolbars) |
| Sheets, alerts, and popovers | [Presentations](Projects/Presentations) |
| Tabs, clocks, and tasks | [TabViewExamples](Projects/TabViewExamples), [ClockTabs](Projects/ClockTabs), [Tasks](Projects/Tasks) |
| Charts and data visualization | [Charts](Projects/Charts) |
| Observation and persistence | [Observation](Projects/Observation), [DataModels](Projects/DataModels) |

The data-model examples include an in-memory counter, a shopping list, an ObservableObject-to-Observation migration, JSON persistence, and SwiftData notes.

## Get started

### Requirements

- macOS with **Xcode 27.2**, or a compatible newer version.
- An installed iOS simulator runtime.

### Open and run

```sh
git clone https://github.com/Aditya-xcity/swiftui-practice-labs.git
cd swiftui-practice-labs
open Endgame.xcworkspace
```

1. Select an example scheme, such as `ChartsGallery`, `ObservationGallery`, `NotesExample`, or `Tasks`.
2. Choose an available iPhone or iPad simulator.
3. Press **Command-R** to build and run the selected app.

You can also open any `.xcodeproj` inside `Projects/` directly. Each example builds independently and has its own views and models.

## Repository contents

- `Projects/` contains the Swift source, assets, Xcode projects, and shared schemes.
- `Endgame.xcworkspace` brings the example projects together in Xcode.
- `docs/screenshots/` contains the app images embedded above.
- `.gitignore` excludes Xcode build output, personal user state, credentials, and local submission artifacts.

The examples use Apple frameworks including **SwiftUI**, **Swift Charts**, **Observation**, **Combine**, and **SwiftData**.
