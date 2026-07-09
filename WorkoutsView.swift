//
//  WorkoutsView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct WorkoutsView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
                NavigationLink {
                    WorkoutLevelView(level: "Débutant")
                } label: {
                    levelCard(
                        title: "Débutant",
                        subtitle: "Séances courtes • max 1h",
                        icon: "flame.fill"
                    )
                }
                
                NavigationLink {
                    WorkoutLevelView(level: "Intermédiaire")
                } label: {
                    levelCard(
                        title: "Intermédiaire",
                        subtitle: "Séances plus complètes",
                        icon: "bolt.fill"
                    )
                }
                
                NavigationLink {
                    CustomWorkoutsView()
                } label: {
                    levelCard(
                        title: "Personnalisé",
                        subtitle: "Crée ta propre séance",
                        icon: "slider.horizontal.3"
                    )
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Séances")
    }
    
    func levelCard(title: String, subtitle: String, icon: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.orange)
                .frame(width: 46, height: 46)
                .background(Color.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview {
    NavigationStack {
        WorkoutsView()
    }
}
