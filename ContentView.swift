//
//  ContentView.swift
//  app_musica
//
//  Created by Turma02-19 on 27/10/25.
//

import SwiftUI

struct Song: Identifiable{
    var id: Int
    var name: String
    var artist: String
    var capa: String
}

struct ContentView: View {
    
    var ArrayMusicas = [
        Song(id: 1, name: "Futile Devices", artist: "Sufjan Stevens", capa: "https://upload.wikimedia.org/wikipedia/en/2/27/Call_Me_by_Your_Name_%28Soundtrack%29.png"),
        Song(id: 2, name: "Homesick", artist: "Wave to earth", capa: "https://i.scdn.co/image/ab67616d0000b27324f8c3ad20b7c6cfecb5832e"),
        Song(id: 3, name: "Funny", artist: "Searrows", capa: "https://i.scdn.co/image/ab67616d0000b2738db68b148a4cbf468fc606bb"),
        Song(id: 4, name: "Punisher", artist: "Phoebe Bridgers", capa: "https://i.scdn.co/image/ab67616d0000b273a91b75c9ef65ed8d760ff600"),
        Song(id: 5, name: "Nettles", artist: "Ethel Cain", capa: "https://i.scdn.co/image/ab67616d0000b273304f0aaedd0316d6e7d02083"),
        Song(id: 6, name: "A little death", artist: "The Neighbourhood", capa: "https://static.wikia.nocookie.net/the-neighbourhood/images/9/92/Iloveyou_the_neighbourhood.jpeg.jpg/revision/latest?cb=20171102193830"),
        Song(id: 7, name: "Brooklyn baby", artist: "Lana Del Rey", capa: "https://cdn-images.dzcdn.net/images/cover/b52b26d48c81c5edba0efbdda044b33a/0x1900-000000-80-0-0.jpg"),
        Song(id: 8, name: "Blue", artist: "Billie Eilish", capa: "https://images.genius.com/5e7bf410789d01a90983b2641b88e5bd.1000x1000x1.png"),
        Song(id: 9, name: "Martingale", artist: "Searows", capa: "https://i.scdn.co/image/ab67616d0000b2734d35804a0184d63836f59711"),
        Song(id: 10, name: "Chihiro", artist: "Billie Eillish", capa: "https://images.genius.com/5e7bf410789d01a90983b2641b88e5bd.1000x1000x1.png"),
        
    ]
    var body: some View {
            
            
        NavigationStack{
            
            ZStack{
                Image("pink fundo")
                    .resizable()
                    .scaledToFit()
                    .opacity(0.8)
                
                VStack{
                    
                    ScrollView{
                        
                        VStack {
                            Image("silly car")
                                .resizable()
                                .frame(width: 200, height: 200)
                            
                            
                            
                            HStack{
                                Text("Songs")
                                    .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                                    .bold()
                                    .foregroundColor(.rosa)
                                
                                Spacer()
                            }
                            HStack{
                                //                    Image("silly car")
                                //                        .resizable()
                                //                        .frame(width:30, height:30)
                                Text("clara_maia")
                                    .foregroundColor(.rosa)
                                Spacer()
                            }
                            Spacer()
                            
                            
                            ForEach(ArrayMusicas){song in
                                NavigationLink(destination:pagina_detalhes(song:song)){
                                    HStack{
                                        AsyncImage(url: URL(string: song.capa)) {image in
                                            image
                                                .resizable()
                                                .aspectRatio(contentMode: .fill)
                                        } placeholder: {
                                            Image(systemName: "sparkles")
                                        }
                                        .frame(width: 50, height: 50)
                                        
                                        
                                        
                                        VStack(alignment: .leading){
                                            Text(song.name)
                                            Text(song.artist)
                                        }
                                        Spacer()
                                        Image(systemName: "ellipsis")
                                        
                                    }
                                }
                            }
                            
                            HStack{
                                Text("Sugeridos")
                                    .font(.title)
                                    .bold()
                                    .foregroundColor(.rosa)
                                Spacer()
                            }
                            
                            HStack{
                                
                                ScrollView(.horizontal){
                                    HStack{
                                        VStack{
                                            Image("silly car")
                                                .resizable()
                                                .frame(width: 200, height: 200)
                                            
                                            Text("1-one")
                                                .foregroundColor(.rosa)
                                                
                                        }
                                        VStack{
                                            Image("silly car2")
                                                .resizable()
                                                .frame(width: 200, height: 200)
                                            
                                            Text("2-two")
                                                .foregroundColor(.rosa)
                                        }
                                        VStack{
                                            Image("silly car 3")
                                                .resizable()
                                                .frame(width: 200, height: 200)
                                            
                                            Text("3-three")
                                                .foregroundColor(.rosa)
                                        }
                                    }
                                    Spacer()
                                }
                            }
                        }.padding()
                        
                        
                    }
                    
                }.tint(Color.rosa)
                    .padding()
                
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
