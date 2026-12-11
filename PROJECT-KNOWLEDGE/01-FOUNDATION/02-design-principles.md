# 02. Design Principles

These principles are intended to keep the platform maintainable and avoid unnecessary complexity.

1. **One Shell, Many Modules:** All modules run inside the same application shell.
2. **Feature-based Structure:** Organize code by feature rather than primarily by technical layer.
3. **DRY / Reusable:** Write shared UI components, shared types, and shared validation once, then reuse them across the platform.
4. **Contract-First API:** Generate TypeScript clients and types from OpenAPI schemas to prevent frontend/backend type mismatches.
5. **Single Source of Truth:** Each data domain has one owning module. Other modules should keep only ID references rather than duplicating or directly owning that data.
6. **Mobile-First Responsive:** Support layouts from 320px through 4K displays.
7. **Accessible and Fast:** Target WCAG 2.2 AA and the following Core Web Vitals thresholds:
   - LCP < 2.5 seconds
   - INP < 200 milliseconds
   - CLS < 0.1
8. **Observable and Secure by Default:** Include logging, metrics, tracing, rate limiting, and RBAC from the beginning.
9. **No Unnecessary Code:** Dead code, duplicated logic, and unnecessary comments are prohibited. Enforce this through ESLint, Prettier, SonarQube, and CI gates.
