import SwiftUI
import Observation

struct Goal: Identifiable, Codable
{
    var id: UUID = UUID()
    var name: String
    var current: Int = 0
    var total: Int
}

@Observable
class Goals
{
    var items = [Goal]()
    {
        didSet
        {
            if let encoded = try? JSONEncoder().encode(items)
            {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    
    init()
    {
        if let savedItems = UserDefaults.standard.data(forKey: "Items")
        {
            if let decodedItems = try? JSONDecoder().decode([Goal].self, from: savedItems)
            {
                items = decodedItems
                return
            }
        }
        
        items = []
    }
}

struct ContentView: View
{
    @State private var goals = Goals()
    @State private var showAddGoal: Bool = false
    @State private var focusedGoal: Goal? = nil
    
    var body: some View
    {
        NavigationStack
        {
            List
            {
                ForEach($goals.items, id: \.id)
                { $goal in
                    HStack
                    {
                        Text("\(goal.name): \(goal.current)/\(goal.total)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .swipeActions(edge: .leading, allowsFullSwipe: false)
                    {
                        if (goal.current > 0)
                        {
                            Button
                            {
                                goal.current -= 1
                            }
                        label:
                            {
                                Image(systemName: "minus")
                            }
                            .tint(.red)
                        }
                    }
                    .swipeActions(edge: .trailing)
                    {
                        Button
                        {
                            goal.current += 1
                        }
                    label:
                        {
                            Image(systemName: "plus")
                        }
                        .tint(.green)
                    }
                    .onTapGesture
                    {
                        focusedGoal = goal
                    }
                    .foregroundStyle(.primary)
                }
                
            }
            .toolbar
            {
                Button("Add new goal", systemImage: "plus")
                {
                    showAddGoal = true
                }
            }
        }
        .sheet(isPresented: $showAddGoal)
        {
            AddGoal(goals: goals)
        }
        .sheet(item: $focusedGoal)
        { focused in
            FocusedGoal(goals: goals, goal: focused)
                .presentationDetents([.medium, .large])
        }
    }
}
