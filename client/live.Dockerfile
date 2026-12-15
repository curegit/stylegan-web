FROM node:lts
WORKDIR /app/
COPY ./app/package.json ./
RUN npm install
COPY ./app/ ./
ARG VITE_STYLEGAN_API
ENV VITE_STYLEGAN_API="${VITE_STYLEGAN_API:-}"
EXPOSE 5173
ENTRYPOINT ["npm", "run", "dev", "--", "--port", "5173"]
CMD ["--host"]
