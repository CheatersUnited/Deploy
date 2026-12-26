FROM node:24-alpine AS build
RUN npm install --global pnpm@10.33.2
WORKDIR /source/Lattice
COPY Lattice/package.json Lattice/pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY Hexolium/cheats /source/Hexolium/cheats
COPY Lattice ./
RUN pnpm build

FROM node:24-alpine
WORKDIR /lattice
COPY --from=build /source/Lattice/.output ./
USER node
ENV NODE_ENV=production HOST=0.0.0.0 PORT=3000
EXPOSE 3000
CMD ["node", "server/index.mjs"]
