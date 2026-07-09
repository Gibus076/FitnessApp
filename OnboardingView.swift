//
//  OnboardingView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var sessionStore: AppSessionStore

    @State private var step = 0

    @State private var level: UserLevel?
    @State private var goal: UserGoal = .muscle
    @State private var place: TrainingPlace = .gym
    @State private var duration: Int = 45
    @State private var priorities: Set<UserPriority> = [.fullBody]
    @State private var notifTime = defaultNotificationDate()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {
                Text(title.localized)
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text(subtitle.localized)
                    .foregroundColor(.gray)

                content

                Spacer()

                HStack(spacing: 12) {
                    if step > 0 && level != .expert {
                        Button {
                            step -= 1
                        } label: {
                            Text("Retour".localized)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.08))
                                .cornerRadius(16)
                        }
                    }

                    Button {
                        next()
                    } label: {
                        Text(primaryButtonTitle.localized)
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(canContinue ? Color.orange : Color.orange.opacity(0.35))
                            .foregroundColor(.white)
                            .cornerRadius(16)
                    }
                    .disabled(!canContinue)
                }
            }
            .padding()
        }
    }

    private var title: String {
        switch step {
        case 0: return "Ton niveau"
        case 1: return "Ton objectif"
        case 2: return "Lieu d'entraînement"
        case 3: return "Durée de séance"
        case 4: return "Ce que tu veux travailler"
        case 5: return "Heure du rappel"
        default: return "Bienvenue"
        }
    }

    private var subtitle: String {
        switch step {
        case 0:
            return "On adapte l’app selon ton niveau."
        case 1:
            return "On prépare un plan cohérent pour toi."
        case 2:
            return "Salle ou maison, les exercices ne seront pas les mêmes."
        case 3:
            return "On ajuste le volume de ta séance."
        case 4:
            return level == .beginner
                ? "Tu peux choisir “Tout le corps” ou jusqu’à 2 priorités."
                : "Tu peux choisir “Tout le corps” ou jusqu’à 3 priorités."
        case 5:
            return "Choisis l’heure à laquelle tu veux être rappelé."
        default:
            return ""
        }
    }

    private var primaryButtonTitle: String {
        if level == .expert {
            return "Valider"
        }
        return step == 5 ? "Valider" : "Suivant"
    }

    @ViewBuilder
    private var content: some View {
        switch step {
        case 0:
            VStack(spacing: 12) {
                largeOptionButton(
                    title: "Débutant".localized,
                    subtitle: "3 séances fixes par semaine".localized,
                    isSelected: level == .beginner
                ) {
                    level = .beginner
                }

                largeOptionButton(
                    title: "Intermédiaire".localized,
                    subtitle: "5 séances fixes par semaine".localized,
                    isSelected: level == .intermediate
                ) {
                    level = .intermediate
                }

                largeOptionButton(
                    title: "Personnalisé".localized,
                    subtitle: "Tu crées librement tes séances".localized,
                    isSelected: level == .expert
                ) {
                    level = .expert
                }
            }

        case 1:
            VStack(spacing: 12) {
                ForEach(UserGoal.allCases, id: \.self) { g in
                    optionButton(text: g.rawValue.localized, isSelected: goal == g) {
                        goal = g
                    }
                }
            }

        case 2:
            VStack(spacing: 12) {
                ForEach(TrainingPlace.allCases, id: \.self) { p in
                    optionButton(text: p.rawValue.localized, isSelected: place == p) {
                        place = p
                    }
                }
            }

        case 3:
            HStack(spacing: 12) {
                ForEach([30, 45, 60], id: \.self) { d in
                    optionButton(text: d == 60 ? "60+ min" : "\(d) min", isSelected: duration == d) {
                        duration = d
                    }
                }
            }

        case 4:
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(UserPriority.allCases, id: \.self) { priority in
                    optionButton(
                        text: priority.rawValue.localized,
                        isSelected: priorities.contains(priority)
                    ) {
                        toggle(priority)
                    }
                }
            }

        case 5:
            DatePicker(
                "",
                selection: $notifTime,
                displayedComponents: .hourAndMinute
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .colorScheme(.dark)

            VStack(alignment: .leading, spacing: 8) {
                Text("Planning prévu".localized)
                    .foregroundColor(.white)
                    .font(.headline)

                ForEach(defaultDays(for: level), id: \.self) { day in
                    Text("• \(day.localized)")
                        .foregroundColor(.gray)
                }
            }
            .padding(.top, 12)

        default:
            EmptyView()
        }
    }

    private func next() {
        guard let level else { return }

        if level == .expert {
            saveProfile()
            return
        }

        if step == 5 {
            saveProfile()
        } else {
            step += 1
        }
    }

    private func saveProfile() {
        guard let level else { return }

        let components = Calendar.current.dateComponents([.hour, .minute], from: notifTime)

        let profile = UserProfile(
            level: level,
            goal: goal,
            sessionDuration: duration,
            priorities: Array(priorities),
            trainingPlace: place,
            trainingDays: defaultDays(for: level),
            notificationHour: components.hour ?? 18,
            notificationMinute: components.minute ?? 0
        )

        sessionStore.saveProfile(profile)
    }

    private func defaultDays(for level: UserLevel?) -> [String] {
        guard let level else { return [] }

        switch level {
        case .beginner:
            return ["Lundi", "Mercredi", "Vendredi"]
        case .intermediate:
            return ["Lundi", "Mardi", "Jeudi", "Vendredi", "Samedi"]
        case .expert:
            return []
        }
    }

    private func toggle(_ priority: UserPriority) {
        let maxSelection = level == .beginner ? 2 : 3

        if priority == .fullBody {
            if priorities.contains(.fullBody) {
                priorities.remove(.fullBody)
            } else {
                priorities.removeAll()
                priorities.insert(.fullBody)
            }
            return
        }

        if priorities.contains(priority) {
            priorities.remove(priority)
            return
        }

        if priorities.contains(.fullBody) {
            priorities.remove(.fullBody)
        }

        if priorities.count < maxSelection {
            priorities.insert(priority)
        }
    }

    private var canContinue: Bool {
        switch step {
        case 0:
            return level != nil
        case 4:
            return !priorities.isEmpty
        default:
            return true
        }
    }

    private func optionButton(text: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(text)
                .foregroundColor(isSelected ? .black : .white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(isSelected ? Color.orange : Color.white.opacity(0.08))
                .cornerRadius(14)
        }
    }

    private func largeOptionButton(title: String, subtitle: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .foregroundColor(isSelected ? .black : .white)
                    .font(.headline)

                Text(subtitle)
                    .foregroundColor(isSelected ? .black.opacity(0.75) : .gray)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(isSelected ? Color.orange : Color.white.opacity(0.08))
            .cornerRadius(16)
        }
    }

    private static func defaultNotificationDate() -> Date {
        var components = DateComponents()
        components.hour = 18
        components.minute = 0
        return Calendar.current.date(from: components) ?? Date()
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppSessionStore())
}
