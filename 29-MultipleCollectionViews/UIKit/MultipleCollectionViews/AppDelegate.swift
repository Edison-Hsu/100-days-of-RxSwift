//
//  AppDelegate.swift
//  MultipleCollectionViews
//
//  The UI is built in code, without a storyboard: the window's root is a
//  navigation controller around ViewController.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        let root = ViewController()
        root.title = "Multiple Collection Views"
        window.rootViewController = UINavigationController(rootViewController: root)
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}
