# BloomTime User Stories & Product Backlog

## Epic 1: Safe Onboarding & Privacy

### User Story 1.1: Age Verification
**As a** new user  
**I want** to verify my age safely  
**So that** I can access age-appropriate content  

**Acceptance Criteria:**
- Simple age input with calendar picker
- Guardian consent flow for users under 13
- Clear privacy explanation in simple language
- No personal data collection beyond age verification

**Priority:** High | **Story Points:** 5

### User Story 1.2: Privacy Education
**As a** young user  
**I want** to understand how my data is protected  
**So that** I feel safe using the app  

**Acceptance Criteria:**
- Visual explanation of local-only storage
- Simple language about data privacy
- No sharing or selling data commitment
- Option to delete all data anytime

**Priority:** High | **Story Points:** 3

## Epic 2: Autism-Friendly Interface

### User Story 2.1: Calm Visual Design
**As an** autistic user  
**I want** a calm, predictable interface  
**So that** I don't feel overwhelmed  

**Acceptance Criteria:**
- Soft, muted color palette
- Consistent layout patterns
- Minimal animations and transitions
- High contrast options available

**Priority:** High | **Story Points:** 8

### User Story 2.2: Customizable Sensory Settings
**As a** user with sensory sensitivities  
**I want** to adjust the app's sensory output  
**So that** it's comfortable for me to use  

**Acceptance Criteria:**
- Reduced motion toggle
- Sound on/off controls
- Brightness adjustment
- Haptic feedback preferences

**Priority:** Medium | **Story Points:** 5

### User Story 2.3: Large Touch Targets
**As a** user with motor coordination differences  
**I want** large, easy-to-tap buttons  
**So that** I can interact with the app successfully  

**Acceptance Criteria:**
- Minimum 56px touch targets
- Clear button boundaries
- Adequate spacing between elements
- No accidental activation prevention

**Priority:** High | **Story Points:** 3

## Epic 3: Period Tracking Core

### User Story 3.1: Visual Period Logging
**As a** new menstruator  
**I want** to log my period using simple icons  
**So that** I can track without complex forms  

**Acceptance Criteria:**
- Color-coded flow indicators (light/medium/heavy)
- Emoji-based mood selection
- Pain level with visual scale
- One-tap "period started" button

**Priority:** High | **Story Points:** 8

### User Story 3.2: Calendar Overview
**As a** user tracking my cycle  
**I want** to see my period history on a calendar  
**So that** I can understand my patterns  

**Acceptance Criteria:**
- Monthly calendar view
- Color-coded period days
- Easy navigation between months
- Clear visual indicators for different data

**Priority:** High | **Story Points:** 5

### User Story 3.3: Simple Data Entry
**As a** young user  
**I want** to add period information quickly  
**So that** tracking doesn't feel like a chore  

**Acceptance Criteria:**
- Maximum 3 taps to log basic info
- Pre-filled common entries
- Optional notes field
- Save and continue workflow

**Priority:** High | **Story Points:** 5

## Epic 4: Educational Content

### User Story 4.1: Social Stories
**As an** autistic user learning about periods  
**I want** structured stories explaining menstruation  
**So that** I can understand what to expect  

**Acceptance Criteria:**
- Step-by-step visual stories
- Simple, clear language
- Consistent characters and scenarios
- Progress tracking through content

**Priority:** Medium | **Story Points:** 13

### User Story 4.2: Hygiene Guidance
**As a** new menstruator  
**I want** clear instructions for period hygiene  
**So that** I know how to stay clean and healthy  

**Acceptance Criteria:**
- Visual step-by-step guides
- Product comparison information
- Changing frequency reminders
- Troubleshooting common issues

**Priority:** Medium | **Story Points:** 8

### User Story 4.3: School Scenarios
**As a** student  
**I want** to know how to handle my period at school  
**So that** I feel prepared and confident  

**Acceptance Criteria:**
- Classroom situation guidance
- Talking to teachers/nurses
- Emergency supply management
- Discrete handling strategies

**Priority:** Medium | **Story Points:** 5

## Epic 5: Accessibility Features

### User Story 5.1: Text-to-Speech
**As a** user who benefits from audio  
**I want** the app to read text aloud  
**So that** I can access information in my preferred format  

**Acceptance Criteria:**
- TTS for all text content
- Adjustable speech rate
- Pause and replay controls
- Voice selection options

**Priority:** Medium | **Story Points:** 8

### User Story 5.2: Screen Reader Support
**As a** user who relies on screen readers  
**I want** full app accessibility via assistive technology  
**So that** I can use all features independently  

**Acceptance Criteria:**
- Proper semantic labeling
- Logical navigation order
- Descriptive button labels
- Status announcements

**Priority:** High | **Story Points:** 8

### User Story 5.3: Keyboard Navigation
**As a** user who can't use touch input  
**I want** to navigate using keyboard/switch controls  
**So that** I can access all app features  

**Acceptance Criteria:**
- Full keyboard navigation support
- Visible focus indicators
- Logical tab order
- Keyboard shortcuts for common actions

**Priority:** Medium | **Story Points:** 5

## Epic 6: Caregiver Features

### User Story 6.1: Guardian Dashboard
**As a** parent/caregiver  
**I want** to view my child's period tracking data  
**So that** I can provide appropriate support  

**Acceptance Criteria:**
- Permission-based access
- Read-only data viewing
- Export functionality
- Privacy controls for the child

**Priority:** Low | **Story Points:** 8

### User Story 6.2: Data Export
**As a** caregiver or clinician  
**I want** to export period tracking data  
**So that** I can share it with healthcare providers  

**Acceptance Criteria:**
- PDF report generation
- Date range selection
- Privacy-compliant formatting
- Explicit consent required

**Priority:** Low | **Story Points:** 5

## Epic 7: Privacy & Security

### User Story 7.1: Local Data Storage
**As a** privacy-conscious user  
**I want** my data stored only on my device  
**So that** my personal information stays private  

**Acceptance Criteria:**
- SQLite local database
- No cloud sync by default
- Encrypted sensitive data
- Complete data deletion option

**Priority:** High | **Story Points:** 5

### User Story 7.2: Consent Management
**As a** user  
**I want** clear control over my data sharing  
**So that** I decide what information is shared and when  

**Acceptance Criteria:**
- Granular consent options
- Easy consent withdrawal
- Clear data usage explanations
- No hidden data collection

**Priority:** High | **Story Points:** 3

## Sprint Planning

### Sprint 1 (MVP Core) - 2 weeks
- User Stories: 1.1, 1.2, 2.1, 2.3, 3.1, 3.2, 7.1
- **Total Story Points:** 37
- **Goal:** Basic functional app with autism-friendly design

### Sprint 2 (Enhanced Tracking) - 2 weeks  
- User Stories: 3.3, 5.2, 7.2, 2.2
- **Total Story Points:** 21
- **Goal:** Improved usability and accessibility

### Sprint 3 (Educational Content) - 3 weeks
- User Stories: 4.1, 4.2, 4.3, 5.1
- **Total Story Points:** 34
- **Goal:** Educational features and TTS support

### Sprint 4 (Advanced Features) - 2 weeks
- User Stories: 5.3, 6.1, 6.2
- **Total Story Points:** 18
- **Goal:** Caregiver features and full accessibility

## Definition of Done

### Technical Requirements
- [ ] Code reviewed and approved
- [ ] Unit tests written and passing
- [ ] Accessibility testing completed
- [ ] Performance benchmarks met
- [ ] Security review passed

### User Experience Requirements
- [ ] Usability testing with target users
- [ ] Accessibility validation with AT users
- [ ] Age-appropriate content review
- [ ] Clinical professional review (for health content)
- [ ] Autism community feedback incorporated

### Quality Assurance
- [ ] Manual testing on multiple devices
- [ ] Automated testing suite passing
- [ ] Accessibility audit completed
- [ ] Privacy compliance verified
- [ ] Documentation updated

This backlog provides a structured approach to building BloomTime while maintaining focus on accessibility, privacy, and autism-friendly design throughout the development process.