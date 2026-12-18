//
//  ContentView.swift
//  Gr4vy SwiftUI Sample App
//
//

import SwiftUI
import gr4vy_swift

struct ContentView: View {
    @StateObject private var threeDSContext = Gr4vyThreeDSPresentationContext()

    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            
            NavigationStack {
                AdminView()
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
                Text("Admin")
            }
        }
        .gr4vyThreeDSHost(threeDSContext)
        .environmentObject(threeDSContext)
    }
}

#Preview {
    ContentView()
} 