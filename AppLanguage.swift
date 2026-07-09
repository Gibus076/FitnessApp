//
//  AppLanguage.swift
//  MuscuApp
//
//  Created by Erwan Leger on 02/04/2026.
//

import Foundation
import SwiftUI
import Combine

final class AppLanguage: ObservableObject {
    @Published var current: String

    init() {
        self.current = UserDefaults.standard.string(forKey: "app_language") ?? ""
    }

    func setFrench() {
        current = "fr"
        UserDefaults.standard.set("fr", forKey: "app_language")
    }

    func setEnglish() {
        current = "en"
        UserDefaults.standard.set("en", forKey: "app_language")
    }

    func resetLanguage() {
        current = ""
        UserDefaults.standard.removeObject(forKey: "app_language")
    }
}
