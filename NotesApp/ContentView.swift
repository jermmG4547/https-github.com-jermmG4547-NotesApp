import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = NotesViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.notes) { note in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(note.title)
                                .font(.headline)
                                .strikethrough(note.isCompleted)
                            Text(note.content)
                                .font(.subheadline)
                                .lineLimit(2)
                        }
                        Spacer()
                        if note.isCompleted {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                        }
                    }
                }
                .onDelete(perform: viewModel.deleteNotes)
            }
            .navigationTitle("My Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        
                        viewModel.addNote(title: "New Note", content: "Content here")
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}
