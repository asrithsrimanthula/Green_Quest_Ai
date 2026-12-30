# Build from the project root with:
# docker build -f yugmora1_server/Dockerfile .

# Build stage
FROM dart:3.14.3 AS build

# Create a minimal workspace that preserves locked server dependency versions.
WORKDIR /app
COPY pubspec.lock .
COPY yugmora1_server yugmora1_server
RUN printf '%s\n' \
  'name: _' \
  'environment:' \
  '  sdk: ^3.14.0' \
  'workspace:' \
  '  - yugmora1_server' \
  > pubspec.yaml
RUN dart pub get

# Compile the server executable.
WORKDIR /app/yugmora1_server
RUN dart build cli --target bin/main.dart --output build
RUN mv build/bundle/bin/main build/bundle/bin/server

# Add a fallback for the copy of possibly missing directories.
RUN mkdir -p config web migrations

# Final stage (match Debian glibc runtime used by `dart build cli` & native assets)
FROM dart:3.14.3
WORKDIR /app

# Environment variables
ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith

# Copy compiled server executable and native libraries
COPY --from=build /app/yugmora1_server/build/bundle/ ./

# Copy configuration files and resources
COPY --from=build /app/yugmora1_server/config/ config/
COPY --from=build /app/yugmora1_server/web/ web/
COPY --from=build /app/yugmora1_server/migrations/ migrations/

# This file is required to enable the endpoint log filter in Insights.
COPY --from=build /app/yugmora1_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

# Expose ports
EXPOSE 8080
EXPOSE 8081
EXPOSE 8082

# Use Render's external hostname automatically when public host is unset.
ENTRYPOINT ["/bin/sh", "-c", "chmod +x /app/bin/server; if [ -z \"$SERVERPOD_API_SERVER_PUBLIC_HOST\" ] && [ -n \"$RENDER_EXTERNAL_HOSTNAME\" ]; then export SERVERPOD_API_SERVER_PUBLIC_HOST=\"$RENDER_EXTERNAL_HOSTNAME\"; fi; exec /app/bin/server --mode=\"$runmode\" --server-id=\"$serverid\" --logging=\"$logging\" --role=\"$role\""]
