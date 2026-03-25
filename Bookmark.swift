import Foundation

struct Bookmark: Identifiable, Codable {
    let id: UUID
    var title: String
    var url: String
    var isFavorite: Bool
    
    init(id: UUID = UUID(), title: String, url: String, isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.url = url
        self.isFavorite = isFavorite
    }
}

