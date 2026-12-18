//
//  bunnyDivider.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 13/09/2026.
//
import SwiftUI

struct BunnyDivider: View {
    
    var body: some View {
        
        HStack {
            Divider().frame(width: 140, height: 1).background(Color.gray)
            Text("or").foregroundStyle(Color.gray.opacity(0.9))
            Divider().frame(width: 140, height: 1).background(Color.gray)
            Spacer()
        }
        .padding(.horizontal, 20)
    }
}

#Preview {
    BunnyDivider()
        .padding()
}
