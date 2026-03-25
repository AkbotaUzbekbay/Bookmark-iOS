import Foundation
import Combine

final class BookmarkStore: ObservableObject {
    @Published var bookmarks: [Bookmark] = [] {
        didSet {
            saveBookmarks()
        }
    }

    private let key = "saved_bookmarks"

    init() {
        loadBookmarks()
    }

    func addBookmark(title: String, url: String) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedURL = url.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedTitle.isEmpty, !trimmedURL.isEmpty else { return }

        let normalizedURL: String
        if trimmedURL.hasPrefix("http://") || trimmedURL.hasPrefix("https://") {
            normalizedURL = trimmedURL
        } else {
            normalizedURL = "https://\(trimmedURL)"
        }

        let newBookmark = Bookmark(title: trimmedTitle, url: normalizedURL)
        bookmarks.insert(newBookmark, at: 0)
    }

    func deleteBookmark(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            bookmarks.remove(at: index)
        }
    }

    func toggleFavorite(for bookmark: Bookmark) {
        guard let index = bookmarks.firstIndex(where: { $0.id == bookmark.id }) else { return }
        bookmarks[index].isFavorite.toggle()
    }

    private func saveBookmarks() {
        do {
            let data = try JSONEncoder().encode(bookmarks)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Failed to save bookmarks: \(error)")
        }
    }

    private func loadBookmarks() {
        guard let data = UserDefaults.standard.data(forKey: key) else { return }

        do {
            bookmarks = try JSONDecoder().decode([Bookmark].self, from: data)
        } catch {
            print("Failed to load bookmarks: \(error)")
        }
    }
}
