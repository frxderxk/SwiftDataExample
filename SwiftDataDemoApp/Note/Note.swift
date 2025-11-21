//
//  Note.swift
//  SwiftDataDemoApp
//
//  Created by Fryderyk on 20.11.25.
//
import Foundation
import SwiftData

@Model
final class Note {

    var name: String
    var text: String
    var folder: Folder?
    
    init(name: String, text: String, folder: Folder? = nil) {
        self.name = name
        self.text = text
        self.folder = folder
    }

    
}
