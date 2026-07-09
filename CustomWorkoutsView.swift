//
//  CustomWorkoutsView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct CustomWorkoutsView: View {
    @StateObject private var store = CustomWorkoutStore()

    var body: some View {
        TabView {
            NavigationStack {
                CreateCustomWorkoutView(store: store)
                    .background(Color.black.ignoresSafeArea())
                    .navigationTitle("Créer".localized)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Créer".localized, systemImage: "plus.circle.fill")
            }

            NavigationStack {
                SavedCustomWorkoutsView(store: store)
                    .background(Color.black.ignoresSafeArea())
                    .navigationTitle("Mes séances".localized)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("Mes séances".localized, systemImage: "folder.fill")
            }
        }
        .tint(.orange)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Personnalisé".localized)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CustomWorkoutsView()
            .preferredColorScheme(.dark)
    }
}
