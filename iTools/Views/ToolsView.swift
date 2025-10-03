//
//  ToolsView.swift
//  iTools
//
//  Created by Alan Pirro on 20/09/25.
//

import SwiftUI

struct ToolsView: View {
    // Adaptive grid for nice tiling across sizes
    private let columns: [GridItem] = [
        GridItem(.adaptive(minimum: 120), spacing: 16)
    ]

    var body: some View {
        Text("Tap on the tool you want to use")
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(ToolRepository.all) { tool in
                    NavigationLink(value: tool) {
                        ToolTile(tool: tool)
                    }
                }
            }
            .padding(16)
        }
        // Define destination for Tool type
        .navigationDestination(for: Tool.self) { tool in
            ToolDetailView(tool: tool)
                .navigationBarTitleDisplayMode(.inline)
                .navigationTitle(tool.name)
        }

    }
}

struct ToolTile: View {
    @AppStorage("color") private var color: AppColors = .Green
    let tool: Tool

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: tool.systemImage)
                .font(.system(size: 32, weight: .semibold))
                .foregroundStyle(color.swiftUIColor)
                .frame(height: 40)
            Text(tool.name)
                .font(.headline)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .foregroundStyle(color.swiftUIColor)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 110)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.background.secondary)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(.separator, lineWidth: 0.5)
        )
        .contentShape(Rectangle())
    }
}

struct ToolDetailView: View {
    let tool: Tool
    var body: some View {
        VStack(spacing: 24) {
            ToolFactory.view(for: tool)
        }
    }
}
