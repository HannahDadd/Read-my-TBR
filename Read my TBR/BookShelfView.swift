//
//  BookShelfView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 18/12/2026.
//

import SwiftUI

struct BookshelfView: View {
    @State private var books: [String] = ["book 1", "book 2", "book 3"]
    @State private var bookViews: [any View] = []
    @State private var shouldPresentAddBookSheet = false
    
    let shelfDistance: CGFloat = 40
    let minBookSize: CGFloat = 15
    let maxBookSize: CGFloat = 38
    
    var bookHeight: [CGFloat] = [15, 30, 20]
    var shelfCount: Int
    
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
                    }.padding()
                    VStack(alignment: .leading, spacing: shelfDistance) {
                        ForEach(0..<shelfCount, id: \.self) { shelf in
                            VStack(spacing: 0) {
                                HStack(alignment: .bottom, spacing: 4) {
                                    ForEach(bookRange(for: shelf), id: \.self) { index in
                                        BookView(title: books[index], bookHeight: Int(bookHeights[index]), index: index)
                                    }
                                    
                                    Spacer(minLength: 0)
                                }
                                .frame(height: maxBookSize, alignment: .bottom)
                                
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
                        generateBookHeights(books: decoded)
                        books = decoded
                    }
                }
            }
            .sheet(isPresented: $shouldPresentAddBookSheet, content: {
                AddBookView()
            })
        }
    }
    
    private func calculateShelves(books: [String]) {
        var shelves = 0
        var widthOnShelf = 0
        for book in books {
            let height = CGFloat.random(in: minBookSize...maxBookSize)
            let newBook = BookView(title: book, bookHeight: Int(height), index: 3)
            bookViews.append(newBook)
            widthOnShelf = widthOnShelf + newBook.wid
        }
        shelfCount = shelves
    }
    
    private func bookRange(for shelf: Int) -> Range<Int> {
        let start = shelf * 8
        let end = min(start + 8, books.count)
        return start..<end
    }
    
    private func generateBookHeights(books: [String]) {
        bookHeights = books.map { _ in
            CGFloat.random(in: minBookSize...maxBookSize)
        }
    }
}
