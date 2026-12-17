import SwiftUI

struct LibraryView: View {
    @AppStorage(UserDefaultNames.wordsWritten.rawValue) var wordsWritten: Int = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Text("Your Library")
                    .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                    .multilineTextAlignment(.center)
                Text("You've written \(wordsWritten) words with Writer's Hollow")
                    .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .title3))
                    .multilineTextAlignment(.center)
                StreakCTA()
                VStack {
                    Text("Start a focused writing sprint:")
                        .font(Font.custom("Bellefair-Regular", size: 12, relativeTo: .title3))
                        .textCase(.uppercase)
                }
                button()
                Spacer()
            }
            .padding()
            .frame(alignment: .top)
        }
    }
}
