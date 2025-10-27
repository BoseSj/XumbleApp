//
//  GlobalSettings.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import Foundation


enum BuildEnvironment: String {
    case dev
    case qa
    case prod
    case staging
}


// MARK: Build Configuration Variabels
enum GlobalSettings {
    static let environment: BuildEnvironment = {
        guard let rawEnvironment = Bundle.main.infoDictionary!["APP_ENVIRONMENT"] as? String,
              let environment    = BuildEnvironment(rawValue: rawEnvironment) else {
            preconditionFailure("APP_ENVIRONMENT cannot be nil")
        }
        
        return environment
    }()
    
    static let baseAPIPath: String = {
        guard let baseURL = Bundle.main.infoDictionary!["BASE_URL"] as? String else {
            preconditionFailure("BASE_URL cannot be nil")
        }
        
        return baseURL
    }()
    
    static private let logLevelBuildConfigSetting: String = {
        guard let level = Bundle.main.infoDictionary!["LOG_LEVEL"] as? String else {
            preconditionFailure("LOG_LEVEL cannot be nil")
        }
        
        return level
    }()
}


// MARK: Environment Variables
extension GlobalSettings {
    static var forcedSubscriptionState: Bool {
        let key = "FORCE_SUBSCRIBE"
        
        guard ProcessInfo.processInfo.environment.contains(where: { $0.key == key }) else { return false }
        
        return ProcessInfo.processInfo.environment[key] == "true"
    }
    
    static private var logLevelEnvrionmentSetting: String? {
        let key = "LOG_LEVEL"
        
        guard ProcessInfo.processInfo.environment.contains(where: { $0.key == key }) else { return nil }
        
        return ProcessInfo.processInfo.environment[key]
    }
}


// MARK: Hybrid Variables
extension GlobalSettings {
    static var logLevel: String {
        logLevelEnvrionmentSetting ?? logLevelBuildConfigSetting
    }
}
