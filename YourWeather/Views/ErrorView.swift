//
//  ErrorView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import SwiftUI

struct ErrorView: View {
    let errorMsg: String
    let onRetry: () -> Void
    
    var body: some View {
        VStack(alignment: .center) {
            Image(systemName: "exclamationmark.octagon")
                .resizable()
                .frame(width: 128, height: 128)
                .foregroundStyle(.red)
            Text(errorMsg)
                .font(.title)
                .foregroundColor(.red)
            Button("Try again", action: onRetry)
                .buttonStyle(.glass)
        }
    }
}

#Preview {
    ErrorView(errorMsg: "You have error", onRetry: {})
}
