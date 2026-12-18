//
//  BookView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 18/12/2026.
//

import SwiftUI

struct BookView: View {
    let title: String
    let bookHeight: Int
    let index: Int
    
    var body: some View {
        Text(title)
            .font(.system(size: 10))
            .foregroundStyle(.primary)
            .multilineTextAlignment(.center)
            .padding(4)
            .frame(width: 55, height: CGFloat(bookHeight))
            .background(
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color(
                        hue: Double(index % 10) / 10,
                        saturation: 0.5,
                        brightness: 0.85
                    ))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 3)
                    .stroke(Color.black.opacity(0.5), lineWidth: 1)
            )
    }
}
