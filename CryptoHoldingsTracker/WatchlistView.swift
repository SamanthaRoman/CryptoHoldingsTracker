//
//  WatchlistView.swift
//  CryptoHoldingsTracker
//
//  Created by Samantha Roman on 12/6/25.
//

import SwiftUI

import SwiftUI

struct WatchlistView: View {

    // MARK: - State

    @State private var inputText: String = ""
    @State private var symbols: [String] = []

    private let maxSymbols = 4
    private let userDefaultsKey = "watchlistSymbols"

    // MARK: - Body

    var body: some View {
        NavigationView {
            Form {
                Section("Edit Watchlist") {
                    TextField("e.g. BTC, ETH, SOL", text: $inputText)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()

                    Button("Save Watchlist") {
                        saveFromInput()
                    }
                }

                Section("Current Symbols") {
                    if symbols.isEmpty {
                        Text("No symbols yet. Add some above.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(symbols, id: \.self) { symbol in
                            HStack {
                                Text(symbol)
                                Spacer()
                                Button(role: .destructive) {
                                    removeSymbol(symbol)
                                } label: {
                                    Image(systemName: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Watchlist")
        }
        .onAppear {
            loadSymbols()
        }
    }

    // MARK: - Helpers

    private func loadSymbols() {
        let defaults = UserDefaults.standard
        let stored = defaults.stringArray(forKey: userDefaultsKey) ?? []
        symbols = stored
    }

    private func saveSymbols() {
        let defaults = UserDefaults.standard
        defaults.set(symbols, forKey: userDefaultsKey)
    }

    private func saveFromInput() {
        // Split by commas, trim spaces, keep up to maxSymbols
        let parts = inputText
            .uppercased()
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        let unique = Array(Set(parts)).sorted()
        symbols = Array(unique.prefix(maxSymbols))
        saveSymbols()
    }

    private func removeSymbol(_ symbol: String) {
        symbols.removeAll { $0 == symbol }
        saveSymbols()
    }
}


