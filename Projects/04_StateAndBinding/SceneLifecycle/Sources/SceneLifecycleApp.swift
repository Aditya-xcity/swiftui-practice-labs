import SwiftUI

@main
struct SceneLifecycleApp: App {
    @Environment(\.scenePhase) var scenePhase
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase){
            switch scenePhase {
            case .background:
                print("Scene Background")
            case .inactive:
                print("Scene Inactive")
            case .active:
                print("Scene Active")
            default:
                print("Scene unknown")
            }
        }
    }
}
