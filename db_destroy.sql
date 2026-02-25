/* Drop training related dbos */
DROP TRIGGER IF EXISTS bi_syllabi_phases_events;
DROP TRIGGER IF EXISTS bi_syllabi_phases;
DROP TRIGGER IF EXISTS bi_syllabi;

DROP TRIGGER IF EXISTS bi_trainings;

DROP TABLE IF EXISTS syllabi_phases_events;
DROP TABLE IF EXISTS syllabi_phases;
DROP TABLE IF EXISTS syllabi;

DROP TABLE IF EXISTS trainings;

/* Drop user related dbos */
DROP TRIGGER IF EXISTS bi_permissions;

DROP TABLE IF EXISTS permissions;

/* Drop schema */
DROP SCHEMA jfl_training_service;
