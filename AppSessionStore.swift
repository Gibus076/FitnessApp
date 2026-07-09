//
//  AppSessionStore.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import SwiftUI
import Combine

final class AppSessionStore: ObservableObject {
    @AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding: Bool = false
    @AppStorage("userProfileData") private var userProfileData: Data = Data()

    @Published var profile: UserProfile?

    init() {
        loadProfile()
    }

    func loadProfile() {
        guard !userProfileData.isEmpty else {
            profile = nil
            return
        }

        do {
            profile = try JSONDecoder().decode(UserProfile.self, from: userProfileData)
        } catch {
            profile = nil
            print("Erreur loadProfile: \(error)")
        }
    }

    func saveProfile(_ profile: UserProfile) {
        do {
            let data = try JSONEncoder().encode(profile)
            userProfileData = data
            self.profile = profile
            hasCompletedOnboarding = true

            NotificationManager.requestAuthorizationAndSchedule(for: profile)
        } catch {
            print("Erreur saveProfile: \(error)")
        }
    }

    func updateProfile(_ profile: UserProfile) {
        saveProfile(profile)
    }

    func resetOnboarding() {
        hasCompletedOnboarding = false
        userProfileData = Data()
        profile = nil
        NotificationManager.removeAllProfileNotifications()
    }
}
