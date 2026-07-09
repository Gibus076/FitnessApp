//
//  ContentView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var sessionStore: AppSessionStore
    @EnvironmentObject var language: AppLanguage

    var body: some View {
        Group {
            if language.current.isEmpty {
                LanguageSelectionView()
            } else if sessionStore.hasCompletedOnboarding {
                HomeDashboardView()
            } else {
                OnboardingView()
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppSessionStore())
        .environmentObject(AppLanguage())
}
