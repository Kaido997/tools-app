//
//  ContentView.swift
//  iTools
//
//  Created by Alan Pirro on 19/09/25.
//

import SwiftUI


struct ContentView: View {
    @AppStorage("color") private var color: AppColors = .Green
    var body: some View {
        TabView {
            Tab ("Home", systemImage: "house.fill") {
                NavigationStack {
                    HomeView()
                        .navigationTitle(Text("iTools"))
                }
            }
            Tab ("Tools", systemImage: "wrench.and.screwdriver.fill") {
                NavigationStack {
                    ToolsView()
                        .navigationTitle(Text("Tools"))
                }
            }
            Tab ("Setting", systemImage: "gear") {
                NavigationStack {
                    SettingsView()
                        .navigationTitle(Text("Settings"))
                }
            }
            Tab (role: .search) {
                SearchToolsView()
            }
        }
        .tint(color.swiftUIColor)
    }
        
}

#Preview {
    ContentView()
}

