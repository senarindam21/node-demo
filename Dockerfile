FROM node:22-alpine
ENV NODE_ENV=production PORT=8080
WORKDIR /app
COPY --chown=1001:0 package.json /app/app.js ./
# OpenShift may assign an arbitrary non-root UID. No runtime writes are needed.
RUN chmod -R g=u /app
USER 1001
EXPOSE 8080
CMD ["node", "app.js"]