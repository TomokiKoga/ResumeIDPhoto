import SwiftUI

enum AppTab: Hashable { case idphoto, resume, saved }

struct ContentView: View {
    @State private var tab: AppTab = .idphoto
    var body: some View {
        TabView(selection: $tab) {
            IDPhotoView()
                .tabItem { Label("証明写真", systemImage: "camera") }
                .tag(AppTab.idphoto)

            ResumeFormView()
                .tabItem { Label("履歴書", systemImage: "doc.text") }
                .tag(AppTab.resume)

            SavedItemsView()
                .tabItem { Label("保存", systemImage: "tray.full") }
                .tag(AppTab.saved)
        }
    }
}

struct ResumeFormView: View { var body: some View { NavigationStack { Text("履歴書フォーム（仮）").navigationTitle("履歴書") } } }
struct SavedItemsView: View { var body: some View { NavigationStack { Text("保存一覧（仮）").navigationTitle("保存") } } }
