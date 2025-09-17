//
//  AmountInputModal.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import SwiftUI

struct AmountInputModal: View {
    @Binding var amount: Double
    @Environment(\.dismiss) private var dismiss
    @State private var amountText: String = ""
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                
                Text("Amount")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Button("Done") {
                    updateAmount()
                    dismiss()
                }
                .foregroundColor(.blue)
                .fontWeight(.medium)
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 16)
            
            // Amount Input Field
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
                    .frame(height: 60)
                
                HStack(spacing: 8) {
                    Text("$")
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(.primary)
                    
                    TextField("0", text: $amountText)
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(.primary)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.leading)
                        .focused($isTextFieldFocused)
                        .onChange(of: amountText) { newValue in
                            // Filter to only allow numbers and decimal point
                            let filtered = newValue.filter { $0.isNumber || $0 == "." }
                            if filtered != newValue {
                                amountText = filtered
                            }
                        }
                }
                .padding(.horizontal, 20)
            }
            .padding(.horizontal, 16)
            
            Spacer()
        }
        .background(Color(.systemBackground))
        .onAppear {
            amountText = formatAmountForDisplay(amount)
            // Automatically focus the TextField to show keyboard
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isTextFieldFocused = true
            }
        }
    }
    
    private func updateAmount() {
        if let newAmount = Double(amountText) {
            amount = newAmount
        } else if amountText.isEmpty {
            amount = 0
        }
    }
    
    private func formatAmountForDisplay(_ amount: Double) -> String {
        if amount == 0 {
            return ""
        }
        // Remove trailing zeros and unnecessary decimal point
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: amount)) ?? ""
    }
    
}

// Extension for custom corner radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    AmountInputModal(amount: .constant(50.0))
}
