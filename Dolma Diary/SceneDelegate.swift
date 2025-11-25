import UIKit
import SwiftUI

@available(iOS 16.0, *)
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let windowScene = scene as? UIWindowScene else { return }
        print("SceneDelegate: willConnectTo called with windowScene = \(windowScene)")

        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = .systemBackground

        // TEMP: Use a known-good placeholder to isolate black screen issues
//        let rootView = ZStack {
//            Color.yellow.ignoresSafeArea()
//            VStack(spacing: 16) {
//                Text("It works!")
//                    .font(.largeTitle)
//                    .bold()
//                Text("If you can see this, the issue is likely inside ContentView().")
//                    .multilineTextAlignment(.center)
//                    .padding(.horizontal)
//            }
//        }
        let contentView = ContentView()

        window.rootViewController = UIHostingController(rootView: contentView)
        self.window = window
        window.makeKeyAndVisible()
        print("SceneDelegate: window made key and visible")
    }
}
