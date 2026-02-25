/* Trainings */
-- Everyone sees everything
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('site_admin', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('squadron_arm', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('squadron_admin', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('trainings_officer', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('pilot', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('student', 'trainings', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('instructor', 'trainings', 'read', 'allow', 'cel', 'true');

/* Syllabi */
-- Everyone sees everything
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('site_admin', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('squadron_arm', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('squadron_admin', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('trainings_officer', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('pilot', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('student', 'syllabi', 'read', 'allow', 'cel', 'true');
INSERT INTO permissions (role_name, resource, operation, effect, cond_type, cond_expr)
    VALUES ('instructor', 'syllabi', 'read', 'allow', 'cel', 'true');