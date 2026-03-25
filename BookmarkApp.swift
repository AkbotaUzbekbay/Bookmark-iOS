

import SwiftUI

@main
struct BookmarkApp: App {
    @StateObject private var store = BookmarkStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
