//
//  bunnyStatsCard.swift
//  Bento Bunny
//
//  Created by Hania Naeem on 16/09/2026.
//

import SwiftUI

struct BunnyStatCard: View {
    var label: String
    @Binding var value: Int
    var unit: String = "kg"
    var isDashed: Bool = false
    var range: ClosedRange<Int> = 30...150

    @State private var showPicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            BunnyText(text: label.uppercased(), size: 11, weight: .semibold, color: .black.opacity(0.4))
            BunnyText(text: "\(value) \(unit)", size: 22, weight: .medium, color: .black)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            if isDashed {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color.pink.opacity(0.6), style: StrokeStyle(lineWidth: 1.5, dash: [5]))
            }
        }
        .onTapGesture {
            showPicker = true
        }
        .sheet(isPresented: $showPicker) {
            VStack(spacing: 16) {
                BunnyText(text: "Select \(label.lowercased())", size: 16, weight: .medium, color: .black)
                    .padding(.top, 20)

                Picker(label, selection: $value) {
                    ForEach(range, id: \.self) { number in
                        Text("\(number) \(unit)").tag(number)
                    }
                }
                .pickerStyle(.wheel)

                BunnyButton(title: "Done") {
                    showPicker = false
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .presentationDetents([.height(320)])
        }
    }
}

#Preview {
    BunnyStatCard(label: "Current", value: .constant(72))
        .padding()
        .background(Color.pink.opacity(0.1))
}
