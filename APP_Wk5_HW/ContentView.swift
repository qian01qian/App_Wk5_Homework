//
//  ContentView.swift
//  APP_Wk5_HW
//
//  Created by Qian Hsu on 2026/3/31.
//

import SwiftUI

struct ContentView: View {
    var globalState = GlobalState.shared
    
    var body: some View {
        TabView {
            TaskView()
                .tabItem {
                    Label("解題", systemImage: "camera.viewfinder")
                }
            
            OverviewView()
                .tabItem {
                    Label("總覽", systemImage: "photo.on.rectangle")
                }
        }
    }
}

#Preview {
    ContentView()
}
