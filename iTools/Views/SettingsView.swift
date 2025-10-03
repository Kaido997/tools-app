//
//  SettingsView.swift
//  iTools
//
//  Created by Alan Pirro on 20/09/25.
//

import SwiftUI



struct SettingsView: View {
    @AppStorage("color") private var color: AppColors = .Green
    var body: some View {
        Form {
            Section (header: Text("Customization")) {
                Picker("Color", selection: $color) {
                    ForEach(AppColors.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
            }
        }
    }
}
