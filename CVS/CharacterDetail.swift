//
//  CharachterDetail.swift
//  CVS
//
//  Created by Argueta, Adan (CHICO-C) on 1/10/26.
//

import SwiftUI

struct CharacterDetail: View {
    @State private var orientation: UIDeviceOrientation = UIDevice.current.orientation
        let orientationChangedPublisher = NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)
            .makeConnectable()
            .autoconnect()
    
    var character : Character
    var body: some View {
        Group {
            if orientation.isLandscape {
                HStack(spacing: 20, content: {
                    if let image = character.image {
                        AsyncImage(url: URL(string: image))
                    }
                    VStack(alignment: .leading) {
                        if let name = character.name {
                            Text(name)
                                .font(.largeTitle)
                        }
                        if let species = character.species {
                            Text(species)
                        }
                        if let status = character.status {
                            Text(status)
                        }
                        if let origin = character.origin?.name {
                            Text(origin)
                        }
                        if let type = character.type {
                            Text(type)
                        }
                        if let created = character.created {
                            Text(created, format: .dateTime)
                        }
                    }
                })
            } else {
                    VStack {
                        if let name = character.name {
                            Text(name)
                                .font(.largeTitle)
                        }
                        if let image = character.image {
                            AsyncImage(url: URL(string: image))
                        }
                        if let species = character.species {
                            Text(species)
                        }
                        if let status = character.status {
                            Text(status)
                        }
                        if let origin = character.origin?.name {
                            Text(origin)
                        }
                        if let type = character.type {
                            Text(type)
                        }
                        if let created = character.created {
                            Text(created, format: .dateTime)
                        }
                    }
                }
        }.onReceive(orientationChangedPublisher) { _ in
            self.orientation = UIDevice.current.orientation
        }
    }
}
