//
//  FolderView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import Foundation
import SwiftUI
import SwiftData

struct FolderView: View {
    
    @Query(sort: \Folder.name) var folders: [Folder]
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(folders) { folder in
                    NavigationLink(value: folder) {
                        Text(folder.name)
                    }
                    .swipeActions {
                        Button("Löschen", role: .destructive) {
                            modelContext.delete(folder)
                        }
                    }
                }
            }
            .navigationTitle("Ordner")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AddFolderButton()
                }
            }
            .navigationDestination(for: Folder.self) { folder in
                FolderDetailView(folder: folder)
            }
            if(folders.isEmpty) {
                VStack {
                    Text("Keine Ordner vorhanden")
                        .opacity(0.5)
                    Spacer()
                }
            }
        }
    }
    
}

#Preview {
    FolderView()
        .modelContainer(for: [Folder.self], inMemory: true)
}
