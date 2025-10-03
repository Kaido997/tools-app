//
//  AppGlobals.swift
//  iTools
//
//  Created by Alan Pirro on 27/09/25.
//

import SwiftUI

enum AppColors: String, Codable, CaseIterable, Identifiable {
    case Green = "Green"
    case Red = "Red"
    case Blue = "Blue"

    var id: String { rawValue }

    var swiftUIColor: Color {
        switch self {
        case .Green: return .green
        case .Red: return .red
        case .Blue: return .blue
        }
    }
}

