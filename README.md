# Learn2X

Learn2X is a premium flashcard learning application inspired by Quizlet and Anki. It features a minimal, modern user interface with light/neutral backgrounds, crisp typography and subtle gradients for accents. This repository contains the scaffolding for a full‑stack Next.js app including TailwindCSS styling, Prisma ORM and PostgreSQL support.

## Features (planned)

* **Folders & Cards:** Create, rename and delete folders; add, edit and remove cards inside folders.
* **Learn Sessions:** A deterministic active recall engine with spaced repetition scheduling and reinforcement rules.
* **Session Summary & Stats:** View your right/wrong answers, accuracy, and review missed cards. See overall study trends on a dedicated stats page.
* **Responsive Design:** Neutral backgrounds with colourful gradients on folder tiles provide a premium feel while remaining clean and uncluttered.

## Project Structure

```
learn2x/
├── package.json           # Project dependencies and scripts
├── prisma/
│   └── schema.prisma      # Database schema (Prisma)
├── src/
│   ├── app/
│   │   ├── layout.tsx     # Root layout for the App Router
│   │   ├── page.tsx       # Home page (folders overview)
│   │   └── globals.css    # Global styles (TailwindCSS)
│   └── ...                # Future components, hooks, and utilities
├── tailwind.config.ts     # Tailwind configuration with custom tokens
├── next.config.js         # Next.js configuration
└── tsconfig.json          # TypeScript compiler options
```

## Getting Started Locally

These steps assume you have Node.js (>= 16) and npm installed. The project uses PostgreSQL via Prisma; you can run a local database or use a hosted provider such as Supabase.

1. **Clone the repository**

   ```bash
   git clone <your-fork-or-repo-url>
   cd learn2x
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Configure your database**

   Copy `.env.example` to `.env` and set the `DATABASE_URL` variable to point to your PostgreSQL instance. For a local database you can use something like:

   ```env
   DATABASE_URL="postgresql://user:password@localhost:5432/learn2x?schema=public"
   ```

4. **Run Prisma migrations**

   Generate the Prisma client and run the initial migration to create your tables:

   ```bash
   npx prisma generate
   npx prisma migrate dev --name init
   ```

5. **Start the development server**

   ```bash
   npm run dev
   ```

   The application will be available at `http://localhost:3000`.

## Running with Docker

If you prefer to use Docker for managing dependencies and the database, this repository includes a `Dockerfile` and a `docker‑compose.yml` configuration. This setup spins up both a PostgreSQL database and the Next.js application in isolated containers.

### Prerequisites

- Install Docker Desktop (or Docker Engine) on your system. Docker Compose v2 is included with recent Docker versions.
- Clone or download the Learn2X repository and navigate into it.

### Steps

1. **Build and start the containers**

   From within the `learn2x` directory, run:

   ```bash
   docker compose up --build
   ```

   This command does the following:

   - Pulls the `postgres:15` image and starts a database container named `db` with a default user/password of `learn2x/learn2x` and a database named `learn2x`.
   - Builds the Node.js application image based on the `Dockerfile`, installs dependencies, generates the Prisma client, and builds the production version of the Next.js app.
   - Sets the `DATABASE_URL` environment variable in the app container to connect to the `db` service.
   - Runs `npx prisma migrate deploy` and starts the app on port 3000.

2. **Access the app**

   Once the containers are running, open your browser to `http://localhost:3000`. The first startup may take a minute while the database initializes and migrations run.

3. **Stopping the containers**

   To stop the containers, press `Ctrl+C` in the terminal window running Docker Compose. If you want to remove the containers and network, run:

   ```bash
   docker compose down
   ```

### Development vs production

The provided `docker‑compose.yml` runs the production build by default. During active development, you might prefer live reloads. To enable development mode:

1. Comment out the default `command` in the `app` service of `docker‑compose.yml`.
2. Add the following `command` instead:

   ```yaml
    command: sh -c "npx prisma migrate dev --name init && npm run dev"
   ```

   This runs migrations in development mode and starts the development server with hot reloading. The `volumes` entry already mounts the local project into the container, so changes on your host machine will be reflected inside the container.

When you're ready to switch back to a production build, restore the original `command` and rebuild the containers.

## Deployment

Learn2X can be deployed to any platform that supports Node.js. Popular options include Vercel, Netlify and Railway. Ensure that your production environment has access to a PostgreSQL database and that the `DATABASE_URL` environment variable is set accordingly.

1. **Set environment variables** in your hosting platform (e.g. `DATABASE_URL`).

2. **Run migrations** as part of your deployment pipeline:

   ```bash
   npx prisma generate
   npx prisma migrate deploy
   ```

3. **Deploy** using your provider’s instructions. On Vercel, you can simply run `vercel` from within the `learn2x` directory and follow the prompts.

## Customisation

The UI design system is defined in `tailwind.config.ts` and `globals.css`. You can customise colours, spacing and typography tokens there. Gradient classes (e.g. `.bg-gradient-1`, `.bg-gradient-2`) provide colourful accents for folder tiles and other surface elements.

The current scaffold includes only a placeholder home page. Subsequent development steps will implement folders CRUD, cards CRUD, the active recall engine, learning sessions and stats pages. Follow the implementation plan in the project description to build out these features.

## Contributing

If you plan to extend the project:

1. Create a new branch for your feature.
2. Make your changes and add tests where appropriate.
3. Open a pull request describing your changes.

## License

This project is released under the MIT License.