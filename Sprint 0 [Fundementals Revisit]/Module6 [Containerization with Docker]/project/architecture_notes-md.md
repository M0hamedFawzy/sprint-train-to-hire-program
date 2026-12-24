# Architecture and Planning Notes
**Project:** Nimbus Diagnostics Dashboard Containerization  
**Assignee:** Junior DevOps Engineer  
**Mentor:** Priya Sharma, Senior DevOps Engineer, NimbusDeploy

---

## 1. Pseudocode Plan for Dockerfile

1. Start from the official `node:18-alpine` base image so the container has the required Node.js 18 runtime on a lightweight Alpine Linux base.
2. Set the working directory inside the image to `/app` so the remaining commands run from the application directory.
3. Copy the dependency manifest (`app/package.json`, and `app/package-lock.json` if it exists) into `/app` before copying the application source code.
4. Run `npm install` to install the application's dependencies. Keeping this step before the source-code copy allows Docker to reuse the dependency layer when application files change but the package manifests stay the same.
5. Copy the remaining contents of the provided `app` directory into `/app`, including `server.js` and the `public` directory.
6. Declare port `3000` as the port the application uses inside the container.
7. Set the default container command to `node server.js` so the dashboard starts when the container runs.

---

## 2. Containerization vs Bare Metal Hypervisor

Docker packages the Node.js application and its dependencies into a consistent image, so it does not rely on each machine having the same software installed. Unlike a virtual machine running on a traditional bare-metal hypervisor, a container shares the host operating system's kernel instead of needing a separate full guest operating system, which generally makes it lighter and faster to start. The same image can be run on developer machines, test servers, and other compatible environments, reducing the team's “it works on my machine” problems. The application still needs a compatible host and correct configuration, but its Node.js runtime and dependencies are defined in the image.

---

## 3. The Heavy Lifting of the Docker Daemon

The Docker daemon (`dockerd`) is the background service at the core of Docker Engine. The Docker CLI sends it requests, and the daemon performs the work of building images, creating and running containers, and managing container resources such as networks and volumes. On Windows, Docker Desktop starts and manages the Docker Engine backend, while Docker commands can still be entered from PowerShell.

---

## 4. Using Docker Hub

Docker Hub is a registry that stores and distributes container images, including the official Node.js image. When the Dockerfile specifies `FROM node:18-alpine`, Docker checks whether the required image is already available locally and pulls it from Docker Hub if it is not. Docker then uses that base image as the starting layer for building the Nimbus dashboard image; cached image layers can be reused on later builds when they have not changed.
