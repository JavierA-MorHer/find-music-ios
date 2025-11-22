//
//  SongModel.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import Foundation

struct SearchResult: Decodable {
    // El número total de resultados.
    let resultCount: Int
    
    // El array que contiene las canciones individuales.
    let results: [Track]
}

struct Track: Decodable {
    // Tipos y Nombres
    let wrapperType: String
    let kind: String?
    let artistName: String
    let collectionName: String?
    let trackName: String?
    let trackCensoredName: String?
    
    // Identificadores (IDs)
    let artistId: Int
    let collectionId: Int
    let trackId: Int
    
    // URLs
    let artistViewUrl: String
    let collectionViewUrl: String
    let trackViewUrl: String
    let previewUrl: String // URL para la vista previa de la canción
    
    // Imágenes (Artwork URLs)
    // Puedes elegir solo el tamaño más grande o incluir todos.
    let artworkUrl30: String
    let artworkUrl60: String
    let artworkUrl100: String
    
    // Precios (usamos Double para valores decimales)
    let collectionPrice: Double?
    let trackPrice: Double?
    
    // Metadatos
    let releaseDate: Date // La fecha debe decodificarse como Date (ver nota abajo)
    let trackTimeMillis: Int // Duración en milisegundos
    let discCount: Int
    let discNumber: Int
    let trackCount: Int
    let trackNumber: Int
    let country: String
    let currency: String
    let primaryGenreName: String
    let isStreamable: Bool? // Opcional
}
