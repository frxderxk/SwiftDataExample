//
//  AddFolderButton.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 21.11.25.
//

import Foundation
import SwiftUI
import SwiftData

struct AddFolderButton: View {

    @State private var showSheet = false
    @Environment(\.modelContext) var modelContext
    

    var body: some View {
        Button(action: {
            showSheet = true
        }, label: {
            Image(systemName: "plus")
        })
        .sheet(isPresented: $showSheet) {
            AddFolderView()
                .presentationDetents([.fraction(3/4)])
        }
    }
}

#Preview {
    AddFolderButton()
        .modelContainer(for: [Folder.self], inMemory: true)
}
