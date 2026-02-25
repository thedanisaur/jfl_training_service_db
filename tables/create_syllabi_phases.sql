CREATE TABLE syllabi_phases (
      id BINARY(16) PRIMARY KEY
    , syllabus_id BINARY(16) NOT NULL
    , phase_name VARCHAR(255) NOT NULL
    , created_on DATETIME NOT NULL
    , updated_on DATETIME NOT NULL

    , CONSTRAINT syllabi_phases_syllabus_id_fkey FOREIGN KEY (syllabus_id)
        REFERENCES syllabi (id) MATCH SIMPLE
        ON UPDATE NO ACTION ON DELETE CASCADE
);

DROP TRIGGER IF EXISTS bi_syllabi_phases;
DELIMITER $$
CREATE TRIGGER bi_syllabi_phases BEFORE INSERT ON syllabi_phases FOR EACH ROW
BEGIN
    IF (NEW.id IS NULL) THEN
        SET NEW.id = UUID_TO_BIN(UUID());
    END IF;
    IF (NEW.created_on IS NULL) THEN
        SET NEW.created_on = UTC_TIMESTAMP();
    END IF;
    IF (NEW.updated_on IS NULL) THEN
        SET NEW.updated_on = UTC_TIMESTAMP();
    END IF;
END;
$$

-- Don't forget to reset the delimiter
DELIMITER ;
