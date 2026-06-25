import Foundation
import SwiftUI
struct EditRecipeView: View {
    @Binding var recipe: Recipe
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String
    @State private var time: String
    @State private var notes: String
    
    init(recipe: Binding<Recipe>) {
        self._recipe = recipe
        self._title = State(initialValue: recipe.wrappedValue.title)
        self._time = State(initialValue: recipe.wrappedValue.time)
        self._notes = State(initialValue: recipe.wrappedValue.notes)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    LabeledContent("Рецепт") {
                        TextField("Введите название", text: $title)
                            .multilineTextAlignment(.trailing)
                    }
                    LabeledContent("Время") {
                        TextField("Например: 30 мин", text: $time)
                            .multilineTextAlignment(.trailing)
                    }
                    Section("Заметки") {
                        TextField("Текст заметки...", text: $notes, axis: .vertical)
                            .lineLimit(3...6)
                    }
                }
                Section {
                    Button {
                        recipe.title = title
                        recipe.time = time
                        recipe.notes = notes
                        dismiss()
                    } label: {
                        Text("Сохранить изменения")
                            .frame(maxWidth: .infinity)
                            .fontWeight(.semibold)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                    .disabled(title.isEmpty || time.isEmpty)
                }
            }
            .navigationTitle("Редактировать")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
            }
            .tint(.appAccent)
        }
    }
}
