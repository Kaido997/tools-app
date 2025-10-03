//
//  Tool.swift
//  iTools
//
//  Created by Alan Pirro on 20/09/25.
//

import SwiftUI

struct Tool: Identifiable, Hashable {
    enum Kind: String, CaseIterable {
        case blockGauge = "Block Gauge"
        case unitConverter = "Unit Converter"
        case qrGenerator = "QR Generator"
        case stopwatch = "Stopwatch"
        case timer = "Timer"
        case notes = "Notes"
    }

    let id = UUID()
    let name: String
    let systemImage: String

    var kind: Kind? { Kind(rawValue: name) }
}

struct ToolFactory {
    @ViewBuilder
    static func view(for tool: Tool) -> some View {
        if let kind = tool.kind {
            view(for: kind)
        } else {
            placeholder(for: tool.name)
        }
    }

    @ViewBuilder
    static func view(for kind: Tool.Kind) -> some View {
        switch kind {
        case .blockGauge:
            BlockGaugeView()
        case .unitConverter, .qrGenerator, .stopwatch, .timer, .notes:
            placeholder(for: kind.rawValue)
        }
    }

    @ViewBuilder
    private static func placeholder(for name: String) -> some View {
        Text("\(name) — coming soon…")
            .foregroundStyle(.secondary)
    }
}

struct ToolRepository {
    static let all: [Tool] = [
        Tool(name: "Block Gauge", systemImage: "square.stack.3d.down.right.fill"),
        Tool(name: "Unit Converter", systemImage: "arrow.left.arrow.right"),
        Tool(name: "Spline Calculator", systemImage: "gear"),
        Tool(name: "Punch", systemImage: "clock"),
        Tool(name: "Timer", systemImage: "timer"),
        Tool(name: "Field Notes", systemImage: "note.text"),
        Tool(name: "Program Finder", systemImage: "text.document")

    ]
}
