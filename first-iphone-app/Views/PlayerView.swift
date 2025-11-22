//
//  PlayerView.swift
//  first-iphone-app
//
//  Created by Javier Morales on 22/11/25.
//

import SwiftUI
import AVFoundation // Necesario para el reproductor

struct PlayerView: View {
    let song: any PlayableItem
    
    // El reproductor de audio
    @State private var player: AVPlayer?
    @State private var isPlaying = true
    
    var body: some View {
        VStack(spacing: 20) {
            // 1. Una "muesca" visual para indicar que es deslizable
            Capsule()
                .fill(Color.gray.opacity(0.4))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            Spacer()
            
            // 2. Carátula en Grande
            AsyncImage(url: URL(string: (song.playableArtworkUrl ?? "").replacingOccurrences(of: "100x100", with: "1200x1200"))) { image in
                image.resizable()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .aspectRatio(contentMode: .fit)
            .cornerRadius(12)
            .shadow(radius: 10)
            .padding(.horizontal, 40)
            
            // 3. Créditos / Info
            VStack(spacing: 8) {
                Text(song.trackName ?? song.collectionName ?? "Sin título")
                    .font(.title2)
                    .bold()
                    .multilineTextAlignment(.center)
                
                Text(song.artistName)
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                Text(song.collectionName ?? "Single")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal)
            
            // 4. Controles de Reproducción
            if let previewUrl = song.playablePreviewUrl, let url = URL(string: previewUrl) {
                Button(action: {
                    togglePlay(url: url)
                }) {
                    Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                }
            } else {
                Text("Preview no disponible")
                    .font(.caption)
                    .foregroundColor(.red)
            }
            
            Spacer()
        }
        .onAppear {
            // Comenzar reproducción automáticamente al abrir el modal
            if let previewUrl = song.playablePreviewUrl, let url = URL(string: previewUrl) {
                startPlayback(url: url)
            }
        }
        .onDisappear {
            // Detener la música y limpiar observers
            player?.pause()
            NotificationCenter.default.removeObserver(self, name: .AVPlayerItemDidPlayToEndTime, object: nil)
            player = nil
        }
    }
    
    // Función para iniciar reproducción automática
    func startPlayback(url: URL) {
        do {
            // Configurar la sesión de audio para reproducción
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            
            player = AVPlayer(url: url)
            setupPlayerObserver()
            player?.play()
            isPlaying = true
        } catch {
            print("Error configurando audio session: \(error)")
        }
    }
    
    // Configurar observer para detectar cuando termine el audio
    func setupPlayerObserver() {
        guard let player = player else { return }
        
        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            self.isPlaying = false
        }
    }
    
    // Lógica simple de Play/Pause
    func togglePlay(url: URL) {
        do {
            // Configurar la sesión de audio para reproducción
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
            
            if player == nil {
                player = AVPlayer(url: url)
                setupPlayerObserver()
            }
            
            if isPlaying {
                player?.pause()
            } else {
                // Si el audio terminó, reiniciar desde el comienzo
                if let currentItem = player?.currentItem {
                    currentItem.seek(to: .zero, completionHandler: nil)
                }
                player?.play()
            }
            isPlaying.toggle()
        } catch {
            print("Error configurando audio session: \(error)")
        }
    }
}
