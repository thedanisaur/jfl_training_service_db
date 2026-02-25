CREATE TABLE syllabi_phases_events (
      id BINARY(16) PRIMARY KEY
    , phase_id BINARY(16) NOT NULL
    , event_name VARCHAR(255) NOT NULL
    , event_number VARCHAR(255) NOT NULL
    , event_description TEXT NULL
    , created_on DATETIME NOT NULL
    , updated_on DATETIME NOT NULL

    , CONSTRAINT syllabi_phases_events_phase_id_fkey FOREIGN KEY (phase_id)
        REFERENCES syllabi_phases (id) MATCH SIMPLE
        ON UPDATE NO ACTION ON DELETE CASCADE
);

DROP TRIGGER IF EXISTS bi_syllabi_phases_events;
DELIMITER $$
CREATE TRIGGER bi_syllabi_phases_events BEFORE INSERT ON syllabi_phases_events FOR EACH ROW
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
