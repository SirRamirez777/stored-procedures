PROMPT CREATE TABLE train_instruction
CREATE TABLE train_instruction (
  rbct_train_name          VARCHAR2(10)   NOT NULL,
  si_code                  VARCHAR2(20)   NOT NULL,
  sequence_no              NUMBER(3,0)    DEFAULT 1 NULL,
  instruction_description  VARCHAR2(4000) NULL,
  username                 VARCHAR2(60)   NOT NULL,
  created_by               VARCHAR2(256)  NULL,
  created_date             DATE           DEFAULT SYSDATE NULL,
  modified_by              VARCHAR2(256)  NULL,
  modified_date            DATE           NULL,
  rbct_train_creation_date DATE           DEFAULT SYSDATE NOT NULL
)
  STORAGE (
    NEXT       1024 K
  )
  LOGGING
/

PROMPT CREATE INDEX idx_train_instruction_created
CREATE INDEX idx_train_instruction_created
  ON train_instruction (
    created_date
  )
  STORAGE (
    NEXT       1024 K
  )
  LOGGING
/

PROMPT CREATE INDEX idx_train_instruction_sicode
CREATE INDEX idx_train_instruction_sicode
  ON train_instruction (
    si_code
  )
  STORAGE (
    NEXT       1024 K
  )
  LOGGING
/

PROMPT CREATE INDEX idx_train_instruction_train
CREATE INDEX idx_train_instruction_train
  ON train_instruction (
    rbct_train_name
  )
  STORAGE (
    NEXT       1024 K
  )
  LOGGING
/

PROMPT ALTER TABLE train_instruction ADD CONSTRAINT pk_train_instruction PRIMARY KEY
ALTER TABLE train_instruction
  ADD CONSTRAINT pk_train_instruction PRIMARY KEY (
    rbct_train_name,
    si_code
  )
  USING INDEX
    STORAGE (
      NEXT       1024 K
    )
    LOGGING
/

PROMPT ALTER TABLE train_instruction ADD CONSTRAINT fk_train_instruction_si_code FOREIGN KEY
ALTER TABLE train_instruction
  ADD CONSTRAINT fk_train_instruction_si_code FOREIGN KEY (
    si_code
  ) REFERENCES trains_si_categories (
    si_code
  )
/

PROMPT CREATE OR REPLACE TRIGGER trg_train_instruction_audit
CREATE OR REPLACE TRIGGER trg_train_instruction_audit
AFTER INSERT OR UPDATE OR DELETE ON train_instruction
FOR EACH ROW
DECLARE
    v_sequence NUMBER;
    v_audit_event_code VARCHAR2(4) := 'TRIN';
    v_priority VARCHAR2(10) := 'INFO';
    v_username VARCHAR2(60);
    v_description VARCHAR2(1000);
BEGIN
    -- Get username from session
    BEGIN
        v_username := SYS_CONTEXT('USERENV', 'SESSION_USER');
    EXCEPTION
        WHEN OTHERS THEN
            v_username := USER;
    END;

    -- Get next value from your existing sequence
   -- SELECT audit_events_seq.NEXTVAL INTO v_sequence FROM DUAL;

    -- Build description based on operation
    IF INSERTING THEN
        v_description := 'INSERT: Train=' || :NEW.rbct_train_name ||
                        ', SI Code=' || :NEW.si_code ||
                        ', Seq=' || NVL(TO_CHAR(:NEW.sequence_no), '1') ||
                        ', Desc=' || SUBSTR(NVL(:NEW.instruction_description, 'NULL'), 1, 200);

    ELSIF UPDATING THEN
        v_description := 'UPDATE: Train=' || :NEW.rbct_train_name ||
                        ', SI Code=' || :NEW.si_code;

        -- Track changes
        IF NVL(:OLD.instruction_description, 'NULL') != NVL(:NEW.instruction_description, 'NULL') THEN
            v_description := v_description || ', Description changed';
        END IF;

        IF NVL(:OLD.sequence_no, 0) != NVL(:NEW.sequence_no, 0) THEN
            v_description := v_description || ', Sequence: ' || NVL(TO_CHAR(:OLD.sequence_no), '0') ||
                            '->' || NVL(TO_CHAR(:NEW.sequence_no), '0');
        END IF;

    ELSIF DELETING THEN
        v_description := 'DELETE: Train=' || :OLD.rbct_train_name ||
                        ', SI Code=' || :OLD.si_code ||
                        ', Seq=' || NVL(TO_CHAR(:OLD.sequence_no), '1');
    END IF;

    -- Insert into audit_events
    INSERT INTO audit_events (
        sequence,
        audit_event_code,
        event_time,
        priority,
        username,
        description
    ) VALUES (
        audit_events_seq.NEXTVAL,
        v_audit_event_code,
        SYSDATE,
        v_priority,
        v_username,
        v_description
    );
END trg_train_instruction_audit;
/


GRANT DELETE,INSERT,SELECT,UPDATE ON train_instruction TO public;
