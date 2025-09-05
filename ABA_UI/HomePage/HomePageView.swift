

import SwiftUI

struct HomePageView: View {
    @State var dataCard = [
        DataCard(fullName: "KimSon", shortName: "KM",fillColor: Color.brown),
        DataCard(fullName: "Phollin", shortName: "PL", fillColor: Color.indigo),
        DataCard(fullName: "So Chetra", shortName: "SC", fillColor: Color.teal),
        DataCard(fullName: "Mengsea", shortName: "MS", fillColor: Color.orange)
    ]
    var dataExplor = [
        Dataexplor(image: "U&Me", title: "U&Me Spa and "),
        Dataexplor(image: "metfonelogo", title: "Metfone Service "),
        Dataexplor(image: "VET", title: "VET Express"),
        Dataexplor(image: "cambolink", title: "Combolink21"),
        Dataexplor(image: "manulife", title: "Manulife Cambodia"),
        Dataexplor(image: "comboticket", title: "Camboticket")
    ]
    
    var dataGoverment = [
        Dataexplor(image: "NSSF", title: "U&Me Spa and "),
        Dataexplor(image: "PPSHV", title: "Metfone Service "),
        Dataexplor(image: "general", title: "VET Express"),
        Dataexplor(image: "foreigner", title: "Combolink21"),
        Dataexplor(image: "foreigner", title: "Manulife Cambodia"),
        Dataexplor(image: "NSSF", title: "Camboticket"),
        Dataexplor(image: "publicWork", title: "Camboticket")
    ]
    
    @State private var currentTab = 0
    @State private var showSheet = false
    private let numberOfTabs = 3
    private let timer = Timer.publish(every: 3, on: .main, in: .common).autoconnect()
    @State var bgimage = "BonTeaySrey"
    @State var isSelect = "BonTeaySrey"
    
    var body: some View {
        NavigationView{
            ZStack{
                // Color(Color(red: 0.091, green: 0.276, blue: 0.546))
                Image(bgimage)
                    .resizable()
                    .edgesIgnoringSafeArea(.all)
                
                VStack(alignment: .leading){
                    ScrollView(.vertical,showsIndicators: false){
                        CardAccountView()
                        ShapeBackgroundView()
                        
                        VStack(alignment: .leading){
                            Text("New and Information")
                                .foregroundColor(Color.white)
                                .font(.headline)
                            // .padding()
                            
                            
                            TabView(selection: $currentTab){
                                OnboardViewHome(image: "ABA-promote_EON").tag(0)
                                OnboardViewHome(image: "ABA_Promote2").tag(1)
                                OnboardViewHome(image: "ABA_Promote3").tag(2)
                            }
                            .tabViewStyle(.page(indexDisplayMode: .always))
                            .indexViewStyle(.page(backgroundDisplayMode: .never))
                            .frame(height: 190)
                            .onReceive(timer) { _ in
                                withAnimation {
                                    currentTab = (currentTab + 1) % numberOfTabs
                                }
                            }
                            
                            Text("Favorite")
                                .foregroundColor(Color.white)
                                .font(.headline)
//                                .padding()
                            
                            bgBlur(customeView: AnyView(
                                ScrollView(.horizontal,showsIndicators: false){
                                    HStack{
                                        ForEach(dataCard) { card in
                                            favoriteCard(fullName: card.fullName,shortName: card.shortName,fillColor: card.fillColor)
                                        }
                                    }
                                    .padding()
                                }
                            ))
                            
                            // Explor Service
                            HStack{
                                Text("Explore Services")
                                    .foregroundColor(Color.white)
                                    .font(.headline)
                                Spacer()
                                Button(action: {}){
                                    Text("VIEW ALL")
                                        .foregroundColor(Color.white)
                                        .font(.headline)
                                }
                            }
                            bgBlur(customeView: AnyView(
                                ScrollView(.horizontal,showsIndicators: false){
                                    HStack(spacing: 20){
                                        ForEach(dataExplor) { data in
                                            CardExplorService(title: data.title,image: data.image)
                                        }
                                    }
                                    .padding()
                                }
                            ))
                            
                            // Government Service
                            HStack{
                                Text("Government Services")
                                    .foregroundColor(Color.white)
                                    .font(.headline)
                                Spacer()
                                Button(action: {}){
                                    Text("VIEW ALL")
                                        .foregroundColor(Color.white)
                                        .font(.headline)
                                }
                            }
                            bgBlur(customeView: AnyView(
                                ScrollView(.horizontal,showsIndicators: false){
                                    HStack(spacing: 20){
                                        ForEach(dataGoverment) { data in
                                            CardExplorService(title: data.title,image: data.image)
                                        }
                                    }
                                    .padding()
                                }
                            ))
                            
                            }

                        
                        // button edit background color
                       
                            Button{
                                showSheet = true
                            } label: {
                                Capsule()
                                    .fill(.white)
                                    .frame(width: 135,height: 35)
                                    .overlay {
                                        HStack{
                                            Image(systemName: "paintbrush.pointed")
                                                .foregroundColor(.gray)
                                          
                                            Text("Edit Home")
                                                .bold()
                                                .font(.system(size: 14))
                                                .foregroundColor(.gray)
                                        }
                                        .padding()
                                    }
                                   
                            }
                            .sheet(isPresented: $showSheet) {
                                backgroundView(isSelected: $isSelect,bgimage: $bgimage)
                                    .presentationDetents([.medium])
                                    .presentationDragIndicator(.visible)
                            }
                            
                        
                     
                        Spacer()
                    }
                    .padding()
                    
                }
                .onLongPressGesture(minimumDuration: 0.5) {
                    showSheet = true
                }
                
            }
            
            .navigationTitle("")
            .navigationBarItems(leading: headerLeanding(), trailing: headerTrailing())
            //                .toolbarBackground(Color(red: 0.091, green: 0.276, blue: 0.546), for: .navigationBar)
            .toolbarBackground(.clear, for: .navigationBar)
            //                .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
        }
    }
}

struct OnboardViewHome: View {
    var image : String
    var body: some View {
        VStack(alignment: .center) {
            Image(image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .cornerRadius(20)
        }
    }
}


#Preview {
    HomePageView()
}
