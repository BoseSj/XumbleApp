//
//  BuildInfoViewModel.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import Foundation
import Combine


@MainActor
final class BuildInfoViewModel: ObservableObject {
    
    @Published
    var buildInfo = BuildInfo()
    
}
