//
//  LanguageSelectionView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 02/04/2026.
//

import SwiftUI

struct LanguageSelectionView: View {
    @EnvironmentObject var language: AppLanguage

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 28) {
                Spacer()

                Text("RYZON")
                    .font(.system(size: 34, weight: .heavy))
                    .foregroundColor(.white)

                Text("Choose your language".localized)
                    .font(.title3)
                    .foregroundColor(.gray)

                VStack(spacing: 14) {
                    languageButton(title: "Français", code: "FR", isSelected: language.current == "fr") {
                        language.setFrench()
                    }

                    languageButton(title: "English", code: "EN", isSelected: language.current == "en") {
                        language.setEnglish()
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 28)
        }
    }

    private func languageButton(
        title: String,
        code: String,
        isSelected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.title3.weight(.bold))
                    .foregroundColor(isSelected ? .black : .white)

                Spacer()

                Text(code)
                    .font(.title3.weight(.bold))
                    .foregroundColor(isSelected ? .black.opacity(0.75) : .gray)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 22)
            .background(isSelected ? Color.orange : Color.white.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 22))
        }
        .buttonStyle(.plain)
    }
}
