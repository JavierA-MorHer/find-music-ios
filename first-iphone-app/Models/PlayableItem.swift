//
//  PlayableItem.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import Foundation

protocol PlayableItem: Identifiable {
    var id: Int { get }
    var artistName: String { get }
    var trackName: String? { get }
    var collectionName: String? { get }
    var playableArtworkUrl: String? { get }
    var playablePreviewUrl: String? { get }
}

// Extensión para Track
extension Track: PlayableItem {
    var id: Int { trackId }
    var playableArtworkUrl: String? { artworkUrl100 }
    var playablePreviewUrl: String? { previewUrl }
}

// Extensión para AlbumItem
extension AlbumItem: PlayableItem {
    var playableArtworkUrl: String? { artworkUrl100 }
    var playablePreviewUrl: String? { previewUrl }
}
