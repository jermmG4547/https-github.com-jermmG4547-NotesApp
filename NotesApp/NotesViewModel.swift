import SwiftUI
import Combine

class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = [] {
        didSet {
            saveNotes()
        }
    }
    
    @AppStorage("notesData") private var notesData: Data = Data()
    
    init() {
        loadNotes()
    }
    
    
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    
    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = note
        }
    }
    
    
    func toggleCompletion(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isCompleted.toggle()
        }
    }
    
    
    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    
    private func saveNotes() {
        if let encoded = try? JSONEncoder().encode(notes) {
            notesData = encoded
        }
    }
    
    
    private func loadNotes() {
        if let decoded = try? JSONDecoder().decode([Note].self, from: notesData) {
            notes = decoded
        }
    }
}
