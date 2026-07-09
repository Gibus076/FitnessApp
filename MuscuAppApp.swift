//
//  MuscuAppApp.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

@main
struct MuscuAppApp: App {
    @StateObject private var sessionStore = AppSessionStore()
    @StateObject private var language = AppLanguage()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(sessionStore)
                .environmentObject(language)
        }
    }
}
