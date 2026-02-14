import SwiftUI

struct AddEditNoteView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: NotesViewModel
    @State var title: String = ""
    @State var content: String = ""
    var noteToEdit: Note?

    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Enter title", text: $title)
                }
                Section("Content") {
                    TextEditor(text: $content)
                        .frame(height: 200)
                }
            }
            .navigationTitle(noteToEdit == nil ? "Add Note" : "Edit Note")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if let note = noteToEdit {
                            let updatedNote = Note(id: note.id, title: title, content: content, isCompleted: note.isCompleted)
                            viewModel.updateNote(updatedNote)
                        } else {
                            viewModel.addNote(title: title, content: content)
                        }
                        dismiss()
                    }
                }
            }
            .onAppear {
                if let note = noteToEdit {
                    title = note.title
                    content = note.content
                }
            }
        }
    }
}
