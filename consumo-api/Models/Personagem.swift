import Foundation


struct Personagem: Codable, Identifiable {
    
    var id: UUID = UUID()
    
    let idPersonagem: Int
    let nome: String
    let status: String
    let especie: String
    let imagemURL: String
    
    
    
    enum CodingKeys: String, CodingKey {
        case idPersonagem = "id"
        case nome = "name"
        case status = "status"
        case especie = "species"
        case imagemURL = "image"
    }
    
}
