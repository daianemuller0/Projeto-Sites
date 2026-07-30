-- CreateTable
CREATE TABLE "Lead" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "placeId" TEXT NOT NULL,
    "nome" TEXT NOT NULL,
    "categoria" TEXT NOT NULL,
    "tipoLead" TEXT,
    "telefone" TEXT,
    "site" TEXT,
    "redeSocial" TEXT,
    "endereco" TEXT NOT NULL,
    "bairro" TEXT,
    "latitude" REAL NOT NULL,
    "longitude" REAL NOT NULL,
    "avaliacao" REAL,
    "totalReviews" INTEGER NOT NULL DEFAULT 0,
    "fotos" TEXT NOT NULL DEFAULT '[]',
    "horarios" TEXT NOT NULL DEFAULT '[]',
    "reviewsTexto" TEXT NOT NULL DEFAULT '[]',
    "status" TEXT NOT NULL DEFAULT 'NOVO',
    "anotacoes" TEXT,
    "coletadoEm" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- CreateTable
CREATE TABLE "Auditoria" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "leadId" TEXT NOT NULL,
    "prioridade" INTEGER NOT NULL,
    "scoreSite" INTEGER,
    "siteAcessivel" BOOLEAN,
    "temHttps" BOOLEAN,
    "temViewport" BOOLEAN,
    "psiMobile" INTEGER,
    "tempoCarregamento" REAL,
    "anoCopyright" INTEGER,
    "temWhatsappNoSite" BOOLEAN,
    "perfilCompleto" BOOLEAN NOT NULL DEFAULT false,
    "qtdFotos" INTEGER NOT NULL DEFAULT 0,
    "problemas" TEXT NOT NULL DEFAULT '[]',
    "auditadoEm" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Auditoria_leadId_fkey" FOREIGN KEY ("leadId") REFERENCES "Lead" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Demo" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "leadId" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "html" TEXT NOT NULL,
    "visualizacoes" INTEGER NOT NULL DEFAULT 0,
    "primeiraVisu" DATETIME,
    "ultimaVisu" DATETIME,
    "geradoEm" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Demo_leadId_fkey" FOREIGN KEY ("leadId") REFERENCES "Lead" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "Lead_placeId_key" ON "Lead"("placeId");

-- CreateIndex
CREATE INDEX "Lead_status_idx" ON "Lead"("status");

-- CreateIndex
CREATE INDEX "Lead_tipoLead_idx" ON "Lead"("tipoLead");

-- CreateIndex
CREATE INDEX "Lead_categoria_idx" ON "Lead"("categoria");

-- CreateIndex
CREATE UNIQUE INDEX "Auditoria_leadId_key" ON "Auditoria"("leadId");

-- CreateIndex
CREATE UNIQUE INDEX "Demo_leadId_key" ON "Demo"("leadId");

-- CreateIndex
CREATE UNIQUE INDEX "Demo_slug_key" ON "Demo"("slug");
