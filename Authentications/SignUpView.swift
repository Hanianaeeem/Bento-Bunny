//
//  signUpView.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 03/09/2026.
//

import SwiftUI

struct SignUpView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var body: some View {
        ZStack {
            Color(.pink.opacity(0.1))
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                header
                Spacer()
                signUpFields
                Spacer()
            }
        }
    }
    
    private var header: some View {
        VStack(spacing: 25) {
            BunnyImage(imageName: "bunny")
            BunnyText(text: "Welcome to Bento Bunny!",size: 30,weight: .bold, color: .pink.opacity(0.5))
            BunnyText(text: "Let's get you set up")
            
        }
    }
    
    private var signUpFields: some View {
        VStack(spacing: 25) {
            emailField
            passwordField
            confirmPasswordField
            signUpButton
            divider
            appleButton
            loginView
        }
        .padding(.horizontal, 15)
        .padding(.bottom, 20)
    }
    
    private var emailField: some View {
        BunnyTextfield(placeholder: "Email", text: $email)
    }
    
    private var passwordField: some View {
        BunnyTextfield(placeholder: "Password", text: $password,issecure: true)
    }
    
    private var confirmPasswordField: some View {
        BunnyTextfield(placeholder: "Confirm Password", text: $confirmPassword,issecure: true)
    }
    
    private var signUpButton: some View {
        BunnyButton(title: "SIGN UP")
    }
    
    private var divider: some View {
        BunnyDivider()
    }
    
    private var appleButton: some View {
        BunnyButton(title: "Continue with Apple")
    }
    private var loginView: some View {
        HStack {
            BunnyText(text: "Already have an account")
            Button {
            } label: {
                Text("Log In")
                    .bold()
                    .foregroundStyle(Color.pink.opacity(0.6))
            }
        }
    }
}

#Preview {
    SignUpView()
}
