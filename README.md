# Budget Voting System

A web application for organizations to manage participatory budgeting with spending limits, multi-phase voting, and impact assessments.

## Features

- **Budget Controls**: Set spending limits per category with validation
- **Multi-Phase Voting**: Configure proposal, review, and final voting phases
- **Impact Assessment**: Track sustainability, people impacted, implementation time, and cost efficiency

## Setup

1. Clone the repository
```bash
git clone https://github.com/yourusername/budget-voting.git
cd budget-voting
```

2. Install dependencies
```bash
bundle install
```

3. Set up the database
```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed # Adds sample data
```

4. Start the server
```bash
bin/dev
```

5. Visit http://localhost:3000 in your browser

## Demo Accounts

- Admin: admin@example.com / password
- User: john@example.com / password
- User: jane@example.com / password

## Key Workflows

### Budget Management
- Admins create organizations, budgets, and categories
- Set maximum spending limits per category
- Users vote on budget allocations within limits

### Voting Phases
- Multiple sequential phases (Proposal → Review → Final Vote)
- Phase-specific rules and permissions
- Automatic transitions based on conditions

### Impact Assessment
- Project creators submit impact metrics for proposals
- Filter and sort proposals by impact data
- Generate reports showing expected real-world impact

## System Requirements

- Ruby 3.4+
- Rails 8.0+
- SQLite 2.1+
- Node.js and Yarn
