//
//  ShelfStyleOne.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 22/12/2026.
//

import SwiftUI

struct ShelfBook: View {
    let title: String
    let height = Int.random(in: 120..<150)
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.red)
                .frame(width: 51, height: CGFloat(height))

            Text(title)
                .multilineTextAlignment(.center)
                .padding(.all, 5)
                .font(.body)
                .foregroundColor(Color.white)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: 149, maxHeight: 50)
                .rotationEffect(.degrees(-90))
                .fixedSize()
        }
        .frame(width: 51, height: CGFloat(height))
    }
}
