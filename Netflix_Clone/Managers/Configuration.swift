// Configuration.swift
// Netflix_Clone
//
// Created by mohamed reda oumahdi on 27/03/2025.
//

import Foundation
import CoreGraphics

struct Configuration {
    // MARK: - API Keys and Tokens
    //
    // Keys are never committed. Put them in Netflix_Clone/Secrets.plist
    // (git-ignored, see README) with the keys TMDB_API_KEY,
    // TMDB_API_ACCESS_TOKEN and YOUTUBE_API_KEY, and add the file to the app target.

    struct API {
        private static let secrets: [String: String] = {
            guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
                  let data = try? Data(contentsOf: url),
                  let values = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: String]
            else { return [:] }
            return values
        }()

        static let TMDB_API_KEY = secrets["TMDB_API_KEY"] ?? ""
        static let TMDB_API_ACCESS_TOKEN = secrets["TMDB_API_ACCESS_TOKEN"] ?? ""
        static let YOUTUBE_API_KEY = secrets["YOUTUBE_API_KEY"] ?? ""
    }

    // MARK: - URL Endpoints

    struct URLs {
        static let TMDB_BASE_URL = "https://api.themoviedb.org/3"
        static let TMDB_IMAGE_URL = "https://image.tmdb.org/t/p/w500"
        static let YOUTUBE_BASE_URL = "https://youtube.googleapis.com/youtube/v3/search"
        static let YOUTUBE_EMBED_URL = "https://www.youtube.com/embed/"
    }

    // MARK: - UI Constants

    struct UI {
        // Common spacing values
        static let standardSpacing: CGFloat = 16
        static let compactSpacing: CGFloat = 8
        static let largeSpacing: CGFloat = 24

        // Standard animation durations
        static let standardAnimationDuration: TimeInterval = 0.3
        static let quickAnimationDuration: TimeInterval = 0.15
    }
}
