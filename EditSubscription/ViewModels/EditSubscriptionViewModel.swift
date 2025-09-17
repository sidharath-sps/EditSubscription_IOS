//
//  EditSubscriptionViewModel.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import Foundation
import SwiftUI

/**
 * EditSubscriptionViewModel
 * 
 * This ViewModel follows the MVVM (Model-View-ViewModel) architecture pattern.
 * It manages the business logic and state for the EditSubscriptionView.
 * 
 * Responsibilities:
 * - Manages subscription data and state
 * - Handles modal presentation states
 * - Provides data formatting utilities
 * - Manages save/delete operations
 * - Acts as the bridge between the View and Model
 */
@MainActor
class EditSubscriptionViewModel: ObservableObject {
    
    // MARK: - Published Properties
    // These properties automatically trigger UI updates when changed
    
    /// The subscription being edited
    @Published var subscription: Subscription
    
    /// Controls the visibility of the delete confirmation alert
    @Published var showingDeleteAlert = false
    
    /// Controls the visibility of the amount input modal
    @Published var showingAmountModal = false
    
    /// Controls the visibility of the date picker modal
    @Published var showingDatePickerModal = false
    
    /// Controls the visibility of the category selection modal
    @Published var showingCategoryModal = false
    
    /// Controls the visibility of the frequency selection modal
    @Published var showingFrequencyModal = false
    
    /// Controls the visibility of the app selection modal
    @Published var showingAppModal = false
    
    /// Controls the visibility of the save success alert
    @Published var showingSaveSuccessAlert = false
    
    /// Controls the visibility of the delete success alert
    @Published var showingDeleteSuccessAlert = false
    
    // MARK: - Initialization
    
    /**
     * Initialize the ViewModel with a subscription
     * - Parameter subscription: The subscription to edit (defaults to a new Netflix subscription)
     */
    init(subscription: Subscription = Subscription()) {
        self.subscription = subscription
    }
    
    // MARK: - Data Formatting Methods
    
    /**
     * Formats a double value as currency
     * - Parameter amount: The amount to format
     * - Returns: Formatted currency string (e.g., "$50.00")
     */
    func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: amount)) ?? "$0.00"
    }
    
    /**
     * Formats a date for display
     * - Parameter date: The date to format
     * - Returns: Formatted date string (e.g., "Sep 16, 2025")
     */
    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    // MARK: - Business Logic Methods
    
    /**
     * Saves the current subscription
     */
    func saveSubscription() {
        // TODO: Implement actual save functionality (Core Data, API call, etc.)
        print("Saving subscription: \(subscription)")
        
        // Show success alert
        showingSaveSuccessAlert = true
    }
    
    /**
     * Deletes the current subscription
     */
    func deleteSubscription() {
        // TODO: Implement actual delete functionality (Core Data, API call, etc.)
        print("Deleting subscription: \(subscription)")
        
        // Show success alert
        showingDeleteSuccessAlert = true
    }
    
    // MARK: - Modal Presentation Methods
    // These methods control which modal is shown to the user
    
    /**
     * Shows the amount input modal
     */
    func showAmountModal() {
        showingAmountModal = true
    }
    
    /**
     * Shows the date picker modal
     */
    func showDatePickerModal() {
        showingDatePickerModal = true
    }
    
    /**
     * Shows the category selection modal
     */
    func showCategoryModal() {
        showingCategoryModal = true
    }
    
    /**
     * Shows the frequency selection modal
     */
    func showFrequencyModal() {
        showingFrequencyModal = true
    }
    
    /**
     * Shows the app selection modal
     */
    func showAppModal() {
        showingAppModal = true
    }
    
    /**
     * Shows the delete confirmation alert
     */
    func showDeleteAlert() {
        showingDeleteAlert = true
    }
}
