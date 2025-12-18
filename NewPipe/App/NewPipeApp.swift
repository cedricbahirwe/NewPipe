//
//  NewPipeApp.swift
//  NewPipe
//
//  Created by Cédric Bahirwe on 16/11/2024.
//

import SwiftUI
import SwiftData

import  NewPipeExtractor
@main
struct NewPipeApp: App {
    var body: some Scene {
        WindowGroup {
            Text("Checking")
                .task {
                    checking()
                    do {
                        

                        let serviceURL = "https://youtu.be/X7XWCdc0BD0?si=6WLWsPss7-FJI-1s"
//                        let serviceURL = "https://invidious.perennialte.ch/watch?v=rlcTrcZSYC8"
//                        let serviceURL = "https://video.wawmuzik.net/w/ohjfUmpcG9G3nedREt9XAk"
                        let service = try NewPipeExtractor.NewPipe.getServiceByUrl(serviceURL)

                        print("Found a service", service.serviceInfo.name, try service.getLinkTypeByUrl(serviceURL))
                    } catch {
                        print("Exception to be ignored" ,error)
                        // Exception occurred, it's not a url

                    }
                }
        }
    }

    private func checking() {
//        var serv = YoutubeService(x: 2222)
//        serv.greet()
//        print(serv.x)
    }
}
