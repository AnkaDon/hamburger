import SwiftUI

struct DetailView: View {
    @Binding var recipe: Recipe
    @State private var showEditSheet = false
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Image(systemName: "fork.knife")
                    .font(.system(size: 80))
                    .foregroundColor(Color.appAccent)
                    .padding(.top, 40)
                
                Text(recipe.title)
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.gray)
                    Text(recipe.time)
                        .foregroundColor(.gray)
                        .font(.title3)
                }
                
                if !recipe.notes.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Заметки")
                            .font(.headline)
                        Text(recipe.notes)
                            .font(.body)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
                
                if recipe.isFavorite {
                    HStack {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                        Text("В избранном")
                            .foregroundColor(.red)
                            .font(.headline)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(20)
                }
                
                Button {
                    recipe.isFavorite.toggle()
                } label: {
                    HStack {
                        Image(systemName: recipe.isFavorite ? "heart.fill" : "heart")
                        Text(recipe.isFavorite ? "Убрать из избранного" : "Добавить в избранное")
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(recipe.isFavorite ? Color.red : Color.gray.opacity(0.2))
                    .foregroundColor(recipe.isFavorite ? .white : .black)
                    .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(recipe.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Редактировать") {
                    showEditSheet = true
                }
            }
        }
        .sheet(isPresented: $showEditSheet) {
            EditRecipeView(recipe: $recipe)
        }
        
    }
}

