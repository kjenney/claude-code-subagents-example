# Sample Project: User Dashboard Feature

This example demonstrates how the three agents would collaborate to build a new user dashboard feature from concept to production.

## Project Overview
**Feature**: User Analytics Dashboard  
**Goal**: Allow users to view their usage statistics, performance metrics, and engagement data  
**Timeline**: 4 weeks  
**Priority**: High (P1)

## Agent Collaboration Flow

### Week 1: Discovery & Planning (Product Manager Lead)

#### Day 1: Initial Feature Briefing
```bash
# Product Manager initiates feature planning
claude-code workflow start feature-development --feature="user-dashboard"

# Create initial epic in project management system
claude-code call project-management create_issue \
  --platform=linear \
  --title="User Analytics Dashboard - Epic" \
  --description="Enable users to view comprehensive analytics" \
  --priority=high \
  --project=frontend-team \
  --labels=["epic","analytics","dashboard"]
```

#### Day 2: Technical Feasibility Review
**UI Developer**: Analyzes component library and performance requirements  
**DevOps Engineer**: Assesses infrastructure needs and scaling requirements  
**Product Manager**: Validates user research and defines success metrics

#### Day 3: Requirements Finalization
Final requirements defined with user stories, technical specifications, and success criteria.

### Week 2: Architecture & Design (UI Developer Lead)
- Component architecture design
- Infrastructure planning
- Cross-team review and approval

### Week 3: Implementation Sprint (Rotating Leadership)
- Foundation development (Days 9-15)
- Integration and testing (Days 16-22)
- Quality assurance and validation

### Week 4: Deployment & Launch (DevOps Engineer Lead)
- Staging validation (Days 23-25)
- Production deployment (Days 26-28)
- Post-launch monitoring (Days 29-35)

## Success Metrics Achieved
- 📊 **User Adoption**: 47% of active users visited dashboard
- ⚡ **Performance**: Average load time 1.2s (target: <2s)
- 🐛 **Issues**: 2 minor UI bugs reported and fixed
- 💯 **Satisfaction**: 4.6/5 rating from user feedback
- 🚀 **Business Impact**: 15% increase in user engagement

## Key Learnings
- Cross-functional collaboration prevented blockers
- Early performance testing ensured smooth launch
- Mobile-first approach needed earlier in design phase
- Automated deployment pipeline prevented human errors

This demonstrates effective agent collaboration using structured workflows, appropriate tools, and clear communication patterns.
