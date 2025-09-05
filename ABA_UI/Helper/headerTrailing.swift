//
//  headerTrailing.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct headerTrailing: View {
    @State private var isShowingSheet = false
    var body: some View {
        
        ZStack{
            HStack{
                Button(action: {
                   
                }){
                    Image("hugeicons_notification-02")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20,height: 20)
                    
                    
                }
                
                Button(action: {
                    isShowingSheet.toggle()
                }){
                    Image("Group 1")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20,height: 20)
                    
                    
                }
                .fullScreenCover(isPresented: $isShowingSheet){
                    PopUpViewQRCode(isShowingSheet: $isShowingSheet)
                }
                
            }
        }
    }
}
#Preview {
    headerTrailing()
}
