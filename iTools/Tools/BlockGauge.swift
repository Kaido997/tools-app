//
//  BlockGauge.swift
//  iTools
//
//  Created by Alan Pirro on 20/09/25.
//
import SwiftUI

struct BlockGaugeView: View {
    // Inputs
    @State private var measure: Float? = nil
    @State private var maxCombinations: Int? = nil
    @State private var exclusionsText: String = ""
    @State private var combinationResult: String = ""
    @FocusState private var isFocused: Bool
    
    // Derived
    private var exclusions: [Float] {
        exclusionsText
            .split(separator: ".")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .compactMap { Float($0) }
    }
    
    private var exclusionsParseWarning: String? {
        let parts = exclusionsText
            .split(separator: ",")
            .map { String($0) }
        let invalids = parts.filter { Double($0.trimmingCharacters(in: .whitespacesAndNewlines)) == nil }
        return invalids.isEmpty ? nil : "Ignored invalid numbers: \(invalids.joined(separator: ", "))"
    }
    
    var body: some View {
            Form {
                Section(footer: Text("Enter the target measure in inches.").foregroundStyle(.secondary)) {
                    HStack {
                        Text("Measure")
                        Spacer()
                        TextField("e.g. 1.375", value: $measure, format: .number.precision(.fractionLength(0...6)))
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: 200)
                            .focused($isFocused)
                    }
                }
                
                Section(footer: Text("Maximum results.").foregroundStyle(.secondary)) {
                    HStack {
                        Text("Maximum Combinations")
                        Spacer()
                        TextField("e.g. 4", value: $maxCombinations, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: 200)
                            .focused($isFocused)
                    }
                }
                
                Section(footer: VStack(alignment: .leading, spacing: 4) {
                    Text("Comma-separated list of block sizes to exclude (inches).")
                        .foregroundStyle(.secondary)
                    if let warning = exclusionsParseWarning, !exclusionsText.isEmpty {
                        Text(warning)
                            .font(.footnote)
                            .foregroundStyle(.orange)
                    }
                }) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Exclusions")
                        TextField("e.g. 0.125, 0.375", text: $exclusionsText)
                            .keyboardType(.numbersAndPunctuation)
                    }
                }
                
                
                
                // Preview of parsed values (optional, helps debug)
                if let measure, let maxCombinations {
                    Section("Summary") {
                        
                        Text("Measure: \(measure)")
                        Text("Maximum Combinations: \(maxCombinations)")
                        Text("Exclusions: \(exclusions.map { String($0) }.joined(separator: ", "))")
                            .lineLimit(2)
                        HStack {
                            if !combinationResult.isEmpty {
                                Text("Result: \(combinationResult)")
                                    .foregroundStyle(Color.accentColor)
                                
                            }
                            Spacer()
                            Button("Find") {
                                isFocused = false
                                //find_combination(measure, maxCombinations, exclusions, 4)
                                combinationResult = String(measure * 2.0)
                                
                            }
                        }
                        
                    }
                }
            }
        }
    }
