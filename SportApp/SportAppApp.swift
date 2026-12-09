import SwiftUI

@main
struct SportAppApp: App {
    var body: some Scene {
        WindowGroup {
            WebContainerView()
                .ignoresSafeArea()
                .background(Color.white)
        }
    }
}
