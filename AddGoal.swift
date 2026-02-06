//
//  SwiftUIView.swift
//  My App
//
//  Created by Oliver Fordham on 2/5/26.
//

import SwiftUI

struct AddGoal: View
{
    @Environment(\.dismiss) var dismiss
    
    @State private var name: String = ""
    @State private var total: Int = 0
    
    var goals: Goals

    var body: some View
    {
        NavigationStack
        {
            Form
            {
                Section("What do you want to accomplish?")
                {
                    TextField("Goal name", text: $name)
                }
                Section("Goal total")
                {
                    TextField("Total Goal", value: $total, format: .number)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Add New Goal")
            .toolbar()
            {
                Button("Cancel")
                {
                    dismiss()
                }
                .foregroundStyle(.red)
                Button("Save")
                {
                    let goal = Goal(name: name, total: total)
                    goals.items.append(goal)
                    dismiss()
                }
                .disabled(name.isEmpty || total == 0)
            }
        }
    }
}

#Preview {
    AddGoal(goals: Goals())
}
