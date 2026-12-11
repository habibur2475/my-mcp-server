# Monorepo and Folder Structure

Define Nx workspace layout, apps versus libraries, domain ownership, shared packages, naming, import rules, build graph, CI caching and code ownership.

Separate frontend presentation from backend application/domain/infrastructure logic. Authentication should be a clearly owned reusable module/package with UI, application, domain and infrastructure concerns separated—not a mixed folder containing unrelated client and server code.

Document environment configuration and secret injection; never commit credentials. Specify dependency boundaries and enforce them with lint/build rules. Exact folder tree is TBD until stack and module boundaries are approved.