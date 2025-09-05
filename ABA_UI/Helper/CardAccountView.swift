//
//  CardAccountView.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct CardAccountView: View {
    @State var checkviewAmount = true
    @State var checkOptionButton = true
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 15)
                .fill(.ultraThinMaterial)
                .frame(width: 350,height: 150)
                .overlay(
            VStack{
                HStack{
                    Text("$100.00")
                        .font(.system(size: 16))
                        .foregroundColor(Color.white)
                        .blur(radius: checkviewAmount ? 5 : 0)
                    Button(action: {
                        checkviewAmount.toggle()
                    }){
                            RoundedRectangle(cornerRadius: 5)
                                .foregroundColor(Color(red: 0.234, green: 0.533, blue: 0.732))
                                .frame(width: 20,height:20)
                                .overlay(
                                    Image(systemName:checkviewAmount ? "eye" : "eye.slash")
                                        .font(.system(size: 10))
                                        .foregroundColor(.white)
                                        .clipShape(Rectangle())
                                )
                    }
                    Spacer()
                }
                HStack{
                    Button(action:{
                       checkOptionButton = true
                    }){
                        RoundedRectangle(cornerRadius: 3)
                            .foregroundColor(checkOptionButton ? Color(red: 0.275, green: 0.759, blue: 1.0) : .clear)
                            .frame(width: 45,height: 20)
                            .overlay(
                                Text("Default")
                                    .foregroundColor(.white)
                                    .font(.system(size: 10))
                        )
                    }
                    Button(action:{
                        checkOptionButton = false
                    }){
                        RoundedRectangle(cornerRadius: 3)
                            .foregroundColor(checkOptionButton ? .clear : Color(red: 0.275, green: 0.759, blue: 1.0))
                            .frame(width: 45,height: 20)
                            .overlay(
                                Text("Saving")
                                    .foregroundColor(.white)
                                    .font(.system(size: 10))
                        )
                    }
                    Spacer()
                }
                Spacer()
                
                HStack{
                    Group{
                        Image("receive-circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 15)
                        Text("Receive money")
                        Image("send-circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 15)
                        Text("Send money")
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    
                    Spacer()
                }
               
            }
                .padding()
            
          )
        }
        .padding()
    }
}

#Preview {
    CardAccountView()
}
