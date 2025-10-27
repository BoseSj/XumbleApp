//
//  DebugLogVw.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import SwiftUI

struct DebugLogVw: View {
    
    @State private var isShowingAlert: Bool = false
    @State private var alertTitle: String = "Debug Alert"
    @State private var alertBody: String = "Showing Logs"
    
    var body: some View {
        List {
            Button("Show Log") {
                self.isShowingAlert.toggle()
            }
        }
        .alert(self.alertTitle, isPresented: $isShowingAlert) {
            Button("Discard", role: .cancel) {
                self.isShowingAlert.toggle()
            }
        } message: {
            Text(self.alertBody)
        }
    }
}
