FROM node:22-bookworm
RUN npm install -g openclaw
ENV OPENCLAW_HOME=/home/node
USER node
RUN mkdir -p /home/node/.openclaw
RUN mkdir -p /home/node/.openclaw/workspace/skills
WORKDIR /home/node
COPY --chown=node:node entrypoint.sh /entrypoint.sh
COPY --chown=node:node skills/ /home/node/.openclaw/workspace/skills/
RUN chmod +x /entrypoint.sh
EXPOSE 18789 18792
ENTRYPOINT ["/entrypoint.sh"]
