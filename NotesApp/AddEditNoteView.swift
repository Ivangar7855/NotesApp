import SwiftUI

struct AddEditNoteView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @ObservedObject var viewModel: NotesViewModel
    
    var noteToEdit: Note?
    
    @State private var title: String = ""
    @State private var content: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                
                TextEditor(text: $content)
                    .frame(height: 150)
            }
            .navigationTitle(noteToEdit == nil ? "Add Note" : "Edit Note")
            .toolbar {
                Button("Save") {
                    if let note = noteToEdit {
                        viewModel.updateNote(note: note, title: title, content: content)
                    } else {
                        viewModel.addNote(title: title, content: content)
                    }
                    
                    dismiss()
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
