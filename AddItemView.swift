import SwiftUI

struct AddItemView: View {
    @ObservedObject var store: Store
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var time = ""
    @State private var notes = ""
    
    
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
                        save()
                    } label: {
                        Text("Сохранить")
                            .frame(maxWidth: .infinity)
                            .fontWeight(.semibold)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }
            }
            .navigationTitle("Новый рецепт")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                
            }
            .tint(.appAccent)
        }
    }

    private func save() {
        guard !title.isEmpty else { return }
        store.add(title: title, time: time, notes: notes) // 👈 Добавь notes
        dismiss()
    }
}

#Preview {
    AddItemView(store: Store())
}
