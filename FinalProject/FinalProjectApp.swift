//
//  FinalProjectApp.swift
//  FinalProject
//
//  Created by Neha Eloore on 11/12/25.
//

import SwiftUI

@main
struct FinalProjectApp: App {
    @StateObject private var driveData = DriveData()   // <- NEW

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(driveData)          // <- inject into environment
        }
    }
}
