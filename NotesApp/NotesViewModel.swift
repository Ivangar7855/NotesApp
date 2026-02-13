import Foundation
import SwiftUI

class NotesViewModel: ObservableObject {
    
    // AppStorage to persist encoded JSON string
    @AppStorage("saved_notes") private var savedNotesData: Data = Data()
    
    @Published var notes: [Note] = [] {
        didSet {
            saveNotes()
        }
    }
    
    init() {
        loadNotes()
    }
    
    // MARK: - Add Note
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    // MARK: - Update Note
    func updateNote(note: Note, title: String, content: String) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].title = title
            notes[index].content = content
        }
    }
    
    // MARK: - Toggle Completion
    func toggleCompletion(note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isCompleted.toggle()
        }
    }
    
    // MARK: - Delete Note
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    // MARK: - Save Notes
    private func saveNotes() {
        do {
            let encoded = try JSONEncoder().encode(notes)
            savedNotesData = encoded
        } catch {
            print("Error saving notes:", error)
        }
    }
    
    // MARK: - Load Notes
    private func loadNotes() {
        guard !savedNotesData.isEmpty else { return }
        
        do {
            notes = try JSONDecoder().decode([Note].self, from: savedNotesData)
        } catch {
            print("Error loading notes:", error)
        }
    }
}
