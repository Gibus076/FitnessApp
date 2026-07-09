//
//  HomeDashboardView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import SwiftUI

struct HomeDashboardView: View {
    @EnvironmentObject var sessionStore: AppSessionStore
    @EnvironmentObject var language: AppLanguage
    @StateObject private var customWorkoutStore = CustomWorkoutStore()

    private var workouts: [Workout] {
        guard let profile = sessionStore.profile else { return [] }
        return WorkoutGenerator.workouts(for: profile)
    }

    private var todayWorkout: Workout? {
        let today = currentWeekday()
        return workouts.first(where: { $0.name.hasPrefix(today) }) ??
               workouts.first(where: { $0.name.localizedCaseInsensitiveContains(today) })
    }

    private var todayCustomWorkout: CustomWorkout? {
        customWorkoutStore.workoutForToday()
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 28) {
                    Spacer(minLength: 12)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("RYZON")
                            .font(.system(size: 42, weight: .heavy))
                            .foregroundColor(.white)

                        Text(homeSubtitle.localized)
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.78))
                    }

                    Group {
                        if let profile = sessionStore.profile, profile.level == .expert {
                            if let todayCustomWorkout {
                                NavigationLink {
                                    CustomWorkoutSessionView(
                                        workoutName: todayCustomWorkout.name,
                                        exercises: todayCustomWorkout.exercises
                                    )
                                } label: {
                                    mainStartCard(
                                        title: "Commencer".localized,
                                        subtitle: "\(todayCustomWorkout.assignedDay.rawValue.localized) • \(todayCustomWorkout.name)"
                                    )
                                }
                                .buttonStyle(.plain)
                            } else {
                                NavigationLink {
                                    SavedCustomWorkoutsView(store: customWorkoutStore)
                                } label: {
                                    mainStartCard(
                                        title: "Commencer".localized,
                                        subtitle: "Aucune séance perso prévue aujourd’hui".localized
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        } else {
                            if let todayWorkout {
                                NavigationLink {
                                    WorkoutSessionView(workout: todayWorkout)
                                } label: {
                                    mainStartCard(
                                        title: "Commencer".localized,
                                        subtitle: todayWorkout.name
                                    )
                                }
                                .buttonStyle(.plain)
                            } else {
                                NavigationLink {
                                    WorkoutLevelView(level: currentLevelLabel)
                                } label: {
                                    mainStartCard(
                                        title: "Commencer".localized,
                                        subtitle: "Ton planning t’attend".localized
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    VStack(spacing: 14) {
                        NavigationLink {
                            if let profile = sessionStore.profile, profile.level == .expert {
                                SavedCustomWorkoutsView(store: customWorkoutStore)
                            } else {
                                WorkoutLevelView(level: currentLevelLabel)
                            }
                        } label: {
                            simpleCard(title: "Planning".localized, icon: "calendar")
                        }
                        .buttonStyle(.plain)

                        NavigationLink {
                            ExercisesView()
                        } label: {
                            simpleCard(title: "Exercices".localized, icon: "figure.strengthtraining.traditional")
                        }
                        .buttonStyle(.plain)

                        NavigationLink {
                            CustomWorkoutsView()
                        } label: {
                            simpleCard(title: "Personnalisé".localized, icon: "slider.horizontal.3")
                        }
                        .buttonStyle(.plain)
                    }

                    Spacer()

                    Button(role: .destructive) {
                        sessionStore.resetOnboarding()
                        language.resetLanguage()
                    } label: {
                        Text("Recommencer la configuration".localized)
                            .font(.footnote)
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .onAppear {
            customWorkoutStore.load()
        }
    }

    private var homeSubtitle: String {
        guard let profile = sessionStore.profile else {
            return "Prêt pour ta séance ?"
        }

        switch profile.level {
        case .beginner:
            return "Simple, clair, efficace."
        case .intermediate:
            return "Passe au niveau supérieur."
        case .expert:
            return "Crée et lance ta séance librement."
        }
    }

    private var currentLevelLabel: String {
        guard let profile = sessionStore.profile else { return "Débutant".localized }

        switch profile.level {
        case .beginner:
            return "Débutant".localized
        case .intermediate:
            return "Intermédiaire".localized
        case .expert:
            return "Personnalisé".localized
        }
    }

    private func currentWeekday() -> String {
        let weekday = Calendar.current.component(.weekday, from: Date())

        let daysFR = ["Dimanche", "Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi"]
        let daysEN = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]

        let lang = UserDefaults.standard.string(forKey: "selected_app_language") ?? "fr"
        return lang == "en" ? daysEN[weekday - 1] : daysFR[weekday - 1]
    }

    private func mainStartCard(title: String, subtitle: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.82))
                    .lineLimit(2)
            }

            Spacer()

            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 56, height: 56)

                Image(systemName: "play.fill")
                    .font(.title3)
                    .foregroundColor(.black)
                    .padding(.leading, 2)
            }
        }
        .padding(22)
        .background(
            LinearGradient(
                colors: [Color.orange, Color.orange.opacity(0.82)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .shadow(color: Color.orange.opacity(0.22), radius: 16, x: 0, y: 8)
    }

    private func simpleCard(title: String, icon: String) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.07))
                    .frame(width: 50, height: 50)

                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(.orange)
            }

            Text(title)
                .font(.headline)
                .foregroundColor(.white)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}

#Preview {
    HomeDashboardView()
        .environmentObject(AppSessionStore())
        .environmentObject(AppLanguage())
}
