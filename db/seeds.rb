# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding Opinion Gov database..."

# Clear existing data (order matters when FKs exist)
Post.destroy_all
User.destroy_all

# Create Admins
admins = [
  { name: "Sarah Admin", email: "sarah@opiniongov.com", role: "admin", state: "NY", county: "New York", city: "New York", voting_district: "12" },
  { name: "Mike System", email: "mike@opiniongov.com", role: "admin", state: "CA", county: "Los Angeles", city: "Los Angeles", voting_district: "34" }
]

admins.each do |admin_data|
  User.find_or_create_by!(email: admin_data[:email]) do |user|
    user.assign_attributes(admin_data.merge(password: "password", password_confirmation: "password"))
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
    user.assign_attributes(politician_data.merge(password: "password", password_confirmation: "password"))
  end
end


# Create Constituents (expanded)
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
  { name: "Isabella Martinez", email: "isabella.martinez@email.com", role: "constituent", state: "FL", county: "Miami-Dade", city: "Miami", voting_district: "27" },
  # Chicago District 4
  { name: "Emily Nguyen", email: "emily.nguyen@email.com", role: "constituent", state: "IL", county: "Cook", city: "Chicago", voting_district: "4" },
  { name: "Mohammed Ali", email: "mohammed.ali@email.com", role: "constituent", state: "IL", county: "Cook", city: "Chicago", voting_district: "4" },
  # Seattle District 9
  { name: "Olivia Kim", email: "olivia.kim@email.com", role: "constituent", state: "WA", county: "King", city: "Seattle", voting_district: "9" },
  { name: "Ethan Lee", email: "ethan.lee@email.com", role: "constituent", state: "WA", county: "King", city: "Seattle", voting_district: "9" }
]

constituents.each do |constituent_data|
  User.find_or_create_by!(email: constituent_data[:email]) do |user|
    user.assign_attributes(constituent_data.merge(password: "password", password_confirmation: "password"))
  end
end


# Create Sample Posts from Politicians with Government Levels (expanded)
sample_posts = [
  # National Level Posts
  { 
    title: "Federal Infrastructure Investment Act", 
    body: "Congress is considering a $2 trillion infrastructure bill. Should we prioritize highways, bridges, broadband, or green energy infrastructure? Your input will help guide my vote on this critical legislation.", 
    post_type: "poll", 
    government_level: "national",
    user: User.find_by(email: "alice.johnson@congress.gov") 
  },
  { 
    title: "National Healthcare Reform", 
    body: "The Senate is debating comprehensive healthcare reform. Key issues include prescription drug pricing, Medicare expansion, and telehealth access. What are your top healthcare priorities?", 
    post_type: "poll", 
    government_level: "national",
    user: User.find_by(email: "bob.martinez@senate.gov") 
  },
  { 
    title: "Federal Clean Energy Mandate", 
    body: "Should the federal government require all utilities to generate 50% of electricity from renewable sources by 2030? What incentives or exceptions should be considered?", 
    post_type: "poll", 
    government_level: "national",
    user: User.find_by(email: "alice.johnson@congress.gov") 
  },
  # State Level Posts
  { 
    title: "Florida Climate Resilience Plan", 
    body: "As your Governor, I'm proposing a $5 billion climate adaptation plan including sea-level rise protection, hurricane-resistant infrastructure, and renewable energy transition. Do you support this initiative?", 
    post_type: "poll", 
    government_level: "state",
    state: "Florida",
    user: User.find_by(email: "elena.rodriguez@state.gov") 
  },
  { 
    title: "Illinois Gun Safety Legislation", 
    body: "The state legislature is considering new gun safety laws, including universal background checks and red flag provisions. What is your position on these proposals?", 
    post_type: "poll", 
    government_level: "state",
    state: "Illinois",
    user: User.find_by(email: "elena.rodriguez@state.gov") 
  },
  # County Level Posts
  { 
    title: "Los Angeles County Transit Expansion", 
    body: "We're planning new Metro lines to reduce traffic congestion. Proposed routes include connections to LAX, expanded coverage in underserved communities, and integration with bike-share programs. Which areas should we prioritize?", 
    post_type: "poll", 
    government_level: "county",
    state: "California",
    county: "Los Angeles County",
    user: User.find_by(email: "carol.davis@city.gov") 
  },
  { 
    title: "Cook County Affordable Housing Initiative", 
    body: "Cook County is launching a new affordable housing program targeting low-income families. What features or locations should be prioritized?", 
    post_type: "poll", 
    government_level: "county",
    state: "Illinois",
    county: "Cook County",
    user: User.find_by(email: "carol.davis@city.gov") 
  },
  # Local Level Posts
  { 
    title: "Brooklyn District 7 School Funding", 
    body: "Our local schools need additional resources for STEM programs, arts education, and after-school activities. The proposed budget increase would require a small property tax adjustment. Do you support investing in our children's future?", 
    post_type: "poll", 
    government_level: "local",
    state: "New York",
    county: "Kings County",
    city: "Brooklyn",
    user: User.find_by(email: "david.wilson@congress.gov") 
  },
  { 
    title: "Seattle District 9 Parks Revitalization", 
    body: "Seattle is planning to revitalize several public parks with new playgrounds, walking trails, and community gardens. Which parks should be prioritized?", 
    post_type: "poll", 
    government_level: "local",
    state: "Washington",
    county: "King County",
    city: "Seattle",
    user: User.find_by(email: "david.wilson@congress.gov") 
  },
  # Additional posts for variety
  { 
    title: "Federal Student Loan Forgiveness Program", 
    body: "Should the federal government expand student loan forgiveness programs? Options include income-based forgiveness, public service loan forgiveness expansion, or universal forgiveness up to $50K.", 
    post_type: "poll", 
    government_level: "national",
    user: User.find_by(email: "alice.johnson@congress.gov") 
  },
  { 
    title: "Houston Flood Prevention Initiative", 
    body: "After recent flooding, we're proposing a comprehensive flood prevention system including improved drainage, green infrastructure, and early warning systems. This $800M project would be funded through bonds.", 
    post_type: "poll", 
    government_level: "local",
    state: "Texas",
    county: "Harris County",
    city: "Houston",
    user: User.find_by(email: "david.wilson@congress.gov") 
  }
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
