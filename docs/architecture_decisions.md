# Architecture decisions

## Learning path progression

The learning experience now uses a dedicated learning-path service to decide whether a lesson is unlocked.

### Why
- Keeps unlock logic out of the UI layer.
- Makes progression rules testable and reusable across the home, learn, and progress surfaces.
- Preserves the existing offline-first design because the decision is still based on local progress data.

### Current rule
- A lesson is unlocked when its prerequisite lesson has been completed.
- The next lesson is selected from the ordered course list using the completed lesson set.

### Extension path
- Future course rules can be added to the service without changing screen widgets.
- Additional metadata, such as mastery levels or daily goals, can be layered in later without duplicating logic.
