//
//  ContentView.swift
//  ABA_UI
//
//  Created by Kourn Doch on 28/8/24.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var body: some View {
        VStack {
                    Text("Hello, SwiftUI!")
//          if horizontalSizeClass == .compact {
              Rectangle()
                            .fill(Color.green)
                            .frame(height: 100)
//            }
//            else {
//                Text("Texting")
//                  Rectangle()
//                                .fill(Color.blue)
//                                .frame(width: 200, height: 100)
//            }
         }
        .padding()

    }
}

#Preview {
    ContentView()
}
