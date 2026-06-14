# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data (in reverse dependency order)
PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

# ---- Seed Users ----
users = User.create!([
  { name: "Alice Johnson", email: "alice@example.com" },
  { name: "Bob Smith", email: "bob@example.com" },
  { name: "Charlie Brown", email: "charlie@example.com" },
  { name: "Diana Prince", email: "diana@example.com" },
  { name: "Eve Adams", email: "eve@example.com" }
])

puts "Created #{User.count} users"

# ---- Seed Editors ----
editors = Editor.create!([
  { name: "Frank Editor", email: "frank@editors.com" },
  { name: "Grace Reviewer", email: "grace@editors.com" },
  { name: "Hank Proofreader", email: "hank@editors.com" },
  { name: "Ivy Copyeditor", email: "ivy@editors.com" }
])

puts "Created #{Editor.count} editors"

# ---- Seed Posts (belonging to users — creator association) ----
posts = Post.create!([
  { title: "Getting Started with Rails", body: "Rails is a great framework for building web applications.", user: users[0] },
  { title: "Understanding ActiveRecord", body: "ActiveRecord makes database interactions seamless.", user: users[0] },
  { title: "REST API Design", body: "RESTful APIs follow a consistent pattern for web services.", user: users[1] },
  { title: "Ruby Metaprogramming", body: "Ruby's metaprogramming capabilities are powerful and flexible.", user: users[2] },
  { title: "Testing Best Practices", body: "Good tests make your codebase more maintainable.", user: users[3] },
  { title: "Deploying to Production", body: "Deployment strategies for Rails applications.", user: users[4] }
])

puts "Created #{Post.count} posts"

# ---- Seed Post-Editor associations (M:M through join table) ----
PostEditor.create!([
  { post: posts[0], editor: editors[0] },
  { post: posts[0], editor: editors[1] },
  { post: posts[1], editor: editors[2] },
  { post: posts[2], editor: editors[0] },
  { post: posts[2], editor: editors[3] },
  { post: posts[3], editor: editors[1] },
  { post: posts[3], editor: editors[2] },
  { post: posts[4], editor: editors[3] },
  { post: posts[5], editor: editors[0] },
  { post: posts[5], editor: editors[1] },
  { post: posts[5], editor: editors[2] }
])

puts "Created #{PostEditor.count} post-editor associations"

puts "\n--- Seed Summary ---"
puts "Users: #{User.count}"
puts "Editors: #{Editor.count}"
puts "Posts: #{Post.count}"
puts "Post-Editor joins: #{PostEditor.count}"
