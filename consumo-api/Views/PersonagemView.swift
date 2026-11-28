
import SwiftUI

struct PersonagemView: View {
    
    @State private var viewModel = PersonagemViewModel()

    var body: some View {
        NavigationStack {
            VStack { 
                List {
                    Section {
                        if viewModel.isCarregando && viewModel.personagens.isEmpty {
                            ProgressView("Carregando...")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        } else if viewModel.personagens.isEmpty {
                            ContentUnavailableView("Nenhum personagem encontrado", systemImage: "person")
                        } else {
                            ForEach(viewModel.personagens) { itemPersonagem in
                                HStack() {
                                    Image("\(itemPersonagem.idPersonagem)")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 120)
                                    .clipped()
                                    
                                    VStack(alignment: .leading) {
                                        Text(itemPersonagem.nome)
                                            .font(.headline)
                                            .bold()
                                        Text(itemPersonagem.especie)
                                            .font(.subheadline)
                                            .foregroundStyle(.gray)
                                        
                                        Text(itemPersonagem.status)
                                            .font(.subheadline)
                                            .foregroundStyle(.gray)
                                    }
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        viewModel.favoritar(id: itemPersonagem.idPersonagem)
                                    }, label: {
                                        Image(systemName: viewModel.isFavorito(id: itemPersonagem.idPersonagem) ? "heart.fill" : "heart")
                                            .font(.system(size: 28, weight: .regular))
                                            .foregroundStyle(viewModel.isFavorito(id: itemPersonagem.idPersonagem) ? .red : .black)
                                            .frame(width: 70, height: 70)
                                            .background(Color.white.opacity(0.6))
                                            .clipShape(Circle())
                                            .shadow(color: Color.black.opacity(0.1),radius: 5, x: 0, y: 2)
                                    })
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Rick and Morty")
            .task {
                await viewModel.carregarPersonagens()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    FavoritoPersonagemView(viewModel: $viewModel)
                }
            }
        }
    }
}

struct FavoritoPersonagemView: View {
    
    @Binding var viewModel: PersonagemViewModel
    
    var body: some View {
        NavigationLink {
            List {
                if viewModel.personagensFavoritos.isEmpty {
                    ContentUnavailableView("Nenhum personagem favoritado", systemImage: "person")
                } else {
                    ForEach(viewModel.personagensFavoritos) { itemPersonagem in
                        HStack() {
                            Image("\(itemPersonagem.idPersonagem)")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 120)
                            .clipped()
                            
                            VStack(alignment: .leading) {
                                Text(itemPersonagem.nome)
                                    .font(.headline)
                                    .bold()
                                Text(itemPersonagem.especie)
                                    .font(.subheadline)
                                    .foregroundStyle(.gray)
                                
                                Text(itemPersonagem.status)
                                    .font(.subheadline)
                                    .foregroundStyle(.gray)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                viewModel.favoritar(id: itemPersonagem.idPersonagem)
                            }, label: {
                                Image(systemName: viewModel.isFavorito(id: itemPersonagem.idPersonagem) ? "heart.fill" : "heart" )
                                    .font(.system(size: 28, weight: .regular))
                                    .foregroundStyle(viewModel.isFavorito(id: itemPersonagem.idPersonagem) ? .red : .black)
                                    .frame(width: 70, height: 70)
                                    .background(Color.white.opacity(0.6))
                                    .clipShape(Circle())
                                    .shadow(color: Color.black.opacity(0.1),radius: 5, x: 0, y: 2)
                            })
                        }
                    }
                }
            }
            .navigationTitle("Meus favoritos")
        } label: {
            Image(systemName: "heart.fill")
                .foregroundStyle(.red)

        }
    }
}

#Preview {
    PersonagemView()
}
