//
//  Subscription.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import Foundation

// MARK: - SubscriptionApp Enum

/**
 * SubscriptionApp
 * 
 * Enum representing different subscription apps/services.
 * Each case maps to a custom image asset in the app bundle.
 * 
 * Note: Named "SubscriptionApp" to avoid conflict with SwiftUI's App protocol
 */
enum SubscriptionApp: String, CaseIterable, Codable {
    case netflix = "Netflix"
    case spotify = "Spotify"
    case amazon = "Amazon"
    case apple = "Apple"
    case hulu = "Hulu"
    case newYorkTimes = "New York Times"
    case wallStreetJournal = "Wall Street Journal"
    
    /**
     * Returns the image asset name for each app
     * - Returns: String name of the image asset in Assets.xcassets
     */
    var imageName: String {
        switch self {
        case .netflix:
            return "NetflixLogo"
        case .spotify:
            return "spotify"
        case .amazon:
            return "amazon"
        case .apple:
            return "apple"
        case .hulu:
            return "hulu"
        case .newYorkTimes:
            return "newYorkTimes"
        case .wallStreetJournal:
            return "wallStreetJournal"
        }
    }
}

// MARK: - Subscription Model
struct Subscription: Identifiable, Codable {
    var id = UUID()
    var app: SubscriptionApp
    var amount: Double
    var category: SubscriptionCategory
    var startDate: Date
    var frequency: SubscriptionFrequency
    var reminderDays: Int
    var isActive: Bool
    
    init(
        app: SubscriptionApp = .netflix,
        amount: Double = 50.00,
        category: SubscriptionCategory = .loan,
        startDate: Date = Date(),
        frequency: SubscriptionFrequency = .weekly,
        reminderDays: Int = 2,
        isActive: Bool = true
    ) {
        self.app = app
        self.amount = amount
        self.category = category
        self.startDate = startDate
        self.frequency = frequency
        self.reminderDays = reminderDays
        self.isActive = isActive
    }
}

// MARK: - Subscription Category
enum SubscriptionCategory: String, CaseIterable, Codable {
    case subscription = "Subscription"
    case utility = "Utility"
    case cardPayment = "Card Payment"
    case loan = "Loan"
    case rent = "Rent"
    
    var imageName: String {
        switch self {
        case .subscription:
            return "subscription"
        case .utility:
            return "utility"
        case .cardPayment:
            return "cardPayment"
        case .loan:
            return "loan"
        case .rent:
            return "rent"
        }
    }
    
    var icon: String {
        switch self {
        case .subscription:
            return "arrow.clockwise"
        case .utility:
            return "wrench.fill"
        case .cardPayment:
            return "creditcard"
        case .loan:
            return "dollarsign.circle"
        case .rent:
            return "house"
        }
    }
}

// MARK: - Subscription Frequency
enum SubscriptionFrequency: String, CaseIterable, Codable {
    case weekly = "Weekly"
    case monthly = "Monthly"
    case annually = "Annually"
    
    var displayName: String {
        return self.rawValue
    }
}
