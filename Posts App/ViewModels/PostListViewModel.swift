import Foundation
import SwiftUI
import Combine

@MainActor
class PostListViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiService = APIService.shared
    
    func loadPosts() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let allPosts = try await apiService.fetchPosts()
            // Business logic: Only display posts with id < 50
            posts = allPosts.filter { $0.id < 50 }
        } catch {
            errorMessage = error.localizedDescription
            // Clear posts on error to show empty state
            posts = []
        }
        
        isLoading = false
    }
    
    func refresh() async {
        await loadPosts()
    }
}
