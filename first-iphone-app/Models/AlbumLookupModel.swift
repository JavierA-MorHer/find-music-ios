//
//  AlbumLookupModel.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import Foundation

struct AlbumLookupResult: Decodable {
    let resultCount: Int
    let results: [AlbumItem]
}

struct AlbumItem: Decodable, Identifiable {
    // ID único - usar collectionId para álbumes, trackId para canciones
    var id: Int {
        return trackId ?? collectionId ?? 0
    }
    
    // Tipos y Nombres
    let wrapperType: String // "collection" o "track"
    let kind: String? // "song" para canciones, nil para álbumes
    let collectionType: String? // "Album" para álbumes
    
    let artistName: String
    let collectionName: String?
    let trackName: String? // Solo para canciones
    let collectionCensoredName: String?
    let trackCensoredName: String?
    
    // Identificadores (IDs)
    let artistId: Int
    let collectionId: Int?
    let trackId: Int? // Solo para canciones
    let amgArtistId: Int?
    
    // URLs
    let artistViewUrl: String
    let collectionViewUrl: String?
    let trackViewUrl: String?
    let previewUrl: String? // Solo para canciones
    
    // Imágenes
    let artworkUrl30: String?
    let artworkUrl60: String?
    let artworkUrl100: String?
    
    // Precios
    let collectionPrice: Double?
    let trackPrice: Double? // Solo para canciones
    
    // Metadatos
    let releaseDate: Date
    let trackTimeMillis: Int? // Solo para canciones
    let discCount: Int?
    let discNumber: Int?
    let trackCount: Int?
    let trackNumber: Int? // Solo para canciones
    let country: String
    let currency: String
    let primaryGenreName: String
    let isStreamable: Bool? // Solo para canciones
    let copyright: String? // Solo para álbumes
    let collectionExplicitness: String?
    let trackExplicitness: String? // Solo para canciones
}