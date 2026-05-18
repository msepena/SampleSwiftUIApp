import SwiftUI

struct UserDetailView: View {
    let user: User
    @StateObject private var viewModel = UserDetailViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.blue)
                    VStack(alignment: .leading) {
                        Text(user.name)
                            .font(.title2)
                            .fontWeight(.bold)
                        Text(user.email)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                Divider()
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Contact", systemImage: "envelope")
                        .font(.headline)
                    Text(user.email)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle("User Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadUser(id: user.id)
        }
    }
}

#Preview {
    NavigationStack {
        UserDetailView(user: .preview)
    }
}
