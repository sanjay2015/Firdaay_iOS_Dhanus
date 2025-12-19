//
//  FridaayTvApp.swift
//  FridaayTv
//
//  Created by Uthiramoorthy Manickam on 19/10/23.
//

import SwiftUI
import FridaayOttCore

@main
struct FridaayTvApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            SplashTvView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
