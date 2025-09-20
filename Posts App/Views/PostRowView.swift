import SwiftUI

struct PostRowView: View {
    let post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Post #\(post.id)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text("User #\(post.userId)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(post.title)
                .font(.headline)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            
            Text(post.body)
                .font(.body)
                .foregroundColor(.secondary)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    PostRowView(post: Post(
        id: 1,
        title: "Sample Post Title",
        body: "This is a sample post body that demonstrates how the post content will be displayed in the app.",
        userId: 1
    ))
    .padding()
}
