# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding Opinion Gov database..."

# Clear existing data (optional - remove if you want to keep existing data)
User.destroy_all
Post.destroy_all

# Create Admins
admins = [
  { name: "Sarah Admin", email: "sarah@opiniongov.com", role: "admin", state: "NY", county: "New York", city: "New York", voting_district: "12" },
  { name: "Mike System", email: "mike@opiniongov.com", role: "admin", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" }
]

admins.each do |admin_data|
  User.find_or_create_by!(email: admin_data[:email]) do |user|
    user.assign_attributes(admin_data)
  end
end

# Create Politicians
politicians = [
  { name: "Rep. Alice Johnson", email: "alice.johnson@congress.gov", role: "politician", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Sen. Bob Martinez", email: "bob.martinez@senate.gov", role: "politician", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Mayor Carol Davis", email: "carol.davis@city.gov", role: "politician", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" },
  { name: "Rep. David Wilson", email: "david.wilson@congress.gov", role: "politician", state: "TX", county: "Harris", city: "Houston", voting_district: "18" },
  { name: "Gov. Elena Rodriguez", email: "elena.rodriguez@state.gov", role: "politician", state: "FL", county: "Miami-Dade", city: "Miami", voting_district: "27" }
]

politicians.each do |politician_data|
  User.find_or_create_by!(email: politician_data[:email]) do |user|
    user.assign_attributes(politician_data)
  end
end

# Create Constituents
constituents = [
  # Brooklyn District 7
  { name: "John Smith", email: "john.smith@email.com", role: "constituent", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Mary Johnson", email: "mary.johnson@email.com", role: "constituent", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Carlos Rivera", email: "carlos.rivera@email.com", role: "constituent", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Lisa Chen", email: "lisa.chen@email.com", role: "constituent", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  { name: "Ahmed Hassan", email: "ahmed.hassan@email.com", role: "constituent", state: "NY", county: "Kings", city: "Brooklyn", voting_district: "7" },
  
  # LA District 34
  { name: "Jennifer Lopez", email: "jennifer.lopez@email.com", role: "constituent", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" },
  { name: "Michael Brown", email: "michael.brown@email.com", role: "constituent", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" },
  { name: "Sofia Garcia", email: "sofia.garcia@email.com", role: "constituent", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" },
  
  # Houston District 18
  { name: "Robert Taylor", email: "robert.taylor@email.com", role: "constituent", state: "TX", county: "Harris", city: "Houston", voting_district: "18" },
  { name: "Angela White", email: "angela.white@email.com", role: "constituent", state: "TX", county: "Harris", city: "Houston", voting_district: "18" },
  
  # Miami District 27
  { name: "Pedro Sanchez", email: "pedro.sanchez@email.com", role: "constituent", state: "FL", county: "Miami-Dade", city: "Miami", voting_district: "27" },
  { name: "Isabella Martinez", email: "isabella.martinez@email.com", role: "constituent", state: "FL", county: "Miami-Dade", city: "Miami", voting_district: "27" }
]

constituents.each do |constituent_data|
  User.find_or_create_by!(email: constituent_data[:email]) do |user|
    user.assign_attributes(constituent_data)
  end
end

# Create Sample Posts from Politicians
sample_posts = [
  { title: "Infrastructure Bill Update", body: "What are your thoughts on the new infrastructure spending proposal? Should we prioritize roads or public transit?", post_type: "poll", user: User.find_by(email: "alice.johnson@congress.gov") },
  { title: "Healthcare Town Hall", body: "Join me next week for a discussion on healthcare access in our district. Your voice matters!", post_type: "announcement", user: User.find_by(email: "bob.martinez@senate.gov") },
  { title: "Climate Action Poll", body: "How important is climate change action to you? Should we focus on renewable energy incentives or carbon pricing?", post_type: "poll", user: User.find_by(email: "carol.davis@city.gov") },
  { title: "Education Funding", body: "Our schools need more resources. Do you support increasing education spending through property tax increases?", post_type: "poll", user: User.find_by(email: "david.wilson@congress.gov") },
  { title: "Hurricane Preparedness", body: "With hurricane season approaching, we're implementing new emergency protocols. Stay informed and stay safe!", post_type: "announcement", user: User.find_by(email: "elena.rodriguez@state.gov") }
]

sample_posts.each do |post_data|
  Post.create!(post_data) if post_data[:user]
end

puts "✅ Seed data created successfully!"
puts "📊 Created:"
puts "   - #{User.where(role: 'admin').count} admins"
puts "   - #{User.where(role: 'politician').count} politicians" 
puts "   - #{User.where(role: 'constituent').count} constituents"
puts "   - #{Post.count} posts"
puts ""
puts "🔗 Try visiting:"
puts "   - /users/1 (admin)"
puts "   - /users/3 (politician)" 
puts "   - /users/8 (constituent in Brooklyn)"
