//
//  DatePickerModal.swift
//  EditSubscription
//
//  Created by user on 16/09/25.
//

import SwiftUI

struct DatePickerModal: View {
    @Binding var date: Date
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Header
            HStack {
                Spacer()
                
                Text("Start Date")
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
            
            // Date Picker
            DatePicker(
                "",
                selection: $date,
                displayedComponents: .date
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
        }
        .background(Color(.systemBackground))
    }
}

#Preview {
    DatePickerModal(date: .constant(Date()))
}
