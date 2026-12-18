//
//  bunnyGradient.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 29/09/2026.
//

import SwiftUI

extension LinearGradient {
    static let bunny = LinearGradient(
        colors: [Color.orange.opacity(0.18), Color.pink.opacity(0.20)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}
