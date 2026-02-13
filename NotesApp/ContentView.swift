import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = NotesViewModel()
    @State private var showingAddNote = false
    
    var body: some View {
        NavigationStack {
            
            List {
                ForEach(viewModel.notes) { note in
                    NavigationLink(destination: NoteDetailView(viewModel: viewModel, note: note)) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(note.title)
                                    .font(.headline)
                                    .strikethrough(note.isCompleted)
                                
                                Text(note.content)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    .strikethrough(note.isCompleted)
                            }
                            
                            Spacer()
                            
                            if note.isCompleted {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                            }
                        }
                        .padding(5)
                    }
                }
                .onDelete(perform: viewModel.deleteNote)
            }
            .navigationTitle("My Notes")
            .toolbar {
                Button {
                    showingAddNote = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddNote) {
                AddEditNoteView(viewModel: viewModel)
            }
            .background(
                LinearGradient(
                    colors: [.blue.opacity(0.2), .purple.opacity(0.2)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
    }
}
