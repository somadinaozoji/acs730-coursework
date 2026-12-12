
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

