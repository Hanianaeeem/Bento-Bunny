//
//  SettingGoal.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 07/09/2026.
//

import SwiftUI

struct SettingGoal: View {
    @State private var goalType = ""
    @State private var weeks = ""
    @State private var currentWeight: Int = 65
    @State private var goalWeight: Int = 55
    @State private var weekCount: Double = 50
    
    var body: some View {
        ZStack {
            Color.pink.opacity(0.1)
                .ignoresSafeArea()
            VStack(spacing: 18) {
                header
                bunnySegment
                bunnyStates
                bunnyslider
                suggestedIntake
                goButton
            }
            .padding(.horizontal,28)
        }
    }
    
    private var header: some View {
        HStack {
            BunnyImage(imageName: "bunny")
            BunnyText(text: "Let's set your \ngoal", size: 32,color: .black).bold()
        }
    }
    private var bunnySegment: some View {
        BunnySegmentControl(option: ["Gain","Loss","Maintain"], selection: $goalType)
            .padding(.vertical)
    }
    
    private var bunnyStates: some View {
        HStack {
            BunnyStatCard(label: "Current", value: $currentWeight,isDashed: true)
            BunnyStatCard(label: "Goal", value: $goalWeight, isDashed: true)
            
        }
        .padding(.vertical)
    }
    private var bunnyslider: some View {
        VStack {
            HStack {
                BunnyText(text: "Time to get there")
                Spacer()
                BunnyText(text: "\(Int(weekCount)) weeks")
            }
            Slider(value: $weekCount, in: 0...50)
                .tint(.purple)
        }
    }
}
private var suggestedIntake: some View {
    VStack(spacing: 15) {
        BunnyText(text: "Suggested Daily intake").bold()
        
        HStack(alignment:.firstTextBaseline) {
            BunnyText(text: "1,650",size:42 ,weight:.heavy,color: .pink.opacity(0.7))
            BunnyText(text: "kcal",size: 18, weight:.heavy,color: .pink.opacity(0.7))
        }
        BunnyText(text: "= ~0.6kg/week")
    }
    .frame(maxWidth: .infinity)
    .padding(24)
    .background(LinearGradient.bunny)
    .clipShape(RoundedRectangle(cornerRadius: 18))
}

private var goButton: some View {
    VStack {
        BunnyButton(title: "Let's Go")
    }
}

#Preview {
    SettingGoal()
}
