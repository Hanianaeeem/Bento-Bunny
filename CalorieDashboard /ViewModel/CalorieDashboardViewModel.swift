//
//  CalorieDashboardViewModel.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//

import Foundation
import Observation

@Observable
class CalorieDashboardViewModel {
    var meals: [MealEntry]
    var showAddFood = false

    let dailyTarget: Int
    let greetingName = "Bunny"
    private let calendar = Calendar.current

    init(dailyTarget: Int = 1650, meals: [MealEntry] = []) {
        self.dailyTarget = dailyTarget
        self.meals = meals
    }

    // MARK: Today

    var todayText: String {
        Date().formatted(.dateTime.weekday(.abbreviated).month(.abbreviated).day())
    }

    var todayMeals: [MealEntry] {
        meals.filter { calendar.isDateInToday($0.date) }
    }

    var eatenToday: Int {
        todayMeals.reduce(0) { $0 + $1.calories }
    }

    var caloriesLeft: Int {
        max(dailyTarget - eatenToday, 0)
    }

    // 0 = nothing eaten, 1 = target reached
    var progress: Double {
        min(Double(eatenToday) / Double(dailyTarget), 1)
    }

 

    var streak: Int {
        var day = Date()
        if !isGoodDay(day) {
            guard todayMeals.isEmpty else { return 0 }
            day = calendar.date(byAdding: .day, value: -1, to: day) ?? day
        }
        var count = 0
        while isGoodDay(day) {
            count += 1
            guard let before = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = before
        }
        return count
    }

    private func isGoodDay(_ day: Date) -> Bool {
        let dayMeals = meals.filter { calendar.isDate($0.date, inSameDayAs: day) }
        let total = dayMeals.reduce(0) { $0 + $1.calories }
        return !dayMeals.isEmpty && total <= dailyTarget
    }
}
