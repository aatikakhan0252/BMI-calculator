//
//  RefreshButtonView.swift
//  BMI calculator
//
//  Created by aatika khan on 14/11/25.
//

import SwiftUI

struct RefreshButtonView: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "arrow.clockwise.circle.fill")
                .font(.title2)
                .foregroundColor(.blue)
        }
        .padding(18)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    RefreshButtonView(action: {
        print("Refresh tapped")
    })
}
