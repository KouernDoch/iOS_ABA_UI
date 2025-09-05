//
//  ShapeBackgroundView.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct ContentCard : Identifiable{
    var id = UUID()
    var image : String
    var title : String
}

struct ShapeBackgroundView: View {
    @State var arrContentCard = [
        ContentCard(image: "wallet", title: "Accounts"),
        ContentCard(image: "bill", title: "Pay bills"),
        ContentCard(image: "transericon", title: "Transfer"),
        ContentCard(image: "favorite", title: "Favorites"),
        ContentCard(image: "scan-fill", title: "ABA Scan"),
        ContentCard(image: "service", title: "Service")
    ]
    
    @State var arrColor: [Color] = [.red,.green,.yellow,.blue,.purple,.pink]
    @State var draggingColor : Color?
    let columns = Array(repeating: GridItem(spacing: 1), count: 3)
    var n = 0
   
    
    var body: some View {
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .frame(width: 350,height: 220)
                .overlay(
//                    HStack{
                    LazyVGrid(columns: columns,spacing: 15 , content: {
                        ForEach(arrColor, id: \.self) {color in
                            if let index = arrColor.firstIndex(of: color), index < arrContentCard.count {
                                CardView(image: arrContentCard[index].image,title: arrContentCard[index].title)
                                .draggable(color){
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.clear)
                                        .onAppear(){
                                            draggingColor = color
                                        }
                                    
                                }
                                .dropDestination(for: Color.self) { items, location in
                                    
                                    return false
                                } isTargeted: { statuse in
                                    if let draggingColor , statuse , draggingColor != color{
                                        if let sourceIndex = arrColor.firstIndex(of: draggingColor) , let destinationIndex = arrColor.firstIndex(of: color){
                                            withAnimation(.default){
                                                let souceItem = arrColor.remove(at: sourceIndex)
                                                arrColor.insert(souceItem, at: destinationIndex)
                                            }
                                        }
                                    }
                                }
                            
                        }
                        }
                    }
                    )
                )
        }
        
    }
    
    
    
    
    
    
    
//
//    var body: some View {
//        ZStack{
//            RoundedRectangle(cornerRadius: 20)
////                .foregroundColor(Color(red: 0.273, green: 0.474, blue: 0.669))
//                .fill(.ultraThinMaterial)
//                .frame(width: 350,height: 220)
////                .overlay(
////                    RoundedRectangle(cornerRadius: 20)
////                        .stroke(
////                            LinearGradient(
////                                gradient: Gradient(colors: [.purple,Color(red: 0.323, green: 0.276, blue: 0.771)]),
////                                startPoint: .leading,
////                                endPoint: .trailing
////                            ), lineWidth: 3)
////                )
//                .overlay(
//                    VStack{
//                        HStack{
//                            CardView(image: "wallet",title: "Accounts")
//                            CardView(image: "bill",title: "Pay bills")
//                            CardView(image: "transericon",title: "Transfer")
//                        }
//                        HStack{
//                            CardView(image: "favorite",title: "Favorites")
//                            CardView(image: "scan-fill",title: "ABA Scan")
//                            CardView(image: "service",title: "Service")
//                        }
//                    }
//                )
//        }
//        .padding(.horizontal)
//    }
//}

#Preview {
    ShapeBackgroundView()
}
