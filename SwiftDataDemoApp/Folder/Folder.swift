//
//  Folder.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//

import Foundation
import SwiftData

@Model
class Folder {
    
    var name: String
    
    @Relationship(deleteRule: .cascade, inverse: \Note.folder)
    var notes: [Note] = []
    
    init(name: String) {
        self.name = name
    }
}
