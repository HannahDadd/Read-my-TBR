//
//  BookShelfView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 18/12/2026.
//

import SwiftUI

struct HomeView: View {
    @State private var books: [String] = ["book 1 is kinda long", "book 2", "book 3 is really really long", "book 4 is really really really long", "book 5", "book 6 is really really long", "book 1 is kinda long", "book 2", "book 3 is really really long", "book 4 is really really really long", "book 5", "book 6 is really really long", "book 1 is kinda long", "book 2", "book 3 is really really long", "book 4 is really really really long", "book 5", "book 6 is really really long", "book 1 is kinda long", "book 2", "book 3 is really really long", "book 4 is really really really long book 4 is really really really long", "book 5", "book 6 is really really long"]
    @State private var shouldPresentAddBookSheet = false
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 18) {
                    Text("Your Library")
                        .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                        .multilineTextAlignment(.center)
                    HStack {
                        StretchedButton(text: "Add a Book", action: { shouldPresentAddBookSheet = true })
                        StretchedButton(text: "Read a Book", action: {})
                    }
                    BookShelvesView(width: (geometry.size.width - 16), books: books)
                }
                .padding()
            }
            .onAppear {
                if let data = UserDefaults.standard.data(forKey: "books") {
                    if let decoded = try? JSONDecoder().decode([String].self, from: data) {
                        books = decoded
                    }
                }
            }
            .sheet(isPresented: $shouldPresentAddBookSheet, content: {
                AddBookView()
            })
        }
    }
}
