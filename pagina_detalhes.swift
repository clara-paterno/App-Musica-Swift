//
//  pagina_detalhes.swift
//  app_musica
//
//  Created by Turma02-19 on 27/10/25.
//

import SwiftUI

struct pagina_detalhes: View {
    
    @State var song: Song = Song(id: 1, name: "", artist: "", capa: "")
    
    var body: some View {
        
        ZStack{
            Image("pink fundo")
                .resizable()
                .scaledToFit()
            
            VStack{
                
                AsyncImage(url: URL(string: song.capa)) {image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Image(systemName: "sparkles")
                }
                .frame(width: 200, height: 200)
                
                Text(song.name)
                Text(song.artist)
                
                
                HStack{
                    Spacer()
                    
                    Image(systemName:"shuffle")
                        .resizable()
                        .frame(width: 25, height:20)
                    Spacer()
                    
                    Image(systemName:"backward.end.fill")
                        .resizable()
                        .frame(width: 20, height:20)
                    Spacer()
                    Image(systemName:"play.fill")
                        .resizable()
                        .frame(width: 30, height:30)
                    Spacer()
                    
                    Image(systemName:"forward.end.fill")
                        .resizable()
                        .frame(width: 20, height:20)
                    Spacer()
                    
                    Image(systemName:"repeat")
                        .resizable()
                        .frame(width: 25, height:20)
                    Spacer()
                    
                    
                }.padding()
                
                
            }.padding()
        }
        
    }
}

#Preview {
    pagina_detalhes()
}
