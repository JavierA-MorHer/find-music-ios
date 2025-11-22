//
//  AlbumDetailView.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import SwiftUI

struct AlbumDetailView: View {
    // Parámetros que recibimos de la pantalla anterior
    let albumId: Int
    let albumTitle: String
    
    @StateObject private var viewModel = AlbumDetailViewModel()
    @State private var selectedSong: AlbumItem?
    
    var body: some View {
        VStack(spacing: 20) {
            // Imagen del álbum en la parte superior
            if let firstSong = viewModel.songs.first,
               let artworkUrl = firstSong.artworkUrl100 {
                let hdImageUrl = artworkUrl.replacingOccurrences(of: "100x100bb", with: "600x600bb")
                AsyncImage(url: URL(string: hdImageUrl)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 200, height: 200)
                .cornerRadius(12)
                .shadow(radius: 8)
            }
            
            // Lista de canciones
            List(viewModel.songs) { song in
            
            
            HStack {
                Text("\(song.trackNumber ?? 0)") // Número de track
                    .font(.caption)
                    .foregroundColor(.gray)
                    .frame(width: 30)
                
                VStack(alignment: .leading) {
                    Text(song.trackName ?? "Sin Título")
                        .font(.body)
                    // Aquí ya no mostramos el artista porque es el album del mismo artista
                }
                
                Spacer()
                
                Text("Ver Créditos")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .contentShape(Rectangle())
            .onTapGesture {
                selectedSong = song
            }
            }
        }
        .navigationTitle(albumTitle)
        .navigationBarTitleDisplayMode(.inline) // Título pequeño arriba
        // EL EQUIVALENTE A ngOnInit():
        .task {
            await viewModel.fetchAlbumSongs(albumId: albumId)
        }
        .sheet(item: $selectedSong) { song in
            PlayerView(song: song)
        }
    }
}
