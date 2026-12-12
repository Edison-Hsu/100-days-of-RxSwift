//
//  SwiftUIProjectsApp.swift
//  SwiftUIProjects
//
//  SwiftUI versions of the 40 projects, side by side with the
//  UIKit + RxSwift versions in the numbered folders of this repository.
//

import SwiftUI

@main
struct SwiftUIProjectsApp: App {
    var body: some Scene {
        WindowGroup {
            ProjectListView()
        }
    }
}
