//
//  AlbumDetailViewModel.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import Foundation
internal import Combine

@MainActor
class AlbumDetailViewModel: ObservableObject {
    @Published var songs: [AlbumItem] = []
    @Published var isLoading = false
    
    func fetchAlbumSongs(albumId: Int) async {
        isLoading = true
        // Endpoint 'lookup' busca por ID específico
        guard let url = URL(string: "https://itunes.apple.com/lookup?id=\(albumId)&entity=song") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Configuramos el decoder para manejar fechas ISO 8601
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            
            let decodedData = try decoder.decode(AlbumLookupResult.self, from: data)
            
            // Filtramos solo las canciones (wrapperType = "track")
            self.songs = decodedData.results.filter { $0.wrapperType == "track" }
            
            self.isLoading = false
        } catch {
            print("Error: \(error)")
            self.isLoading = false
        }
    }
}
