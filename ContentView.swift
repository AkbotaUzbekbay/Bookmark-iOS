import SwiftUI
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: BookmarkStore

    @State private var title = ""
    @State private var url = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                VStack(spacing: 12) {
                    TextField("Website title", text: $title)
                        .textFieldStyle(.roundedBorder)

                    TextField("Website URL", text: $url)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button(action: addBookmark) {
                        Text("Add Bookmark")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)

                if store.bookmarks.isEmpty {
                    Spacer()
                    Text("No bookmarks yet")
                        .foregroundColor(.gray)
                    Spacer()
                } else {
                    List {
                        ForEach(store.bookmarks) { bookmark in
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(bookmark.title)
                                        .font(.headline)

                                    Link(destination: URL(string: bookmark.url)!) {
                                        Text(bookmark.url)
                                            .font(.subheadline)
                                            .foregroundColor(.blue)
                                            .lineLimit(1)
                                    }
                                }

                                Spacer()

                                Button(action: {
                                    store.toggleFavorite(for: bookmark)
                                }) {
                                    Image(systemName: bookmark.isFavorite ? "star.fill" : "star")
                                        .foregroundColor(bookmark.isFavorite ? .yellow : .gray)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        }
                        .onDelete(perform: store.deleteBookmark)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Bookmarks")
        }
    }

    func addBookmark() {
        store.addBookmark(title: title, url: url)
        title = ""
        url = ""
    }
}

#Preview {
    ContentView()
        .environmentObject(BookmarkStore())
}
