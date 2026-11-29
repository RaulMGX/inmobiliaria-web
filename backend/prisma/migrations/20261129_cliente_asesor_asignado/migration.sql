-- AlterTable
ALTER TABLE "clientes" ADD COLUMN "asesor_id" TEXT;

-- CreateIndex
CREATE INDEX "clientes_asesor_id_idx" ON "clientes"("asesor_id");

-- AddForeignKey
ALTER TABLE "clientes" ADD CONSTRAINT "clientes_asesor_id_fkey" FOREIGN KEY ("asesor_id") REFERENCES "usuarios"("id") ON DELETE SET NULL ON UPDATE CASCADE;
