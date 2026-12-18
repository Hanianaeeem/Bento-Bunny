//
//  bunnySegmentView.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 15/09/2026.
//
import SwiftUI

struct BunnySegmentControl: View {
    
    var option: [String]
    @Binding var selection: String
    
    var body: some View {
        HStack {
            ForEach(option, id: \.self) { option in
                Text(option)
                    .font(.system(size: 16,weight: .semibold,design: .rounded))
                    .foregroundStyle(selection == option ? .white : Color.black.opacity(0.5))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,15)
                    .background(
                        selection == option ? Color.pink.opacity(0.6) : Color.clear
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .onTapGesture {
                        selection = option
                    }
            }
            .padding(2)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 22))
        }
    }
}

#Preview {
    BunnySegmentControl(option: ["Lose","Maintain","Gain"], selection: .constant("Lose"))
        .padding()
}
