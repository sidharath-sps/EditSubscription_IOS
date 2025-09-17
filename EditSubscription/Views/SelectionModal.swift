//
//  SelectionModal.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import SwiftUI

struct SelectionModal<T: Hashable>: View {
    let title: String
    let options: [SelectionOption<T>]
    @Binding var selectedValue: T
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Header
            HStack {
                Spacer()
                
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Button("Done") {
                    dismiss()
                }
                .foregroundColor(.blue)
                .fontWeight(.medium)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
            
            // Options List
            VStack(spacing: 0) {
                ForEach(Array(options.enumerated()), id: \.offset) { index, option in
                    SelectionRow(
                        option: option,
                        isSelected: option.value == selectedValue,
                        onTap: {
                            selectedValue = option.value
                        }
                    )
                    
                    if index < options.count - 1 {
                        Divider()
                            .padding(.leading, 16)
                    }
                }
            }
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
        }
        .background(Color(.systemBackground))
    }
}

struct SelectionOption<T: Hashable> {
    let value: T
    let title: String
    let icon: String?
    let imageName: String?
    
    init(value: T, title: String, icon: String? = nil, imageName: String? = nil) {
        self.value = value
        self.title = title
        self.icon = icon
        self.imageName = imageName
    }
}

struct SelectionRow<T: Hashable>: View {
    let option: SelectionOption<T>
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                // Icon or Image
                if let imageName = option.imageName {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                } else if let icon = option.icon {
                    Image(systemName: icon)
                        .font(.system(size: 20))
                        .foregroundColor(.primary)
                        .frame(width: 24, height: 24)
                }
                
                Text(option.title)
                    .font(.body)
                    .foregroundColor(.primary)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.blue)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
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
        selectedValue: .constant(SubscriptionCategory.loan)
    )
}
