//
//  ContentView.swift
//  CryptoHoldingsTracker
//
//  Created by Samantha Roman on 12/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            WatchlistView()
                .tabItem {
                    Label("Watchlist", systemImage: "eye")
                }

            Text("Holdings")
                .tabItem {
                    Label("Holdings", systemImage: "bitcoinsign.circle")
                }

            Text("Import / Export")
                .tabItem {
                    Label("Import/Export", systemImage: "square.and.arrow.up")
                }
        }
    }
}
