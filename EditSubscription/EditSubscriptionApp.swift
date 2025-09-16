//
//  EditSubscriptionApp.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import SwiftUI

@main
struct EditSubscriptionApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
