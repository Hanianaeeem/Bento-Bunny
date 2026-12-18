//
//  bunnyImage.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 10/09/2026.
//
import SwiftUI

struct BunnyImage: View {
    
    var imageName: String
    var width: CGFloat = 85
    var height: CGFloat = 95
    
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: width, height: height)
    }
}

#Preview {
    BunnyImage(imageName: "bunny") 
}
