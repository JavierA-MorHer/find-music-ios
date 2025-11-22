//
//  SearchViewModel.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import Foundation
internal import Combine

// @MainActor asegura que los cambios ocurran en el hilo principal (UI)
@MainActor
class SearchViewModel: ObservableObject {
    
    // @Published es como un BehaviorSubject en RxJS/Angular.
    // Cuando esta variable cambie, la vista se enterará automáticamente.
    @Published var songs: [Track] = []
    @Published var isLoading = false
    
    func searchSongs(term: String) async {
        //En Swift, guard dice: "Asegúrate que esta condición sea VERDADERA. Si NO lo es, salte de aquí inmediatamente".
        
        // Validamos que no esté vacío
        guard !term.isEmpty else { return }
        
        // Limpiamos espacios y caracteres raros para la URL
        guard let encodedTerm = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://itunes.apple.com/search?term=\(encodedTerm)&entity=song") else {
            return
        }
        
        isLoading = true
        
        do {
            //En Swift (y Python), cuando una función devuelve varios valores pero solo te interesa uno, usas el guion bajo _ para decirle al compilador: "Sé que aquí viene un valor, pero no me importa y no quiero asignarle memoria ni nombre. Ignóralo".
            // Hacemos el fetch (GET request)
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Configuramos el decoder para manejar fechas ISO 8601
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            
            // Decodificamos el JSON usando nuestro Modelo
            let decodedData = try decoder.decode(SearchResult.self, from: data)
            
            // Asignamos los resultados
            self.songs = decodedData.results
            self.isLoading = false
            
        } catch {
            print("Error buscando canciones: \(error)")
            self.isLoading = false
        }
    }
}
