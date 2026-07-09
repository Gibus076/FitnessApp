//
//  RemindersView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI
import UserNotifications

struct RemindersView: View {
    
    @State private var notificationsEnabled = false
    @State private var reminderDate = Date()
    @State private var selectedDays: Set<Int> = [2, 4, 6] // lun, mer, ven
    @State private var showPermissionAlert = false
    
    let days: [(label: String, value: Int)] = [
        ("Lu", 2),
        ("Ma", 3),
        ("Me", 4),
        ("Je", 5),
        ("Ve", 6),
        ("Sa", 7),
        ("Di", 1)
    ]
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Rappels")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Choisis tes jours et ton heure d’entraînement")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Activer les rappels")
                                .foregroundColor(.white)
                                .font(.headline)
                            
                            Text("Notifications programmées selon tes jours")
                                .foregroundColor(.gray)
                                .font(.subheadline)
                        }
                        
                        Spacer()
                        
                        Toggle("", isOn: $notificationsEnabled)
                            .labelsHidden()
                            .tint(.orange)
                            .onChange(of: notificationsEnabled) {
                                handleToggleChange()
                            }
                    }
                    
                    if notificationsEnabled {
                        Divider()
                            .overlay(Color.white.opacity(0.08))
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Jours")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 10) {
                                ForEach(days, id: \.value) { day in
                                    Button {
                                        toggleDay(day.value)
                                    } label: {
                                        Text(day.label)
                                            .font(.headline)
                                            .foregroundColor(selectedDays.contains(day.value) ? .black : .white)
                                            .frame(width: 42, height: 42)
                                            .background(
                                                selectedDays.contains(day.value)
                                                ? Color.orange
                                                : Color.white.opacity(0.08)
                                            )
                                            .clipShape(Circle())
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        
                        Divider()
                            .overlay(Color.white.opacity(0.08))
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Heure")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            DatePicker(
                                "",
                                selection: $reminderDate,
                                displayedComponents: .hourAndMinute
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .colorScheme(.dark)
                            .frame(maxWidth: .infinity)
                            .onChange(of: reminderDate) {
                                saveReminderSettings()
                                scheduleSelectedReminders()
                            }
                        }
                    }
                }
                .padding()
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
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
                
                VStack(alignment: .leading, spacing: 10) {
                    Label("Les rappels sont enregistrés sur ton téléphone", systemImage: "iphone")
                        .foregroundColor(.white)
                    
                    Label("Tu peux changer les jours et l’heure quand tu veux", systemImage: "clock")
                        .foregroundColor(.white)
                }
                .font(.subheadline)
                .padding()
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadSavedSettings()
        }
        .alert("Autorisation requise", isPresented: $showPermissionAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Autorise les notifications pour recevoir tes rappels.")
        }
    }
    
    func toggleDay(_ day: Int) {
        if selectedDays.contains(day) {
            selectedDays.remove(day)
        } else {
            selectedDays.insert(day)
        }
        
        saveReminderSettings()
        scheduleSelectedReminders()
    }
    
    func handleToggleChange() {
        if notificationsEnabled {
            requestNotificationPermission()
        } else {
            removeAllReminders()
            UserDefaults.standard.set(false, forKey: "reminders_enabled")
        }
    }
    
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
            DispatchQueue.main.async {
                if granted {
                    UserDefaults.standard.set(true, forKey: "reminders_enabled")
                    saveReminderSettings()
                    scheduleSelectedReminders()
                } else {
                    notificationsEnabled = false
                    showPermissionAlert = true
                }
            }
        }
    }
    
    func scheduleSelectedReminders() {
        removeAllReminders()
        
        guard notificationsEnabled else { return }
        guard !selectedDays.isEmpty else { return }
        
        for day in selectedDays {
            let content = UNMutableNotificationContent()
            content.title = "Muscu App"
            content.body = "C’est l’heure de ta séance 💪"
            content.sound = .default
            
            var components = Calendar.current.dateComponents([.hour, .minute], from: reminderDate)
            components.weekday = day
            
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
            
            let request = UNNotificationRequest(
                identifier: "workout_reminder_\(day)",
                content: content,
                trigger: trigger
            )
            
            UNUserNotificationCenter.current().add(request)
        }
    }
    
    func removeAllReminders() {
        let ids = days.map { "workout_reminder_\($0.value)" }
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
    }
    
    func saveReminderSettings() {
        UserDefaults.standard.set(reminderDate, forKey: "reminder_time")
        UserDefaults.standard.set(Array(selectedDays), forKey: "reminder_days")
        UserDefaults.standard.set(notificationsEnabled, forKey: "reminders_enabled")
    }
    
    func loadSavedSettings() {
        notificationsEnabled = UserDefaults.standard.bool(forKey: "reminders_enabled")
        
        if let savedDate = UserDefaults.standard.object(forKey: "reminder_time") as? Date {
            reminderDate = savedDate
        }
        
        if let savedDays = UserDefaults.standard.array(forKey: "reminder_days") as? [Int],
           !savedDays.isEmpty {
            selectedDays = Set(savedDays)
        }
    }
}

#Preview {
    NavigationStack {
        RemindersView()
            .preferredColorScheme(.dark)
    }
}
