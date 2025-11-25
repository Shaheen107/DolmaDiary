import UIKit
import SwiftUI

@available(iOS 16.0, *)
@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {

        // If the app isn't using UIScene (no Application Scene Manifest), set up the window here.
        if #available(iOS 13.0, *) {
            if !UIApplication.shared.supportsMultipleScenes {
                let window = UIWindow(frame: UIScreen.main.bounds)
                window.backgroundColor = .systemBackground
                window.rootViewController = UIHostingController(rootView: ContentView())
                window.makeKeyAndVisible()
                self.window = window
                print("AppDelegate: Window made key and visible (no scenes)")
            } else {
                print("AppDelegate: Scenes enabled; SceneDelegate will create the window")
            }
        } else {
            let window = UIWindow(frame: UIScreen.main.bounds)
            window.backgroundColor = .systemBackground
            window.rootViewController = UIHostingController(rootView: ContentView())
            window.makeKeyAndVisible()
            self.window = window
            print("AppDelegate: Window made key and visible (iOS < 13)")
        }

        return true
    }

    // MARK: - UIScene Support
    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {

        let config = UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
        config.delegateClass = SceneDelegate.self
        return config
    }
}
