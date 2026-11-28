import Foundation
import Observation


@MainActor
@Observable
class PersonagemViewModel {
    
    var personagens: [Personagem] = []
    var idPersonagensFavoritos: Set<Int> = []
    var isCarregando = false
    var falhaRequisicao: String?
    
    private let personagemService = PersonagemService()
    
    var personagensFavoritos: [Personagem] {
        personagens.filter {
            idPersonagensFavoritos.contains($0.idPersonagem)
        }
    }
    
    private func executar(_ acao: () async throws -> Void) async -> Bool {
        falhaRequisicao = nil
        
        do {
            try await acao()
            
            return true
        } catch {
            falhaRequisicao = error.localizedDescription
            
            return false
        }
    }
    
    func carregarPersonagens() async {
        isCarregando = true
        
        defer {
            isCarregando = false
        }
        
        await executar {
            personagens = try await personagemService.listar()
        }
    }
    
    func favoritar(id: Int) {
        if idPersonagensFavoritos.contains(id) {
            idPersonagensFavoritos.remove(id)
        } else {
            idPersonagensFavoritos.insert(id)
        }
    }
    
    func isFavorito(id: Int) -> Bool {
        return idPersonagensFavoritos.contains(id)
    }
    
}
