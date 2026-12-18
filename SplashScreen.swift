//
//  splashScreen.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 03/09/2026.
//

import SwiftUI

struct SplashScreen: View {
    
    @State private var navigateToSignup = false
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color(.pink.opacity(0.1))
                    .ignoresSafeArea()
                VStack(spacing: 25) {
                    BunnyImage(imageName: "bunny")
                    
                    BunnyText(text: "BENTO BUNNY",size: 36,color: .pink.opacity(0.6)) .bold()
                    
                    BunnyText(text: "Let's start, i will help you reach your goal")
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    navigateToSignup = true
                }
            }
            .navigationDestination(isPresented: $navigateToSignup ) {
                SignUpView()
            }
        }
    }
}

#Preview {
    SplashScreen()
}
