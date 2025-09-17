//
//  EditSubscriptionView.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import SwiftUI

/**
 * EditSubscriptionView
 * 
 * This is the main view for editing subscription details.
 * It follows the MVVM pattern and delegates business logic to EditSubscriptionViewModel.
 * 
 * Features:
 * - Editable subscription details (app, amount, category, date, frequency, etc.)
 * - Modal presentations for different input types
 * - Real-time updates with two-way data binding
 * - Clean, modern iOS design with proper spacing and styling
 */
struct EditSubscriptionView: View {
    
    // MARK: - Properties
    
    /// The ViewModel that manages the business logic and state
    @StateObject private var viewModel: EditSubscriptionViewModel
    
    /// Environment value for dismissing the view
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Initialization
    
    /**
     * Initialize the view with a subscription
     * - Parameter subscription: The subscription to edit (defaults to a new subscription)
     */
    init(subscription: Subscription = Subscription()) {
        self._viewModel = StateObject(wrappedValue: EditSubscriptionViewModel(subscription: subscription))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background color for the entire view
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        
                        // MARK: - Subscription Overview Card
                        // Shows the app icon, name, and amount at the top
                        SubscriptionOverviewCard(subscription: viewModel.subscription)
                        
                        // MARK: - General Information Section
                        // Contains editable fields for app, amount, and category
                        SubscriptionDetailsCard(
                            content: {
                                VStack(spacing: 0) {
                                    
                                    // App selection row - opens app selection modal
                                    SubscriptionDetailRow(
                                        title: "App",
                                        value: viewModel.subscription.app.rawValue,
                                        hasDisclosure: true,
                                        onDisclosureTap: {
                                            viewModel.showAppModal()
                                        }
                                    )
                                    
                                    Divider()
                                        .padding(.leading, 16)
                                    
                                    // Amount input row - opens amount input modal
                                    SubscriptionDetailRow(
                                        title: "Amount",
                                        value: viewModel.formatCurrency(viewModel.subscription.amount),
                                        hasDisclosure: true,
                                        onDisclosureTap: {
                                            viewModel.showAmountModal()
                                        }
                                    )
                                    
                                    Divider()
                                        .padding(.leading, 16)
                                    
                                    // Category selection row - opens category selection modal
                                    SubscriptionDetailRow(
                                        title: "Category",
                                        value: viewModel.subscription.category.rawValue,
                                        icon: viewModel.subscription.category.icon,
                                        hasDisclosure: true,
                                        onDisclosureTap: {
                                            viewModel.showCategoryModal()
                                        }
                                    )
                                }
                            }
                        )
                        
                        // MARK: - Schedule and Status Section
                        // Contains date, frequency, reminder, and active status
                        SubscriptionDetailsCard(
                            content: {
                                VStack(spacing: 0) {
                                    
                                    // Start date row - opens date picker modal (pill style)
                                    SubscriptionDetailRow(
                                        title: "Start Date",
                                        value: viewModel.formatDate(viewModel.subscription.startDate),
                                        hasDisclosure: false,
                                        valueStyle: .pill,
                                        onValueTap: {
                                            viewModel.showDatePickerModal()
                                        }
                                    )
                                    
                                    Divider()
                                        .padding(.leading, 16)
                                    
                                    // Frequency selection row - opens frequency selection modal
                                    SubscriptionDetailRow(
                                        title: "Frequency",
                                        value: viewModel.subscription.frequency.displayName,
                                        hasDisclosure: true,
                                        onDisclosureTap: {
                                            viewModel.showFrequencyModal()
                                        }
                                    )
                                    
                                    Divider()
                                        .padding(.leading, 16)
                                    
                                    // Reminder setting row (currently read-only)
                                    SubscriptionDetailRow(
                                        title: "Remind Me",
                                        value: "\(viewModel.subscription.reminderDays) days before",
                                        hasDisclosure: true
                                    )
                                    
                                    Divider()
                                        .padding(.leading, 16)
                                    
                                    // Active/Inactive toggle row
                                    HStack {
                                        Text(viewModel.subscription.isActive ? "Active" : "Inactive")
                                            .font(.body)
                                            .foregroundColor(.secondary)
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $viewModel.subscription.isActive)
                                            .labelsHidden()
                                    }
                                    .padding(.vertical, 20)
                                    .padding(.horizontal, 16)
                                }
                            }
                        )
                        
                        // MARK: - Delete Button
                        // Destructive action button to delete the subscription
                        Button(action: {
                            viewModel.showDeleteAlert()
                        }) {
                            Text("Delete")
                                .font(.body)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color(.systemBackground))
                                .cornerRadius(12)
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                    }
                    .padding(.vertical, 16)
                }
            }
            // MARK: - Navigation Configuration
            .navigationTitle("Edit Subscription")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Custom back button with circular design
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        ZStack {
                            Circle()
                                .fill(Color.white)
                                .frame(width: 32, height: 32)
                                .shadow(color: .gray.opacity(0.3), radius: 2, x: 0, y: 1)
                            
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.black)
                        }
                    }
                }
                
                // Save button
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        viewModel.saveSubscription()
                    }
                    .fontWeight(.semibold)
                }
            }
            // MARK: - Alerts and Modals
            
            // Delete confirmation alert
            .alert("Delete Subscription", isPresented: $viewModel.showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    viewModel.deleteSubscription()
                }
            } message: {
                Text("Are you sure you want to delete this subscription? This action cannot be undone.")
            }
            
            // Save success alert
            .alert("Success", isPresented: $viewModel.showingSaveSuccessAlert) {
                Button("OK") { }
            } message: {
                Text("Subscription saved successfully")
            }
            
            // Delete success alert
            .alert("Success", isPresented: $viewModel.showingDeleteSuccessAlert) {
                Button("OK") { }
            } message: {
                Text("Subscription deleted successfully")
            }
            
            // Amount input modal - allows user to enter subscription amount
            .sheet(isPresented: $viewModel.showingAmountModal) {
                AmountInputModal(amount: $viewModel.subscription.amount)
                    .presentationDetents([.height(120)])
                    .presentationDragIndicator(.visible)
                    .presentationCornerRadius(16)
                    .interactiveDismissDisabled(false)
            }
            
            // Date picker modal - allows user to select start date
            .sheet(isPresented: $viewModel.showingDatePickerModal) {
                DatePickerModal(date: $viewModel.subscription.startDate)
                    .presentationDetents([.height(350)])
                    .presentationDragIndicator(.visible)
                    .presentationCornerRadius(16)
                    .interactiveDismissDisabled(false)
            }
            
            // Category selection modal - allows user to select subscription category
            .sheet(isPresented: $viewModel.showingCategoryModal) {
                let categoryOptions = [
                    SelectionOption(value: SubscriptionCategory.subscription, title: "Subscription", imageName: "subscription"),
                    SelectionOption(value: SubscriptionCategory.utility, title: "Utility", imageName: "utility"),
                    SelectionOption(value: SubscriptionCategory.cardPayment, title: "Card Payment", imageName: "cardPayment"),
                    SelectionOption(value: SubscriptionCategory.loan, title: "Loan", imageName: "loan"),
                    SelectionOption(value: SubscriptionCategory.rent, title: "Rent", imageName: "rent")
                ]
                
                SelectionModal(
                    title: "Category",
                    options: categoryOptions,
                    selectedValue: $viewModel.subscription.category
                )
                .presentationDetents([.height(400)])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(16)
                .interactiveDismissDisabled(false)
            }
            
            // Frequency selection modal - allows user to select billing frequency
            .sheet(isPresented: $viewModel.showingFrequencyModal) {
                let frequencyOptions = [
                    SelectionOption(value: SubscriptionFrequency.weekly, title: "Weekly"),
                    SelectionOption(value: SubscriptionFrequency.monthly, title: "Monthly"),
                    SelectionOption(value: SubscriptionFrequency.annually, title: "Annually")
                ]
                
                SelectionModal(
                    title: "Frequency",
                    options: frequencyOptions,
                    selectedValue: $viewModel.subscription.frequency
                )
                .presentationDetents([.height(300)])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(16)
                .interactiveDismissDisabled(false)
            }
            
            // App selection modal - allows user to select the subscription app
            .sheet(isPresented: $viewModel.showingAppModal) {
                let appOptions = [
                    SelectionOption(value: SubscriptionApp.netflix, title: "Netflix", imageName: "NetflixLogo"),
                    SelectionOption(value: SubscriptionApp.spotify, title: "Spotify", imageName: "spotify"),
                    SelectionOption(value: SubscriptionApp.amazon, title: "Amazon", imageName: "amazon"),
                    SelectionOption(value: SubscriptionApp.apple, title: "Apple", imageName: "apple"),
                    SelectionOption(value: SubscriptionApp.hulu, title: "Hulu", imageName: "hulu"),
                    SelectionOption(value: SubscriptionApp.newYorkTimes, title: "New York Times", imageName: "newYorkTimes"),
                    SelectionOption(value: SubscriptionApp.wallStreetJournal, title: "Wall Street Journal", imageName: "wallStreetJournal")
                ]
                
                SelectionModal(
                    title: "App",
                    options: appOptions,
                    selectedValue: $viewModel.subscription.app
                )
                .presentationDetents([.height(500)])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(16)
                .interactiveDismissDisabled(false)
            }
        }
    }
}

// MARK: - Supporting Views

/**
 * SubscriptionOverviewCard
 * 
 * A card component that displays the subscription's main information:
 * - App icon (circular)
 * - App name
 * - Subscription amount
 */
struct SubscriptionOverviewCard: View {
    let subscription: Subscription
    
    var body: some View {
        HStack(spacing: 16) {
            // App Icon - displays the selected app's image in a circular frame
            Image(subscription.app.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                // App name
                Text(subscription.app.rawValue)
                    .font(.title2)
                    .foregroundColor(.primary)
                
                // Subscription amount
                Text(formatCurrency(subscription.amount))
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(16)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
    }
    
    /**
     * Formats a double value as currency
     * - Parameter amount: The amount to format
     * - Returns: Formatted currency string (e.g., "$50.00")
     */
    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: amount)) ?? "$0.00"
    }
}

/**
 * SubscriptionDetailsCard
 * 
 * A reusable card container that can optionally display a title
 * and contains any content passed to it.
 */
struct SubscriptionDetailsCard<Content: View>: View {
    let title: String?
    let content: Content
    
    init(title: String? = nil, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Optional title section
            if let title = title {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 8)
            }
            
            content
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
    }
}

/**
 * ValueStyle
 * 
 * Enum defining different styles for displaying values in detail rows
 */
enum ValueStyle {
    case normal    // Standard text display
    case pill      // Text displayed in a rounded rectangle background
}

/**
 * SubscriptionDetailRow
 * 
 * A reusable row component for displaying subscription details.
 * Supports different value styles, icons, and interactive elements.
 */
struct SubscriptionDetailRow: View {
    let title: String
    let value: String
    let icon: String?
    let hasDisclosure: Bool
    let valueStyle: ValueStyle
    let onDisclosureTap: (() -> Void)?
    let onValueTap: (() -> Void)?
    
    init(title: String, value: String, icon: String? = nil, hasDisclosure: Bool = false, valueStyle: ValueStyle = .normal, onDisclosureTap: (() -> Void)? = nil, onValueTap: (() -> Void)? = nil) {
        self.title = title
        self.value = value
        self.icon = icon
        self.hasDisclosure = hasDisclosure
        self.valueStyle = valueStyle
        self.onDisclosureTap = onDisclosureTap
        self.onValueTap = onValueTap
    }
    
    var body: some View {
        HStack {
            // Row title (left side)
            Text(title)
                .font(.body)
                .foregroundColor(.secondary)
            
            Spacer()
            
            HStack(spacing: 8) {
                // Optional icon (e.g., category icon)
                if let icon = icon {
                    Image(systemName: icon)
                        .foregroundColor(.secondary)
                        .font(.body)
                }
                
                // Value display with different styles
                if valueStyle == .pill {
                    // Pill style - clickable with background
                    Button(action: {
                        onValueTap?()
                    }) {
                        Text(value)
                            .font(.body)
                            .foregroundColor(.primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color(.systemGray5))
                            .cornerRadius(8)
                    }
                    .buttonStyle(PlainButtonStyle())
                } else {
                    // Normal style - plain text
                    Text(value)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Optional disclosure indicator (chevron)
                if hasDisclosure {
                    Button(action: {
                        onDisclosureTap?()
                    }) {
                        Image(systemName: "chevron.up.chevron.down")
                            .foregroundColor(.secondary)
                            .font(.caption)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
        .padding(.vertical, 20)
        .padding(.horizontal, 16)
    }
}

// MARK: - Preview
#Preview {
    EditSubscriptionView()
}
