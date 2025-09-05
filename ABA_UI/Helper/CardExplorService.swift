//
//  CardExplorService.swift
//  ABA_UI
//
//  Created by Doch on 03/09/2025.
//

import SwiftUI
struct Dataexplor : Identifiable {
    var id = UUID()
    var image : String
    var title : String
}

struct CardExplorService: View {
    @State var title = "U&Me spa and"
    @State var image = "profile"
    var body: some View {
            VStack(spacing:0){
                Image(image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 70,height: 70)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 20)
                    )
                    .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white, lineWidth: 3)
                        )
                Text(title)
                    .font(.system(size: 13))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .frame(width: 70,height: 40)
            }
            
    }
}

#Preview {
//    CardExplorService()
    HomePageView()
}
