# Nimbus Diagnostics Dashboard - starter project

A small Node.js (Express) app that serves the NimbusDeploy Support Dashboard on port 3000.

```
project/
├── app/
│   ├── package.json
│   ├── server.js
│   └── public/
│       └── index.html
├── commands.txt          <- save your docker build / docker run commands here
└── (Dockerfile)          <- you create this
```

Run it without Docker (optional, needs Node.js 18): `cd app && npm install && npm start`, then open http://localhost:3000.
