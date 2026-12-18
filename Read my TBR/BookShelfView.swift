//
//  BookShelfView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 18/12/2026.
//

import SwiftUI

struct BookshelfView: View {
    @State private var books: [String] = []
    
    let shelfDistance: CGFloat = 40
    let minBookSize: CGFloat = 15
    let maxBookSize: CGFloat = 38
    
    // Keep random heights stable while the view is displayed
    @State private var bookHeights: [CGFloat] = []
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 18) {
                    Text("Your Library")
                        .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                        .multilineTextAlignment(.center)
                    HStack {
                        StretchedButton(text: "Add a Book", action: {})
                        StretchedButton(text: "Read a Book", action: {})
                    }.padding()
                    VStack(alignment: .leading, spacing: shelfDistance) {
                        ForEach(0..<shelfCount, id: \.self) { shelf in
                            VStack(spacing: 0) {
                                HStack(alignment: .bottom, spacing: 4) {
                                    ForEach(bookRange(for: shelf), id: \.self) { index in
                                        bookView(at: index)
                                    }
                                    
                                    Spacer(minLength: 0)
                                }
                                .frame(height: maxBookSize, alignment: .bottom)
                                
                                // Shelf plank
                                Rectangle()
                                    .fill(Color.brown)
                                    .frame(height: 6)
                            }
                        }
                    }
                    .padding()
                }
            }
            .onAppear {
                if let data = UserDefaults.standard.data(forKey: "books") {
                    if let decoded = try? JSONDecoder().decode([String].self, from: data) {
                        books = decoded
                        generateBookHeights()
                    }
                }
            }
        }
    }
    
    // Number of shelves
    private var shelfCount: Int {
        max(1, Int(ceil(Double(books.count) / 8.0)))
    }
    
    // Books assigned to each shelf
    private func bookRange(for shelf: Int) -> Range<Int> {
        let start = shelf * 8
        let end = min(start + 8, books.count)
        return start..<end
    }
    
    private func generateBookHeights() {
        bookHeights = books.map { _ in
            CGFloat.random(in: minBookSize...maxBookSize)
        }
    }
}
