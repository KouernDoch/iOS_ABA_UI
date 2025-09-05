//
//  ABA_UIApp.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

@main
struct ABA_UIApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var application
    var body: some Scene {
        WindowGroup {
            HomePageView()
        }
    }
}

class AppDelegate: NSObject,UIApplicationDelegate{
    static  let lockOrientation = UIInterfaceOrientationMask.portrait
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return AppDelegate.lockOrientation
    }
}
