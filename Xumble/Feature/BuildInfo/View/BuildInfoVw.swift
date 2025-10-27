//
//  BuildInfoVw.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import SwiftUI

struct BuildInfoVw: View {
    
    @StateObject
    private var viewModel = BuildInfoViewModel()
    
    
    var body: some View {
        List {
            VStack(alignment: .leading, spacing: 12) {
                Section {
                    InfoVw(title: "Environment",
                           value: self.viewModel.buildInfo.environment)
                    
                    Divider()
                    
                    InfoVw(title: "Base URL",
                           value: self.viewModel.buildInfo.baseURL)
                } header: {
                    InfoHeaderVw(header: "Build Config Variables")
                }
                
                Divider()
                
                Section {
                    InfoVw(title: "Force Subscription State",
                           value: self.viewModel.buildInfo.forcedSubscriptionState)
                } header: {
                    InfoHeaderVw(header: "Environment Variables")
                }
                
                Divider()
                
                Section {
                    InfoVw(title: "Log Level",
                           value: self.viewModel.buildInfo.logLevel)
                } header: {
                    InfoHeaderVw(header: "Hybrid Variables")
                }
            }
        }
    }
}



/// UI
private extension BuildInfoVw {
    @ViewBuilder
    func InfoHeaderVw(header: LocalizedStringKey) -> some View {
        Text(header)
            .font(.title3.bold())
            .fontDesign(.rounded)
            .foregroundStyle(.black.gradient)
            .multilineTextAlignment(.leading)
            .minimumScaleFactor(0.85)
            .lineLimit(1)
    }
    
    @ViewBuilder
    func InfoVw(title: LocalizedStringKey, value: String?) -> some View {
        HStack {
            Group {
                Text(title)
                    .font(.system(size: 18))
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                Text(value ?? "N/A")
                    .multilineTextAlignment(.trailing)
            }
            .fontDesign(.rounded)
            .foregroundStyle(.black.gradient)
            .minimumScaleFactor(0.85)
            .lineLimit(1)
        }
    }
}
