import SwiftUI
import Foundation



struct ContentView: View {
    @StateObject private var store = Store()
    @State private var showingAdd = false
    

    var body: some View {
        NavigationStack {
        
            VStack(spacing: 0) {
                HStack {
                    Text("Кулинарная книга")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                    Spacer()
                    Button(action: {
                        showingAdd = true
                    }) {
                        Image(systemName: "plus")
                            .font(.title)
                            .frame(width: 56, height: 56)
                            .background(Color(red: 183/255, green: 55/255, blue: 55/255))
                            .foregroundColor(.white)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 40)
                .padding(.top, 20)
                .padding(.bottom, 10)
                
                List($store.recipes) { $recipe in
                                    NavigationLink {
                                        DetailView(recipe: $recipe) // Открываем детальный экран
                                    } label: {
                                        HStack {
                                            VStack(alignment: .leading, spacing: 4) {
                                                HStack {
                                                    Text(recipe.title)
                                                        .font(.headline)
                                                        .foregroundColor(.black)
                                                    
                                                    if recipe.isFavorite {
                                                        Image(systemName: "heart.fill")
                                                            .foregroundColor(.red)
                                                            .font(.caption)
                                                    }
                                                }
                                                
                                                Text(recipe.time)
                                                    .font(.subheadline)
                                                    .foregroundColor(.black.opacity(0.43))
                                            }
                                            Spacer()
                                        }
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 16)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(Color(red: 212/255, green: 212/255, blue: 212/255))
                                        )
                                    }
                                    .buttonStyle(PlainButtonStyle()) // Убирает стандартный стиль NavigationLink
                                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                                    .listRowBackground(Color.white) // Теперь фон белый, как у тебя
                                }
                                .scrollContentBackground(.hidden)
                                .background(Color.white)
                            }
                            .background(Color.white) // Общий фон приложения
                            .sheet(isPresented: $showingAdd) { // 👈 3. Добавляем модальное окно
                                            AddItemView(store: store)
                                        }
                        }
                    }
                }
struct RowView: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "fork.knife")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(Color.appAccent, in: RoundedRectangle(cornerRadius: 9))
            VStack(alignment: .leading, spacing: 2) {
                Text(recipe.title)
                    .font(.headline)
                Text(recipe.time)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundStyle(recipe.isFavorite ? Color.appAccent : Color.gray.opacity(0.4))
        }
        .padding(.vertical, 4)
    }
}


                #Preview {
                    ContentView()
                }

