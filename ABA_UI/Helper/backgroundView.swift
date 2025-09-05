//
//  backgroundView.swift
//  ABA_UI
//
//  Created by Doch on 03/09/2025.
//

import SwiftUI

struct backgroundView: View {
    @State var arrayString = ["Themes","Dark Mode","Homescreen","Accessibility"]
    var arraybg = ["BonTeaySrey","profile","Bayon","Angkorwat","Cute Pets","Moon Night","Sunset","Train","Khmer Heritage"]
    @Binding var isSelected : String
    @Binding var bgimage : String
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        ZStack{
            Color.gray.opacity(0.1)
                .ignoresSafeArea(.all)
            VStack(alignment:.leading,spacing: 30){
                Text("Appearance")
                    .font(.title)
                    .bold()
                ScrollView(.horizontal,showsIndicators: false){
                HStack{
                    ForEach(arrayString,id:\.self) { content in
                            Text(content)
                                .foregroundColor(.black)
                                .opacity(0.6)
                                .bold()
                                .padding(.horizontal,20)
                                .padding(.vertical,10)
                                .background(
                                    Capsule().fill(Color.white)
                                )
                        }
                    }
                }
              
                
                ScrollView(.horizontal,showsIndicators: false){
                    HStack{
                        ForEach(arraybg, id: \.self) { bg in
                            Button {
                                bgimage = bg
                                isSelected = bg
                            } label: {
                                VStack {
                                    Image(bg)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 125, height: 200)
                                        .overlay(
                                                    RoundedRectangle(cornerRadius: 20)
                                                        .stroke((isSelected == bg ? Color.blue : Color.white), lineWidth: 10)
                                                )
                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                        
                                    
                                    
                                    
                                    Text(bg)
                                        .foregroundColor(colorScheme == .dark ? Color.white : Color.black)
                                        
                                }
                            }
                        }
                        
                    }
                }

            }
            .padding()
            
        }
      
    }
}

#Preview {
//    backgroundView(, bgimage: <#Binding<String>#>)
    HomePageView()
}
