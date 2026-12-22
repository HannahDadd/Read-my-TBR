//
//  AddBookView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 18/12/2026.
//

import SwiftUI

struct AddBookView: View {
    
    var body : some View {
        VStack(spacing: 30) {
            Text("Add a Book!")
                .font(Font.custom("DynaPuff-Regular", size: 34, relativeTo: .title))
                .padding(.bottom, 16)
            StretchedButton(text: "Add", action: {
            })
        }
        .padding()
    }
}
