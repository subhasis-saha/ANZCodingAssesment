//
//  ErrorView.swift
//  ANZCodingAssessment
//
//  Created by Subhasis Saha on 13/11/25.
//

import SwiftUI

struct ErrorView: View {
    let message: String
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text("Error")
                .font(.headline)
            
            Text(message)
                .font(.subheadline)
                .multilineTextAlignment(.center)
            
            Spacer().frame(height: 5)
            
            Button(action: onRetry) {
                Text("Retry")
                    .bold()
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
            }
        }
        .padding()
        .frame(minWidth: 300)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y: 5)
        )
    }
}
