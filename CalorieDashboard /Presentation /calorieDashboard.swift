//
//  calorieDashboard.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//
import SwiftUI

struct calorieDashboard: View {
    var vm: CalorieDashboardViewModel

    var body: some View {
        ZStack {
            Color.pink.opacity(0.1)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                header
                BunnyCalorieRing(progress: vm.progress, caloriesLeft: vm.caloriesLeft)
                BunnyButton(title: "+ Log a meal") {
                    vm.showAddFood = true
                }
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                BunnyText(text: "Hey \(vm.greetingName) 👋", size: 26, color: .black).bold()
                BunnyText(text: vm.todayText, size: 15, color: .black.opacity(0.5))
            }
            Spacer()
            BunnyStreakBadge(days: vm.streak)
        }
    }
}

#Preview {
    calorieDashboard(
        vm: CalorieDashboardViewModel(
            meals: [MealEntry(name: "Rice", emoji: "🍚", calories: 400)]
        )
    )
}
