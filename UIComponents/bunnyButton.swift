//
//  bunnyButton.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 10/09/2026.
//


import SwiftUI


struct BunnyButton: View {
    var title: String
    var backgroundColor: Color = .pink.opacity(0.6)
    var foregroundColor: Color = .white
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(backgroundColor)
                .foregroundStyle(foregroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }
}

#Preview {
    BunnyButton(title: "my bunny") {
        
    }
}

