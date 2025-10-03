//
//  SearchView.swift
//  iTools
//
//  Created by Alan Pirro on 20/09/25.
//
import SwiftUI

struct SearchToolsView: View {
    @State private var query: String = ""

    private var filtered: [Tool] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return ToolRepository.all }
        return ToolRepository.all.filter { $0.name.localizedCaseInsensitiveContains(q) }
    }

    var body: some View {
        NavigationStack {
            List(filtered) { tool in
                NavigationLink(value: tool) {
                    HStack(spacing: 12) {
                        Image(systemName: tool.systemImage)
                            .foregroundStyle(Color.accentColor)
                        Text(tool.name)
                    }
                }
            }
            .navigationTitle("Search")
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search tools")
            .navigationDestination(for: Tool.self) { tool in
                ToolDetailView(tool: tool)
            }
        }
    }
}
