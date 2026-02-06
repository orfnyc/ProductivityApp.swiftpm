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

struct FocusedGoalIndex: Identifiable {
    let id = UUID()
    let value: Int
}

struct ContentView: View
{
    @State private var goals = Goals()
    @State private var showAddGoal: Bool = false
    @State private var focusedGoalIndex:  FocusedGoalIndex? = nil
    //@State private var focusedGoalIndex: Int? = nil
    //@State private var focusedGoalView: Bool = false
    var body: some View
    {
        NavigationStack
        {
            List
            {
                ForEach(goals.items.indices, id: \.self)
                { index in
                    HStack
                    {
                        Text("\(goals.items[index].name): \(goals.items[index].current)/\(goals.items[index].total)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .swipeActions(edge: .leading, allowsFullSwipe: false)
                    {
                        if (goals.items[index].current > 0)
                        {
                            Button
                            {
                                goals.items[index].current -= 1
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
                            goals.items[index].current += 1
                        }
                    label:
                        {
                            Image(systemName: "plus")
                        }
                        .tint(.green)
                    }
                    .onTapGesture
                    {
                        focusedGoalIndex = FocusedGoalIndex(value: index)
                        //focusedGoalIndex = index
                        //focusedGoalView = true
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
        .sheet(item: $focusedGoalIndex)
        { focused in
            FocusedGoal(goals: goals, index: focused.value)
                .presentationDetents([.medium, .large])
        }
    }
}
