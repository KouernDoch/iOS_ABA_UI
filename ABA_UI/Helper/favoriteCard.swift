//
//  favoriteCard.swift
//  ABA_UI
//
//  Created by Doch on 02/09/2025.
//

import SwiftUI

struct favoriteCard: View {
    @State var fullName = "Deav"
    @State var shortName = "DE"
    @State var fillColor : Color = .brown
    var body: some View {
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .frame(width: 110,height: 115)
                .overlay(alignment: .topLeading) {
                    VStack(spacing:5){
                        Circle()
                            .fill(fillColor)
                            .frame(width: 40,height: 40)
                            .overlay {
                                Circle()
                                    .stroke(.black,lineWidth: 1)
                                Text("\(shortName)")
                                    .foregroundColor(.white)
                            }
                        Text("\(fullName)")
                            .foregroundColor(.black)
                            .font(.system(size: 13))
                        
                    }
                    .padding()
                    
                }
               
        
    }
}

#Preview {
//    favoriteCard()
    HomePageView()
}
