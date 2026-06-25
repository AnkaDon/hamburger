import Foundation
import SwiftUI

// «Хранилище» данных: один источник правды для всего приложения.
class Store: ObservableObject {
    @Published var recipes: [Recipe] = [
        Recipe(title: "Борщ", time: "90 мин", isFavorite: true, notes: "1. Сварить бульон\n2. Добавить свеклу\n3. Варить до готовности"),
        Recipe(title: "Паста карбонара", time: "30 мин", isFavorite: false, notes: "1. Отварить пасту\n2. Обжарить бекон\n3. Смешать с яйцом и сыром"),
        Recipe(title: "Блины", time: "45 мин", isFavorite: false, notes: "1. Смешать ингредиенты\n2. Жарить на сковороде\n3. Подавать со сметаной"),
        Recipe(title: "Оливье", time: "60 мин", isFavorite: true, notes: "1. Отварить овощи\n2. Нарезать кубиками\n3. Заправить майонезом")
    ]

    func delete(at offsets: IndexSet) {
        recipes.remove(atOffsets: offsets)
    }
    
    func add(title: String, time: String, notes: String) {
        let newRecipe = Recipe(
            title: title,
            time: time,
            isFavorite: false,
            notes: notes // 👈 Добавил notes
        )
        recipes.append(newRecipe)
    }

}
