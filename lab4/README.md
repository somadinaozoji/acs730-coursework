
# ACS730 Lab 4 - Docker Optimization

## Application
A Flask application with:
- `/` - application version response
- `/healthz` - application health check

## Docker Image Comparison

| Measurement | Naive | Optimized |
|---|---:|---:|
| Base image | python:latest | python:3.12-slim-bookworm |
| Image size | 1.16 GB | 130 MB |
| First build time | 25.0 seconds | 5.867 seconds |
| Runtime user | root | appuser |

The optimized image is approximately 89% smaller.

## Docker Optimization Techniques
1. Used a smaller, version-pinned Python base image.
2. Added `.dockerignore` to exclude unnecessary files.
3. Copied requirements.txt before application code to improve layer caching.
4. Used `pip install --no-cache-dir`.
5. Created a dedicated non-root application user.
6. Used JSON-form CMD for Gunicorn.

## Docker Layer Caching Experiment

After changing only app.py, the optimized image rebuilt in approximately 0.651 seconds.

Docker reused the cached requirements installation layers, avoiding reinstalling Flask and Gunicorn.

## Docker History
The optimized image uses a slim Debian-based Python image and separates dependency installation from application code. The naive image uses the much larger latest Python image.


## GitHub Actions CI Pipeline

The Lab 4 GitHub Actions workflow is defined in `.github/workflows/lab4-ci.yml`.

The pipeline performs the following tasks:

1. Runs automated Flask application tests.
2. Tests the application against Python 3.9, 3.10, 3.11, and 3.12 using a matrix strategy.
3. Uses pip caching to avoid repeatedly downloading Python dependencies.
4. Builds the Docker image using Docker Buildx.
5. Uses GitHub Actions cache to reuse Docker image layers.
6. Publishes the optimized Docker image to GitHub Container Registry (GHCR).

### Python Matrix Testing

The Python matrix verifies application compatibility across four Python versions. The `fail-fast: false` setting allows all matrix jobs to finish even if one version fails.

### Dependency and Docker Caching

Python dependency caching is configured through `actions/setup-python` using `cache: pip` and `cache-dependency-path`.

Docker layer caching uses GitHub Actions cache with `cache-from: type=gha` and `cache-to: type=gha,mode=max`.

These caching strategies reduce repeated downloads and unnecessary rebuild work.

### Composite Action

The reusable composite action is located at `.github/actions/setup-python/action.yml`.

It centralizes Python setup and dependency installation. This avoids duplicating the same configuration across workflow jobs.

### Reusable Workflow

The reusable testing workflow is located at `.github/workflows/lab4-reusable.yml`.

It uses `workflow_call` to allow the main CI workflow to invoke the same testing process for different Python versions.

The composite action reuses individual steps, while the reusable workflow reuses an entire job workflow.

### GitHub Container Registry

The optimized Docker image is published to:

`ghcr.io/somadinaozoji/acs730-coursework/lab4:latest`

The publishing job uses the automatically provided `GITHUB_TOKEN` with `packages: write` and `contents: read` permissions. It runs only for pushes to the main branch.

## GitHub Actions Versioning and Security

The workflows use versioned action references such as `actions/checkout@v4`, `actions/setup-python@v5`, and `docker/build-push-action@v6`.

Version tags make workflows easier to read and maintain. However, a full commit SHA provides stronger reproducibility because it identifies an immutable action revision. For production environments, pinning third-party actions to verified full commit SHAs is a stronger security practice.

The GHCR publishing job uses the short-lived `GITHUB_TOKEN` rather than a manually stored long-lived personal access token.

## Branch Protection

The `main` branch is protected by GitHub branch protection rules.

The rules require:
- Pull requests before merging.
- Required status checks to pass.
- Branches to be up to date before merging.

Required checks include all four Python matrix tests and the Docker image build.

An intentional failing test was used to demonstrate that GitHub blocks merging when required checks fail. The demonstration pull request was closed without merging, keeping `main` safe.

## GitHub Actions Compared with AWS-Native CI/CD

GitHub Actions integrates directly with GitHub repositories and provides workflow automation, matrix testing, caching, and GHCR publishing.

AWS-native services provide similar capabilities:

| Capability | GitHub / GHCR | AWS |
|---|---|---|
| Source integration | GitHub | CodeCommit or GitHub integration |
| CI builds and tests | GitHub Actions | CodeBuild |
| Pipeline orchestration | GitHub Actions workflows | CodePipeline |
| Container registry | GHCR | Amazon ECR |

GitHub Actions is convenient for this coursework because the source code, pull requests, automated tests, and container publishing are managed in one platform.

AWS CodePipeline and CodeBuild are useful when a deployment pipeline needs deeper integration with AWS services. Amazon ECR provides a container registry that integrates naturally with ECS, EKS, and other AWS services.

Both approaches support automated software delivery. The appropriate choice depends on the application's deployment environment, security requirements, and existing infrastructure.
