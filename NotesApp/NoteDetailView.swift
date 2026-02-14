import SwiftUI

struct NoteDetailView: View {
    @ObservedObject var viewModel: NotesViewModel
    @State var note: Note
    @State private var showEdit = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(note.title)
                .font(.largeTitle)
                .strikethrough(note.isCompleted)
            Text(note.content)
                .font(.body)
            
            Button(action: {
                viewModel.toggleCompletion(note)
                note.isCompleted.toggle()
            }) {
                Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Completed")
                    .foregroundColor(.white)
                    .padding()
                    .background(note.isCompleted ? Color.orange : Color.green)
                    .cornerRadius(8)
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Note Details")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") { showEdit = true }
            }
        }
        .sheet(isPresented: $showEdit) {
            AddEditNoteView(viewModel: viewModel, noteToEdit: note)
        }
    }
}
