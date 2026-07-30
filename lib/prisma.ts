import { PrismaClient } from "@prisma/client";

// Singleton do Prisma Client. Evita esgotar conexões em dev (hot reload)
// e é reutilizado tanto pelo app Next quanto pelos scripts de CLI.
const globalForPrisma = globalThis as unknown as {
  prisma: PrismaClient | undefined;
};

export const prisma =
  globalForPrisma.prisma ??
  new PrismaClient({
    log: process.env.NODE_ENV === "development" ? ["error", "warn"] : ["error"],
  });

if (process.env.NODE_ENV !== "production") {
  globalForPrisma.prisma = prisma;
}
