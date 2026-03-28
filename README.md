# Dockerized Web Application Deployment 🚀

This repository demonstrates the deployment of a modern Node.js web application utilizing Docker containerization and automated CI/CD pipelines.

## 🌟 Key Features
- **Containerized Architecture**: Uses a multi-stage `Dockerfile` optimizing for security, performance, and image size.
- **CI/CD Pipeline**: GitHub Actions integration for automated building, testing, and continuous deployment.
- **Modern UI**: An aesthetically pleasing glassmorphism landing page out-of-the-box.
- **Microservices Ready**: Pre-configured `docker-compose.yml` for local orchestration.

## 🛠️ Tech Stack
- **Backend**: Node.js, Express
- **Frontend**: HTML5, CSS3, Vanilla JS
- **DevOps**: Docker, Docker Compose, GitHub Actions

## 🚀 Getting Started

### Prerequisites
- [Docker](https://docs.docker.com/get-docker/) & [Docker Compose](https://docs.docker.com/compose/install/)
- Node.js (Optional, for local development)

### Running Locally with Docker (Recommended)

To build and start the containerized application, run:

```bash
docker-compose up --build -d
```

Your modern application will now be running at [http://localhost:3000](http://localhost:3000).

### Running Without Docker

1. Install dependencies:
   ```bash
   npm install
   ```
2. Start the server:
   ```bash
   npm start
   ```

## 🔄 CI/CD Pipeline
This repository uses **GitHub Actions** (`.github/workflows/ci-cd.yml`).
The pipeline runs automatically upon push to `main` and handles:
1. Validating the codebase context.
2. Setting up Node.js and caching layer components.
3. Building the optimized multi-stage Docker image using efficient build caching via `buildx`.
