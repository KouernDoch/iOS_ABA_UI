//
//  headerLeanding.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct headerLeanding: View {
    var body: some View {
        HStack{
        Circle()
            .frame(width: 40)
            .overlay{
                Image("profile")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(Circle())
                    .overlay(
                            Circle().stroke(Color.white, lineWidth: 2)
                        )
                        .frame(width: 40, height: 40)
            }
        VStack(alignment: .leading){
            Text("Hello, Kouern Doch !")
                .font(.system(size: 14))
                .fontWeight(.medium)
                .foregroundColor(Color.white)
                .padding(.bottom, 1.0)
            Text("View Profile")
                .font(.system(size: 10))
                .fontWeight(.light)
                .foregroundColor(Color.white)
        }
     }
  }
}

#Preview {
    headerLeanding()
}
