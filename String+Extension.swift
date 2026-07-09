//
//  String+Extension.swift
//  MuscuApp
//
//  Created by Erwan Leger on 07/04/2026.
//

import Foundation

extension String {
    var localized: String {
        let lang = UserDefaults.standard.string(forKey: "app_language") ?? "fr"

        guard
            let path = Bundle.main.path(forResource: lang, ofType: "lproj"),
            let bundle = Bundle(path: path)
        else {
            return NSLocalizedString(self, comment: "")
        }

        return NSLocalizedString(self, tableName: nil, bundle: bundle, value: self, comment: "")
    }
}
