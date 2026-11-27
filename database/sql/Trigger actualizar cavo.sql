CREATE TRIGGER trg_actualizar_cavo
BEFORE INSERT OR UPDATE
ON infraestructura.cavo
FOR EACH ROW
EXECUTE FUNCTION infraestructura.actualizar_cavo_campos();