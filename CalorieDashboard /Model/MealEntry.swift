//
//  MealEntry.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//

import Foundation

struct MealEntry: Codable, Identifiable {
    var id = UUID()
    var name: String
    var emoji: String
    var calories: Int
    var date = Date()
}
