//
//  bunnylabel.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 10/09/2026.
//

import SwiftUI

struct BunnyText: View {
    var text: String
    var size: CGFloat = 18
    var weight: Font.Weight = .medium
    var color: Color = .black.opacity(0.5)
    
    var body: some View {
        Text(text)
            .font(.system(size: size,weight: weight, design: .rounded))
            .foregroundStyle(color)
    }
}

#Preview {
    BunnyText(text: "MyBunny", size: 26, weight: .bold, color: .black)
    BunnyText(text: "lets get started")
}
