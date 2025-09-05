//
//  bgBlur.swift
//  ABA_UI
//
//  Created by Doch on 02/09/2025.
//

import SwiftUI

struct DataCard : Identifiable{
    var id = UUID()
    var fullName: String
    var shortName : String
    var fillColor : Color = .clear
}

struct bgBlur: View {
   
    @State var customeView : AnyView
   
    var body: some View {
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .frame(width: .infinity,height: 130)
                .overlay(alignment: .center) {
                    customeView
                        
        }
               
             
        
            
            
    }
}

#Preview {
//    bgBlur(, customeView: <#AnyView#>)
    HomePageView()
}
