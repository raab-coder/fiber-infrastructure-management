CREATE TRIGGER trg_cavo_nombre_trata
BEFORE INSERT OR UPDATE ON infraestructura.cavo
FOR EACH ROW
EXECUTE FUNCTION infraestructura.fn_nombre_trata();