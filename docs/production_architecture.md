# Production Platform Architecture

## Overview

Nepali Bhasha AI is now organized around a production-ready feature architecture that preserves the existing learning engines while introducing platform primitives for authentication, role-based access, offline sync, analytics, and future Firebase integration.

## Layer responsibilities

- Presentation layer: screens and UI flows for learning, family, teacher, and CMS experiences.
- Application layer: use cases and orchestration services such as the production platform service, sync engine, and analytics event builder.
- Domain layer: user roles, profile data, sync operations, and analytics models.
- Data layer: repositories and persistence abstractions that can be backed by SharedPreferences today and Firestore later.
- Infrastructure layer: collection constants, sync queue contracts, and provider boundaries that isolate cloud dependencies.
- Cloud layer: planned Firebase Auth, Firestore, Cloud Storage, and Functions integration.
- Analytics layer: lesson, vocabulary, speaking, streak, and retention events.
- AI layer: speech recognition, tutor, recommendation, translation, and assistant interfaces.

## Current production scaffold

- Role-based access control is defined through the platform domain model.
- Offline sync is represented by an enqueue/flush queue that can be expanded into retry and conflict-aware persistence.
- Analytics events are normalized into stable event names for downstream reporting.
- Firestore collection names are centralized so future integration stays consistent.

## Recommended next implementation steps

1. Add Firebase Auth providers for anonymous, Google, Apple, and email flows.
2. Introduce repository implementations backed by Firestore and local cache.
3. Add background sync and retry worker support.
4. Ship secure Firestore rules and a CI workflow.
