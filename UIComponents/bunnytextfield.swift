//
//  bunnytextfield.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 10/09/2026.
//

import SwiftUI

struct BunnyTextfield: View {
    
    var placeholder: String
    @Binding var text: String
    var issecure: Bool = false
    
    var body: some View {
        Group {
            if issecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
            }
        }
        .padding(23)
        .background(Color.white)
        .font(.system(size: 18,weight: .light, design: .rounded))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
#Preview {
    BunnyTextfield(placeholder: "Bunny", text: .constant(""))
        .padding()
        .background(Color.pink.opacity(0.1))
}
