//
//  BuildInfo.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import Foundation


struct BuildInfo {
    let environment               : String?
    let baseURL                   : String?
    let subscriptionState         : Bool
    var forcedSubscriptionState   : String {
        String(describing: subscriptionState)
            .capitalized
    }
    let logLevel                  : String?
    
    init() {
        self.environment        = GlobalSettings.environment.rawValue.capitalized
        self.baseURL            = GlobalSettings.baseAPIPath
        self.subscriptionState  = GlobalSettings.forcedSubscriptionState
        self.logLevel           = GlobalSettings.logLevel
    }
}
