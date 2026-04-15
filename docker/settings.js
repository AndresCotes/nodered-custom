const authEnabled = (process.env.NODE_RED_ENABLE_ADMIN_AUTH ?? "true") === "true";
const username = process.env.NODE_RED_USERNAME ?? "admin";
const passwordHash =
  process.env.NODE_RED_PASSWORD_HASH ??
  "$2b$08$3xj3n40sYUyJ9kRygQfV4eOl7BOwJ1Q3QnB5j4N8QfQwG3if1FDuW";

const adminAuth = authEnabled
  ? {
      type: "credentials",
      users: [
        {
          username,
          password: passwordHash,
          permissions: "*",
        },
      ],
    }
  : undefined;

module.exports = {
  flowFile: "flows.json",
  flowFilePretty: true,
  uiPort: process.env.PORT || 1880,
  diagnostics: {
    enabled: true,
    ui: true,
  },
  runtimeState: {
    enabled: false,
    ui: false,
  },
  logging: {
    console: {
      level: process.env.NODE_RED_LOG_LEVEL || "info",
      metrics: false,
      audit: authEnabled,
    },
  },
  exportGlobalContextKeys: false,
  editorTheme: {
    projects: {
      enabled: false,
    },
  },
  credentialSecret:
    process.env.NODE_RED_CREDENTIAL_SECRET || "change-this-secret",
  adminAuth,
  httpNodeAuth: adminAuth
    ? {
        user: username,
        pass: passwordHash,
      }
    : undefined,
};
