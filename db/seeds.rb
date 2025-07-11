# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
puts "Clearing existing data..."
ImpactAssessment.destroy_all
Vote.destroy_all
BudgetLimit.destroy_all
PhaseVoter.destroy_all
PhaseRule.destroy_all
PhaseTransition.destroy_all
VotingPhase.destroy_all
Category.destroy_all
Budget.destroy_all
Organization.destroy_all
User.destroy_all

# Create admin user
puts "Creating admin user..."
admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  role: "admin"
)

# Create regular users
puts "Creating regular users..."
user1 = User.create!(
  name: "John Doe",
  email: "john@example.com",
  password: "password",
  password_confirmation: "password",
  role: "user"
)

user2 = User.create!(
  name: "Jane Smith",
  email: "jane@example.com",
  password: "password",
  password_confirmation: "password",
  role: "user"
)

# Create organizations
puts "Creating organizations..."
city_gov = Organization.create!(
  name: "City Government",
  description: "Local government budget allocation for city projects and services."
)

school_district = Organization.create!(
  name: "School District",
  description: "Budget allocation for educational resources and facilities."
)

# Create budgets
puts "Creating budgets..."
city_budget = Budget.create!(
  organization: city_gov,
  total_amount: 1000000,
  year: Date.current.year,
  active: true
)

school_budget = Budget.create!(
  organization: school_district,
  total_amount: 500000,
  year: Date.current.year,
  active: true
)

# Create categories for City Government
puts "Creating categories for City Government..."
infrastructure = Category.create!(
  name: "Infrastructure",
  description: "Roads, bridges, and public facilities maintenance and development.",
  organization: city_gov
)

public_safety = Category.create!(
  name: "Public Safety",
  description: "Police, fire department, and emergency services.",
  organization: city_gov
)

parks = Category.create!(
  name: "Parks & Recreation",
  description: "Maintenance and development of parks, playgrounds, and recreational facilities.",
  organization: city_gov
)

community = Category.create!(
  name: "Community Services",
  description: "Social services, community centers, and public health initiatives.",
  organization: city_gov
)

# Create categories for School District
puts "Creating categories for School District..."
teacher_salaries = Category.create!(
  name: "Teacher Salaries",
  description: "Compensation for teaching staff.",
  organization: school_district
)

facilities = Category.create!(
  name: "Facilities",
  description: "Maintenance and improvement of school buildings and grounds.",
  organization: school_district
)

technology = Category.create!(
  name: "Technology",
  description: "Computers, software, and IT infrastructure for educational purposes.",
  organization: school_district
)

extracurricular = Category.create!(
  name: "Extracurricular Activities",
  description: "Sports, clubs, and after-school programs.",
  organization: school_district
)

# Create budget limits
puts "Creating budget limits..."
BudgetLimit.create!(
  category: infrastructure,
  max_percentage: 40.0,
  active: true
)

BudgetLimit.create!(
  category: public_safety,
  max_percentage: 30.0,
  active: true
)

BudgetLimit.create!(
  category: parks,
  max_percentage: 15.0,
  active: true
)

BudgetLimit.create!(
  category: community,
  max_percentage: 15.0,
  active: true
)

BudgetLimit.create!(
  category: teacher_salaries,
  max_percentage: 60.0,
  active: true
)

BudgetLimit.create!(
  category: facilities,
  max_percentage: 20.0,
  active: true
)

BudgetLimit.create!(
  category: technology,
  max_percentage: 15.0,
  active: true
)

BudgetLimit.create!(
  category: extracurricular,
  max_percentage: 10.0,
  active: true
)

# Create impact assessments for categories
puts "Creating impact assessments..."
ImpactAssessment.create!(
  category: infrastructure,
  sustainability_rating: 7,
  people_impacted: 50000,
  implementation_duration: 24,
  cost_efficiency_rating: 8,
  description: "This infrastructure project will improve road quality and bridge safety, reducing maintenance costs in the long term. The materials used are eco-friendly and the design incorporates green spaces."
)

ImpactAssessment.create!(
  category: public_safety,
  sustainability_rating: 6,
  people_impacted: 75000,
  implementation_duration: 12,
  cost_efficiency_rating: 9,
  description: "The public safety initiative will improve emergency response times and increase community policing presence. New equipment will be energy-efficient and training programs will emphasize sustainable practices."
)

ImpactAssessment.create!(
  category: parks,
  sustainability_rating: 10,
  people_impacted: 30000,
  implementation_duration: 18,
  cost_efficiency_rating: 7,
  description: "The parks project will create new green spaces, plant native species, and install water-efficient irrigation systems. Solar-powered lighting will be installed throughout all parks."
)

ImpactAssessment.create!(
  category: community,
  sustainability_rating: 8,
  people_impacted: 25000,
  implementation_duration: 6,
  cost_efficiency_rating: 8,
  description: "Community services will focus on vulnerable populations with health initiatives, food security programs, and educational workshops. Programs will emphasize sustainable living practices."
)

ImpactAssessment.create!(
  category: technology,
  sustainability_rating: 9,
  people_impacted: 5000,
  implementation_duration: 12,
  cost_efficiency_rating: 10,
  description: "New energy-efficient computers and equipment will be purchased, with a focus on devices with longer lifespans and lower power consumption. E-waste will be properly recycled."
)

ImpactAssessment.create!(
  category: extracurricular,
  sustainability_rating: 7,
  people_impacted: 2000,
  implementation_duration: 3,
  cost_efficiency_rating: 8,
  description: "Extracurricular programs will include environmental clubs and community service initiatives. Equipment purchases will prioritize sustainable materials and long-term usability."
)

# Create voting phases for City Government
puts "Creating voting phases for City Government..."
city_proposal_phase = VotingPhase.create!(
  name: "Proposal Phase",
  description: "Submit initial proposals for budget allocation",
  organization: city_gov,
  start_date: Date.current - 10.days,
  end_date: Date.current - 3.days,
  status: 'completed',
  phase_order: 1
)

city_review_phase = VotingPhase.create!(
  name: "Review Phase",
  description: "Review and discuss proposals",
  organization: city_gov,
  start_date: Date.current - 2.days,
  end_date: Date.current + 5.days,
  status: 'active',
  phase_order: 2
)

city_final_phase = VotingPhase.create!(
  name: "Final Voting Phase",
  description: "Cast final votes on approved proposals",
  organization: city_gov,
  start_date: Date.current + 6.days,
  end_date: Date.current + 13.days,
  status: 'pending',
  phase_order: 3
)

# Create phase transitions for City Government
puts "Creating phase transitions for City Government..."
PhaseTransition.create!(
  voting_phase: city_review_phase,
  next_phase: city_final_phase,
  condition_type: 'date_reached',
  condition_value: city_review_phase.end_date.to_s
)

# Create phase rules for City Government
puts "Creating phase rules for City Government..."
PhaseRule.create!(
  voting_phase: city_proposal_phase,
  rule_type: 'max_votes_allowed',
  value: '3'
)

PhaseRule.create!(
  voting_phase: city_review_phase,
  rule_type: 'max_votes_allowed',
  value: '5'
)

PhaseRule.create!(
  voting_phase: city_review_phase,
  rule_type: 'min_vote_amount',
  value: '1000'
)

PhaseRule.create!(
  voting_phase: city_final_phase,
  rule_type: 'max_categories_allowed',
  value: '2'
)

PhaseRule.create!(
  voting_phase: city_final_phase,
  rule_type: 'min_vote_amount',
  value: '5000'
)

# Create phase voters for City Government
puts "Creating phase voters for City Government..."
[admin, user1, user2].each do |user|
  PhaseVoter.create!(
    voting_phase: city_proposal_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
  
  PhaseVoter.create!(
    voting_phase: city_review_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
  
  PhaseVoter.create!(
    voting_phase: city_final_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
end

# Create voting phases for School District
puts "Creating voting phases for School District..."
school_proposal_phase = VotingPhase.create!(
  name: "Budget Proposal Phase",
  description: "Submit initial budget proposals for the school district",
  organization: school_district,
  start_date: Date.current + 1.days,
  end_date: Date.current + 8.days,
  status: 'pending',
  phase_order: 1
)

school_review_phase = VotingPhase.create!(
  name: "Budget Review Phase",
  description: "Review and discuss budget proposals for the school district",
  organization: school_district,
  start_date: Date.current + 9.days,
  end_date: Date.current + 16.days,
  status: 'pending',
  phase_order: 2
)

school_final_phase = VotingPhase.create!(
  name: "Final Budget Voting Phase",
  description: "Cast final votes on approved budget proposals for the school district",
  organization: school_district,
  start_date: Date.current + 17.days,
  end_date: Date.current + 24.days,
  status: 'pending',
  phase_order: 3
)

# Create phase transitions for School District
puts "Creating phase transitions for School District..."
PhaseTransition.create!(
  voting_phase: school_proposal_phase,
  next_phase: school_review_phase,
  condition_type: 'date_reached',
  condition_value: school_proposal_phase.end_date.to_s
)

PhaseTransition.create!(
  voting_phase: school_review_phase,
  next_phase: school_final_phase,
  condition_type: 'date_reached',
  condition_value: school_review_phase.end_date.to_s
)

# Create phase rules for School District
puts "Creating phase rules for School District..."
PhaseRule.create!(
  voting_phase: school_proposal_phase,
  rule_type: 'max_votes_allowed',
  value: '4'
)

PhaseRule.create!(
  voting_phase: school_review_phase,
  rule_type: 'max_votes_allowed',
  value: '6'
)

PhaseRule.create!(
  voting_phase: school_final_phase,
  rule_type: 'max_categories_allowed',
  value: '3'
)

# Create phase voters for School District
puts "Creating phase voters for School District..."
[admin, user1].each do |user|
  PhaseVoter.create!(
    voting_phase: school_proposal_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
  
  PhaseVoter.create!(
    voting_phase: school_review_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
  
  PhaseVoter.create!(
    voting_phase: school_final_phase,
    user: user,
    role: user == admin ? 'admin' : 'voter'
  )
end

# Create votes - bypass budget limit validation for seeds
puts "Creating votes..."
def create_vote(user, category, amount, phase = nil)
  vote = Vote.new(user: user, category: category, amount: amount, voting_phase: phase)
  vote.skip_budget_limit_validation = true
  vote.skip_voting_phase_validation = true
  vote.save!
end

# City Government votes in proposal phase
create_vote(user1, infrastructure, 50000, city_proposal_phase)
create_vote(user2, infrastructure, 30000, city_proposal_phase)
create_vote(user1, public_safety, 40000, city_proposal_phase)
create_vote(user2, public_safety, 20000, city_proposal_phase)

# City Government votes in review phase
create_vote(user1, infrastructure, 200000, city_review_phase)
create_vote(user2, infrastructure, 120000, city_review_phase)
create_vote(user1, public_safety, 160000, city_review_phase)
create_vote(user2, public_safety, 80000, city_review_phase)
create_vote(user1, parks, 50000, city_review_phase)
create_vote(user2, parks, 100000, city_review_phase)
create_vote(user1, community, 100000, city_review_phase)
create_vote(user2, community, 50000, city_review_phase)

# School District votes (no phase yet)
create_vote(user1, teacher_salaries, 200000)
create_vote(user2, teacher_salaries, 100000)
create_vote(user1, facilities, 50000)
create_vote(user2, facilities, 50000)
create_vote(user1, technology, 40000)
create_vote(user2, technology, 35000)
create_vote(user1, extracurricular, 15000)
create_vote(user2, extracurricular, 10000)

puts "Seed data created successfully!"
