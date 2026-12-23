//
//  BookShelvesView.swift
//  Read my TBR
//
//  Created by Hannah Dadd on 22/12/2026.
//

import SwiftUI


struct BookShelvesView: View {
    @State var shelves: [[String]] = []
    let width: CGFloat
    let books: [String]
    
    var body: some View {
        VStack {
            ForEach(shelves, id: \.self) { shelf in
                HStack(alignment: .bottom) {
                    ForEach(shelf, id: \.self) { book in
                        ShelfBook(title: book)
                    }
                }
            }
        }
        .onAppear {
            let noOfBooksPerShelf = Int(ceil(width / 70))
            shelves = books.chunked(into: noOfBooksPerShelf)
        }
    }
}

extension Array {
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0 ..< Swift.min($0 + size, count)])
        }
    }
}
