//
//  ProgressScreenView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct ProgressScreenView: View {
    
    let trackedExercises = [
        "Développé couché barre",
        "Développé incliné haltères",
        "Pompes",
        "Tractions pronation",
        "Tirage vertical",
        "Rowing barre",
        "Tirage horizontal poulie",
        "Développé militaire haltères",
        "Élévations latérales",
        "Curl barre",
        "Curl haltères alterné",
        "Extension triceps poulie",
        "Dips",
        "Squat",
        "Presse à cuisses",
        "Fentes marchées",
        "Leg curl",
        "Leg extension",
        "Crunch",
        "Gainage planche"
    ]
    
    var savedProgress: [(name: String, weight: Int)] {
        trackedExercises.compactMap { exercise in
            if let saved = UserDefaults.standard.string(forKey: "weight_\(exercise)"),
               let weight = Int(saved) {
                return (exercise, weight)
            }
            return nil
        }
        .sorted { $0.weight > $1.weight }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                VStack(alignment: .leading, spacing: 6) {
                    Text("Progression")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Tes derniers poids enregistrés")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                if savedProgress.isEmpty {
                    
                    VStack(spacing: 16) {
                        
                        Image(systemName: "chart.line.downtrend.xyaxis")
                            .font(.system(size: 42))
                            .foregroundColor(.orange)
                        
                        Text("Aucune progression")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text("Commence une séance et ajoute tes poids pour voir ta progression.")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(30)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    
                } else {

                    ForEach(savedProgress, id: \.name) { item in
                        
                        HStack(spacing: 16) {
                            
                            ZStack {
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.orange.opacity(0.2))
                                    .frame(width: 50, height: 50)
                                
                                Image(systemName: "dumbbell.fill")
                                    .foregroundColor(.orange)
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                
                                Text(item.name)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text("Dernier poids")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Text("\(item.weight) kg")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.orange)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.07),
                                    Color.white.opacity(0.04)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color.white.opacity(0.05))
                        )
                    }
                }
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ProgressScreenView()
    }
}
