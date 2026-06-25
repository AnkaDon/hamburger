import Foundation

// Карточка данных одного элемента.
struct Recipe: Identifiable {
    let id = UUID()
    var title: String
    var time: String
    var isFavorite: Bool = false
    var notes: String = ""
}
