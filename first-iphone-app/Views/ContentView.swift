import SwiftUI

struct ContentView: View {
    // Instanciamos nuestro ViewModel.
    // @StateObject significa: "Yo soy el dueño de este objeto, mantenlo vivo".
    @StateObject private var viewModel = SearchViewModel()
    
    // Variable para el texto del buscador
    @State private var searchText = ""
    @State private var selectedSong: Track?

    var body: some View {
        NavigationStack {
            ZStack {
                // Estado 1: Cargando
                if viewModel.isLoading {
                    ProgressView("Buscando en iTunes...")
                }
                // Estado 2: Lista vacía (inicio)
                else if viewModel.songs.isEmpty {
                    ContentUnavailableView("Busca música", systemImage: "magnifyingglass")
                }
                // Estado 3: Resultados
                else {
                    List(viewModel.songs, id: \.trackId) { song in
                        // AQUÍ ESTÁ EL "CLICK": NavigationLink
                        // destination: ¿A qué componente voy?
                        // label: ¿Qué se ve en la celda?
                        NavigationLink(destination: AlbumDetailView(albumId: song.collectionId, albumTitle: song.collectionName ?? "Álbum")) {
                                
                                // TU DISEÑO DE FILA ORIGINAL (HStack) VA AQUÍ ADENTRO
                                HStack {
                                    AsyncImage(url: URL(string: song.artworkUrl100)) { image in
                                        image.resizable()
                                    } placeholder: {
                                        Color.gray.opacity(0.3)
                                    }
                                    .frame(width: 60, height: 60)
                                    .cornerRadius(8)
                                    
                                    VStack(alignment: .leading) {
                                        Text(song.trackName ?? song.collectionName ?? "Sin título")
                                            .font(.headline)
                                            .lineLimit(1)
                                        Text(song.artistName)
                                            .font(.subheadline)
                                            .foregroundColor(.gray)
                                    }
                                    
                                    Spacer()
                                    
                                    // Botón de preview si está disponible
                                    if URL(string: song.previewUrl) != nil {
                                        Button(action: {
                                            selectedSong = song
                                        }) {
                                            Image(systemName: "play.circle")
                                                .font(.title2)
                                                .foregroundColor(.blue)
                                        }
                                        .buttonStyle(BorderlessButtonStyle())
                                    }
                                    
                                    Text("Ver álbum")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    
                                    // Nota: Al usar NavigationLink, iOS pone una flecha (chevron) automáticamente.
                                }
                                
                        } // Fin NavigationLink
                    }
                }
            }
            .navigationTitle("Music Finder")
            .searchable(text: $searchText, prompt: "Artista o canción")
            // Evento al presionar "Enter" en el teclado
            .onSubmit(of: .search) {
                // Task sirve para llamar código asíncrono desde un botón síncrono
                Task {
                    await viewModel.searchSongs(term: searchText)
                }
            }
        }
        .sheet(item: $selectedSong) { song in
            PlayerView(song: song)
        }
    }
}

// Esto es solo para la previsualización en Xcode (Canvas)
#Preview {
    ContentView()
}
