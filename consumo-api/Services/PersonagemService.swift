import Foundation

class PersonagemService {
    
    private let endereco = "http://localhost:3002/api/character"
    
    private func validar(_ resposta: URLResponse) throws {
        guard let retorno = resposta as? HTTPURLResponse, (200...299).contains(retorno.statusCode)
                else {
            throw URLError(.badServerResponse)
        }
    }
    
    func listar() async throws -> [Personagem] {
        guard let url = URL(string: endereco) else { throw URLError(.badURL) }
        
        let (dados, resposta) = try await URLSession.shared.data(from: url)
        
        try validar(resposta)
        
        let response = try JSONDecoder().decode(PersonagemResponse.self, from: dados)
        
        return response.results
    }
    
}
