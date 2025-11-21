//
//  FolderDetailView.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 21.11.25.
//

import Foundation
import SwiftUI

struct FolderDetailView: View {
    
    @Bindable var folder: Folder
    
    var body: some View {
        Form {
            TextField("Name", text: $folder.name)
        }
        .navigationTitle(folder.name)
    }
}

#Preview {
    @Previewable @State var folder = Folder(name: "Test Ordner")
    NavigationStack {
        FolderDetailView(folder: folder)
    }
}
