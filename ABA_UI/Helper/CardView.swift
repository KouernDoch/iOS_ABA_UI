//
//  CardView.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct CardView: View {
    @State var image : String = "bill"
    @State var title : String = "Accounts"
//    @State var description : String = "Your Balance"
    @State var size : CGFloat = 40
    var body: some View {
        ZStack{
//            Color.black
            RoundedRectangle(cornerRadius: 15)
                .foregroundColor(.white)
                .frame(width: 100,height: 90)
                .overlay(
                    VStack(alignment: .center){
                        HStack{
//                            Image(systemName: "creditcard.fill")
                            Image(image)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: size,height: size)
                        }
                        .padding(.top, 10.0)
                        
                        Text(title)
                            .font(.system(size: 13))
                            .foregroundColor(.black)
                            .bold()
                            .fontWeight(.regular)

                        
                        Spacer()
                    }
                        .padding(.horizontal, 10)
                    )
            
//            RoundedRectangle(cornerRadius: 15)
//                .foregroundColor(.white)
//                .frame(width: 100,height: 90)
//                .overlay(
//                    VStack(alignment: .leading){
//                        HStack{
//                            Spacer()
//                            Image(image)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: size,height: size)
//                        }
//                        .padding(.top, 10.0)
//                        
//                        Text(title)
//                            .font(.system(size: 12))
//                            .fontWeight(.regular)
//                        Text(description)
//                            .font(.system(size: 9))
//                            .fontWeight(.light)
//                            .foregroundColor(Color.gray)
//                        
//                        Spacer()
//                    }
//                        .padding(.horizontal, 10)
//                )
            
        }
    }
}

#Preview {
    CardView()
}
