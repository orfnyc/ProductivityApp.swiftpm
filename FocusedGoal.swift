//
//  SwiftUIView.swift
//  My App
//
//  Created by Oliver Fordham on 2/5/26.
//

import SwiftUI

struct FocusedGoal: View
{
    @Environment(\.dismiss) var dismiss
    var goals: Goals
    var goal: Goal
    
    @State private var name: String = ""
    @State private var total: Int = 0
    @State private var current: Int = 0
    
    func initGoal()
    {
        name = goal.name
        total = goal.total
        current = goal.current
    }
    
    var body: some View
    {
        NavigationStack
        {
            VStack
            {
                TextField("Edit name", text: $name)
                    .font(.largeTitle.bold())
                HStack()
                {
                    ProgressView(value: total == 0 ? 0 : Double(current) / Double(total))
                        .progressViewStyle(.linear)
                    Text("\(current)/\(total)")
                    Text("\(goal.id)")
                }
                Spacer()
                Button("Delete this goal", role: .destructive)
                {
                    dismiss()
                    goals.items.removeAll { $0.id == goal.id }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 0)
            .toolbar
            {
                Button("Cancel")
                {
                    dismiss()
                }
                .foregroundStyle(.red)
                Button("Save")
                {
                    dismiss()
                }
            }
        }
        .onAppear(perform: initGoal)
    }
}

#Preview
{
    FocusedGoal(goals: Goals(), goal: Goal(name: "test", current: 0, total: 0))
}
