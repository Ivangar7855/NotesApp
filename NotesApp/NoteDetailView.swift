import SwiftUI

struct NoteDetailView: View {
    
    @ObservedObject var viewModel: NotesViewModel
    var note: Note
    
    @State private var showingEdit = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text(note.title)
                .font(.largeTitle)
                .strikethrough(note.isCompleted)
            
            Text(note.content)
                .font(.body)
                .strikethrough(note.isCompleted)
            
            Button(action: {
                viewModel.toggleCompletion(note: note)
            }) {
                Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Completed")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(note.isCompleted ? Color.orange : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Details")
        .toolbar {
            Button("Edit") {
                showingEdit = true
            }
        }
        .sheet(isPresented: $showingEdit) {
            AddEditNoteView(viewModel: viewModel, noteToEdit: note)
        }
    }
}
