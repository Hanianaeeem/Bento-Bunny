//
//  SeeYouTomorrow.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//
import SwiftUI

struct SeeYouTomorrow: View {
    var streak: Int
    var message: String
    var onDone: () -> Void

    var body: some View {
        ZStack {
            Color.pink.opacity(0.1)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Spacer()

                Image("bunny")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 160)

                BunnyText(text: "Nice work today! 🎉", size: 30, color: .black).bold()

                BunnyText(text: message, size: 16, color: .black.opacity(0.5))
                    .multilineTextAlignment(.center)

                BunnyStreakBadge(days: streak, showLabel: true)

                BunnyText(text: "Come back tomorrow to keep it going. I'll be here waiting 💤", size: 15, color: .black.opacity(0.4))
                    .multilineTextAlignment(.center)

                Spacer()

                BunnyButton(title: "Back home") {
                    onDone()
                }
            }
            .padding()
        }
    }
}

#Preview {
    SeeYouTomorrow(streak: 6, message: "You hit your goal 6 days in a row") { }
}
