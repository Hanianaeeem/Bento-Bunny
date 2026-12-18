//
//  bunnyStreakBadge.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//

import SwiftUI

struct BunnyStreakBadge: View {
    var days: Int
    var showLabel = false

    var body: some View {
        HStack(spacing: 4) {
            Text("🔥")
            BunnyText(
                text: showLabel ? "\(days) day streak" : "\(days)",
                size: showLabel ? 20 : 16,
                color: .black
            ).bold()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(Color.yellow.opacity(0.6))
        .clipShape(Capsule())
    }
}

#Preview {
    VStack(spacing: 16) {
        BunnyStreakBadge(days: 5)
        BunnyStreakBadge(days: 6, showLabel: true)
    }
}
