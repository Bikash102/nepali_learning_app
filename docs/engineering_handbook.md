# Nepali Bhasha AI Engineering Handbook

## Purpose
This handbook defines the engineering standards that keep the product reliable, maintainable, and scalable over time.

---

## 1. Architecture Principles
- Keep the product modular and feature-based.
- Separate UI, application logic, repositories, and domain models.
- Prefer small services and composable widgets.
- Keep educational logic independent from visual implementation.
- Favor testable design over clever shortcuts.

---

## 2. Recommended Project Structure
```text
lib/
  features/
    learn/
      domain/
      application/
      data/
      presentation/
    [feature]/
      domain/
      application/
      data/
      presentation/
  shared/
    theme/
    widgets/
    services/
    utils/
assets/
  audio/
  images/
  content/
test/
  unit/
  widget/
  integration/
```

---

## 3. Naming and Style Rules
- Use snake_case for file names.
- Use PascalCase for classes and enums.
- Use camelCase for methods, variables, and parameters.
- Use descriptive names that reflect educational meaning, not implementation detail.
- Prefer `const` where the value is known at compile time.

---

## 4. Implementation Rules
- Keep functions small and focused.
- Avoid duplicate logic by extracting reusable helpers.
- Avoid large widget trees when smaller components are clearer.
- Keep content definitions outside UI code where practical.
- Use dependency injection or constructor-based abstractions where needed.

---

## 5. Code Review Checklist
Before approving a change, confirm:
- the feature purpose is clear
- the implementation matches the requested behavior
- tests cover the new or changed behavior
- the change is readable and maintainable
- accessibility and performance were considered
- no unnecessary dependencies were introduced
- documentation was updated where needed

---

## 6. Documentation Requirements
Every meaningful feature should include:
- purpose and scope
- architecture notes if non-trivial
- dependency or content assumptions
- testing notes
- rollout or rollback notes

---

## 7. Testing Requirements
### Unit tests
Use unit tests for:
- domain logic
- progress rules
- lesson progression logic
- content parsing and validation

### Widget tests
Use widget tests for:
- navigation and flows
- interactive lessons
- stateful UI behavior

### Integration tests
Use integration tests for:
- onboarding flows
- lesson completion flows
- progress persistence
- release-critical user journeys

### Manual validation
Before release, validate on:
- physical devices where possible
- different screen sizes
- low-connectivity situations

---

## 8. Performance Expectations
- App startup should remain responsive.
- Screen transitions should feel smooth.
- Large content lists should remain efficient.
- Audio and image assets should be loaded responsibly.
- Avoid unnecessary rebuilds and duplicate fetching.

---

## 9. Accessibility Expectations
- Ensure readable contrast and touch targets.
- Use semantic labels and meaningful navigation.
- Support screen readers and clear focus states.
- Avoid interactions that depend on fine motor precision.

---

## 10. Release Engineering Expectations
- All relevant tests must pass before merge or release.
- Analyze warnings and fix regressions quickly.
- Keep release notes and rollback steps updated.
- Validate critical features on the target platform before release.
