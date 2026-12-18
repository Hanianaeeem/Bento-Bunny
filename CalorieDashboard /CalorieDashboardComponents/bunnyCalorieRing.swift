//
//  bunnyCalorieRing.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//

import SwiftUI

struct BunnyCalorieRing: View {
    var progress: Double
    var caloriesLeft: Int

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.pink.opacity(0.2), lineWidth: 16)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color.pink.opacity(0.7), style: StrokeStyle(lineWidth: 16, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeOut, value: progress)

            VStack(spacing: 4) {
                BunnyText(text: "\(caloriesLeft)", size: 48, color: .pink).bold()
                BunnyText(text: "kcal left today", size: 15, color: .black.opacity(0.5))
            }
        }
        .frame(width: 240, height: 240)
        .padding(.vertical, 16)
    }
}

#Preview {
    BunnyCalorieRing(progress: 0.7, caloriesLeft: 480)
}
