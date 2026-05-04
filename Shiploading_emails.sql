PROMPT CREATE OR REPLACE PACKAGE shiploadings_emails
CREATE OR REPLACE PACKAGE shiploadings_emails as
  PROCEDURE draft_entered (p_ship_name VARCHAR2,
                           p_visit_number NUMBER,
                           p_parcel_code CHAR);

  FUNCTION validate_parcel_start_loading (p_ship_name VARCHAR2,
                                          p_visit_number NUMBER,
                                          p_parcel_code CHAR)
                                          RETURN VARCHAR ;
  PROCEDURE email_stocksheet_draft;
  PROCEDURE email_ops_daily_rbct_trains;
  PROCEDURE email_sh_daily_rbct_trains;
  PROCEDURE email_Export_import;
  PROCEDURE email_stockdifferences;
  PROCEDURE email_final_draft_survey_pilot (P_ORDER_NUMBER NUMBER);
  PROCEDURE mail_entitlement_over_90_perc;
  PROCEDURE create_spot_ships(p_user_name varchar2);
  PROCEDURE unspot_ship (p_ship_name VARCHAR2, p_visit_number NUMBER );
  PROCEDURE check_entitlement_graph(p_ind_controller VARCHAR2);
  PROCEDURE Send_ScaleTonsDraftAlert (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code VARCHAR2, p_loginid VARCHAR2);
  PROCEDURE request_adjustment_asst(p_date              DATE,
                                    p_ship_name         VARCHAR2,
                                    p_long_ship_name    VARCHAR2,
                                    p_visit_number      NUMBER,
                                    p_parcel_code       CHAR,
                                    p_bypassed          NUMBER,
                                    p_reclaimed         NUMBER,
                                    p_shipped           NUMBER,
                                    p_diff              NUMBER,
                                    p_user              VARCHAR2,
                                    p_result            IN OUT VARCHAR2);

  PROCEDURE shipping_instruction(p_instruction_seq number);

  PROCEDURE surveyor_sampling_and_analysis (p_instruction_seq number);

  PROCEDURE Stowplan_Email (p_ship_name       VARCHAR2,
                            p_visit_number    NUMBER,
                            p_revision_number NUMBER);

  PROCEDURE Stowplan_Accepted_Email(p_ship_name       VARCHAR2,
                                    p_visit_number    NUMBER,
                                    p_revision_number NUMBER);

  PROCEDURE Stowplan_reminder_email;

  PROCEDURE report_scale_deviation( p_batch   NUMBER,
                                    p_user    VARCHAR2,
                                    p_result  IN OUT VARCHAR2);

   PROCEDURE rollover_vessels;

   PROCEDURE check_for_intruction_48_eta;

   PROCEDURE mail_grades_splits(  p_ship_name     VARCHAR2,
                                  p_visit_number  NUMBER,
                                  p_parcel_code   CHAR,
                                  p_result        IN OUT VARCHAR2);

  PROCEDURE parcel_start_loading(p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR);

  PROCEDURE parcel_end_loading(p_batch_number NUMBER);

  FUNCTION grades_per_parcel(p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR) RETURN VARCHAR2;

  PROCEDURE new_planned_parcel(p_parcel_sequence NUMBER);

  PROCEDURE final_invoice(p_sequence NUMBER);

  PROCEDURE send_entitlement_splits (p_instruction_seq NUMBER, p_stage VARCHAR2);

  PROCEDURE send_final_ent_splits_request (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code VARCHAR2);

  PROCEDURE customs_diversion_request (p_instruction_seq NUMBER, p_split_seq NUMBER);

  PROCEDURE controlling_party_application (p_controlling_id NUMBER);

  PROCEDURE update_planned_parcel(p_parcel_sequence NUMBER);

  PROCEDURE substitute_parcel(p_parcel_sequence NUMBER);

  PROCEDURE ETA_Email(p_ship_name VARCHAR2, p_visit_number NUMBER,p_days number);

  PROCEDURE Vessel_Completed_IAA_email (p_ship_name VARCHAR2, p_visit_number NUMBER);

  PROCEDURE SOF_Uploaded_email (p_ship_name VARCHAR2, p_visit_number NUMBER);

  PROCEDURE PilotOBEmail;

  PROCEDURE email_sailing_note(p_ship_name VARCHAR2, p_visit_number NUMBER);

  PROCEDURE email_from_table;

  PROCEDURE port_closure( p_old_start_date  VARCHAR2,
                          p_old_end_date    VARCHAR2,
                          p_start_date      VARCHAR2,
                          p_end_date        VARCHAR2,
                          p_action          VARCHAR2,
                          p_user            VARCHAR2,
                          p_result          IN OUT VARCHAR2);

  PROCEDURE withdrawn_parcel(p_parcel_sequence NUMBER);

  PROCEDURE ceded_parcel(p_parcel_sequence NUMBER);

  PROCEDURE cleared_vessel(p_visit_sequence NUMBER);

  PROCEDURE temp_over_60(p_batch_number NUMBER, p_time_stamp varchar2, p_temperature NUMBER);

  PROCEDURE parcel_ceded_request(p_visit_sequence NUMBER, p_parcel_sequence_from NUMBER, p_parcel_sequence_to NUMBER);

  FUNCTION emails_per_user(p_user_name VARCHAR2,p_email_type varchar2)  RETURN VARCHAR2;

  FUNCTION get_email_for_login_id (p_login_id VARCHAR2) RETURN VARCHAR2;

  PROCEDURE ETA_first_Notice_Receipt_Email(p_ship_name VARCHAR2, p_visit_number NUMBER);

  PROCEDURE ETA_Notice_Revise_Email(p_ship_name VARCHAR2, p_visit_number NUMBER, p_days NUMBER, p_reason VARCHAR2);

  PROCEDURE ETA_Notice_Status_Email(p_ship_name     VARCHAR2,
                                    p_visit_number  NUMBER,
                                    p_days          NUMBER,
                                    p_status        VARCHAR2);

  PROCEDURE email_ETA_list (p_mode VARCHAR2);

  PROCEDURE email(from_name varchar2,
                      to_names varchar2,
                      subject varchar2,
                      message varchar2 default null,
                      html_message varchar2 default null,
                      cc_names varchar2 default null,
                      bcc_names varchar2 default null,
                      filename1 varchar2 default null,
                      filetype1 varchar2 default 'text/plain',
                      filename2 varchar2 default null,
                      filetype2 varchar2 default 'text/plain',
                      filename3 varchar2 default null,
                      filetype3 varchar2 default 'text/plain');

  PROCEDURE email_endpoint_max_per_hour (p_login_id VARCHAR);

  PROCEDURE clearing_vessel_nomination (p_parcel_sequence NUMBER, p_action VARCHAR);

  PROCEDURE pub_sailing_note_recon;

  PROCEDURE blacklist_ship(p_ship_name VARCHAR2);

  PROCEDURE IMO_Compliant_ship(p_ship_name VARCHAR2, p_action VARCHAR2, p_username VARCHAR2);

  PROCEDURE sgs_ship_coa_emails_proc( p_ship_name       VARCHAR2,
                                      p_visit_number    NUMBER,
                                      p_parcel_code     VARCHAR2,
                                      p_status          VARCHAR2,
                                      p_document_code   VARCHAR2,
                                      p_file_standard   VARCHAR2 );

  PROCEDURE sgs_train_coa_emails_proc( p_rbct_train_name           VARCHAR2,
                                       p_rbct_train_creation_date  DATE,
                                       p_doc_type                  VARCHAR2,
                                       p_status                    VARCHAR2  );

  PROCEDURE send_daily_loc_email;

  PROCEDURE sgs_cep_ship_coa_emails_proc( p_ship_name       VARCHAR2,
                                          p_visit_number    NUMBER,
                                          p_parcel_code     VARCHAR2,
                                          p_grade_name      VARCHAR2,
                                          p_status          VARCHAR2,
                                          p_document_code   VARCHAR2,
                                          p_file_standard   VARCHAR2,
                                          p_shareholder     VARCHAR2,
                                          p_cep_name        VARCHAR2 );

  PROCEDURE sp_publish_sof_email( p_ship_name VARCHAR2, p_visit_number NUMBER);

  PROCEDURE sp_g2_status_emailer;

END;
/

PROMPT CREATE OR REPLACE PACKAGE BODY shiploadings_emails
CREATE OR REPLACE PACKAGE BODY shiploadings_emails AS
  PROCEDURE email(  from_name     varchar2,
                    to_names      varchar2,
                    subject       varchar2,
                    message       varchar2 default null,
                    html_message  varchar2 default null,
                    cc_names      varchar2 default null,
                    bcc_names     varchar2 default null,
                    filename1     varchar2 default null,
                    filetype1     varchar2 default 'text/plain',
                    filename2     varchar2 default null,
                    filetype2     varchar2 default 'text/plain',
                    filename3     varchar2 default null,
                    filetype3     varchar2 default 'text/plain')   AS

    v_message   VARCHAR(20000);
    v_sqlerrm   VARCHAR2(2000);
    v_cc_names  VARCHAR(3000);

  BEGIN

    v_cc_names := cc_names ;

    IF html_message IS NOT NULL then
        v_message := html_message||'<br/><div style="font-family: Times New Roman;"><b><i>Note: This is an automated mail, please do not reply</i></b></div>';
    --   tcs.email_files(from_name,to_names,subject,null,v_message,v_cc_names,bcc_names);


        INSERT INTO tcs_email_queue
                  (email_sequence,
                  email_from,
                  email_receipient,
                  subject,
                  message,
                  ind_html_message,
                  email_cc,
                  email_bcc,
                  last_updated,
                  mail_send_flag)
        (SELECT  tcs_email_queue_seq.NEXTVAL,
                  from_name,
                  to_names,
                  subject ,
                  v_message,
                  'HTML',
                  v_cc_names,
                  bcc_names,
                  SYSDATE ,
                  'NO'
                  FROM dual);
    ELSE
       v_message:= message;
       INSERT INTO tcs_email_queue
              (email_sequence,
              email_from,
              email_receipient,
              subject,
              message,
              ind_html_message,
              email_cc,
              email_bcc,
              last_updated,
              mail_send_flag)
    (SELECT  tcs_email_queue_seq.NEXTVAL,
              from_name,
              to_names,
              subject ,
              v_message,
              null,
              v_cc_names,
              bcc_names,
              SYSDATE ,
              'NO'
              FROM dual);

    END IF;


    EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;

    BEGIN
        INSERT INTO syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                      VALUES ('ERR', sysdate, 'shiploadings_emails.email:  insert into tcs_email_queue ('||subject||') - '||v_sqlerrm);
        EXCEPTION WHEN OTHERS THEN NULL;
    END;

END;


PROCEDURE email_sh_daily_rbct_trains  IS

	email_list		VARCHAR(5000);
	v_sqlerrm		VARCHAR(5000);
	v_start_date	VARCHAR(50);
	v_end_date		VARCHAR(50);
	v_cnt			INT;
	email_cc		VARCHAR(100);
	V_CURRENT_HOUR	NUMBER;

CURSOR c_shareholders IS
    SELECT	*
    FROM	RBCT_Users
    WHERE	ACTIVE = 'YES'
    AND		(user_name = parent_user_name or parent_user_name IS NULL)
    ORDER BY user_name;

BEGIN
	SELECT	to_number(To_char(SYSDATE,'HH24'))
	INTO	V_CURRENT_HOUR
	FROM	DUAL;

	IF	V_CURRENT_HOUR > 5 AND V_CURRENT_HOUR < 18	THEN

		SELECT	To_Char(Trunc(SYSDATE -1,'dd') + 18/24,'yyyy/mm/dd hh24:mi'),
				To_Char(Trunc(SYSDATE,'dd') + 6/24,'yyyy/mm/dd hh24:mi')
		INTO	v_start_date,
				v_end_date
		FROM dual;

	ELSE

		SELECT	To_Char(Trunc(SYSDATE,'dd') + 6/24,'yyyy/mm/dd hh24:mi') ,
				To_Char(Trunc(SYSDATE,'dd') + 18/24,'yyyy/mm/dd hh24:mi')
		INTO	v_start_date ,
				v_end_date
		FROM	dual;

	END	IF;

	email_cc := 'ControlClerk@rbct.co.za';


	FOR	c_sh IN c_shareholders LOOP

		SELECT	Count(*)
		INTO	v_cnt
		FROM	rbct_trains
		WHERE	rbct_train_creation_date BETWEEN	To_date(v_start_date,'yyyy/mm/dd hh24:mi')
													AND
													To_date(v_end_date,'yyyy/mm/dd hh24:mi')
		AND		(user_name = c_sh.user_name OR get_parent_sh(user_name) = c_sh.user_name);

		IF	(v_cnt > 0) THEN

			email_list := 'BMunien@rbct.co.za;kerasmus@rbct.co.za;' ||  shiploadings_emails.emails_per_user(c_sh.user_name,'TRAINS_QUERY');

			INSERT
			INTO	report_email	(	reportname,
										username,
										reportparameters,
										renderformat,
										email_list,
										subject,
										message,
										email_from,
										email_list_cc
									)
			VALUES					(	'RBCT_Trains',
										'TCS',
										'p_start`'||v_start_date ||'`~p_end`'|| v_end_date  ||'`~p_user`'|| c_sh.user_name ||'`',
										'TIFF',
										email_list,
										'RBCT Trains created for ' || c_sh.user_name || '  from ' || v_start_date || ' to ' || v_end_date,
										'Good day,<br><br>Below is the list of new RBCT Trains that were created for ' || c_sh.user_name
										||'<br><br>' ||
										'Kind Regards,<br>RBCT Ops Planning Team',
										'No-Reply-Ops@rbct.co.za',
										email_cc
									);

		END	IF;


	END	LOOP;

	email_ops_daily_rbct_trains;

    COMMIT;

Exception
	when	others then
			v_sqlerrm := sqlerrm;
			begin
				insert
				into	syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
				values		('ERR',sysdate,'shiploadings_emails.email_sh_daily_rbct_trains - '||' '||v_sqlerrm);
			Exception
				when	others then
						null;
			end;
END;

PROCEDURE email_ops_daily_rbct_trains  IS

	email_list		VARCHAR(5000);
	v_sqlerrm		VARCHAR(5000);
	v_start_date	VARCHAR(50);
	v_end_date		VARCHAR(50);
	v_cnt			INT;
	email_cc		VARCHAR(100);
	V_CURRENT_HOUR	NUMBER;

	/* CURSOR	c_shareholders IS
			SELECT	*
			FROM	RBCT_Users
			WHERE	ACTIVE = 'YES'
			AND		(user_name = parent_user_name or parent_user_name IS NULL)
			ORDER BY user_name;
	*/

BEGIN

	SELECT	to_number(To_char(SYSDATE,'HH24'))
	INTO 	V_CURRENT_HOUR
	FROM	DUAL;


	IF	V_CURRENT_HOUR > 5 AND V_CURRENT_HOUR < 18	THEN

		SELECT	To_Char(Trunc(SYSDATE -1,'dd') + 18/24,'yyyy/mm/dd hh24:mi') ,
				To_Char(Trunc(SYSDATE,'dd') + 6/24,'yyyy/mm/dd hh24:mi')
		INTO	v_start_date ,
				v_end_date
		FROM	dual;

	ELSE

		SELECT	To_Char(Trunc(SYSDATE,'dd') + 6/24,'yyyy/mm/dd hh24:mi'),
				To_Char(Trunc(SYSDATE,'dd') + 18/24,'yyyy/mm/dd hh24:mi')
		INTO	v_start_date ,
				v_end_date
		FROM	dual;

	END	IF;

    email_cc := 'ControlClerk@rbct.co.za';


	-- FOR c_sh IN c_shareholders LOOP

	/*		SELECT Count(*) INTO v_cnt FROM rbct_trains
			WHERE rbct_train_creation_date BETWEEN To_date(v_start_date,'yyyy/mm/dd hh24:mi') AND To_date(v_end_date,'yyyy/mm/dd hh24:mi')
			AND (user_name = c_sh.user_name OR get_parent_sh(user_name) = c_sh.user_name);

			IF	(v_cnt > 0) THEN
	*/

    --email_list := 'BMunien@rbct.co.za;SMthembu@rbct.co.za;' ||  shiploadings_emails.emails_per_user(c_sh.user_name,'TRAINS_QUERY');
	email_list := 'OPSStocks@rbct.co.za;'; --||  shiploadings_emails.emails_per_user(c_sh.user_name,'TRAINS_QUERY');

	INSERT
	INTO	report_email	(	reportname,
								username,
								reportparameters,
								renderformat,
								email_list,
								subject,
								message,
								email_from,
								email_list_cc
							)
	VALUES					(	'RBCT_Trains',
								'TCS',
								'p_start`'||v_start_date ||'`~p_end`'|| v_end_date  ||'`~p_user`'|| '%' ||'`',
								'TIFF',
								email_list,
								'RBCT Trains created from ' || v_start_date || ' to ' || v_end_date,
								'Good day,<br><br>Below is the list of new RBCT Trains that were created'
								||'<br><br>' ||
								'Kind Regards,<br>RBCT Ops Planning Team',
								'No-Reply-Ops@rbct.co.za',
								email_cc
							);

	-- END IF;


	--END LOOP;

	COMMIT;
Exception
	when	others then
			v_sqlerrm := sqlerrm;
			begin
				insert
				into	syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
				values	('ERR',sysdate,'shiploadings_emails.email_ops_daily_rbct_trains - '||' '||v_sqlerrm);

			Exception
				when	others then
						null;
			end;


END;


PROCEDURE IMO_Compliant_ship(p_ship_name VARCHAR2, p_action VARCHAR2, p_username VARCHAR2) IS

	CURSOR	User (p_visit NUMBER)	IS
		SELECT	distinct USER_NAME
		FROM	PARCELS
		WHERE	SHIP_NAME = p_ship_name
		AND		VISIT_NUMBER = p_visit
		AND		DRAFT_ENTERED_TIME IS NULL
		ORDER BY USER_NAME desc;


v_user_name			VARCHAR2(100);
v_cc				VARCHAR2(100);
v_long_ship_name	VARCHAR2(100);
v_email				VARCHAR2(1000) ;
v_subject			VARCHAR2(200) ;
vmess				VARCHAR2(5000);
v_sqlerrm			VARCHAR2(1000);
v_compliant			VARCHAR2(3);
v_comp_description	VARCHAR2(100);
to_names			VARCHAR2(1000);
v_email_sent		NUMBER;
v_receipiant		VARCHAR2(50);
v_email_type		VARCHAR2(50);
v_visit				NUMBER;
v_agency			VARCHAR2(50);
v_data_missing		VARCHAR2(1) := 'N';
v_user_count		NUMBER;
v_vessel_complete	DATE;
v_msg				VARCHAR2(500);

BEGIN

	v_email := '';
	v_sqlerrm := '';
	to_names := '';
	v_agency := '';

	BEGIN
		SELECT	long_ship_name,
				COMPLIANT,
				COMP_DESCRIPTION
		INTO	v_long_ship_name,
				v_compliant,
				v_comp_description
		FROM	ships
		WHERE	ship_name = p_ship_name;
	Exception
		WHEN	OTHERS	THEN
				v_sqlerrm := 'Ship: '||p_ship_name||' , Action: '||p_action||' , Error: '||sqlerrm;
				begin
					insert
					into	syslog	(	PRIORITY,
										TIME_OF_ERROR,
										MESSAGE
									)
                      values ('ERR', sysdate, 'shiploadings_emails.IMO_Compliant_ship : ' || v_sqlerrm);
				Exception
					when	others	then
							null;
				end;
	END;

	BEGIN
		SELECT  MAX(visit_number)visit_number ,
				vessel_completed_IAA
		INTO	v_visit,
				v_vessel_complete
		FROM    visits
		WHERE   ship_name = p_ship_name
		GROUP BY		vessel_completed_IAA
		order by visit_number desc
		FETCH FIRST ROW ONLY;
	Exception
		WHEN	OTHERS	THEN
				v_data_missing := 'Y';
				v_msg := 'New Visit not created yet';
				v_sqlerrm := 'Ship: '||p_ship_name||' , Action: '||p_action||' , Visit: '||v_visit||' , Error: '||sqlerrm;
				begin
					insert
					into	syslog	(	PRIORITY,
										TIME_OF_ERROR,
										MESSAGE
									)
                      values ('ERR', sysdate, 'shiploadings_emails.IMO_Compliant_ship : ' || v_sqlerrm);
				Exception
					when	others	then
							null;
				end;
	END;

	IF	v_vessel_complete IS NULL AND v_visit IS NOT NULL	THEN


		SELECT	COUNT(*)
		INTO	v_user_count
		FROM	PARCELS
		WHERE	SHIP_NAME = p_ship_name
		AND		VISIT_NUMBER = v_visit
		AND		DRAFT_ENTERED_TIME IS NULL
		AND		USER_NAME IS NOT NULL;

		IF	v_user_count = 0	THEN
			v_data_missing := 'Y';
			v_msg := 'Shareholder name not created yet';

		ELSE

			IF		p_action = 'NOMINATION'	 OR p_action = 'VESSEL_SUB' THEN

				v_email_type := 'SHIPS_NOMS';

			ELSIF	p_action = '14_DAY_NOTICE'	THEN

				v_email_type := 'AGENT_FIRST_NOT_REC';

			END	IF;

		END	IF;

	ELSE
		v_data_missing := 'Y';
		v_msg := 'New Visit not created yet and Shareholder name not created yet';
		v_visit := NULL;

	END	IF;

    SELECT	COUNT(*)
    INTO	v_email_sent
	FROM	AUDIT_EVENTS
	WHERE	AUDIT_EVENT_CODE = 'ISCC'
	AND		DESCRIPTION like 'MV '|| v_long_ship_name||'-'||v_visit||'-'||p_action||'-'||v_data_missing||'-'||v_compliant||'%';

	IF	v_data_missing = 'N'	THEN

		IF	v_email_sent =	0	THEN

			v_subject := 'MV '|| v_long_ship_name ||'-'||v_visit||'-'||p_action|| ': IMO Sulphur Cap Compliance';
			vmess := 'Good day to you, <br/><br/>';


			IF	v_compliant = 'YES'  THEN

				vmess := vmess ||'This is to inform you that the vessel MV '||v_long_ship_name||' has been declared IMO Sulphur Cap Compliant,';
				vmess := vmess ||' with this compliance reason: '||v_comp_description||'<br/><br/>';

				vmess := vmess||'<br/> Regards,<br/>RBCT Ops Planning Team';

			ELSIF	v_compliant = 'NO'  THEN

					vmess := vmess ||' All Ships calling to the Richards Bay Coal Terminal from the 1 January 2020 are required to comply with ';
					vmess := vmess ||q'[International Convention for the Prevention of Pollution from Ships (MARPOL) Annex VI limit of 0.50% by ]';
					vmess := vmess ||q'[ using compliant fuels of 0.50% sulphur or less, unless they are provided with an approved 'equivalent' means of compliance.<br/><br/>]';

					vmess := vmess ||q'[ Acceptance of vessels calling to the Richards Bay Coal Terminal will be on the basis of their compliance to IMO 2020 0.50% Sulphur Cap.<br/><br/>]';

					vmess := vmess||'<br/> Regards,<br/>RBCT Ops Planning Team';

			END IF;

			IF	p_username IS NOT NULL 	THEN
				to_names := emails_per_user(p_username,v_email_type);
				v_email := to_names;

                IF  v_email IS NOT NULL AND v_compliant IS NOT NULL THEN
                    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, NULL, vmess, 'opsplanningnominations@rbct.co.za');
                    --email('No-Reply-Ops@rbct.co.za', v_email, v_subject, NULL, vmess,'SGLupuwana@rbct.co.za');
                END IF;
			ELSE
				FOR	R1 in User(v_visit)	LOOP
					to_names := emails_per_user(R1.USER_NAME,v_email_type);
					v_email := to_names;

                     IF  v_email IS NOT NULL AND v_compliant IS NOT NULL  THEN
                        email('No-Reply-Ops@rbct.co.za', v_email, v_subject, NULL, vmess, 'opsplanningnominations@rbct.co.za');
                        --email('No-Reply-Ops@rbct.co.za', v_email, v_subject, NULL, vmess,'SGLupuwana@rbct.co.za');
                    END IF;
				END	LOOP;
			END	IF;

            IF  v_email IS NOT NULL AND v_compliant IS NOT NULL  THEN
                BEGIN
                    INSERT INTO audit_events
                        (sequence, audit_event_code, event_time, priority, username,  description)
                    VALUES
                        (audit_event_seq.NEXTVAL, 'ISCC', SYSDATE, 'NOTICE', 'TCS',
                        'MV '|| v_long_ship_name || '-' || v_visit ||'-'||p_action||'-'||v_data_missing||'-'||v_compliant|| ': IMO Sulphur Cap Compliance Email sent');
                EXCEPTION
                    WHEN    OTHERS  THEN
                            null;
                END;
            END IF;

		ELSE
           v_sqlerrm := 'Ship: '||p_ship_name||' , Action: '||p_action||', user: '||p_username||' , Emails already sent.';
            begin
				insert
				into	syslog	(	PRIORITY,
									TIME_OF_ERROR,
									MESSAGE
								)
                values ('INFO', sysdate, 'shiploadings_emails.IMO_Compliant_ship : ' || v_sqlerrm);
			Exception
				when	others	then
							null;
            end;

		END	IF;
	ELSIF	v_email_sent =	0	THEN

		v_sqlerrm := 'Ship: '||p_ship_name||' , Action: '||p_action||', user: '||p_username||', Visit: '||v_visit||' , Email not sent, '||v_msg;

		BEGIN
			INSERT INTO audit_events
				(sequence, audit_event_code, event_time, priority, username,  description)
			VALUES
				(audit_event_seq.NEXTVAL, 'ISCC', SYSDATE, 'NOTICE', 'TCS',
				'MV '|| v_long_ship_name || '-' || v_visit ||'-'||p_action||'-'||v_data_missing||'-'||v_compliant|| ': IMO Sulphur Cap Compliance Email not sent, '||v_msg);
		EXCEPTION
				WHEN    OTHERS  THEN
						null;
		END;

		v_subject := 'MV '|| v_long_ship_name ||'-'||v_visit||'-'||p_action|| ': IMO Sulphur Cap Compliance - Missing Data';

		vmess := 'Good day to you, <br/><br/>';
		vmess := vmess ||'This is to inform you that the vessel MV '||v_long_ship_name||' has been declared IMO Sulphur Cap Compliant,';
		vmess := vmess ||' with this compliance reason: '||v_comp_description||'<br/><br/>';

		vmess := vmess ||' The E-mail is not sent since, '||v_msg||'<br/><br/>';

		vmess := vmess||'<br/> Regards,<br/>RBCT Ops Planning Team';

		email('No-Reply-Ops@rbct.co.za', 'OPSPlanningNominations@rbct.co.za', v_subject, NULL, vmess,NULL);

        begin
			insert
			into	syslog	(	PRIORITY,
								TIME_OF_ERROR,
								MESSAGE
							)
            values ('INFO', sysdate, 'shiploadings_emails.IMO_Compliant_ship : ' || v_sqlerrm);
		Exception
				when	others	then
						null;
        end;

	END	IF;

	Exception
		when	others	then
				v_sqlerrm := 'Ship: '||p_ship_name||' , Action: '||p_action||', user: '||p_username||' , Error: '||sqlerrm;
				begin
					insert
					into	syslog	(	PRIORITY,
										TIME_OF_ERROR,
										MESSAGE
									)
                      values ('ERR', sysdate, 'shiploadings_emails.IMO_Compliant_ship : ' || v_sqlerrm);
				Exception
					when	others	then
							null;
    end;

END;

PROCEDURE email_final_draft_survey_pilot (P_ORDER_NUMBER NUMBER)  IS

   v_sqlerrm VARCHAR2(1000);
   v_email   VARCHAR2(1000) ;
   v_cc   VARCHAR2(1000) ;
   v_subject VARCHAR2(100);
   vmess VARCHAR2(2000);
   v_long_ship_name VARCHAR2(100);
   v_agent_name VARCHAR2(200);
   v_ship_name VARCHAR2(100);
   v_visit_number NUMBER;
   v_batch_number NUMBER;
   to_names VARCHAR2(1000);
   v_port_control VARCHAR2(1000);

   cursor AgentEmails IS
       SELECT DISTINCT email
       FROM emails_per_type
       WHERE  email_type = 'AGENT_DOCS' AND ind_active = 'YES' and    user_name IN (
        SELECT  port_agent AS agent
        FROM visits
        WHERE ship_name = v_ship_name AND  visit_number = v_visit_number);



BEGIN

   v_email := '';
   v_sqlerrm := '';
   to_names := '';
   v_cc := 'shippingopsplanning@rbct.co.za; vnaidoo@rbct.co.za';



   SELECT d.batch_number_start INTO v_batch_number
   FROM delays d
   WHERE order_number = P_ORDER_NUMBER;

   SELECT bts.ship_name, bts.visit_number
   INTO v_ship_name, v_visit_number
   FROM batches_to_ship bts
   WHERE bts.batch_number = v_batch_number
   FETCH first ROW ONLY;

   SELECT s.long_ship_name
   INTO  v_long_ship_name
   FROM ships s
   where  s.ship_name = v_ship_name;

   -- Get the Port Agent email address
   --SELECT * FROM visits
   -- AMM1
   FOR v_emails IN AgentEmails LOOP
       to_names := to_names || v_emails.email || ';';
   END LOOP;


   -- Port control
    v_port_control := 'rcbportcontrol@transnet.net; rcb.berthplanner@transnet.net;';

      v_email := to_names || v_port_control;

      v_email := REPLACE( v_email, ';;',';');



    v_subject := 'MV '|| v_long_ship_name||' : Vessel on Trim Draft Check';

    vmess :='';
    vmess := vmess || 'Dear Port Control and Port Agent,<br/><br/><p>';
    vmess := vmess || 'Please be advised that this email serves as a 4hr notice to provisional book pilotage service for the mv ' || v_long_ship_name || '.';
    vmess := vmess || '<br/><br/>Please contact the RBCT Control Tower or the RBCT Ops Planning standby person for further clarity or guidance.</p>';
    vmess := vmess || '<br/><br/>Best Regards,<br/> <i>The RBCT Ops Planning Team</i>';

    email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc,null);

    INSERT INTO audit_events
    (sequence, audit_event_code, event_time, priority, username,
    description)
    VALUES
    (audit_event_seq.NEXTVAL, 'TDCE', SYSDATE, 'NOTICE', 'TCS', v_ship_name || ':' || v_visit_number ||' : Vessel on Trim Draft Check email sent');



            COMMIT;
           Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.email_final_draft_survey_pilot - order:'||To_Char(P_ORDER_NUMBER)||' '||v_sqlerrm);
    Exception when others then null;
    end;


END;



 PROCEDURE email_endpoint_max_per_hour (p_login_id VARCHAR)  is


         CURSOR endpoint_log IS
          SELECT endpoint, time_stamp, parameters, data_size
          FROM sls_endpoint_log
          WHERE login_id = p_login_id
          AND time_Stamp > SYSDATE - 1/24
          ORDER BY time_Stamp DESC
          fetch first 20 rows only;

          v_message   VARCHAR(20000);
          v_sqlerrm    VARCHAR2(2000);
          v_cc_names  VARCHAR(100);

          v_to_names VARCHAR(1000);

          v_subject VARCHAR(200);
          v_cnt NUMBER;



 BEGIN

    v_subject := 'SLS Portal Endpoint: Excessive calls by ' ||  p_login_id;

    SELECT Count(*)
    INTO v_cnt
    FROM tcs_email_queue
    WHERE subject =  v_subject
    AND last_updated > SYSDATE - 2/24;

    IF (v_cnt = 0) THEN  -- Only email once every 2 hours.

      v_message :='';
      v_message := v_message || 'Good Day,<br/><br/>';
      v_message := v_message || 'The system detected that your account ' || p_login_id || ' is making excessive calls to the RBCT Portal Endpoints.  A maximum of 100 calls per hour is allowed. <br/>';
      v_message := v_message || 'To help you troubleshoot, below is a list of the last 20 calls made by your account: <br/>';

      v_message := v_message || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
      v_message := v_message || '<tr><td style="width : 200px;text-align:right"><b>Time Stamp</b></td><td style="width : 200px;text-align:right"><b>End Point</b></td><td style="width : 200px;text-align:right"><b>Parameters</b></td><td style="width : 200px;text-align:right"><b>Data Size(bytes)</b></td></tr>';


      FOR c_endpoint_log IN endpoint_log LOOP
          v_message := v_message || '<tr><td style="text-align:right">' ||To_Char(c_endpoint_log.time_stamp,'yyyy-mm-dd hh24:mi:ss') ||'</td><td style="text-align:right">' ||c_endpoint_log.ENDPOINT || '</td><td style="text-align:right">' || c_endpoint_log.PARAMETERS || ' </td><td style="text-align:right">' || c_endpoint_log.DATA_SIZE || '</td></tr>';
      END LOOP;

      v_message := v_message || '</table><br/>';
      v_message := v_message || '<br/><br/>';
      v_message := v_message || 'Kind Regards,<br/> TCS<br/>';


      SELECT email_address INTO v_to_names
      FROM  user_web_logins
      WHERE login_id = p_login_id;

      v_cc_names := 'tcs@rbct.co.za';

      email('tcs@rbct.co.za' ,
              v_to_names ,
              v_subject,
              NULL,
             v_message ,
              v_cc_names,NULL,NULL,NULL,NULL,NULL,NULL,NULL);


    END IF ;

    Exception when others then
      v_sqlerrm := sqlerrm;
      begin
          insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                        values ('ERR',sysdate,'shiploadings_emails.email_endpoint_max_per_hour: for user ' ||p_login_id || ' err:' ||v_sqlerrm);
          Exception when others then null;
      end;


 END;

  PROCEDURE clearing_vessel_nomination (p_parcel_sequence NUMBER, p_action VARCHAR)
  IS
    v_user_name VARCHAR2(100);
    v_nominated_by VARCHAR2(100);
    v_grade_name VARCHAR2(20);
    v_nominated_tons NUMBER;
    v_nominated_date DATE;
    v_visit_sequence NUMBER;
    v_laycan_from DATE  ;
    v_laycan_to DATE;
    v_eta DATE;
    v_long_ship_name VARCHAR2(100);
    v_ship_name VARCHAR2(100);
    v_email   VARCHAR2(4000) ;
    v_subject  VARCHAR2(200) ;
    vmess VARCHAR2(4000);
    v_sqlerrm VARCHAR2(1000);
    v_nomitated_email VARCHAR2(1000);
    v_deadweight    NUMBER;
    v_IMO   NUMBER;
    v_LOA  NUMBER;
    v_Year_Build  VARCHAR2(4) ;
    v_NOR DATE   ;
    v_bcc VARCHAR2(1000);
    v_ISSUE VARCHAR2(100);
     v_cleared_by  VARCHAR2(100);
     v_cleared_date DATE;
     v_planned NUMBER;
     v_alloc NUMBER;
      v_export  NUMBER;
    v_parent VARCHAR2(100);
    v_spot_count NUMBER;
    v_count NUMBER;
    v_verified VARCHAR2(3);
    v_blacklist VARCHAR2(3);

    v_totalPlannedVisitTons NUMBER;

    v_can_auto_clear VARCHAR2(3);
    v_check VARCHAR2(3);
    v_reason VARCHAR2(500);
    v_blacklist_date DATE;
    v_blacklist_reason VARCHAR2(100);
    v_substituted_date DATE;

     v_clear_cnt NUMBER;


BEGIN

  v_can_auto_clear := 'YES';

    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence,
            substituted_date
    INTO    v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence,
            v_substituted_date
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  Nvl(long_ship_name,'[T.B.A.]') AS long_ship_name,
            laycan_from,
            laycan_to,
            eta,
            dead_weight,
            v.imo,
            length_oa,
            To_Char(built,'yyyy'),
            notice_received_date,
            type_description  ,
            Nvl(cleared_by,''),
            cleared_date,
            Nvl(s.verified, 'NO'),
            nvl(s.blacklist, 'NO'),
            blacklist_date,
            blacklist_reason,
            s.ship_name
     into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta,
            v_deadweight,
            v_IMO,
            v_LOA,
            v_Year_Build,
            v_NOR ,
            v_ISSUE,
            v_cleared_by,
            v_cleared_date,
            v_verified,
            v_blacklist,
            v_blacklist_date,
            v_blacklist_reason,
            v_ship_name
         FROM planned_visits v left OUTER join ships s ON   v.ship_name = s.ship_name
          left OUTER JOIN nor_issue_types on  nor_issue = type_code
              WHERE v.visit_sequence = v_visit_sequence;


      SELECT Sum (nominated_tons)  INTO v_totalPlannedVisitTons
      FROM planned_parcels
      WHERE visit_sequence = v_visit_sequence
      AND withdrawn_date IS null ;

      vmess := '<p>Good Day,<br/><br/>';

    IF (p_action = 'NEW') THEN
          vmess := vmess || 'A new ';
    ELSIF (p_action = 'UPDATED') THEN
          vmess := vmess || 'An updated ';
    END IF;

     vmess := vmess || 'Auto Clearing of Vessel Nomination: ' || v_long_ship_name|| '<br/></p>';

    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Vessel :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated by :</td><td>'||v_nominated_by|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'|| To_Char(v_nominated_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_Grade_name|| '</td></tr>';
    vmess := vmess || '</table><br/><br/>';

    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="3" style="background-color:lightgrey"><b>Auto Clearing Checklist:</b></td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Check</b></td><td style="width : 50px;text-align:right"><b>Pass</b></td><td style="width : 250px;text-align:right"><b>Detail</b></td>';

    -- 1. The shareholder will capture the nomination 14 days prior to vessel arrival
    v_check := 'YES';
    v_reason := '';
    IF (Trunc(v_eta,'d') - Trunc(SYSDATE,'d')) < 14 THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     IF ( Round((v_eta - SYSDATE)) > 0) THEN
        v_reason := 'Vessel nominated ' || Round((Trunc(v_eta,'d') - Trunc(SYSDATE,'d'))) || ' days before ETA.';
     ELSE
        v_reason := 'Vessel nominated after ETA.';
     END IF;
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">Nomination captured 14 days before ETA</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || ' ">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

     -- 2. The vessel is not blacklisted
    v_check := 'YES';
    v_reason := '';
    IF (v_blacklist = 'YES') THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     v_reason := 'Vessel blacklisted on  ' || To_Char (v_blacklist_date, 'yyyy-mm-dd') || ' for reason: ' || v_blacklist_reason;
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">Vessel not blacklisted</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

    -- 3. Check that the vessel details are correct.  E.g. ship is verified
    v_check := 'YES';
    v_reason := '';
    IF (v_verified = 'NO') THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     v_reason := 'Vessel not verified.  Confirm the details on <a href="http://tcsapp01:8001/OPSPlanning/WinShips?shipName=' ||REPLACE(v_ship_name,' ','%20') || '" target="_blank">the portal</a>';

    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">Vessel data verified</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

     -- 4. Check that the laycan dates = 10 days
    v_check := 'YES';
    v_reason := '';
    IF (Round(( Trunc(v_laycan_to, 'dd') + .99999) - v_laycan_from) <> 10 ) THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     v_reason := 'Laycan to - and from not 10 days, but ' || Round(( Trunc(v_laycan_to, 'dd') + .99999) - v_laycan_from);
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">10 day Laycan</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

    -- 5. Check min parcel size = 25 000
    v_check := 'YES';
     v_reason := 'Shareholder nominated ' || v_nominated_tons || ' tons';

    IF (v_nominated_tons < 25000 ) THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     v_reason := 'Shareholder only nominated ' || v_nominated_tons || ' tons';
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">Minimum parcel size of 25000</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

    -- 6.  Deadweight not exceeded
    v_check := 'YES';
    v_reason := 'Total nominated tons is ' || v_totalPlannedVisitTons || ' and deadweight is ' ||v_deadweight ;
    IF (v_totalPlannedVisitTons > v_deadweight) THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
     v_reason := 'Deadweight exceeded.  Total nominated tons is  ' || v_totalPlannedVisitTons || ' and deadweight is ' ||v_deadweight ;
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">Total visit tons not exceeding deadweight</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';

    -- 7. NOR rule must be at least 14 days from nomincation to Laycan From
    v_check := 'YES';

    IF ( Trunc(v_laycan_from,'dd') - Trunc(v_nominated_date,'dd') < 14 ) THEN
      v_reason := 'NOR issue: ' || To_Char( Trunc(v_laycan_from,'dd') - Trunc(v_nominated_date,'dd')) || ' days to Laycan' ;
      v_check := 'NO';
      v_can_auto_clear := 'NO';
    ELSE
      v_reason := To_Char( Trunc(v_laycan_from,'dd') - Trunc(v_nominated_date,'dd')) || ' days from Nomincation to Laycan';
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">NOR Rule</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';



     -- 8. 5 Day Sub Rule
    v_check := 'YES';

    IF ( v_substituted_date IS NULL) THEN
      v_reason := 'Planned parcel not substituted';
    ELSE
      v_reason := 'Parcel substitituted ' || to_char(Trunc (v_laycan_from,'dd')  - Trunc(v_substituted_date, 'dd')) || ' days before Laycan';
    END IF;


    IF (Trunc (v_laycan_from,'dd')  - Trunc(v_substituted_date, 'dd') <= 5) THEN
     v_check := 'NO';
     v_can_auto_clear := 'NO';
    END IF;

    vmess := vmess || '<tr><td style="width : 200px;text-align:right">5 Day Sub Rule</td><td style="width : 50px;text-align:right; ' || CASE v_check WHEN 'YES' THEN 'background-color:green;' ELSE 'background-color:red;' END || '">' || v_check || '</td><td style="width : 250px;text-align:right">' || v_reason || '</td>';


    -- End of Rules check

    vmess := vmess || '</table><br/><br/>';

    IF (v_can_auto_clear = 'YES') THEN
     -- vmess := vmess || '<b>The system recommends that you auto clear the nomination</b><br/><br/>';
      vmess := vmess || '<b>The system has auto-cleared the nomination. </b><br/><br/>';

      -- Do auto clear:

      SELECT Count(*) INTO v_clear_cnt
      FROM planned_visits
      WHERE visit_sequence = v_visit_sequence
      AND cleared_date IS NULL;


      IF (v_clear_cnt > 0) THEN

        UPDATE planned_visits
        SET CLEARED_BY = 'TCS Auto', CLEARED_DATE = Trunc(SYSDATE, 'dd')
        WHERE visit_sequence = v_visit_sequence;

        INSERT INTO planned_visits_log (event_time, visit_sequence_from, event_by, description)
        VALUES (SYSDATE, v_visit_sequence, 'TCS Auto', 'Cleared Vessel : ' || To_Char (SYSDATE, 'YYYY-MM-DD'));
      END IF;

    ELSE
      vmess := vmess || '<b>The system recommends that you DO NOT auto clear the nomination</b><br/><br/>';
    END IF;


    vmess := vmess || '<p>For the nomination detail on the SLS: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    v_subject := 'MV '||v_long_ship_name|| ' : '||InitCap(p_action) || ' Parcel Nomination Clearing Message '  ;
    v_email :=     'bmunien@rbct.co.za; v.naidoo@rbct.co.za;pmakhathini@rbct.co.za;znxumalo@rbct.co.za;';
    v_bcc := NULL;

    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_bcc, null);


   Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.clearing_vessel_nomination Error for action: ' || p_action || '  parcel seq - ' || p_parcel_sequence || ' ERR: '||v_sqlerrm);
        Exception when others then null;
    end;


END;


PROCEDURE email_stocksheet_draft  IS
    email_list VARCHAR(5000);
    v_sqlerrm   VARCHAR(5000);
    v_date DATE;
    v_weekend_holiday  VARCHAR(3);

BEGIN
           SELECT  is_day_weekend_public_holiday(SYSDATE-1)
           INTO v_weekend_holiday
           FROM dual;

           IF v_weekend_holiday = 'YES' THEN
              v_date := Trunc(SYSDATE) - 3 +6/24;
           ELSE
              v_date := Trunc(SYSDATE) - 1 +6/24;
           END IF;
             email_list := 'v.naidoo@rbct.co.za';
             --email_list := 'hwalters@rbct.co.za';

           INSERT INTO  report_email
           ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from,
           email_list_cc)
          VALUES(
          'Draft_Entered_Time',
          'TCS',
          'P_START_DATE`'||To_Char(v_date,'yyyy/mm/dd hh24:mi')||'`~P_END_DATE`'||To_Char(SYSDATE,'yyyy/mm/dd hh24:mi')||'`',
          'TIFF',
          email_list,
           'Draft entered time as on ' || To_Char (sysdate,'yyyy/mm/dd hh24:mi'),

          'Good day,<br><br>Herewith is the drafts entered.'
          ||'<br><br>' ||
          'Kind Regards,<br>RBCT Ops Planning Team'
            ,
          'No-Reply-Ops@rbct.co.za', NULL )
          ;

            COMMIT;
           Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.email_stocksheet_draft - '||' '||v_sqlerrm);
    Exception when others then null;
    end;

END;


PROCEDURE email_stockdifferences  IS
    email_list            VARCHAR(5000);
    v_sqlerrm             VARCHAR(5000);
    v_date                DATE;
    v_weekend_holiday     VARCHAR(3);

BEGIN
       /*    SELECT  is_day_weekend_public_holiday(SYSDATE-1)
           INTO v_weekend_holiday
           FROM dual;

           IF v_weekend_holiday = 'YES' THEN
              v_date := Trunc(SYSDATE) - 3 +6/24;
           ELSE
              v_date := Trunc(SYSDATE) - 1 +6/24;
           END IF;     */
             email_list := 'hwalters@rbct.co.za';
             email_list := 'tcs@rbct.co.za; kerasmus@rbct.co.za';

           INSERT INTO  report_email
           ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from,
           email_list_cc)
          VALUES(
          'stockpile_exception_report',
          'TCS',
          'P_DATE`'||To_Char (Trunc(SYSDATE),'yyyy/mm/dd hh24:mi')||'`',
          'TIFF',
          email_list,
           'Possible stock differences for ' || To_Char (Trunc(SYSDATE)+6/24,'yyyy/mm/dd hh24:mi'),

          'Good day,<br><br>Herewith is possible stock differences.  Please investigate'
          ||'<br><br>' ||
          'Kind Regards,<br>RBCT TCS Team'
            ,
          'tcs@rbct.co.za', NULL )
          ;

          COMMIT;

    EXCEPTION WHEN OTHERS THEN
      v_sqlerrm := sqlerrm;

      BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', sysdate, 'shiploadings_emails.email_stockdifferences - '||' '||v_sqlerrm);
      EXCEPTION WHEN OTHERS THEN NULL;
      END;

END;


PROCEDURE email_Export_import  IS
email_list VARCHAR(5000);
v_sqlerrm   VARCHAR(5000);

BEGIN
           email_list := shiploadings_emails.emails_per_user('RBCT', 'MTD_IMP_EXP');
          -- email_list := ' BMunien@rbct.co.za; hwalters@rbct.co.za';
           INSERT INTO  report_email
           ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from,
           email_list_cc)
          VALUES(
          'Mtd_Import_Export',
          'TCS',
          'P_DATE`'||To_Char(SYSDATE-1,'yyyymm') ,
          'TIFF',
          email_list,
           'MTD Imports-Exports as on ' || To_Char (sysdate,'dd MON yyyy'),

          'Good day,<br><br>Herewith is the MTD imports and exports.'
          ||'<br><br>' ||
          'Kind Regards,<br>RBCT Ops Planning Team'
            ,
          'No-Reply-Ops@rbct.co.za', NULL )
          ;

            COMMIT;
           Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.email_Export_import - '||' '||v_sqlerrm);
    Exception when others then null;
    end;


END;

 PROCEDURE email_ETA_list (p_mode VARCHAR2)
  -- This procedure is used to send an email to various stakeholders with the ETA list.
  -- the p_mode could be 'internal' or 'external'
  -- for internal, the Eta_List_Int report gets emailed as a pdf attachement to RBCT users.
  -- for external, the link to the User Portal is emailed out to the shareholders and agents.
  --      They can then view the report on the portal
  --  The  3rd Parties and Port Control get the external PDF.
  -- The configuration for the email addresses are done from the Daily Ship Planning OPC form.  Under Publish / Configure
  --        Internal = RBCT Internal   and External = Shareholders, Agents, 3rd Parties, Port Control
  AS
     to_names VARCHAR2(3500);
     v_sqlerrm    VARCHAR2(2000);
     v_recipients VARCHAR2(2500);


  BEGIN
        IF (p_mode = 'external') THEN

        -- email to Shareholders and Agents.  They receive an email with the link to the portal

        to_names := shiploadings_emails.emails_per_user('RBCT', 'ETA_ext_link');

          /*
          email('No-Reply-Ops@rbct.co.za' ,
              to_names ,
              'RBCT ETA List for ' || To_Char (sysdate,'dd.mm.yyyy'),
              NULL,
              'Good day all,<br><br>The latest version of the ETA list is now available on the RBCT User Portal.<br>' ||
              'Click here: <a href="https://info.rbct.co.za">https://info.rbct.co.za</a><br>' ||
            '<br><br>Thank you. <br><br>Kind Regards,<br><br>Operations Planning Team<br>'||
                'For and on behalf of: Richards Bay Coal Terminal (Proprietary) Limited<br>' ,
              'OPSPlanningInstructions@rbct.co.za;',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
           */

           email('No-Reply-Ops@rbct.co.za',
                  to_names,
                  'RBCT ETA List for '||to_char(sysdate, 'dd.mm.yyyy'),
                  NULL,
                  '<div style="font-family: Lucida Sans Unicode, Lucida Grande, sans-serif; font-size: 11pt;">'||
                  'Good day all,<br/><br/>The latest version of the <b>ETA list</b> is now available on the <b>RBCT User Portal.</b><br/><br/>'||
                  'You may click here: <a href="https://info.rbct.co.za">RBCT SLS</a> to access your dashboard.<br/><br/>Thank you.<br/><br/>'||
                  'Kind Regards,<br/><br/><span style="color: blue; font-weight: bold;">Valencia Naidoo</span><br/><span style="font-weight: bold;">Shipping Controller</span>'||
                  '<br/>For and on behalf of: <br/><span style="font-weight: bold;">Richards Bay Coal Terminal (Proprietary) Limited</span></div>',
                  'OPSPlanningInstructions@rbct.co.za;', NULL, NULL, NULL, NULL, NULL, NULL, NULL);


         -- email to 3rd Party and Port Control.  They receive the PDF

         to_names := shiploadings_emails.emails_per_user('RBCT', 'ETA_ext_pdf');

         INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from,
           email_list_cc)
         SELECT
           'Eta_List_Ext',
           'TCS',
           'P_PRIORITY`FALSE' ,
           'PDF',
           to_names,
           'ETA List for '||to_char(SYSDATE, 'dd.mm.yyyy'),
           '<div style="font-family: Lucida Sans Unicode, Lucida Grande, sans-serif; font-size: 11pt;">'||
           'Good day all,<br/><br/>Herewith an <b>ETA list for '||to_char(SYSDATE, 'dd.mm.yyyy')||';</b> for your guidance.<br/><br/>'||
           --'Thank you. <br><br>Kind Regards,<br><br>Operations Planning Team<br>'||
           'Thank you.<br/><br/>Kind Regards,<br/><br/><span style="color: blue; font-weight: bold;">Valencia Naidoo</span><br/>'||
           '<span style="font-weight: bold;">Shipping Controller</span><br/>'||
           'For and on behalf of: <br/><span style="font-weight: bold;">Richards Bay Coal Terminal (Proprietary) Limited</span></div>',
           'No-Reply-Ops@rbct.co.za',
           'opsplanningInstructions@rbct.co.za;'
         FROM dual;


          v_recipients :=  emails_per_user('RBCT','ANCHORAGE_REPORT');

          INSERT INTO  report_email
          ( reportname,
            username,
            reportparameters,
            renderformat,
            email_list,
            subject,
            message,
            email_from,
            email_list_cc)
          VALUES
          ( 'Anchorage_Report',
            'System',
            null,
            'PDF',
            v_recipients,
            'Anchorage Report - '||To_Char(sysdate,'dd.mm.yyyy'),
            'Good day, <br><br>Please find the attached Anchorage report; for your guidance.'||'<br><br>Kind Regards,<br>RBCT<br>',
            'No-Reply-Ops@rbct.co.za',
            'bmhlongo@rbct.co.za; tnethononda@rbct.co.za; v.naidoo@rbct.co.za; bmunien@rbct.co.za; pmakhatini@rbct.co.za;');

        END IF;

        IF (p_mode = 'internal') THEN  -- send internal ETA List as PDF to RBCT internal

          to_names := shiploadings_emails.emails_per_user('RBCT', 'ETA_int_pdf');

          INSERT INTO  report_email
          ( reportname,
            username,
            reportparameters,
            renderformat,
            email_list,
            subject,
            message,
            email_from, email_list_cc)
          SELECT
          'Eta_List_Int',
          'TCS',
          'P_SORT_WEEK`N', 'PDF', to_names,
          'Internal ETA List for ' ||to_char(SYSDATE, 'dd.mm.yyyy'),
          '<div style="font-family: Lucida Sans Unicode, Lucida Grande, sans-serif; font-size: 11pt;">'||
          'Good day all,<br/><br/>Herewith an <b>ETA list for '||to_char(SYSDATE, 'dd.mm.yyyy')||';</b> for your guidance.<br/><br/>'||
          --'Thank you. <br><br>Kind Regards,<br><br>Operations Planning Team<br>'||
          'Thank you.<br/><br/>'||
          'Kind Regards,<br/><br/><span style="color: blue; font-weight: bold;">Valencia Naidoo</span><br/><span style="font-weight: bold;">Shipping Controller</span><br/>'||
          'For and on behalf of:<br/><span style="font-weight: bold;">Richards Bay Coal Terminal (Proprietary) Limited</span></div>',
          'No-Reply-Ops@rbct.co.za', 'OPSPlanningInstructions@rbct.co.za;'
           FROM dual;

          /*    As per Val's instruction, Sam moved this to External ETA
          INSERT INTO  report_email  ( reportname,  username,  reportparameters,  renderformat, email_list, subject, message, email_from, email_list_cc)
          VALUES ('Anchorage_Report', 'System', null,'PDF',
            'Nompumelelo.Mkhize2@transnet.net;Precious.Dube@transnet.net;Gugu.Dube2@transnet.net;Xolani.Selwane@transnet.net;Fortunate.Mkhwanazi@transnet.net;Christina.Reddy@transnet.net', 'Anchorage Report - '||To_Char(sysdate,'dd.mm.yyyy'),
            'Good day, <br><br>Please find the attached Anchorage report; for your guidance.'||'<br><br>Kind Regards,<br>RBCT<br>', 'No-Reply-Ops@rbct.co.za',
            'BMhlongo@rbct.co.za;TNethononda@rbct.co.za;V.Naidoo@rbct.co.za;BMunien@rbct.co.za;LGrobler@rbct.co.za');
          */

        END IF;

        COMMIT;

     EXCEPTION WHEN OTHERS THEN
        V_SQLERRM := SQLERRM;

      BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', sysdate, 'shiploadings_emails.email_ETA_list - ' || p_mode || ' - '||' '||v_sqlerrm);
      EXCEPTION WHEN OTHERS THEN NULL;
    END;

  END;


PROCEDURE Vessel_Completed_IAA_email (p_ship_name VARCHAR2, p_visit_number NUMBER)
IS
   v_sqlerrm VARCHAR2(1000);
   v_email   VARCHAR2(2000) ;
   v_cc   VARCHAR2(1000) ;
   v_subject VARCHAR2(100);
    vmess VARCHAR2(2000);

   v_agentEmail   VARCHAR2(1000) ;
   v_long_ship_name VARCHAR2(100);

   v_VCIAA_Date VARCHAR2(16);
   v_username VARCHAR2(256);



        CURSOR agents_email IS
          SELECT DISTINCT email
          FROM emails_per_type
          WHERE  ind_active = 'YES' and    user_name IN (
            SELECT  port_agent AS agent
            FROM visits
            WHERE ship_name = p_ship_name AND  visit_number = p_visit_number
            UNION
            SELECT   charters_agent AS agent
            FROM visits
            WHERE ship_name = p_ship_name AND  visit_number = p_visit_number);

        CURSOR users_for_visit IS
           SELECT DISTINCT user_name
           FROM parcels
            WHERE ship_name = p_ship_name AND  visit_number = p_visit_number;


BEGIN
   v_sqlerrm := '';
   v_cc := 'vnaidoo@rbct.co.za';

    v_email := shiploadings_emails.emails_per_user('RBCT','SPLAN_SHIFTMAN');
    v_email := v_email || 'shippingopsplanning@rbct.co.za;rcbportcontrol@transnet.net;rcbberthplanner@transnet.net;Xolani.Selwane@transnet.net;';

   FOR c_agentEmail IN agents_email LOOP
          v_agentEmail := v_agentEmail || c_agentEmail.email || ';';
   END LOOP;

   v_email := REPLACE(v_email || ';' || v_agentEmail, ';;',';');


   SELECT long_ship_name
   INTO v_long_ship_name
   FROM ships
   WHERE ship_name = p_ship_name;


   SELECT To_Char(vessel_completed_iaa, 'yyyy-mm-dd hh24:mi')
   INTO v_VCIAA_Date
   FROM visits
    WHERE ship_name = p_ship_name AND  visit_number = p_visit_number;

    v_subject := 'MV '|| v_long_ship_name||' : Vessel Completed In All Aspects'  ;

    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>MV ' || v_long_ship_name || ' has completed loading in all aspects at ' || v_VCIAA_Date || '.<br/>';
    vmess := vmess || 'Kindly arrange Marine Services to sail the vessel within an hour.<br/><br/>';
    vmess := vmess || 'Port Agent to confirm same via IPMS and telephone.</p>';
    vmess := vmess || '<br/><br/>Kind Regards,<br/> <i>The RBCT Ops Planning Team</i>';

    email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc,null);


      -- email to shareholders

      v_email :=  'shippingopsplanning@rbct.co.za;';

        FOR c_USER IN users_for_visit LOOP
          v_email := v_email || emails_per_user(c_USER.user_name, 'SHIPS_NOMS');
        END LOOP;

      v_subject := 'MV '|| v_long_ship_name|| ' : Vessel Completed In All Aspects' ;

    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>MV ' || v_long_ship_name || ' has completed loading in all aspects at ' || v_VCIAA_Date || '.<br/>';
    vmess := vmess || '<br/>Sailing details summary to follow soon.<br/>';
    vmess := vmess || '<br/><br/>Kind Regards,<br/> <i>The RBCT Ops Planning Team</i><br/><br/>';


    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_cc, null);


   Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.Vessel_Completed_IAA_email Error for '|| p_ship_name || ':' || p_visit_number || '  ' ||v_sqlerrm);
        Exception when others then null;
    end;

END;

PROCEDURE SOF_Uploaded_email (p_ship_name VARCHAR2, p_visit_number NUMBER)
IS
   v_sqlerrm              VARCHAR2(1000);
   v_email                VARCHAR2(1000);
   v_cc                   VARCHAR2(1000);
   v_subject              VARCHAR2(100);
   v_mess                 VARCHAR2(2000);
   v_long_ship_name       VARCHAR2(100);
   v_agent_name           VARCHAR2(100);
   v_agent_email          VARCHAR2(100);
   v_charters_agent       VARCHAR2(100);

BEGIN
    --v_email := 'lbok@rbct.co.za; nzuma@rbct.co.za; angidi@rbct.co.za;';
    --v_cc    := 'bmhlongo@rbct.co.za; samsonjl@rbct.co.za;';

    --SELECT long_ship_name
    --   INTO v_long_ship_name
    --FROM ships
    --WHERE ship_name = p_ship_name;

    SELECT  get_long_ship_name(ship_name), charters_agent
       INTO v_long_ship_name, v_charters_agent
    FROM visits
    WHERE ship_name = p_ship_name AND visit_number = p_visit_number;


    SELECT
       (first_name||' '||last_name) fullName, lower(email_address)
       INTO  v_agent_name, v_agent_email
    FROM user_web_logins
    WHERE login_id = ( SELECT uploaded_by FROM agent_docs_per_visit
                       WHERE ship_name  = p_ship_name AND visit_number = p_visit_number
                       AND revision_num = ( SELECT Max(revision_num) FROM agent_docs_per_visit
                                            WHERE ship_name = p_ship_name  AND visit_number = p_visit_number )
                     );

    v_email := 'lbok@rbct.co.za; nzuma@rbct.co.za; angidi@rbct.co.za; sngcobo@rbct.co.za; zsibiya@rbct.co.za;';
    v_cc    := 'bmhlongo@rbct.co.za; samsonjl@rbct.co.za;';


    v_subject := 'MV '||v_long_ship_name||': Statement of Facts uploaded';

    /*
    vmess := '';
    vmess := vmess || 'Good Day,<br/><br/><p>' || v_agent_name || ' has uploaded statement of facts for ship MV ' || v_long_ship_name || '.<br/>';
    vmess := vmess || '<p><b>To view-> Click on: <a href="http://tcsapp01:8001/OPSPlanning/MaintainVisits?SHIP_NAME='||p_ship_name||Chr(38)||'ACTIVE=NO">Maintain Visits</a></b></p>';
    vmess := vmess || '<br/><br/>Kind Regards,<br/> <i>The RBCT Ops Planning Team</i>';
    */

    v_mess     := '';
    v_mess     := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
    v_mess     := v_mess||'<p>Good day,</p>';
    v_mess     := v_mess||'<p>Please note, '||v_agent_name||' <b>('||upper(v_charters_agent)||')</b> has uploaded the statement of facts for <b>MV '||v_long_ship_name||'</b>.</p>';
    v_mess     := v_mess||'<p>You may follow the link below to view and/or download SOF excel document: </p>';
    v_mess     := v_mess||'<p><a href="http://tcsapp01:8001/OPSPlanning/MaintainVisits?SHIP_NAME='||p_ship_name||Chr(38)||'ACTIVE=NO">Click '||Chr(38)||'rArr; Maintain Visits</a></p>';
    v_mess     := v_mess||'<p>Kind Regards<br />';
    v_mess     := v_mess||'<strong>RBCT TCS team</strong></p>';
    v_mess     := v_mess||'</div>';


    email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc), null);

    EXCEPTION  WHEN OTHERS THEN
      v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        VALUES ('ERR', sysdate, 'shiploadings_emails.SOF_Uploaded_email Error for '||p_ship_name||':'||p_visit_number||'  '||v_sqlerrm);
        EXCEPTION WHEN OTHERS THEN NULL;
    END;
END;

PROCEDURE PilotOBEmail
IS
    v_sqlerrm         VARCHAR2(1000);
    v_email           VARCHAR2(1000);
    v_cc              VARCHAR2(1000);
    v_subject         VARCHAR2(100);
    vmess             VARCHAR2(4000);
    v_long_ship_name  VARCHAR2(100);
    v_agent_name      VARCHAR2(200);


BEGIN
   v_email := 'bmhlongo@rbct.co.za; bmunien@rbct.co.za; v.naidoo@rbct.co.za; pmakhathini@rbct.co.za; ZNxumalo@rbct.co.za;';
   v_subject := 'Pilot on board Timestamps for the last 24Hrs' ;
   --v_email := 'nreddy@rbct.co.za';
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p> Please find a list of vessels that have completed loading in the last 24 hours below.<br/>';

    INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from
           )
         VALUES  ('24hourShipped',
         'system',
         'P_SHIP`%`',
         'TIFF',
         lower(v_email),
         v_subject,
         vmess,
         'No-Reply-Ops@rbct.co.za');
        COMMIT;

   Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.PilotOBEmail Error ' ||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE email_sailing_note(p_ship_name VARCHAR2, p_visit_number NUMBER)
IS
    v_sqlerrm          VARCHAR2(1000);
    email_list         VARCHAR2(1000);
    v_email            VARCHAR2(1000);
    v_cc               VARCHAR2(1000);
    v_subject          VARCHAR2(100);
    vmess              VARCHAR2(2000);
    v_long_ship_name   VARCHAR2(100);
    v_agent_name       VARCHAR2(200);
    v_flag             VARCHAR2(10);
    v_first_layday     DATE;
    v_last_layday      DATE;


    CURSOR c_users IS
      SELECT DISTINCT user_name
      FROM parcels
      WHERE ship_name  = p_ship_name
      AND visit_number = p_visit_number;

BEGIN
    email_list := 'shippingopsplanning@rbct.co.za; ';
    v_flag     := 'false';

    SELECT long_ship_name
    INTO v_long_ship_name
    FROM ships
    WHERE ship_name = p_ship_name;

    SELECT first_layday, last_layday
    INTO v_first_layday, v_last_layday
    FROM visits
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number;

    UPDATE shipping_instruction_master
    SET ind_sailing_pub   = 'YES'
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number;

    COMMIT;

    FOR c_USER IN c_users LOOP
      email_list := email_list||emails_per_user(c_USER.user_name, 'AGENT_DOCS');
    END LOOP;

    v_email := email_list;
    --v_email := 'hwalters@rbct.co.za';
    v_subject := 'MV '||v_long_ship_name||' : Sailing Details';

    vmess := '';
    /*
    vmess := vmess||'Good Day,<br/><br/><p>  MV '||v_long_ship_name||' - Sailing Details is available.<br/></p>';
    vmess := vmess||'<p><b>To view-> Click on: <a href="https://info.rbct.co.za/Ships/VesselVisitDetails?SHIP_NAME='||p_ship_name||Chr(38)||'FROM='|| To_Char(v_first_layday, 'YYYY-MM-DD')||Chr(38) ||'TO='|| To_Char(v_last_layday, 'YYYY-MM-DD')||'">Sailing Details</a></b></p>';
    vmess := vmess||'<br/><br/>Regards,<br/> <i>RBCT Ops Planning Team</i>';
    */

    vmess := vmess||'<div style="font-family: Verdana; font-size: 10pt;">';
    vmess := vmess||'<p>Good day,</p><p>MV '||v_long_ship_name||' - Sailing Details is now available as attached pdf.</p>';
    vmess := vmess||'<p>To view and/or download <b>Sailing details</b> for your ship, please click ';
    vmess := vmess||Chr(38)||'rArr; <a href="https://info.rbct.co.za/shareholders/index">RBCT Shareholder dashboard</a></p>';
    vmess := vmess||'<p>Regards,<br/><strong>RBCT Ops Planning Team</strong></p>';
    vmess := vmess||'</div>';

    --email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, vmess, v_cc, null);
    INSERT INTO report_email (
        reportname,
        username,
        reportparameters,
        renderformat,
        email_list,
        subject,
        message,
        email_from,
        email_list_cc )
      VALUES (
        'Sailing_Details',
        'system',
         'P_SHIP_NAME`'||p_ship_name||'`~P_VISIT_NUMBER`'||to_char(p_visit_number)||'`',
        'PDF',
        email_list,
         v_subject,
        vmess,
        'tcs@rbct.co.za',
        v_cc
      );


      COMMIT;

      INSERT INTO syslog VALUES ('DEBUG', SYSDATE, 'sailing details procedure ran successfully for ship '||p_ship_name ||' visit '||to_char(p_visit_number)||', and an email with attachment was sent.');

    EXCEPTION WHEN OTHERS THEN
      v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
        VALUES ('ERR', SYSDATE, 'shiploadings_emails.email_sailing_note Error for '|| p_ship_name || ':' || p_visit_number || '  ' ||v_sqlerrm);
        EXCEPTION WHEN OTHERS THEN NULL;
    END;
END;


 PROCEDURE Send_ScaleTonsDraftAlert (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code VARCHAR2, p_loginid VARCHAR2)
 IS
  v_sqlerrm VARCHAR2(1000);
  v_draft_weight NUMBER;
  v_tonnage NUMBER;
  v_email   VARCHAR2(1000) ;
  v_cc   VARCHAR2(1000) ;
  v_subject  VARCHAR2(200) ;
  vmess VARCHAR2(2000);
  v_long_ship_name VARCHAR2(100);
  v_scale_tons NUMBER;
  v_work_date DATE;
  v_berth VARCHAR(10);
  v_shiploaders VARCHAR(50);

  CURSOR c_shiploaders IS
    SELECT DISTINCT get_dest_equipment(batch_number) AS shiploader
    FROM   batches_to_ship
   WHERE batch_type = 'SHI' AND ship_name = p_ship_name AND visit_number = p_visit_number AND parcel_code = p_parcel_code
   ORDER BY 1;


 BEGIN

    SELECT Nvl(draft_weight,0) INTO v_draft_weight
    FROM parcels
    WHERE ship_name = p_ship_name AND visit_number  =p_visit_number AND parcel_code = p_parcel_code;

   SELECT Sum(Nvl(tonnage,0)), Sum(Nvl(scale_tons,0)), Max(work_date) INTO v_tonnage, v_scale_tons, v_work_date
   FROM   batches_to_ship
   WHERE batch_type = 'SHI' AND ship_name = p_ship_name AND visit_number = p_visit_number AND parcel_code = p_parcel_code;

   SELECT long_ship_name INTO v_long_ship_name
   FROM ships WHERE ship_name = p_ship_name;

   SELECT berth INTO v_berth FROM
   (SELECT '30' || To_Char(actual_berth) AS berth
   FROM visits WHERE  ship_name = p_ship_name AND visit_number = p_visit_number
   and actual_berth IS NOT null
   union
   SELECT 'Unknown' AS berth FROM   visits WHERE  ship_name = p_ship_name AND visit_number = p_visit_number
   and actual_berth IS NULL  );

   v_cc := 'vnaidoo@rbct.co.za';

   v_shiploaders := '';

    FOR s in c_shiploaders  LOOP
       v_shiploaders := v_shiploaders || s.shiploader || ' ';
    END LOOP;


    v_email := shiploadings_emails.emails_per_user('RBCT', 'SPLAN_SHIFTMAN');
    v_email := v_email || 'technicians@internal.rbct.co.za;shippingopsplanning@rbct.co.za;';

    v_subject := 'Alert: Shiploading Tons vs Draft difference  - ' ||  p_ship_name || ':' || p_visit_number || ' Parcel ' || p_parcel_code;

    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p> The Draft Weight for ' || v_long_ship_name ||', Parcel ' || p_parcel_code || ', has been entered and differs from the shiploading tons by ' || Abs(v_draft_weight -v_tonnage) || ' tons.<br/>See detail below:<br/></p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Ship Name:</td><td>'|| p_ship_name || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Visit Number:</td><td>'|| p_visit_number || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Long Ship Name:</td><td>'|| v_long_ship_name || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Parcel Code:</td><td>'|| p_parcel_code || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Draft Weight:</td><td>'|| v_draft_weight || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Scale Tons:</td><td>'|| v_scale_tons || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Adjusted Shiploading Tons:</td><td>'|| v_tonnage || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Berth:</td><td>'|| v_berth || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Shiploaders Used:</td><td>'|| v_shiploaders || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Time Draft Entered:</td><td>'|| To_Char(SYSDATE,'yyyy-mm-dd hh24:mi') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Draft Entered By:</td><td>'|| p_loginid || '</td></tr>';
    vmess := vmess || '</table><br/>';
    vmess := vmess || '<p><b>To view the batches and tonnage-> Click on: <a href="http://tcsapp01:8001/OPSPlanning/VesselAdjustments?shipName='|| REPLACE(p_ship_name,' ','%20') ||Chr(38)||'visitNumber='||To_Char(p_visit_number)||Chr(38)||'workDate='||To_Char(v_work_date,'yyyy-mm-dd')||Chr(38)||'parcel='|| Upper(p_parcel_code) ||'">Vessel Adjustments</a></b></p>';
    vmess := vmess || '<br/><br/>Regards,<br/> <i>RBCT Ops Planning Team</i>';


    email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_cc,null);


   Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.Send_ScaleTonsDraftAlert Error for '|| p_ship_name || ':' || p_visit_number ||' ' || p_parcel_code ||'  ' ||v_sqlerrm);
        Exception when others then null;
    end;


 END;


FUNCTION validate_parcel_start_loading (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR)
RETURN VARCHAR IS
/***********************************************************************
/ Called from trigger first_shiploading_parcel on shiploadings
/ when new shiploading batch is created
/***********************************************************************/

  v_sqlerrm varchar(2000);
  v_osuser  varchar2(30);
  v_terminal varchar2(64);
  v_email   VARCHAR2(1000) ;
  v_subject  VARCHAR2(200) ;
  vmess VARCHAR2(4000);
  vlong_ship_name VARCHAR2(100);
  v_loadings NUMBER(10);
  v_user_name VARCHAR2(256);
  v_grades VARCHAR2(30);
  v_planned_mass NUMBER(10);
  v_recipient VARCHAR2(1000);
  v_recipients VARCHAR2(1500);
  v_actual_berth NUMBER(2);
  v_parcel_count NUMBER(2);
  v_target  NUMBER(10);
  v_override VARCHAR(3);

  CURSOR other_parcels IS
    SELECT p.parcel_code,
          Nvl(tons_loaded,0) tons_loaded,
          (Nvl(minimum_tonnage, planned_total_mass))  planned_mass
    FROM  parcels p ,
      (SELECT ship_name,
              visit_number,
              parcel_code,
              Sum(tonnage) tons_loaded
      FROM batches_to_ship
      WHERE batch_type IN (null,'REC','BYP')
      GROUP BY  ship_name, visit_number, parcel_code
      ) s
  WHERE p.ship_name = s.ship_name(+)
  AND p.visit_number = s.visit_number(+)
  AND p.parcel_code = s.parcel_code(+)
  AND p.ship_name = p_ship_name
  AND p.visit_number = p_visit_number
  AND p.parcel_code < p_parcel_code
  ORDER BY parcel_code;

  BEGIN

    SELECT Nvl(tons_loaded_to_ship,0)  ,
           p.minimum_tonnage,
           parcel_sequence_override
    INTO v_loadings ,
         v_target  ,
         v_override
    FROM active_parcels  a, parcels p
    WHERE a.ship_name = p_ship_name
    AND a.parcel = p_parcel_code
    AND a.visit_number = p_visit_number
    AND p.ship_name = a.ship_name
    AND p.visit_number = a.visit_number
    AND p.parcel_code = a.parcel;
    vmess := ' ';

    IF v_loadings > v_target THEN
      vmess := 'Completed';
    ELSIF   v_loadings > 0 AND v_loadings < v_target  then
      vmess := 'In Progress';
    ELSIF   v_loadings = 0 THEN
       IF v_override = 'YES' THEN
          vmess := 'Ready (Manual Overide)';
       ELSE
          select long_ship_name
          INTO  vlong_ship_name
          FROM ships
          WHERE ship_name = p_ship_name;

          SELECT user_name ,
                 Nvl(master_tonnage,planned_total_mass)
          INTO v_user_name,
               v_planned_mass
          FROM parcels
          WHERE ship_name = p_ship_name
          AND parcel_code = p_parcel_code
          AND visit_number = p_visit_number;

          SELECT Nvl(actual_berth,0)
          INTO v_actual_berth
          FROM visits
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number;

          SELECT Count(*)
          INTO v_parcel_count
          FROM parcels
          whERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND parcel_code <> p_parcel_code;

          IF v_parcel_count > 0 THEN

               FOR rec in other_parcels LOOP
                   IF rec.tons_loaded < rec.planned_mass  THEN
                      IF vmess = ' ' THEN
                          vmess := 'DNL - Outstanding: ';
                      ELSE
                          vmess := vmess||';';
                      END IF;
                      vmess :=  vmess||'Pcl '||rec.parcel_code||':'||To_Char(rec.planned_mass-rec.tons_loaded,'999,999')||' tons ';

                   END IF;
               END LOOP;
          ELSE
               vmess := 'Ready';
          END IF;

        END IF;
       END IF;
        IF vmess = ' ' THEN
              vmess := 'Ready';
          END IF;
          --  vmess := 'Ready';   To override this validation

      RETURN(vmess);

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.validate_parcel_start_loading - ' || p_ship_name  || ':' || p_visit_number || ' prcl: ' || p_parcel_code  ||' err:'||v_sqlerrm);
      Exception when others then null;
      RETURN ('Err');
    end;
  END;


PROCEDURE email_from_table  IS

  v_sqlerrm    VARCHAR2(2000);

 CURSOR email IS
     SELECT email_sequence,
            email_from,
            email_receipient,
            subject,
            message,
            ind_html_message,
            email_cc,
            email_bcc,
            last_updated,
            mail_send_flag
     FROM tcs_email_queue
     WHERE mail_send_flag = 'NO'
     AND last_updated > SYSDATE - 1;

BEGIN
   for rec in email loop

          BEGIN
          IF rec.ind_html_message = 'HTML' then
          --  tcs.email_files(rec.email_from,'Hwalters@rbct.co.za;lgerber@rbct.co.za','Test Email',null,rec.message,rec.email_cc, rec.email_bcc);
                 tcs.email_files(Trim(rec.email_from),Trim(rec.email_receipient),rec.subject,null,rec.message,rec.email_cc, rec.email_bcc);

            ELSE
                 email_files(Trim(rec.email_from),Trim(rec.email_receipient),rec.subject,rec.message,NULL,null,null,null,null,null,null,null,null);

            END IF;
            UPDATE  tcs_email_queue
            SET mail_send_flag = 'YES',
            last_updated = SYSDATE
            WHERE email_sequence = rec.email_sequence ;
            COMMIT;

            Exception when others THEN
                v_sqlerrm := sqlerrm;
                begin
                    UPDATE  tcs_email_queue
                    SET mail_send_flag = 'ERR',
                        last_updated = SYSDATE
                    WHERE email_sequence = rec.email_sequence;
                    COMMIT;

                    insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                    values ('ERR',sysdate,'shiploadings_emails.send email job - '||v_sqlerrm||' email seq: '||To_Char(rec.email_sequence) );
                  Exception when others then null;
                END;
          end;

    END LOOP;
      Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.email_from_table email job - '||v_sqlerrm);
        Exception when others then null;
    end;

END;

PROCEDURE temp_over_60 (p_batch_number NUMBER, p_time_stamp VARCHAR2, p_temperature NUMBER)
IS
    --declare
    v_count               NUMBER;
    v_batch_type          VARCHAR2(20);
    v_source              VARCHAR2(20);
    v_destination         VARCHAR2(100);
    v_user_name           VARCHAR2(100);
    v_email               VARCHAR2(1000);
    v_subject             VARCHAR2(200);
    vmess                 VARCHAR2(2000);
    v_sqlerrm             VARCHAR2(1000);
    v_nomitated_email     VARCHAR2(100);
    v_recipient           VARCHAR2(100);
    v_recipients          VARCHAR2(5000);
    v_user                VARCHAR2(20);
    v_cc                  VARCHAR(2000);
    v_grade_name          VARCHAR2(3);

    CURSOR grade_owmers IS
      SELECT user_name
      FROM rbct_user_grades
      WHERE grade_name = v_grade_name
      AND  grade_owner = 'YES';


BEGIN
    IF p_temperature > 60 THEN
        SELECT  Count(*)
        INTO    v_count
        FROM batch_temperature_log
        WHERE batch_number = p_batch_number
        AND time_stamp  <  to_date(p_time_stamp, 'yyyymmdd hh24:mi:ss')
        AND temperature > 60
        AND temperature < 110;

        IF v_count = 0 THEN

            SELECT Decode(batch_type, 'REC', 'Reclaim', 'SHI', 'Shiploading', '')
            INTO v_batch_type
            FROM batches
            WHERE batch_number = p_batch_number;

            IF v_batch_type IN ('Reclaim', 'Shiploading') THEN

                SELECT destination,
                       source,
                       user_name,
                       grade_name
                INTO v_destination,
                     v_source,
                     v_user,
                     v_grade_name
                FROM
                (
                  SELECT grade_name source,
                         long_ship_name  destination,
                         user_name,
                         grade_name
                  FROM  shiploadings sl, ships s , parcels p
                  WHERE sl.ship_name  = s.ship_name
                  AND sl.ship_name    = p.ship_name
                  AND sl.visit_number = p.visit_number
                  AND sl.parcel_code  = p.parcel_code
                  AND batch_number    = p_batch_number

                  UNION
                  SELECT grade_name||' '||stockpile_direction||' '||line_name,
                        long_ship_name,
                        user_name,
                        grade_name
                  FROM  reclaims sl, ships s, parcels p
                  WHERE sl.ship_name  = s.ship_name
                  AND batch_number    = p_batch_number
                  AND sl.ship_name    = p.ship_name
                  AND sl.visit_number = p.visit_number
                  AND sl.parcel_code  = p.parcel_code
                );

                v_subject := 'Warning: Temperature over 60 degrees on '||v_batch_type||' batch ' || p_batch_number;

                v_email := 'bmunien@rbct.co.za; kerasmus@rbct.co.za; gperumal@rbct.co.za; bmhlongo@rbct.co.za; sngcobo@rbct.co.za; OPSStocks@rbct.co.za;';

               -- INSERT INTO syslog values ('DEBUG', SYSDATE,v_batch_type || ' user ' || v_user || ' grade name ' ||   v_grade_name );

                --v_email:= v_recipients;
                IF v_batch_type NOT IN ('Shiploading') THEN
                    v_cc := emails_per_user(v_user, 'HOTCOAL');

                    -- Include the grade owner if it is different from above
                    FOR  rec  IN  grade_owmers LOOP
                      BEGIN
                        IF (rec.user_name <>  v_user)   THEN
                           v_cc := v_cc||emails_per_user(rec.user_name, 'HOTCOAL');
                        END IF;
                      END;
                    END LOOP;

                END IF;

                vmess := '';
                vmess := vmess||'Good Day,<br/><br/><p> Temperature of '||p_temperature||' degrees detected for batch ' || p_batch_number ||'. </p>';
                vmess := vmess||'<table border=1 style="border-color: gray; border-style: solid; border-width: thin; border-collapse: collapse" cellpadding="8" cellspacing="0">';
                vmess := vmess||'<tr><td colspan="2" style="background-color: lightgrey"><b>Details :</b></td></tr>';
                vmess := vmess||'<tr><td style="width: 200px; text-align: right;"><b>Batch type :</td><td>'||v_batch_type||' batch '||'</td></tr>';
                vmess := vmess||'<tr><td style="width: 200px; text-align: right;"><b>Ship Long Name :</td><td>'||v_destination||'</td></tr>';

                IF v_batch_type = 'Reclaim' THEN
                  vmess := vmess||'<tr><td style="width: 200px; text-align: right;"><b>Stockpile :</td><td>'||v_source||'</td></tr>';

                ELSE
                  vmess := vmess||'<tr><td style="width: 200px;text-align: right;"><b>Grade :</td><td>'||v_source||'</td></tr>';

                END IF;

                vmess   := vmess||'<tr><td style="width: 200px; text-align: right;"><b>Temperature :</td><td>'||p_temperature||'</td></tr>';
                vmess   := vmess||'<tr><td style="width: 200px; text-align: right;"><b>Recorded at :</td><td>'||p_time_stamp||'</td></tr>';
                vmess   := vmess||'</table><br/>';
                vmess   := vmess||'Regards,<br/><i>RBCT Ops Planning Team</i>';

                -- email('tcs@rbct.co.za',v_email,v_subject,null,vmess,'lgerber@rbct.co.za');
                email('tcs@rbct.co.za', lower(v_email), v_subject, null, vmess, v_cc, null);

              END IF;

        END IF;
    END IF;


  Exception WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;

    BEGIN
        insert into syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
        values ('ERR', sysdate, 'shiploadings_emails.temp_over_60 Error - '||v_sqlerrm);

        EXCEPTION WHEN OTHERS THEN NULL;
    END;
END;

PROCEDURE check_for_intruction_48_eta IS
v_long_ship_name VARCHAR2(100);
v_email   VARCHAR2(1000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(5000);
v_sqlerrm VARCHAR2(1000);
v_cc VARCHAR2(200);
v_days NUMBER;
v_wday VARCHAR2(20);

CURSOR c_shareholders(vdays NUMBER) IS
  SELECT DISTINCT user_name
  FROM parcels p, visits v
  WHERE Trunc(greatest(estimated_time_of_arrival,first_layday)) between Trunc(SYSDATE) AND SYSDATE+v_days
  AND p.ship_name = v.ship_name
  AND p.visit_number = v.visit_number
  AND eta_listing_flag = 'YES'
  AND (p.ship_name, p.visit_number, p.parcel_code) NOT IN (SELECT ship_name, visit_number, parcel_code
                                                          FROM shipping_instruction_master
                                                          WHERE current_status != 'WIP');


CURSOR c_ships(vname VARCHAR, vdays number) IS
SELECT DISTINCT long_ship_name,
                  v.visit_number,
                  estimated_time_of_arrival,
                  eta_listing_flag,
                  To_Char(estimated_time_of_arrival,'yyyy/mm/dd hh24:mi') display_eta,
                  To_Char(first_layday,'yyyy/mm/dd') display_laycan,
                   Least(estimated_time_of_arrival,first_layday) l,
                  parcel_code,
                  instruction_received
  FROM parcels p, visits v, ships s
  WHERE Trunc(greatest(estimated_time_of_arrival,first_layday)) between Trunc(SYSDATE) AND SYSDATE+vdays
  AND p.ship_name = v.ship_name
  AND p.visit_number = v.visit_number
  AND v.ship_name = s.ship_name
  AND p.user_name = vname
  AND (p.ship_name, p.visit_number, p.parcel_code) NOT IN (SELECT ship_name, visit_number, parcel_code
                                                          FROM shipping_instruction_master
                                                          WHERE current_status != 'WIP')
  AND eta_listing_flag = 'YES'
  ORDER BY Least(estimated_time_of_arrival,first_layday);

BEGIN
    SELECT To_Char(sysdate,'Day') INTO v_wday
    FROM dual;


    /* Change to only 48hrs as per Brenda's request. AMM 2020-10-29.   Now it will never say "over the weekend".

    IF rtrim(v_wday) = 'Thursday' THEN
      v_days := 4;
    ELSIF   rtrim(v_wday) = 'Friday' THEN
      v_days := 3;
    ELSE
      v_days := 2;
    END IF;  */

    v_days := 2;

    v_subject := 'Outstanding Shipping Instructions for vessel with eta/laycan less than 48 hours ' ;
    IF v_days > 2 THEN
        v_subject :=  v_subject||' or eta over the weekend';
    END IF;
    --v_email := 'nreddy@rbct.co.za;';

    FOR u in c_shareholders(v_days)  LOOP

          v_email := shiploadings_emails.emails_per_user(u.user_name,'PARCEL_DETAILS');

          v_cc:='OPSPlanningInstructions@rbct.co.za';

          vmess := '<u>Attention: '||InitCap(u.user_name)||'</u><br/><br/>';
          vmess := vmess ||'The following vessel(s) is due to arrive in less than 48 hours in accordance to the ETA/1st laycan. No Shipping instructions submitted: <br/><br/>';

          FOR v IN c_ships(u.user_name,v_days) LOOP

              vmess := vmess ||'- '||v.long_ship_name||' (Parcel '||v.parcel_code||') Eta: '||v.display_eta||' 1st Laycan: '||v.display_laycan||'<br/>';

          END LOOP;
          vmess := vmess ||'<br/><br/><b>To submit instructions-> Click on: <a href="https://info.rbct.co.za/">SLS</a></b></p>';

          vmess := vmess ||'<br/><font color="red"><strong>Please note that RBCT will be applying the 48hr ruling once the final Instructions are submitted and accepted.</strong></font><br/>';

          vmess := vmess||'<br/> Regards,<br/>The Ops Planning Team';

          email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc);

       END LOOP ;


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.check_for_intruction_48_eta Error - Error: ' || v_sqlerrm);
        Exception when others then null;
    end;

END;

PROCEDURE mail_entitlement_over_90_perc
IS
--declare

v_email   VARCHAR2(4000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(4000);
v_sqlerrm VARCHAR2(1000);
v_bcc VARCHAR2(1000);
v_ISSUE VARCHAR2(100);
v_changed_by VARCHAR2(100);
v_changed_date DATE;
v_planned NUMBER;
v_alloc NUMBER;
v_export  NUMBER;
v_alloc_left NUMBER;
v_count_spot NUMBER;
v_spot_mass NUMBER;
v_spot_mass_user NUMBER;
v_alloc_left_tons NUMBER;
v_count_wh NUMBER;
v_export_user NUMBER;
v_planned_user NUMBER;
v_alloc_user NUMBER;


 CURSOR c_allocations is

    SELECT distinct Nvl(parent_user_name,r.user_name) parent_user_name, r.user_name
    FROM  rbct_users r, shipping_entitlements  e
    WHERE active = 'YES'   AND r.user_name = e.user_name
   -- AND r.user_name NOT LIKE '%DUNES'
    AND applicable_from_date = (SELECT Max(applicable_from_date)
                                FROM shipping_entitlements)
                                ORDER BY 1;


 CURSOR cur_spots (v_parent VARCHAR2,v_laycan_from DATE) IS  SELECT long_ship_name, v.visit_number, planned_total_mass , user_name
          FROM visits v, parcels p , ships s
          WHERE user_name  IN (SELECT user_name
                               FROM  rbct_users
                               WHERE Nvl(parent_user_name,user_name) = v_parent
                               )
          AND spot = 'YES'
          AND v.ship_name = s.ship_name
          AND v.ship_name = p.ship_name
          AND v.visit_number = p.visit_number
          AND Trunc(first_layday,'month') = Trunc(v_laycan_from,'month');



BEGIN
   FOR c IN c_allocations LOOP
     SELECT
           Nvl(Sum(planned_tonnage),0) planned_tonnage,
           Sum(real_allocation) real_allocation,
           Sum(export_tons) export_tons

    INTO v_planned, v_alloc, v_export
    FROM  allocation_throughput_month
    WHERE allocated_month = Trunc(sysdate,'month')
    AND Nvl(parent_user_name,user_name) = c.parent_user_name;

    Dbms_Output.put_line(c.parent_user_name);
     Dbms_Output.put_line('Planned'||To_Char(v_planned));
 Dbms_Output.put_line('Planned'||To_Char(v_alloc));
 Dbms_Output.put_line('export'||To_Char( v_export));


      SELECT Count(*) , Nvl(Sum(planned_total_mass),0)
      INTO v_count_spot , v_spot_mass
      FROM visits v, parcels p
      WHERE user_name  IN (SELECT user_name
                            FROM  rbct_users
                            WHERE Nvl(parent_user_name,user_name) = c.parent_user_name
                            )
      AND spot = 'YES'
      AND v.ship_name = p.ship_name
      AND v.visit_number = p.visit_number
      AND Trunc(first_layday,'month') = Trunc(sysdate,'month');

      IF c.parent_user_name IS NOT NULL then

          SELECT Nvl(Sum(planned_total_mass),0)
          INTO  v_spot_mass_user
          FROM visits v, parcels p
          WHERE user_name = c.user_name
          AND spot = 'YES'
          AND v.ship_name = p.ship_name
          AND v.visit_number = p.visit_number
          AND Trunc(first_layday,'month') = Trunc(sysdate,'month');

          SELECT export_tons, planned_tonnage, real_allocation
          INTO v_export_user, v_planned_user, v_alloc_user
          FROM   tcs.allocation_throughput_month
          WHERE  user_name = c.user_name
          AND allocated_month =  Trunc(sysdate,'month');
      ELSE
        v_export_user := v_export;
        v_planned_user := v_planned;
        v_alloc_user := v_alloc;
        v_spot_mass_user := v_spot_mass;
      END IF;

       v_alloc_left_tons := v_alloc_user-v_planned_user-v_export_user-v_spot_mass_user;
       v_alloc_left := round((v_alloc-v_planned-v_export-v_spot_mass)/v_alloc*100,2);
         Dbms_Output.put_line( 'left:'||To_Char(v_alloc_left)||'%');

      SELECT Count(*)
      INTO v_count_wh
      FROM  wh_user_entitlement_per_month
      WHERE user_name = c.user_name
      AND entitlement_month =  Trunc(sysdate,'month');

      IF  v_count_wh > 0 THEN

           UPDATE  wh_user_entitlement_per_month
           SET export_tons = v_export_user,
           planned_tons = v_planned_user,
           spot_tons = v_spot_mass_user,
           remaining_entitlement = v_alloc_left_tons
           WHERE   user_name = c.user_name
           AND entitlement_month =  Trunc(sysdate,'month');

      ELSE
          INSERT into wh_user_entitlement_per_month
          (user_name,
           entitlement_month,
           parent_user_name,
           allocated_tons,
           basic_allocation,
           export_tons,
           prev_export_tons,
           planned_tons,
           rollover_tons,
           spot_tons,
           remaining_entitlement)

           (SELECT user_name,
            Trunc(sysdate,'month'),
            parent_user_name,
            real_allocation,
            allocated_tons,
            export_tons,
            prev_export_tons,
            planned_tonnage,
            NULL,
            v_spot_mass_user,
            real_allocation - Nvl(export_tons,0)-Nvl(planned_tonnage,0) - v_spot_mass_user
            FROM allocation_throughput_month
            WHERE  user_name = c.user_name
           AND allocated_month =  Trunc(sysdate,'month')
           );

      END IF;
      COMMIT;
    IF   v_alloc_left < 10 THEN


        v_subject := 'Monthly allocation of 90%+ : ' || c.parent_user_name ;

        v_email:= 'nominations@rbct.co.za;'||emails_per_user(c.user_name,'SHIPS_NOMS');


        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p>Entitlement exeeding for ' || To_Char(SYSDATE,'MON YYYY') ||'. </p>';
        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

        vmess := vmess || '<tr><td style="width : 250px;text-align:right"><b>Entitlement :</td><td>'|| To_Char(v_alloc,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 250px;text-align:right"><b>Actual Export :</td><td>'||To_Char(v_export,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 250px;text-align:right"><b>En Route Vessels :</td><td>'|| To_Char(v_planned,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 250px;text-align:right"><b>Spot Vessels :</td><td>'|| To_Char(v_spot_mass,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 250px;text-align:right"><b>REMAINING ENTITLEMENT :</td><td>'||  To_Char(v_alloc-v_export-v_planned-v_spot_mass,'999,999,999')|| ' ('||To_Char(v_alloc_left,'9,999.99')||'%)</td></tr>';



        vmess := vmess || '</table><br/><br/>';
        vmess := vmess || '<b>Please note that:<br/>' ;
        vmess := vmess || '- SPOT VESSELS are automatically declared when entitlement is exceeded<br/>';
        vmess := vmess || '- After SPOT VESSELS are declared, it is excluded from the En Route Vessels figure above</b><br/><br/>';

        IF v_count_spot > 0 THEN

                    vmess := vmess ||'<u>EXISTING SPOT VESSELS:</u></br>';
                    FOR s IN cur_spots(c.parent_user_name ,sysdate) LOOP
                        vmess := vmess||'-  '||s.user_name||': '||s.long_ship_name||' Visit '||To_Char(s.visit_number)||'  ('||To_Char(s.planned_total_mass,'9,999,999,999')||' tons)</br>';
                    END LOOP;

        END IF;


        vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||c.user_name||'">Nominated Visit Detail</a></p>';
        vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

        email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,null,null);
        create_spot_ships(c.user_name);
    END IF;
  END LOOP;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.mail_entitlement_over_90_perc Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE  create_spot_ships
 (p_user_name varchar2) IS

v_parent VARCHAR2(100);
v_planned NUMBER;
v_alloc NUMBER;
v_export NUMBER;
v_alloc_left NUMBER;
v_email   VARCHAR2(4000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_bcc VARCHAR2(1000);
v_spot NUMBER;


CURSOR c_visits (v_parent VARCHAR2) IS
   SELECT longship long_ship_name, ship_name, visit_number, tons planned_mass, first_layday
   FROM planned_tonnage_per_month  p, rbct_users u
   WHERE   Nvl(parent_user_name,p.user_name) = v_parent
   AND p.user_name = u.user_name
   AND  (ship_name, visit_number) not IN (SELECT ship_name, visit_number FROM parcels WHERE  (user_name) != u.user_name)
   AND Trunc(allocated_month,'month') = Trunc(SYSDATE,'month')
   ORDER BY first_layday desc;

begin

          SELECT Nvl(parent_user_name,user_name)
          INTO v_parent
          FROM  allocation_throughput_month
          WHERE allocated_month = Trunc(sysdate,'month')
          AND user_name = p_user_name;


          SELECT Sum(planned_tonnage),Sum(real_allocation), Sum(export_tons)
          INTO v_planned, v_alloc, v_export
          FROM  allocation_throughput_month
          WHERE allocated_month = Trunc(sysdate,'month')
          AND Nvl(parent_user_name,user_name) = v_parent;

          v_alloc_left := v_alloc - v_planned - v_export;

          IF v_alloc_left < 0 THEN
               v_subject := 'New Spot Vessel(s) : ' || v_parent;

                      v_email:='nominations@rbct.co.za;'||emails_per_user(p_user_name,'SHIPS_NOMS');
                      v_email:='nominations@rbct.co.za;';

                      vmess :='';
                      vmess := vmess || 'Good Day,<br/><br/><p> The following vessels must be declared as spot vessels: </p><br/>' ;
              FOR c IN c_visits(v_parent) LOOP
                  IF v_alloc_left < 0 then
                     /* UPDATE visits SET spot = 'YES'
                      WHERE ship_name = c.ship_name
                      AND visit_number = c.visit_number;

                      INSERT INTO audit_events
                      (SEQUENCE,
                      audit_event_code,
                      event_time,
                      priority,
                      username,
                      description  )
                      (SELECT audit_event_seq.NEXTVAL,
                      'VIUP',
                      SYSDATE,
                      'NOTICE',
                      'system',
                      'Ship:'||c.ship_name||' Visit: '||To_Char(c.visit_number)||' SPOT CHANGED to YES'
                      FROM dual);

                      COMMIT;       */
                      v_alloc_left := v_alloc_left + c.planned_mass;


                      vmess := vmess || '- '||c.long_ship_name||' Visit '||To_Char(c.visit_number)||' ('||To_Char(c.planned_mass,'9,999,999,999')||' tons)  </p><br/>';



                  END IF;
                END LOOP;
                 vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

                 email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,null,null);



          END IF;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.create_spot_ships Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE unspot_ship (p_ship_name VARCHAR2, p_visit_number number) IS

v_user_name VARCHAR2(100);
v_long_ship_name VARCHAR2(100);
v_planned NUMBER;
v_alloc NUMBER;
v_export NUMBER;
v_alloc_left NUMBER;
v_email   VARCHAR2(4000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_bcc VARCHAR2(1000);


BEGIN
          SELECT user_name , long_ship_name
          INTO v_user_name, v_long_ship_name
          FROM parcels p, ships s
          WHERE s.ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND s.ship_name = p.ship_name
          AND parcel_code = 'A';



         v_subject := 'Spot Vessel removed : ' || v_long_ship_name;

         v_email:='nominations@rbct.co.za;'||emails_per_user(v_user_name,'SHIPS_NOMS');
        -- v_email:='hwalters@rbct.co.za;';

        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p> This vessel is no longer a spot vessel</p><br/>' ;

        vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

        email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,null,null);





  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.unspot_ship Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE final_invoice (p_sequence NUMBER)
IS
    v_user_name             VARCHAR2(100);
    v_long_ship_name        VARCHAR2(100);
    v_visit_number          NUMBER;
    v_parcel_code           VARCHAR2(2);
    v_created_by            VARCHAR(30);
    v_creation_date         DATE;
    v_planned               NUMBER;
    v_alloc                 NUMBER;
    v_export                NUMBER;
    v_alloc_left            NUMBER;
    v_email                 VARCHAR2(4000);
    v_subject               VARCHAR2(200);
    vmess                   VARCHAR2(2000);
    v_sqlerrm               VARCHAR2(1000);
    v_bcc                   VARCHAR2(1000);
    v_instruction_seq       NUMBER;

BEGIN
    SELECT long_ship_name,
           visit_number,
           parcel_code,
           ss.created_by,
           ss.created_date,
           ss.instruction_seq
    INTO v_long_ship_name,
         v_visit_number,
         v_parcel_code,
         v_created_by,
         v_creation_date,
         v_instruction_seq
    FROM shipping_splits_docs ss, shipping_instruction_master si, ships s
    WHERE seq        = p_sequence
    AND si.instruction_Seq = ss.instruction_seq
    AND si.ship_name = s.ship_name
    ORDER BY ss.created_date desc
    FETCH first 1 rows only;

    v_subject := 'MV '||v_long_ship_name||' - Parcel '||v_parcel_code||': Final Invoice submitted';

    v_email   := 'opsplanninginstructions@rbct.co.za; shippingopsplanning@rbct.co.za ';
    -- v_email := 'samsonjl@rbct.co.za;';

    vmess :=  '';
    vmess := vmess||'Good Day,<br/><br/><p> Final invoice submitted by '||v_created_by||' on '||To_Char(v_creation_date,'yyyy/mm/dd hh24:mi')||'</p><br/>' ;

    vmess := vmess||'<br/><br/>To download click on the link below<br/>';

    vmess := vmess||'<a href="https://info.rbct.co.za/Ships/EditFinalSplits?INSTRUCTION_SEQ='||To_Char(v_instruction_seq)||'">Final Entitlement Splits</a>';

    vmess := vmess||'<br/><br/>Regards,<br/> <i>RBCT Ops Planning Team</i>';

    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, null, null);

  Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (priority, time_of_error, message)
        values ('ERR', sysdate, 'shiploadings_emails.final_invoice error - '||v_sqlerrm);
        Exception when others then null;
    end;

END;


PROCEDURE check_entitlement_graph(p_ind_controller VARCHAR2)
IS
--declare

v_email   VARCHAR2(4000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_bcc VARCHAR2(1000);
v_ISSUE VARCHAR2(100);
v_changed_by VARCHAR2(100);
v_changed_date DATE;
v_planned NUMBER;
v_alloc NUMBER;
v_export  NUMBER;
v_alloc_left NUMBER;

 CURSOR c_allocations is

    SELECT DISTINCT user_name
    FROM  allocation_throughput_month
    WHERE allocated_month = Trunc(sysdate,'month')
    AND user_name not in ('TUMELOV','EXXAROV','EXXARO','EXXARO COAL CENTRAL','EXXARO MPUMALANGA', 'BLACK ROYALTY MINERALS',
    'PEMBANI COAL CAROLINA', 'BLACK WATTLEQ', 'BOETA BOTHA (PTY) LTD','Overlooked Colliery (Pty) Ltd', 'Welstand Colliery (Pty) ltd', 'VAALBULT MINING COMPANY (PTY) LTD.',
    'UNIVERSAL COAL Q','ROAN COAL','MSOBOQ'); /* Shareholders removed by Sipho 2020-06-15 on Brenda's request*/



BEGIN
   FOR c IN c_allocations LOOP

     --    create_spot_ships(c.user_name);


        IF p_ind_controller = 'YES' THEN
            v_subject := 'Check Entitlement graph: ' || c.user_name ;

        else

            v_subject := 'Entitlement graph: ' || c.user_name ;
        END IF;

        v_email:='nominations@rbct.co.za;'||emails_per_user(c.user_name,'SHIPS_NOMS');

        IF p_ind_controller = 'YES' then
            v_email:= 'bmunien@rbct.co.za;';
        END IF;

        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p>Entitlement graph for ' || To_Char(SYSDATE,'MON YYYY') ||' attached and also available on the SLS. </p>';



        vmess := vmess || '<p>To see graph on SLS: <a href="https://info.rbct.co.za/Reports/EntitlementsGraph">Entitlement Graph</a></p>';
        vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

      --  email('nominations@rbct.co.za',v_email,v_subject,null,vmess,null,null);

  INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from)
         VALUES  ('Entitlement_graph',
         'system',
         'P_DATE`'||To_Char(SYSDATE,'YYYYMM')||'`~'||'P_USER_NAME`'||c.user_name||'`~P_RATE`91`',
         'PDF',
         v_Email,
         v_subject,
         vmess,
         'No-Reply-Ops@rbct.co.za');
         COMMIT;

  END LOOP;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.check_entitlement_graph Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE port_closure(p_old_start_date VARCHAR2,
                      p_old_end_date VARCHAR2,
                      p_start_date VARCHAR2,
                      p_end_date VARCHAR2,
                      p_action VARCHAR2,
                      p_user varchar2,
                      p_result     IN OUT VARCHAR2)
                                                is
--declare
v_count NUMBER;
v_batch_type VARCHAR2(20);
v_source VARCHAR2(20);
v_destination VARCHAR2(100);
v_user_name VARCHAR2(100);
v_email   VARCHAR2(1000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_nomitated_email VARCHAR2(100);
v_recipient VARCHAR2(100);
v_recipients VARCHAR2(5000);

BEGIN

        v_subject := 'Port Closure: '||p_action ;

        v_email:='shippingopsplanning@rbct.co.za';
        --v_email:='hwalters@rbct.co.za';
        --v_email:= v_recipients;
        vmess :='';
        vmess := vmess || 'Good Day,<br/>';
         vmess := vmess || 'Port Closure -'||p_action||'<br/><br/>';

        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';
        IF (p_action = 'INSERT' OR p_action = 'UPDATE') THEN
          vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>New Start Date :</td><td>'|| p_start_date|| '</td></tr>';
          vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>New End Date :</td><td>'|| p_end_date|| '</td></tr>';
        END IF;
        IF (p_action = 'DELETE' OR p_action = 'UPDATE') THEN
          vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Old Start Date :</td><td>'|| p_old_start_date|| '</td></tr>';
          vmess := vmess || '<tr><td style="width : 200px;text-align:right"><b>Old End Date :</td><td>'|| p_old_end_date|| '</td></tr>';
        END IF;

        vmess := vmess || '</table><br/>';

        vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

        --email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,null);
        COMMIT;

        p_result := 'Email Successful';


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                      values ('ERR',sysdate,'shiploadings_emails.port_closure Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE new_planned_parcel (p_parcel_sequence NUMBER)
IS
--declare
v_user_name VARCHAR2(100);
v_nominated_by VARCHAR2(100);
v_grade_name VARCHAR2(20);
v_nominated_tons NUMBER;
v_nominated_date DATE;
v_visit_sequence NUMBER;
v_laycan_from DATE  ;
v_laycan_to DATE;
v_eta DATE;
v_long_ship_name VARCHAR2(100);
v_email   VARCHAR2(4000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(4000);
v_sqlerrm VARCHAR2(1000);
v_nomitated_email VARCHAR2(1000);
v_deadweight    NUMBER;
v_IMO   NUMBER;
v_LOA  NUMBER;
v_Year_Build  VARCHAR2(4) ;
v_NOR DATE   ;
v_bcc VARCHAR2(1000);
v_ISSUE VARCHAR2(100);
 v_cleared_by  VARCHAR2(100);
 v_cleared_date DATE;
 v_planned NUMBER;
 v_alloc NUMBER;
  v_export  NUMBER;
v_parent VARCHAR2(100);
v_spot_count NUMBER;
v_count NUMBER;


CURSOR cur_spots (v_parent VARCHAR2,v_laycan_from DATE) IS  SELECT long_ship_name, v.visit_number, planned_total_mass
          FROM visits v, parcels p , ships s
          WHERE user_name  IN (SELECT user_name
                               FROM  rbct_users
                               WHERE Nvl(parent_user_name,user_name) = v_parent
                               )
          AND spot = 'YES'
          AND v.ship_name = s.ship_name
          AND v.ship_name = p.ship_name
          AND v.visit_number = p.visit_number
          AND Trunc(first_layday,'month') = Trunc(v_laycan_from,'month');


BEGIN
    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence
    INTO    v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  Nvl(long_ship_name,'[T.B.A.]') AS long_ship_name,
            laycan_from,
            laycan_to,
            eta,
            dead_weight,
            v.imo,
            length_oa,
            To_Char(built,'yyyy'),
            notice_received_date,
            type_description  ,
            Nvl(cleared_by,''),
            cleared_date
     into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta,
            v_deadweight,
            v_IMO,
            v_LOA,
            v_Year_Build,
            v_NOR ,
            v_ISSUE,
            v_cleared_by,
            v_cleared_date
         FROM planned_visits v left OUTER join ships s ON   v.ship_name = s.ship_name
          left OUTER JOIN nor_issue_types on  nor_issue = type_code
              WHERE v.visit_sequence = v_visit_sequence;


    SELECT email_address
    INTO v_nomitated_email
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence =  v_visit_sequence
    AND u.login_id = v_nominated_by;

          SELECT Count(*)
          INTO v_count
          FROM  allocation_throughput_month
          WHERE allocated_month = Trunc(v_laycan_from,'month')
          AND user_name = v_user_name;


          IF v_count > 0 THEN

              SELECT Nvl(parent_user_name,user_name)
              INTO v_parent
              FROM  allocation_throughput_month
              WHERE allocated_month = Trunc(v_laycan_from,'month')
              AND user_name = v_user_name
              FETCH first ROW ONLY;

              SELECT Sum(planned_tonnage),Sum(real_allocation), Sum(export_tons)
              INTO v_planned, v_alloc, v_export
              FROM  allocation_throughput_month
              WHERE allocated_month = Trunc(v_laycan_from,'month')
              AND Nvl(parent_user_name,user_name) = v_parent;

              SELECT Count(*)
              INTO v_spot_count
              FROM visits v, parcels p
              WHERE user_name  IN (SELECT user_name
                                  FROM  rbct_users
                                  WHERE Nvl(parent_user_name,user_name) = v_parent
                                  )
              AND spot = 'YES'
              AND v.ship_name = p.ship_name
              AND v.visit_number = p.visit_number
              AND Trunc(first_layday,'month') = Trunc(v_laycan_from,'month');

          END IF;

    v_subject := 'MV '|| v_long_ship_name ||': New Parcel Nomination'  ;

    v_email := 'nominations@rbct.co.za; bmunien@rbct.co.za; '||v_nomitated_email;
    v_bcc := emails_per_user(v_user_name, 'SHIPS_NOMS');

    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>New planned parcel for ' || v_long_ship_name ||'.  ';

    IF Length(v_cleared_by) > 0 THEN
           vmess := vmess || '(Vessel Cleared)';
    end if;

    vmess := vmess ||'</p>';

    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Vessel :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated by :</td><td>'||v_nominated_by|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'|| To_Char(v_nominated_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_Grade_name|| '</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Tonnage :</td><td>'|| To_Char(v_nominated_tons,'9,999,999') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Dead Weight :</td><td>'|| To_Char(v_deadweight,'9,999,999') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>IMO :</td><td>'|| To_Char(v_imo) || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>LOA :</td><td>'|| To_Char(v_loa) || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Year Build :</td><td>'|| v_year_build || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>NOR date :</td><td>'|| To_Char(v_nor,'yyyy-mm-dd hh24:mi') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>NOR Issue :</td><td>'|| To_Char(v_ISSUE) || '</td></tr>';

    IF Length(v_cleared_by) > 0 THEN
             vmess := vmess || '<tr><td colspan=2  style="width : 150px;text-align:left"><b>VESSEL CLEARED</td></tr>';
             vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Cleared by :</td><td>'||v_cleared_by || '</td></tr>';
             vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Date cleared :</td><td>'|| To_Char(v_cleared_date,'yyyy-mm-dd')|| '</td></tr>';
    END IF;

    vmess := vmess || '</table><br/><br/>';

    IF v_count>0 THEN
       vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
       vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>'||v_parent||' Entitlement Summary MTD :</b></td></tr>';

       vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Entitlement :</td><td>'|| To_Char(v_alloc,'999,999,999')|| '</td></tr>';
       vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Actual Export :</td><td>'||To_Char(v_export,'999,999,999')|| '</td></tr>';
       vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>En Route Vessels :</td><td>'|| To_Char(v_planned,'999,999,999')|| '</td></tr>';
       vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>REMAINING ENTITLEMENT :</td><td>'||  To_Char(v_alloc-v_export-v_planned,'999,999,999')|| '</td></tr>';
       vmess := vmess || '</table><br/><br/>';

       IF v_spot_count > 0 THEN
          vmess := vmess ||'<u>EXISTING SPOT VESSELS:</u></br>';

          FOR s IN cur_spots(v_parent ,v_laycan_from) LOOP
              vmess := vmess||'- '||s.long_ship_name||' Visit '||To_Char(s.visit_number)||' ('||To_Char(s.planned_total_mass,'9,999,999,999')||' tons)</br>';
          END LOOP;
       END IF;

    END IF;

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    -- email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,'lgerber@rbct.co.za');
    email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,null);


    -- Automated Clearing:
    clearing_vessel_nomination (p_parcel_sequence, 'NEW');


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.new_planned_parcel Error for parcel seq - ' || p_parcel_sequence || ' ERR: '||v_sqlerrm);
        Exception when others then null;
    end;
END;

PROCEDURE shipping_instruction (p_instruction_seq number)
IS
--declare
v_user_name VARCHAR2(100);
v_nominated_by VARCHAR2(100);
v_grade_name VARCHAR2(20);
v_nominated_tons NUMBER;
v_nominated_date DATE;
v_visit_sequence NUMBER;
v_laycan_from DATE  ;
v_laycan_to DATE;
v_eta DATE;
v_long_ship_name VARCHAR2(100);
v_email   VARCHAR2(1000) ;
v_cc VARCHAR(1000);

v_subject  VARCHAR2(200) ;
vmess VARCHAR2(4000);
v_sqlerrm VARCHAR2(1000);
v_nomitated_email VARCHAR2(1000);
v_deadweight    NUMBER;
v_IMO   NUMBER;
v_LOA  NUMBER;
v_Year_Build  VARCHAR2(4) ;
v_NOR DATE   ;
v_bcc VARCHAR2(1000);
v_ISSUE VARCHAR2(100);
v_cleared_by  VARCHAR2(100);
v_cleared_date DATE;
v_status VARCHAR2(100);
v_parcel_code CHAR(1);
v_visit_number NUMBER(4);
-- v_created_by_email VARCHAR2(1000);
v_created_by VARCHAR2(1000);

CURSOR cur_cc_emails IS
  SELECT email FROM emails_per_type
  WHERE email_type = 'SHIP_INSTR'
  AND user_name in (SELECT p.user_name
                    FROM parcels p, shipping_instruction_master i
                    WHERE p.ship_name = i.ship_name
                    AND p.visit_number = i.visit_number
                    AND p.parcel_code = i.parcel_code
                    AND i.instruction_seq = p_instruction_seq)
                    AND ind_active = 'YES';

BEGIN
    SELECT current_status  ,
            Nvl(last_updated_by, last_status_by),
            created_by,
            long_ship_name ,
            m.parcel_code,
            m.visit_number
    INTO v_status ,
         v_user_name,
         v_created_by,
         v_long_ship_name    ,
         v_parcel_code   ,
         v_visit_number
    FROM  shipping_instruction_master m, ships s
    WHERE m.instruction_seq  = p_instruction_seq
    AND s.SHIP_NAME = m.SHIP_NAME;

    v_nomitated_email := '';

    IF v_user_name IS NOT NULL THEN
        SELECT email_address
        INTO v_nomitated_email
        FROM   user_web_logins  u
        WHERE u.login_id = v_user_name;
    END IF;

    v_cc := '';
    v_subject := 'MV ' || v_long_ship_name || ' : Shipping Instructions - Status: '||initcap(v_status);
    IF v_status = 'WIP' THEN
        v_email := v_nomitated_email;
    ELSIF v_status = 'SUBMITTED'  THEN
        v_email:='OPSPlanningInstructions@rbct.co.za;';
    ELSE
        v_email:='OPSPlanningInstructions@rbct.co.za;'||v_nomitated_email||';';

        FOR cc_mail IN cur_cc_emails LOOP
            v_cc := v_cc || cc_mail.email || ';';
        END LOOP;

    END IF;

   -- v_email := v_email || 'vdegois@rbct.co.za;' ;
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>Shipping Instructions for ' || v_long_ship_name ||' Visit '||v_visit_number ||' Parcel '||v_parcel_code||': '||v_status||'.  ';

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/Ships/EditShippingInstruction?INSTRUCTION_SEQ='||To_Char(p_instruction_seq)||'">Shipping Instructions Detail</a></p>';

    vmess := vmess || '<p>To print instructions: <a href="https://info.rbct.co.za/Reports/ShippingInstructionsReport?INSTRUCTION_SEQ='||To_Char(p_instruction_seq)||Chr(38)||'FORMAT=PDF">Print Shipping Instructions</a></p>';

    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,'ShippingOpsPlanning@rbct.co.za;'||v_cc, NULL);


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.shipping_instruction Error for instruction sequence - ' || To_Char(p_instruction_seq) || ' ERR: '||v_sqlerrm);
        Exception when others then null;
    end;
END;

PROCEDURE surveyor_sampling_and_analysis (p_instruction_seq number)
IS
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(4000);
v_email VARCHAR2(1000);
v_long_ship_name VARCHAR2(30);
v_sqlerrm VARCHAR2(1000);
v_ship_name VARCHAR2(30);
v_visit_number NUMBER;
v_parcel_code VARCHAR2(1);

BEGIN
  SELECT ship_name,
         visit_number,
         parcel_code
  INTO v_ship_name,
       v_visit_number,
       v_parcel_code
  FROM shipping_instruction_master
  WHERE instruction_seq  = p_instruction_seq;

  SELECT long_ship_name
  INTO v_long_ship_name
  FROM ships
  WHERE ship_name = v_ship_name;

  v_subject := 'MV '|| v_long_ship_name||': Sampling and Analysis';
  v_email := 'SGSInstructions@rbct.co.za;';

  vmess := 'Good day <br /><br /> <p>Please find the sampling and analysis details for the following in the Shipping Instructions document attached.</p>';
  vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
  vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Name :</td><td>'|| v_long_ship_name|| '</td></tr>';
  vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Visit :</td><td>'|| To_Char(v_visit_number)|| '</td></tr>';
  vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Parcel :</td><td>'|| v_parcel_code|| '</td></tr>';
  vmess := vmess || '</table> <br />';
  vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

  INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message)
         VALUES  ('USERREPORT_Shipping_Instructions',
         'system',
         'INSTRUCTION_SEQ`'||p_instruction_seq||'`',
         'PDF',
         v_Email,
         v_subject,
         vmess);
         COMMIT;

   /**********************************************************************/
   /* Entitlement splits                                                 */
    /**********************************************************************/


   Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.surveyor_sampling_and_analysis Error ERR: '||v_sqlerrm);
        Exception when others then null;
    end;
END;

PROCEDURE send_entitlement_splits (p_instruction_seq NUMBER, p_stage VARCHAR2)
IS
  v_email VARCHAR2(2000);
  v_mess VARCHAR2(4000);
  v_subject VARCHAR2(1000);
  v_ship_name VARCHAR2(50);
  v_long_ship_name VARCHAR2(50);
  v_visit_number NUMBER(4, 0);
  v_parcel_code CHAR(1);
  v_shareholder VARCHAR(50);
  v_sqlerrm VARCHAR2(1000);
  v_last_updated_by VARCHAR2(100);
  v_email_shareholder VARCHAR2(1000);
BEGIN
  SELECT get_long_ship_name(ship_name),
         ship_name,
         visit_number,
         parcel_code,
         last_updated_by
  INTO v_long_ship_name,
       v_ship_name,
       v_visit_number,
       v_parcel_code,
       v_last_updated_by
  FROM shipping_instruction_master
  WHERE instruction_seq = p_instruction_seq;

  SELECT user_name
  INTO v_shareholder
  FROM parcels
  WHERE ship_name = v_ship_name
  AND visit_number = v_visit_number
  AND parcel_code = v_parcel_code;

  v_email_shareholder := ' ';


  IF v_last_updated_by IS NOT NULL THEN
      SELECT email_address
      INTO v_email_shareholder
      FROM   user_web_logins
      WHERE login_id = v_last_updated_by;

      v_email_shareholder := v_email_shareholder || ';';

  END IF;


  IF p_stage = 'FINAL' THEN
      v_email := 'shippingopsplanning@rbct.co.za;';
  ELSIF p_stage = 'PROVISIONAL' THEN
      v_email := emails_per_user('RBCT','ENT_SPLITS_FINANCE');
  ELSE
      v_email := '';
  END IF;

  v_email := v_email || v_email_shareholder || emails_per_user(v_shareholder,'FIN_ENT_USERS') || emails_per_user('RBCT','FIN_ENT_USERS');
  v_subject := 'MV '||get_long_ship_name(v_ship_name)|| '- Parcel ' || v_parcel_code || ' : Entitlement Splits (' || p_stage || ')';

  v_mess := 'Good Day <br /><br />';
  v_mess := v_mess || '<p>Please see attached entitlement splits as submitted by ' || v_shareholder || '</p>';
  v_mess := v_mess || '<br /><br />';
  v_mess := v_mess || 'Regards<br />';
  v_mess := v_mess || '<i>RBCT Ops Planning Team</i>';


  INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from)
         VALUES  ('USERREPORT_Entitlement_splits',
         'system',
         'P_SHIP_NAME`'||v_ship_name||'`~P_VISIT_NUMBER`'||v_visit_number||'`~P_PARCEL_CODE`'||v_parcel_code||'`'||'`~P_STAGE`'||p_stage||'`',
         'PDF',
         v_email,
         v_subject,
         v_mess,
         'No-Reply-Ops@rbct.co.za');

         COMMIT;

    Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                      values ('ERR',sysdate,'shiploadings_emails.send_entitlement_splits; seq '||To_Char(p_instruction_seq)||'stage '||p_stage||' Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE send_final_ent_splits_request (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code VARCHAR2) is
  v_sqlerrm               VARCHAR2(1000);
  v_inst_count            NUMBER;
  v_to                    VARCHAR2(2000);
  v_mess                  VARCHAR2(5000);
  v_cc                    VARCHAR2(200);
  v_last_updated_by       VARCHAR2(200);
  v_last_updated_by_email VARCHAR2(200);
  v_subj                  VARCHAR2(200);
  v_instruction_seq       NUMBER;
  v_user_name             VARCHAR2(256);

BEGIN

  SELECT Count(*)
  INTO v_inst_count
  FROM shipping_instruction_master
  WHERE ship_name = p_ship_name
  AND visit_number = p_visit_number
  AND parcel_code = p_parcel_code;
  Dbms_Output.put_line(1000);


  SELECT user_name
  INTO v_user_name
  FROM parcels
  WHERE ship_name = p_ship_name
  AND visit_number = p_visit_number
  AND parcel_code = p_parcel_code;
  Dbms_Output.put_line(100);


  IF v_inst_count <> 1 THEN
    insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
    values ('ERR',sysdate,'shiploadings_emails.send_final_ent_splits_request Error - '|| p_ship_name || ', ' || To_Char(p_visit_number) || ', ' || p_parcel_code || ' has ' || To_Char(v_inst_count) || ' instructions.');

  ELSE
    SELECT Nvl(last_updated_by, Nvl(last_status_by, ' ')),
           instruction_seq
    INTO v_last_updated_by,
         v_instruction_seq
    FROM shipping_instruction_master
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code;


    IF v_last_updated_by <> ' ' THEN
      SELECT Nvl(email_address, ' ')
      INTO v_last_updated_by_email
      FROM user_web_logins
      WHERE login_id = v_last_updated_by;

      v_to := v_last_updated_by_email || ';' || emails_per_user(v_user_name,'FIN_ENT_REQ');
    ELSE
        v_to :=  emails_per_user(v_user_name,'FIN_ENT_REQ');

    END IF;
      v_cc := 'shippingopsplanning@rbct.co.za;';
      v_subj := 'MV '||get_long_ship_name(p_ship_name) || ' - Parcel Code' || p_parcel_code|| ': Final Entitlement Splits Due';


      v_mess := 'Good Day <br /><br />';
      v_mess := v_mess || '<p>This is a request to kindly enter your final entitlement splits for the subject vessel. Please follow the link below: </p><br />';
      v_mess := v_mess || '<a href="https://info.rbct.co.za/Ships/EditFinalSplits?INSTRUCTION_SEQ='||To_Char(v_instruction_seq)||'">Final Entitlement Splits</a>';
      v_mess := v_mess || '<br /><br />Regards<br />';
      v_mess := v_mess || '<i>RBCT Ops Planning Team</i>';

      email('No-Reply-Ops@rbct.co.za', v_to, v_subj, null, v_mess, v_cc, null);

  END IF;

           INSERT INTO  report_email
           ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from,
           email_list_cc)
          VALUES(
          'CDO_Status',
          'TCS',
          'P_SHIP_NAME`'||p_ship_name||'`~P_VISIT_NUMBER`'||p_visit_number||'`~P_PARCEL_CODE`'||p_parcel_code||'`~P_CDO`ALL`' ,
          'TIFF',
          'shippingopsplanning@rbct.co.za',
          'MV '|| get_long_ship_name(p_ship_name) || ', Parcel ' ||    p_parcel_code || ': Draft Entered',

          'Good day,<br><br>Draft done.  Please be prompted to process the CDO.'
          ||'<br><br>' ||
          'Kind Regards,<br>RBCT Ops Planning Team'
            ,
          'No-Reply-Ops@rbct.co.za', null);

  Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                      values ('ERR',sysdate,p_ship_name||'-'||To_Char(p_visit_number)||'-'||p_parcel_code||':  shiploadings_emails.send_final_ent_splits_request Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE customs_diversion_request (p_instruction_seq NUMBER, p_split_seq NUMBER) IS
  v_sqlerrm           VARCHAR2(1000);
  v_to                VARCHAR2(2000);
  v_mess              VARCHAR2(2000);
  v_cc                VARCHAR2(200);
  v_subj              VARCHAR2(200);
  v_user_name         VARCHAR2(50);
  v_ind_diverted      VARCHAR2(3);
  v_long_ship_name    VARCHAR2(50);
  v_parcel_code       CHAR;
  v_parcel_user_name  VARCHAR2(50);
  v_last_updated_by   VARCHAR2(50);

BEGIN
  SELECT user_name,
         ind_diverted
  INTO v_user_name,
       v_ind_diverted
  FROM shipping_splits s
  INNER JOIN  shipping_customs_info c ON s.seq = c.split_seq
  WHERE s.seq = p_split_seq;


  SELECT get_long_ship_name(i.ship_name) long_ship_name,
         i.parcel_code,
         nvl(p.user_name, ''),
         i.last_updated_by
  INTO v_long_ship_name,
       v_parcel_code,
       v_parcel_user_name,
       v_last_updated_by
  FROM shipping_instruction_master i
  INNER JOIN parcels p ON i.ship_name = p.ship_name
  AND i.visit_number = p.visit_number
  AND i.parcel_code = p.parcel_code
  WHERE i.instruction_seq = p_instruction_seq;

  IF v_ind_diverted = 'YES' THEN
      v_to := emails_per_user(v_user_name, 'CUSTOMS_DIV_USERS');
      v_cc := 'shippingopsplanning@rbct.co.za;'||get_email_for_login_id(v_last_updated_by);
      v_subj := 'MV ' || v_long_ship_name || ' - Parcel Code ' || v_parcel_code|| ': Customs information request' ;

      v_mess := 'Good day ' || v_user_name || '<br /><br />';
      v_mess := v_mess || '<p>' || v_parcel_user_name || ' has requested that you capture your customs details for your split on the subject parcel.</p>';
      v_mess := v_mess || '<p>Please follow the link below to login and edit your customs details. </p><br />';
      v_mess := v_mess || '<a href="https://info.rbct.co.za/Ships/CustomsSplit?SEQUENCE='||To_Char(p_split_seq)||Chr(38)||'INSTR_SEQ='||To_Char(p_instruction_seq)||'">Customs Information Form</a><br /><br /><br />';
      v_mess := v_mess || 'Kind regards<br />';
      v_mess := v_mess || '<i>RBCT Ops Planning Team.</i>';

      email('No-Reply-Ops@rbct.co.za',v_to,v_subj,null,v_mess,v_cc,null);
  END IF;


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.customs_diversion_request Error - '||v_sqlerrm);
        Exception when others then null;
    end;

END;


PROCEDURE controlling_party_application (p_controlling_id NUMBER) IS
  v_sqlerrm         VARCHAR2(1000);
  v_to              VARCHAR2(2000);
  v_mess            VARCHAR2(2000);
  v_cc              VARCHAR2(200);
  v_subj            VARCHAR2(200);
  v_submitted_by    VARCHAR2(256);
  v_status          VARCHAR2(256);
  v_user_name       VARCHAR2(100);
  v_ship_name       VARCHAR2(256);
  v_visit_number    NUMBER;
  v_first_layday    DATE;
  v_last_layday     DATE;


BEGIN
  SELECT status,
         submitted_by,
         user_name,
         ship_name,
         visit_number
  INTO v_status,
       v_submitted_by,
       v_user_name,
       v_ship_name,
       v_visit_number
  FROM shipping_cp_master
  WHERE controlling_id = p_controlling_id;

  SELECT first_layday,
         last_layday
  INTO v_first_layday,
       v_last_layday
  FROM visits
  WHERE ship_name = v_ship_name
  AND visit_number = v_visit_number;

  v_mess := ' ';
  IF v_status = 'PENDING' THEN
      v_to := 'shippingopsplanning@rbct.co.za;';
      v_cc := get_email_for_login_id(v_submitted_by);
      v_subj :='MV '||get_long_ship_name(v_ship_name) ||' : Controlling Party Application Submitted by ' || InitCap(v_user_name);
      v_mess := 'Good day <br /><br />';
      v_mess := v_mess || '<p>' || InitCap(v_user_name) || ' has applied for controllership over parcels on the ' || get_long_ship_name(v_ship_name) || ' visit number ' || To_Char(v_visit_number) || '.</p>';
      v_mess := v_mess || '<p>Please follow the link below to action: </p>';
      v_mess := v_mess || '<a href="https://info.rbct.co.za/Ships/VesselVisitDetails?SHIP_NAME='||v_ship_name||Chr(38)||'FROM='|| To_Char(v_first_layday, 'YYYY-MM-DD')||Chr(38) ||'TO='|| To_Char(v_last_layday, 'YYYY-MM-DD') ||'">Controlling Party</a><br /><br />';
      v_mess := v_mess || 'Regards<br />';
      v_mess := v_mess || '<i>RBCT Ops Planning Team</i>';
  ELSIF v_status = 'ACC' OR v_status = 'REJ' THEN
      v_to := get_email_for_login_id(v_submitted_by) || emails_per_user(v_user_name, 'GROUP_EMAIL');
      v_cc := 'shippingopsplanning@rbct.co.za;';
      v_subj := 'MV '||get_long_ship_name(v_ship_name) ||' : Controlling Party Application ' || CASE v_status WHEN 'ACC' THEN 'Accepted' WHEN 'REJ' THEN 'Rejected' ELSE '' END;
      v_mess := 'Good day <br /><br />';
      v_mess := v_mess || '<p>Your application for controllership on the ' || get_long_ship_name(v_ship_name) || ' visit number ' || To_Char(v_visit_number) || ' has been '|| (CASE v_status WHEN 'ACC' THEN 'accepted' WHEN 'REJ' THEN 'rejected' ELSE '' END) ||'.</p>';
      v_mess := v_mess || '<p>You may now go ahead and capture your controlling party documentary requirements: </p>';
      v_mess := v_mess || '<a href="https://info.rbct.co.za/Ships/VesselVisitDetails?SHIP_NAME='||v_ship_name||Chr(38)||'FROM='|| To_Char(v_first_layday, 'YYYY-MM-DD')||Chr(38) ||'TO='|| To_Char(v_last_layday, 'YYYY-MM-DD') ||'">Controlling Party Documents</a><br /><br />';
      v_mess := v_mess || 'Regards<br />';
      v_mess := v_mess || '<i>RBCT Ops Planning Team</i>';
  END IF;

  IF v_mess <> ' ' THEN
    --  v_cc := v_cc || 'vdegois@rbct.co.za;';
      email('No-Reply-Ops@rbct.co.za',v_to,v_subj,null,v_mess,v_cc,null);
  END IF;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.controlling_party_application controlling_id:'||To_Char(p_controlling_id)||' Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE update_planned_parcel (p_parcel_sequence NUMBER)
IS
    --declare
    v_user_name         VARCHAR2(100);
    v_nominated_by      VARCHAR2(100);
    v_grade_name        VARCHAR2(50);
    v_nominated_tons    NUMBER;
    v_nominated_date    DATE;
    v_visit_sequence    NUMBER;
    v_laycan_from       DATE;
    v_laycan_to         DATE;
    v_eta               DATE;
    v_long_ship_name    VARCHAR2(100);
    v_email             VARCHAR2(4000);
    v_subject           VARCHAR2(200);
    vmess               VARCHAR2(4000);
    v_sqlerrm           VARCHAR2(1000);
    v_nomitated_email   VARCHAR2(1000);
    v_deadweight        NUMBER;
    v_IMO               NUMBER;
    v_LOA               NUMBER;
    v_Year_Build        VARCHAR2(4);
    v_NOR               DATE;
    v_bcc               VARCHAR2(1000);
    v_ISSUE             VARCHAR2(100);
    v_changed_by        VARCHAR2(100);
    v_changed_date      DATE;
    v_planned           NUMBER;
    v_alloc             NUMBER;
    v_export            NUMBER;
    v_parent            VARCHAR2(100);
    v_count             NUMBER;


BEGIN
    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence,
            LAST_CHANGED_DATE,
            LAST_CHANGED_BY

    INTO    v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence,
            v_changed_date,
            v_changed_by
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  long_ship_name,
            laycan_from,
            laycan_to,
            eta,
            dead_weight,
            v.imo,
            length_oa,
            To_Char(built,'yyyy'),
            notice_received_date,
            type_description
    into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta,
            v_deadweight,
            v_IMO,
            v_LOA,
            v_Year_Build,
            v_NOR ,
            v_ISSUE
    FROM planned_visits v, ships s , nor_issue_types
    WHERE v.visit_sequence = v_visit_sequence
    AND  v.ship_name = s.ship_name
    AND nor_issue = type_code(+);


     SELECT email_address
     INTO v_nomitated_email
     FROM planned_visits v,  user_web_logins  u
     WHERE v.visit_sequence =  v_visit_sequence
     AND u.login_id = v_nominated_by;

    IF Trunc(v_laycan_from,'month') = Trunc(SYSDATE,'month') THEN
           SELECT Count(*)
          INTO v_count
          FROM  allocation_throughput_month
          WHERE allocated_month = Trunc(v_laycan_from,'month')
          AND user_name = v_user_name;

          IF v_count > 0 THEN
              SELECT Nvl(parent_user_name,user_name)
              INTO v_parent
              FROM  allocation_throughput_month
              WHERE allocated_month = Trunc(v_laycan_from,'month')
              AND user_name = v_user_name;


              SELECT Sum(planned_tonnage),Sum(real_allocation), Sum(export_tons)
              INTO v_planned, v_alloc, v_export
              FROM  allocation_throughput_month
              WHERE allocated_month = Trunc(v_laycan_from,'month')
              AND Nvl(parent_user_name,user_name) = v_parent;

          END IF ;
    END IF;


    v_subject := 'MV '|| v_long_ship_name ||' : Updated Parcel Nomination'  ;

    v_email:='nominations@rbct.co.za; '||v_nomitated_email;
    --v_email:= 'hwalters@rbct.co.za;lgerber@rbct.co.za';
    v_bcc := emails_per_user(v_user_name, 'SHIPS_NOMS');
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>Updated planned parcel for ' || v_long_ship_name ||'. </p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Vessel :</td><td>'||v_long_ship_name||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'||to_char(v_laycan_from,'yyyy-mm-dd')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||to_char(v_laycan_to,'yyyy-mm-dd')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'||to_char(v_eta,'yyyy-mm-dd hh24:mi')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated by :</td><td>'||v_nominated_by||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'||to_char(v_nominated_date,'yyyy-mm-dd hh24:mi')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'||v_Grade_name||'</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Tonnage :</td><td>'||to_char(v_nominated_tons,'9,999,999')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Dead Weight :</td><td>'||to_char(v_deadweight,'9,999,999')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>IMO :</td><td>'||to_char(v_imo)||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>LOA :</td><td>'||to_char(v_loa)||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Year Build :</td><td>'||v_year_build||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>NOR date :</td><td>'||to_char(v_nor,'yyyy-mm-dd hh24:mi')||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>NOR Issue :</td><td>'||to_char(v_ISSUE)||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Changed By :</td><td>'||to_char(v_changed_by)||'</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Changed Date :</td><td>'||to_char(v_changed_date,'yyyy-mm-dd hh24:mi')||'</td></tr>';

    vmess := vmess || '</table><br/><br/>';

    IF Trunc(v_laycan_from,'month') = Trunc(SYSDATE,'month') AND v_count > 0  THEN

        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>'||v_parent||' Entitlement Summary MTD :</b></td></tr>';

        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Entitlement :</td><td>'|| To_Char(v_alloc,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Actual Export :</td><td>'||To_Char(v_export,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>En Route Vessels :</td><td>'|| To_Char(v_planned,'999,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>REMAINING ENTITLEMENT :</td><td>'||  To_Char(v_alloc-v_export-v_planned,'999,999,999')|| '</td></tr>';
        vmess := vmess || '</table><br/>';
    END IF;


    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    /********* PLEASE DO NOT DELETE/REMOVE, SAM LETSASA de-activated this emailer as per OPS PLANNING(VALENCIA) instructions [2022-03-24] *********/
    --email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_bcc, null);
    INSERT INTO syslog VALUES ('DEBUG', SYSDATE, 'sp_update_planned_parcel procedure ran successfully, but it has been deactivated');
    /**********************************************************************************************************************************************/

    -- Automated Clearing:
    clearing_vessel_nomination (p_parcel_sequence, 'UPDATED');


  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.update_planned_parcel seq '||p_parcel_sequence||' Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE substitute_parcel (p_parcel_sequence NUMBER)
IS
--declare
v_user_name VARCHAR2(100);
v_nominated_by VARCHAR2(100);
v_grade_name VARCHAR2(30);
v_nominated_tons NUMBER;
v_nominated_date DATE;
v_visit_sequence NUMBER;
v_laycan_from DATE  ;
v_laycan_to DATE;
v_eta DATE;
v_long_ship_name VARCHAR2(100);
v_email   VARCHAR2(2000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_substitues_the VARCHAR2(20);
v_substituted_by VARCHAR2(20);
v_substituted_date  DATE;
v_long_ship_name_sub VARCHAR(100);
v_nomitated_email VARCHAR2(2000);
v_substituted_email VARCHAR2(2000);
v_bcc VARCHAR2(1000);
v_action VARCHAR2(50) := 'VESSEL_SUB';
v_ship_name VARCHAR2(50);

v_cnt NUMBER;

BEGIN

    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence,
            substitues_the,
            substituted_by,
            substituted_date
    INTO    v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence,
            v_substitues_the,
            v_substituted_by,
            v_substituted_date
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  long_ship_name,
            laycan_from,
            laycan_to,
            eta,
			s.ship_name
    into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta,
            v_ship_name
    FROM planned_visits v, ships s
    WHERE v.visit_sequence =  v_visit_sequence
    AND v.ship_name = s.ship_name;

    SELECT  long_ship_name
    into    v_long_ship_name_sub
    FROM  ships s
    WHERE  s.ship_name = v_substitues_the;


    SELECT Count(*) INTO v_cnt
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence =  v_visit_sequence
    AND u.login_id = v_nominated_by ;

    IF (v_cnt = 1) THEN

      SELECT email_address
      INTO v_nomitated_email
      FROM planned_visits v,  user_web_logins  u
      WHERE v.visit_sequence =  v_visit_sequence
      AND u.login_id = v_nominated_by ;

    ELSE
       v_nomitated_email := 'nominations@rbct.co.za';
    END IF;

    SELECT Count(*) INTO v_cnt
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence =  v_visit_sequence
    AND u.login_id = v_substituted_by ;

    IF (v_cnt = 1) THEN


    SELECT email_address
    INTO v_substituted_email
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence =  v_visit_sequence
    AND u.login_id = v_substituted_by ;

    ELSE
       v_substituted_email := 'nominations@rbct.co.za';
    END IF;


    v_subject := 'MV '|| v_long_ship_name ||'/MV '|| v_long_ship_name_sub ||' : Vessel substitution';
    v_bcc := emails_per_user(v_user_name,'SHIPS_NOMS');
   -- Dbms_Output.put_line('bcc:'||v_bcc)  ;
    v_email:='nominations@rbct.co.za;BMunien@rbct.co.za;'||v_nomitated_email||';'||v_substituted_email;
    -- Dbms_Output.put_line('email:'||v_email)  ;

--    v_email:='hwalters@rbct.co.za';
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>Vessel ' || v_long_ship_name ||' substituted the '||v_long_ship_name_sub||'. </p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated by :</td><td>'||v_nominated_by|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'|| To_Char(v_nominated_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_Grade_name|| '</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Tonnage :</td><td>'|| To_Char(v_nominated_tons,'9,999,999') || '</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Substituted at :</td><td>'|| To_Char(v_substituted_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Substituted by :</td><td>'|| v_substituted_by|| '</td></tr>';

    vmess := vmess || '</table><br/>';

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,null);

    IMO_Compliant_ship(v_ship_name,v_action,v_user_name);

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog
        (PRIORITY,TIME_OF_ERROR,MESSAGE)
         values ('ERR',sysdate,'shiploadings_emails.parcel_substition Error - parcel seq:  ' || To_Char(p_parcel_sequence) || ' err: ' ||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE withdrawn_parcel (p_parcel_sequence NUMBER)
IS
--declare
v_user_name VARCHAR2(100);
v_nominated_by VARCHAR2(100);
v_grade_name VARCHAR2(50);
v_nominated_tons NUMBER;
v_nominated_date DATE;
v_visit_sequence NUMBER;
v_laycan_from DATE  ;
v_laycan_to DATE;
v_eta DATE;
v_long_ship_name VARCHAR2(100);
v_email   VARCHAR2(1000) ;
v_subject  VARCHAR2(200) ;
vmess VARCHAR2(2000);
v_sqlerrm VARCHAR2(1000);
v_withdrawn_by VARCHAR2(20);
v_withdrawn_date DATE;
v_nomitated_email VARCHAR2(1000);
v_bcc VARCHAR2(1000);


BEGIN
    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence,
            withdrawn_by,
            withdrawn_date
    INTO    v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence ,
            v_withdrawn_by,
            v_withdrawn_date
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  long_ship_name,
            laycan_from,
            laycan_to,
            eta
    into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta
    FROM planned_visits v, ships s
    WHERE v.visit_sequence = v_visit_sequence
    AND v.ship_name = s.ship_name;

    SELECT email_address
    INTO v_nomitated_email
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence =  v_visit_sequence
    AND u.login_id = v_nominated_by;

    v_subject := 'MV '|| v_long_ship_name || ' : Parcel Withdrawn' ;
    v_bcc := emails_per_user(v_user_name,'SHIPS_NOMS');

    v_email:='nominations@rbct.co.za;'||v_nomitated_email;
    --v_email:='hwalters@rbct.co.za';
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>Parcel withdrawn from ' || v_long_ship_name ||'. </p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated by :</td><td>'||v_nominated_by|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'|| To_Char(v_nominated_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_Grade_name|| '</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Tonnage :</td><td>'|| To_Char(v_nominated_tons,'9,999,999') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Withdrawn by :</td><td>'|| v_Withdrawn_by|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Nominated at :</td><td>'|| To_Char(v_withdrawn_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';

    vmess := vmess || '</table><br/>';

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    --email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,'lgerber@rbct.co.za');
    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_bcc, null);

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.withdrawn_parcel Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;


PROCEDURE ceded_parcel (p_parcel_sequence NUMBER)
IS
    --declare
    v_user_name             VARCHAR2(100);
    v_nominated_by          VARCHAR2(100);
    v_grade_name            VARCHAR2(50);
    v_nominated_tons        NUMBER;
    v_nominated_date        DATE;
    v_visit_sequence        NUMBER;
    v_laycan_from           DATE;
    v_laycan_to             DATE;
    v_eta                   DATE;
    v_long_ship_name        VARCHAR2(100);
    v_email                 VARCHAR2(1000);
    v_subject               VARCHAR2(200);
    vmess                   VARCHAR2(2000);
    v_sqlerrm               VARCHAR2(1000);
    v_ceded_from            VARCHAR2(20);
    v_ceded_by              VARCHAR2(20);
    v_ceded_date            DATE;
    v_long_ship_name_ceded  VARCHAR2(100);
    v_bcc                   VARCHAR2(2000);

BEGIN
    SELECT  user_name,
            nominated_by,
            nominated_date,
            grade_name,
            nominated_tons,
            visit_sequence,
            ceded_from,
            ceded_by,
            ceded_date
   INTO     v_user_name,
            v_nominated_by,
            v_nominated_date,
            v_grade_name,
            v_nominated_tons,
            v_visit_sequence,
            v_ceded_from,
            v_ceded_by,
            v_ceded_date
    FROM planned_parcels
    WHERE parcel_sequence = p_parcel_sequence;

    SELECT  long_ship_name,
            laycan_from,
            laycan_to,
            eta
    into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta
    FROM planned_visits v, ships s
    WHERE v.visit_sequence = v_visit_sequence
    AND v.ship_name = s.ship_name;


    v_subject := 'MV ' || v_long_ship_name||' from MV '||v_ceded_from ||' : New Ceded parcel' ;
  --  v_bcc := emails_per_user(v_user_name,'SHIPS_NOMS')||emails_per_user(v_ceded_from,'SHIPS_NOMS');

    v_email:='nominations@rbct.co.za';
  --  v_email:='hwalters@rbct.co.za';
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>New parcel ceded for ' || v_long_ship_name ||' from '||v_ceded_from||'. </p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>User :</td><td>'|| v_user_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_Grade_name|| '</td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Tonnage :</td><td>'|| To_Char(v_nominated_tons,'9,999,999') || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ceded by :</td><td>'||v_ceded_by || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ceded at :</td><td>'|| To_Char(v_ceded_date,'yyyy-mm-dd hh24:mi')|| '</td></tr>';

    vmess := vmess || '</table><br/>';

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

    /***********************/
    --email cedee
    /***********************/

    /****** PLEASE DO NOT DELETE/REMOVE, Sam de-activated this emailer as per Val instructions [2022-03-24]
     v_bcc := emails_per_user(v_user_name,'SHIPS_NOMS');
      --email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,'lgerber@rbct.co.za');
     email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_bcc, null);
    *******************************************************************************************************/

    /***********************/
     -- email ceder
    /***********************/

    /****** PLEASE DO NOT DELETE/REMOVE, Sam de-activated this emailer as per Val instructions [2022-03-24]
     v_bcc := emails_per_user(v_ceded_from,'SHIPS_NOMS');
     --email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_bcc,'lgerber@rbct.co.za');
     email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_bcc, null);
    *******************************************************************************************************/

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                      values ('ERR',sysdate,'shiploadings_emails.ceded_parcel Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;

PROCEDURE parcel_ceded_request(p_visit_sequence NUMBER, p_parcel_sequence_from NUMBER, p_parcel_sequence_to NUMBER)
IS
--declare
  v_user_name            VARCHAR2(100);
  v_nominated_by         VARCHAR2(100);
  v_grade_name           VARCHAR2(10);
  v_nominated_tons       NUMBER;
  v_nominated_date       DATE;
  v_visit_sequence       NUMBER;
  v_laycan_from          DATE;
  v_laycan_to            DATE;
  v_eta                  DATE;
  v_long_ship_name       VARCHAR2(100);
  v_email                VARCHAR2(1000);
  v_email_cc             VARCHAR2(1000);
  v_subject              VARCHAR2(200);
  vmess                  VARCHAR2(2000);
  v_sqlerrm              VARCHAR2(1000);
  v_ceded_from           VARCHAR2(50);
  v_ceded_to             VARCHAR2(50);
  v_ceded_by             VARCHAR2(20);
  v_ceder_name           VARCHAR2(50);
  v_ceded_date           DATE;
  v_long_ship_name_ceded VARCHAR2(100);

BEGIN
    SELECT  ceded_to,
            nominated_tons_to,
            visit_sequence,
            ceded_from,
            ceded_to,
            ceded_by,
            ceded_date
    INTO    v_user_name,
            v_nominated_tons,
            v_visit_sequence,
            v_ceded_from,
            v_ceded_to,
            v_ceded_by,
            v_ceded_date
    FROM planned_parcels_cede_requests
    WHERE visit_sequence     = p_visit_sequence
    AND parcel_sequence_from = p_parcel_sequence_from
    AND parcel_sequence_to   = p_parcel_sequence_to;

    SELECT  long_ship_name,
            laycan_from,
            laycan_to,
            eta
    into    v_long_ship_name,
            v_laycan_from,
            v_laycan_to,
            v_eta
    FROM planned_visits v, ships s
    WHERE v.visit_sequence = v_visit_sequence
    AND v.ship_name        = s.ship_name;

    SELECT DISTINCT first_name INTO v_ceder_name
    FROM user_web_logins
    WHERE lower(login_id) = lower(v_ceded_by);

    v_subject  := 'MV '||v_long_ship_name||' from '||v_ceded_from||': Accept Ceded Parcel';
    v_email    := 'nominations@rbct.co.za; '||emails_per_user(v_ceded_to, 'SHIPS_NOMS');
    v_email_cc := emails_per_user(v_ceded_from, 'SHIPS_NOMS');

     v_email := REPLACE(v_email, ' ', '');
    --v_email:='samsonjl@rbct.co.za';

    vmess := '';
    vmess := vmess||'<div style="font-family: Lucida Sans Unicode, Lucida Grande, sans-serif; font-size: 11pt;">';
    vmess := vmess||'<p>Good Day,</p>';
    vmess := vmess||'<p>New parcel ceded for '||v_long_ship_name||' from '||v_ceded_from||', to '||v_ceded_to||'.</p>';
    vmess := vmess||'<table border="1" style="font-family: Lucida Sans Unicode, Lucida Grande, sans-serif; font-size: 11pt; border-color: gray; border-style: solid; border-width: thin; border-collapse: collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess||'<tr><td colspan="2" style="background-color: #000; color: #fff; text-align: center;">Cede Details:</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Ship name</td><td style="width: 250px;">'||v_long_ship_name||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Laycan from</td><td style="width: 250px;">'||to_char(v_laycan_from, 'yyyy-mm-dd')||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Laycan to</td><td style="width: 250px;">'||to_char(v_laycan_to, 'yyyy-mm-dd')||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>ETA</td><td style="width: 250px;">'||to_char(v_eta, 'yyyy-mm-dd hh24:mi')||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Ceded to</td><td style="width: 250px;">'||v_user_name||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Ceded tonnage</td><td style="width: 250px;">'||to_char(v_nominated_tons, '9,999,999')||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Ceded by</td><td style="width: 250px;">'||v_ceder_name||' '||Chr(38)||'mdash; '||v_ceded_from||'</td></tr>';
    vmess := vmess||'<tr><td style="width: 200px; text-align: left;"><b>Ceded at</td><td style="width: 250px;">'||to_char(v_ceded_date, 'yyyy-mm-dd hh24:mi')||'</td></tr>';
    vmess := vmess||'</table><br/>';

    vmess := vmess||'<p><b>To Cancel, Accept or Reject -> click on: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||v_visit_sequence||'">Nominated Visit Detail</a></b></p><br/>';
    vmess := vmess||'<p>Regards,<br />';
    vmess := vmess||'<strong>RBCT Ops Planning Team</strong></p>';
    vmess := vmess||'</div>';

    email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, v_email_cc);


  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;

    BEGIN
        INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
            VALUES ('ERR', SYSDATE, 'shiploadings_emails.parcel_ceded_request Error - '||v_sqlerrm);
        EXCEPTION WHEN OTHERS THEN NULL;
    END;
END;

/**************      PLEASE DON'T REMOVE THIS PROCEDURE  *******************
/* Sam has modified and simplified to the one below, as per Val instruction.
/**************      Testing stage. (2021-09-22)        ********************
PROCEDURE cleared_vessel (p_visit_sequence NUMBER)
IS
  --declare
  v_user_name VARCHAR2(100);
  v_nominated_by VARCHAR2(100);
  v_grade_name VARCHAR2(10);
  v_nominated_tons NUMBER;
  v_nominated_date DATE;
  v_visit_sequence NUMBER;
  v_laycan_from DATE  ;
  v_laycan_to DATE;
  v_eta DATE;
  v_long_ship_name VARCHAR2(100);
  v_email   VARCHAR2(1000) ;
  v_subject  VARCHAR2(200) ;
  vmess VARCHAR2(2000);
  v_sqlerrm VARCHAR2(1000);
  v_cleared_date DATE;
  v_cleared_by VARCHAR2(20);
  v_ceded_date DATE;
  v_recipient VARCHAR(1000);
  v_bcc VARCHAR(1000);

  v_recipients VARCHAR(1000);
  v_bccs VARCHAR2(2000)     ;
  v_long_ship_name_ceded VARCHAR2(100);
  v_grd VARCHAR2(100);


  CURSOR curr_parcels IS
    SELECT * FROM planned_parcels
    WHERE  visit_sequence = p_visit_sequence
    AND withdrawn_date IS NULL;

  CURSOR recipients IS
    SELECT lower(email_address) email_address
    FROM planned_visits v,  user_web_logins  u
    WHERE v.visit_sequence = p_visit_sequence
    AND u.login_id = cleared_by

    UNION
    SELECT lower(email_address) email_address
    FROM planned_visits v,  user_web_logins u
    WHERE v.visit_sequence = p_visit_sequence
    AND upper(u.login_id) = nominated_by

    UNION
    SELECT  lower(email_address) email_address
    FROM planned_parcels v,  user_web_logins  u
    WHERE v.visit_sequence = p_visit_sequence
    AND u.login_id = nominated_by;

  CURSOR bccs IS
    SELECT distinct email_address
    FROM planned_parcels v
    INNER JOIN   rbct_user_logins   ru
    ON ru.user_name = v.user_name
    INNER JOIN  user_web_logins u
    ON u.login_id = ru.login_id  AND ind_active =1
    WHERE   v.visit_sequence =     p_visit_sequence
    AND withdrawn_date IS NULL
    AND active = 1  ;


BEGIN

    SELECT  long_ship_name,
            cleared_date,
            cleared_by,
            laycan_from,
            laycan_to ,
            eta
    INTO    v_long_ship_name,
            v_cleared_date,
            v_cleared_by,
            v_laycan_from,
            v_laycan_to,
            v_eta
    FROM planned_visits v, ships s
    WHERE v.visit_sequence = p_visit_sequence
    AND v.ship_name = s.ship_name ;

    v_recipients := '';

    for rec in recipients loop
          v_recipient := rec.email_address;
          v_recipients := v_recipient||','||v_recipients;
    END LOOP;
    v_recipients :=  'nominations@rbct.co.za'||','||v_recipients;

    v_subject := 'MV ' ||v_long_ship_name || ' : Vessel Cleared' ;

    v_email:= v_recipients;
   -- v_email:='hwalters@rbct.co.za';
    vmess :='';
    vmess := vmess || 'Good Day,<br/><br/><p>Vessel ' || v_long_ship_name ||' cleared on '||To_Char(v_cleared_date,'yyyy-mm-dd')||'. </p>';
    vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| v_long_ship_name|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan from :</td><td>'|| To_Char(v_laycan_from,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Laycan to :</td><td>'||  To_Char(v_laycan_to,'yyyy-mm-dd')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>ETA :</td><td>'|| To_Char(v_eta,'yyyy-mm-dd hh24:mi')|| '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Cleared by :</td><td>'||v_cleared_by || '</td></tr>';
    vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Date cleared :</td><td>'|| To_Char(v_cleared_date,'yyyy-mm-dd')|| '</td></tr>';

    v_grd := '';
	  FOR grd IN curr_parcels loop
        v_grd := v_grd || grd.grade_name || ', ';
    END LOOP;

	  v_grd :=  substr(v_grd,1, length(v_grd)-2);
	  vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'||v_grd || '</td></tr>';

    vmess := vmess || '</table><br/>';

    vmess := vmess || '<p>For more detail: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||p_visit_sequence||'">Nominated Visit Detail</a></p>';
    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i><br/>';

    FOR pp IN curr_parcels loop
        v_bccs := emails_per_user(pp.user_name,'SHIPS_NOMS');
        email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_bccs,null);

    END LOOP;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.cleared_vessel Error - '||v_sqlerrm);
        Exception when others then null;
    end;
END;
*/

PROCEDURE cleared_vessel (p_visit_sequence NUMBER)
IS
  --declare
  v_email             VARCHAR2(1000);
  v_subject           VARCHAR2(200);
  vmess               VARCHAR2(2000);
  v_sqlerrm           VARCHAR2(1000);
  v_long_ship_name    VARCHAR2(100);
  v_laycan_from       DATE;
  v_laycan_to         DATE;
  v_eta               DATE;
  v_cleared_date      DATE;
  v_cleared_by        VARCHAR2(20);
  v_rbct_user_email   VARCHAR2(100);
  v_email_cc          VARCHAR2(2000);


  CURSOR curr_parcels IS
    SELECT user_name, nominated_by, nominated_date,
           nvl(grade_name, '-') grade_name, nominated_tons
    FROM planned_parcels
    WHERE visit_sequence = p_visit_sequence
    AND withdrawn_date is null
    ORDER BY nominated_date;


BEGIN

    SELECT  long_ship_name,
            cleared_date,
            cleared_by,
            laycan_from,
            laycan_to,
            eta
    INTO    v_long_ship_name,
            v_cleared_date,
            v_cleared_by,
            v_laycan_from,
            v_laycan_to,
            v_eta
    FROM planned_visits v, ships s
    WHERE v.visit_sequence = p_visit_sequence
    AND v.ship_name        = s.ship_name;


    FOR p IN curr_parcels LOOP
      SELECT
        lower(email_address)||'; ' email_address
        INTO v_email
      FROM user_web_logins u
      INNER JOIN rbct_user_logins r
      ON u.login_id    = r.login_id
      WHERE u.login_id = p.nominated_by
      AND r.user_name  = p.user_name;


      IF v_cleared_by = 'TCS Auto' THEN
        SELECT
         '' INTO v_rbct_user_email
        FROM dual;

      ELSE
        SELECT email_address INTO v_rbct_user_email
        FROM (
          SELECT
            lower(email_address)||'; ' email_address
          FROM user_web_logins u
          WHERE login_id = v_cleared_by

          UNION
          SELECT '' email_address
          FROM dual
          WHERE NOT exists (SELECT email_address
                            FROM   user_web_logins u
                            WHERE login_id = v_cleared_by )
          );
      END IF;

      v_subject := 'MV '||v_long_ship_name||' : Vessel Cleared';

      vmess := '';
      vmess := vmess||'<div style="font-family: Calibri; font-size: 12pt;">';
      vmess := vmess||'<p>Good day,</p>';
      vmess := vmess||'<p>Vessel MV ' || v_long_ship_name ||' was cleared on '||to_char(v_cleared_date, 'yyyy-mm-dd')||'. </p>';
      vmess := vmess||'<table border=1 style="border-color: gray;border-style: solid;border-width: thin;border-collapse: collapse" cellpadding="8" cellspacing="0">';
      vmess := vmess||'<tr><td colspan="2" style="background-color: lightgrey"><b>Details :</b></td></tr>';

      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Ship Long Name :</td><td>'||v_long_ship_name||'</td></tr>';
      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Laycan from :</td><td>'||to_char(v_laycan_from, 'yyyy-mm-dd')||'</td></tr>';
      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Laycan to :</td><td>'||to_char(v_laycan_to, 'yyyy-mm-dd')||'</td></tr>';
      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>ETA :</td><td>'||to_char(v_eta, 'yyyy-mm-dd hh24:mi')||'</td></tr>';
      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Cleared by :</td><td>'||v_cleared_by||'</td></tr>';
      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Date cleared :</td><td>'||to_char(v_cleared_date, 'yyyy-mm-dd')||'</td></tr>';

      vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Grade(s) :</td><td>'||p.grade_name||'</td></tr>';
	    vmess := vmess||'<tr><td style="width: 150px;text-align: right"><b>Tonnage(s) :</td><td>'||to_char(p.nominated_tons, '9,999,999')||'</td></tr>';

      vmess := vmess||'</table><br/>';

      vmess := vmess||'<p>For more details: <a href="https://info.rbct.co.za/PlannedVisits/Edit?seq='||p_visit_sequence||'">Nominated Visit Detail</a></p>';
      vmess := vmess||'<p>Regards,<br/><b>RBCT Ops Planning Team</b></p>';
      vmess := vmess||'</div>';

      v_email    := v_email||v_rbct_user_email||'nominations@rbct.co.za;';
      v_email_cc := emails_per_user(p.user_name, 'SHIPS_NOMS');

      email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, lower(v_email_cc), null);

    END LOOP;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
        VALUES ('ERR', SYSDATE, 'shiploadings_emails.cleared_vessel Error - '||v_sqlerrm);

    EXCEPTION WHEN OTHERS THEN NULL;
    END;
END;


FUNCTION emails_per_user(p_user_name VARCHAR2, p_email_type VARCHAR2)  RETURN VARCHAR2 AS
  v_emails VARCHAR2(4000);

BEGIN
  SELECT em
  INTO v_emails
  FROM
  ( SELECT rtrim (xmlagg (xmlelement (e, email || '; ')).extract ('//text()'), ', ')  em
    FROM
     (
      SELECT DISTINCT  email
      FROM emails_per_type
      WHERE user_name = p_user_name
      AND email_type = p_email_type
      AND ind_active = 'YES'
     )  emails
  );

  RETURN (v_emails);

END;


FUNCTION get_email_for_login_id (p_login_id VARCHAR2) RETURN VARCHAR2 AS
  v_email_address VARCHAR2(200);

BEGIN
  SELECT email_address
  INTO v_email_address
  FROM user_web_logins
  WHERE login_id = p_login_id;

  v_email_address := v_email_address || ';';

  RETURN(v_email_address);
END;

FUNCTION grades_per_parcel(p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR) RETURN VARCHAR2 AS
p_grades VARCHAR2(100);

BEGIN
    SELECT  gradeblend
            INTO p_grades
            FROM
            (
            SELECT  DISTINCT b.SHIP_NAME ,
                            b.VISIT_NUMBER  ,
                            b.PARCEL_CODE,
                      (select rtrim (xmlagg (xmlelement (e, grade_name || ', ')).extract ('//text()'), ', ')
                      from   (
                              SELECT DISTINCT SHIP_NAME ,
                                              VISIT_NUMBER  ,
                                              PARCEL_CODE ,
                                              grade_name
                              FROM     blends
                              order BY SHIP_NAME ,
                                    VISIT_NUMBER  ,
                                    PARCEL_CODE ,
                                    grade_name)
                              WHERE SHIP_NAME = b.SHIP_NAME
                              AND VISIT_NUMBER = b.VISIT_NUMBER
                              AND PARCEL_CODE = b.PARCEL_CODE
                              )    gradeblend

            FROM  blends b
            ORDER BY  b.SHIP_NAME , b.VISIT_NUMBER  , b.PARCEL_CODE
        )
    WHERE ship_name = p_ship_name
    AND parcel_code = p_parcel_code
    AND visit_number = p_visit_number;
    RETURN(p_grades);


END;

 PROCEDURE request_adjustment_asst(p_date DATE,
                                  p_ship_name VARCHAR2,
                                  p_long_ship_name VARCHAR2,
                                  p_visit_number NUMBER,
                                  p_parcel_code CHAR,
                                  p_bypassed NUMBER,
                                  p_reclaimed NUMBER,
                                  p_shipped NUMBER,
                                  p_diff NUMBER,
                                  p_user varchar2,
                                  p_result     IN OUT VARCHAR2)  as
  v_user_name           VARCHAR2(30);
  v_email               VARCHAR2(1000);
  v_subject             VARCHAR2(200);
  vmess                 VARCHAR2(2000);
  v_sqlerrm             VARCHAR2(1000);
  v_nomitated_email     VARCHAR2(100);
  v_recipient           VARCHAR2(100);
  v_recipients          VARCHAR2(5000);
  v_cc                  VARCHAR2(1000);

  BEGIN
       SELECT  full_user_name
       INTO v_user_name
       FROM tcs_users
       WHERE  Upper(os_user_id) = Upper(p_user);

        v_subject :=  'Adjustment Assistance : ' || p_long_ship_name || ', Parcel ' ||    p_parcel_code|| ', ('||To_Char(p_date,'yyyy-mm-dd')||')' ;

        v_email:='tcs@rbct.co.za';
      -- v_email:='hwalters@rbct.co.za';
        v_cc := 'kerasmus@rbct.co.za; ddupavillon@rbct.co.za; siya.nxumalo@rbct.co.za; bmunien@rbct.co.za; gperumal@rbct.co.za;';
        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p>Please adjust Shipped (Reclaimed and Bypassed) accordingly vessel: ' || p_long_ship_name ||', Parcel ' || p_parcel_code|| ', (' ||To_Char(p_date,'yyyy-mm-dd')||')'||'. </p>';
        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| p_long_ship_name|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Name :</td><td>'|| p_ship_name|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Visit :</td><td>'|| To_Char(p_visit_number)|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Parcel :</td><td>'|| p_parcel_code|| '</td></tr>';

        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Bypassed :</td><td>'|| To_Char(p_bypassed,'9,999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Reclaimed:</td><td>'|| To_Char(p_reclaimed,'9,999,999')|| '</td></tr>';

        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Shipped :</td><td>'|| To_Char(p_shipped,'9,999,999') || '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Difference :</td><td>'|| To_Char(p_diff,'9,999,999') || '</td></tr>';

        vmess := vmess || '</table><br/>';

        vmess := vmess || '<p>Please inform Ops Planning when this adjustment is done.</p>';
        vmess := vmess || 'Regards,<br/> <i>'||v_user_name||'</i>';

        vmess := vmess || '<p><b>To Assist -> Click on: <a href="http://tcsapp01:8001/OPSPlanning/VesselAdjustments?shipName='|| REPLACE(p_ship_name,' ','%20') ||Chr(38)||'visitNumber='||To_Char(p_visit_number)||Chr(38)||'workDate='||To_Char(p_date,'yyyy-mm-dd')||Chr(38)||'parcel='|| Upper(p_parcel_code) ||'">Vessel Adjustments</a></b></p>';

        email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_cc); --,'lgerber@rbct.co.za');
        COMMIT;

        p_result := 'Email Successful';

  END;


  PROCEDURE report_scale_deviation(
                                  p_batch NUMBER,
                                  p_user  VARCHAR2,
                                  p_result     IN OUT VARCHAR2)  AS

  v_primary_scale         VARCHAR2(15);
  v_user_name             VARCHAR2(30);
  v_email                 VARCHAR2(1000);
  v_subject               VARCHAR2(200);
  vmess                   VARCHAR2(2000);
  v_sqlerrm               VARCHAR2(1000);
  v_nomitated_email       VARCHAR2(100);
  v_recipient             VARCHAR2(100);
  v_recipients            VARCHAR2(5000);
  v_cc                    VARCHAR2(1000);
  v_train                 VARCHAR(20);
  v_batch_type            VARCHAR(5);
  v_ship_name             VARCHAR2(20);
  v_visit_number          NUMBER;
  v_parcel_code           CHAR;
  c_scale_name            VARCHAR2(10);
  c_scale_value           NUMBER(10);

   CURSOR c_scales IS
            SELECT GROUP_NAME||EQUIPMENT_NAME ,
                   accumulated_tons
            FROM scale_comparisons
            WHERE batch_number = p_batch
            AND EVER_MERGED = 'NO'
            ORDER BY PRIMARY DESC,group_naME, EQUIPMENT_NAME;


  BEGIN
       SELECT  full_user_name
       INTO v_user_name
       FROM tcs_users
       WHERE  Upper(os_user_id) = Upper(p_user);

       SELECT batch_type
       INTO v_batch_type
       FROM batches
       WHERE batch_number = p_batch;

       IF v_batch_type IN ('BYP','TIP') THEN
            SELECT rbct_train_name
            INTO v_train
            FROM train_batches
            WHERE batch_number = p_batch;
       END IF;

       IF v_batch_type = 'REC' THEN
          SELECT ship_name, visit_number, parcel_code
          INTO v_ship_name, v_visit_number, v_parcel_code
          FROM reclaims
          WHERE batch_number = p_batch;
      END IF;

      IF v_batch_type = 'SHI' THEN
          SELECT ship_name, visit_number, parcel_code
          INTO v_ship_name, v_visit_number, v_parcel_code
          FROM shiploadings
          WHERE batch_number = p_batch;
      END IF;


     SELECT GROUP_NAME||EQUIPMENT_NAME
     INTO v_primary_scale
     FROM scale_comparisons
     WHERE batch_number = p_batch
     AND PRIMARY = 'YES';

        v_subject :=  'SCALE DEVIATION : ' || v_primary_scale || ' under/overreading (Batch '||p_batch||')';

        v_email := 'technicians@internal.rbct.co.za';
        --v_email:='hwalters@rbct.co.za';
        v_cc  := 'tcs@rbct.co.za; gperumal@rbct.co.za; kerasmus@rbct.co.za; bmunien@rbct.co.za; OPSStocks@rbct.co.za;';
        --v_cc:='hwalters@rbct.co.za';

        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p>Please check the following scale(s) and give feedback.</p>';

        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Reported by :</td><td>'|| v_user_name || '</td></tr>';

        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Scale :</td><td>'|| v_primary_scale || '</td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Batch :</td><td>'|| To_Char(p_batch)|| '</td></tr>';

        IF v_batch_type IN ('REC','SHI') THEN
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship  Name :</td><td>'|| v_ship_name|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Visit :</td><td>'|| To_Char(v_visit_number)|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Parcel :</td><td>'|| v_parcel_code|| '</td></tr>';

        ELSIF v_batch_type IN ('BYP','TIP') THEN
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Train :</td><td>'|| v_train|| '</td></tr>';
        END IF;

        vmess := vmess || '</table><br/>';

        vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>All scales for this batch :</b></td></tr>';
        vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Scale</td><td><b>Value</td></tr>';

            OPEN c_scales;
            LOOP

              FETCH c_scales INTO c_scale_name, c_scale_value;
              EXIT WHEN c_scales%NOTFOUND;

              IF  c_scale_name = v_primary_scale THEN
                  vmess := vmess || '<tr  style="background-color:yellow"><td style="width : 150px;text-align:right">'||c_scale_name ||'</td><td>'|| c_scale_value || '</td></tr>';
              ELSE
                  vmess := vmess || '<tr><td style="width : 150px;text-align:right">'||c_scale_name ||'</td><td>'|| c_scale_value || '</td></tr>';
              END IF;

            END LOOP;
            CLOSE c_scales;

          vmess := vmess || '</table>';
          vmess := vmess || '<p style="color:grey;font-size:12px">Primary scale highlighted in yellow</p><br/>';

          vmess := vmess || '<p><b>Please note:  Incorrect scale readings can lead to under/over loading and contamination.</b></p>';

          IF v_batch_type IN ('REC','SHI') then
              vmess := vmess || '<p>For more information check the Edit Coal Dispatches screen : <a href="http://tcsapp01:8001/OPSPlanning/VesselAdjustments"> Edit Coal Dispatches </a></p>';

          ELSIF v_batch_type IN ('BYP','TIP') THEN
                 vmess := vmess || '<p>For more information check the Edit Coal Receipts screen : <a href="http://tcsapp01:8001/OPSPlanning/EditCoalReceipts"> Coal_Receipts </a></p>';

          END IF;

          vmess := vmess || 'Regards,<br/> <i>'||v_user_name||'</i>';

          email('tcs@rbct.co.za',v_email,v_subject,null,vmess,v_cc); --,'lgerber@rbct.co.za');

          COMMIT;

          p_result := 'Email Successful';

    EXCEPTION WHEN OTHERS THEN
      v_sqlerrm := SQLERRM;

      INSERT INTO syslog (priority,time_of_error,message)
      VALUES ('ERR', sysdate, 'shiploadings_emails.report_scale_deviation error: '||v_sqlerrm);

  END;


PROCEDURE Stowplan_Email(p_ship_name VARCHAR2, p_visit_number NUMBER, p_revision_number NUMBER)  IS
/***********************************************************************
/ Called from trigger stowplan_submitted_email_trig on stowplan_master
/ when new stowplan is submitted
/***********************************************************************/
  v_sqlerrm           VARCHAR2(2000);
  v_osuser            VARCHAR2(30);
  v_terminal          VARCHAR2(64);
  v_email             VARCHAR2(1000);
  v_cc                VARCHAR2(200);
  v_subject           VARCHAR2(200);
  v_mess              VARCHAR2(3000);
  v_long_ship_name    VARCHAR2(100);
  v_grades            VARCHAR2(100);
  v_draft             NUMBER;
  v_user              VARCHAR2(50);
  v_mail_string       VARCHAR2(2000);
  v_created_date      VARCHAR2(50);
  v_revision_number   NUMBER;

  BEGIN
      SELECT long_ship_name
      INTO  v_long_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      SELECT to_char(nvl2(revision_submission_date, revision_submission_date, initial_submission_date),'yyyy/mm/dd  hh24:mi')
      INTO   v_created_date
      FROM  stowplan_master
      WHERE ship_name  = p_ship_name
      AND visit_number = p_visit_number;

      v_subject := 'MV '||v_long_ship_name||': New Stowplan Vessel';

      v_email := 'opsplanningnominations@rbct.co.za;';
      v_cc    := 'samsonjl@rbct.co.za;';

      v_mess  := '';
      v_mess  := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
      v_mess  := v_mess||'<p>Good day,</p>';
      v_mess  := v_mess||'<p>A new stowplan for vessel <b>MV '||v_long_ship_name||'</b> - Revision <b>'||p_revision_number||'</b>, was submitted.</p>';
      v_mess  := v_mess||'<p>Submission date: <b>'||v_created_date||'.</b></p>';
      v_mess  := v_mess||'<p>For more information, please click: <a href="http://tcsapp01:8001/OPSPlanning/EditVisit?shipName='||replace(p_ship_name, ' ', '%20')||Chr(38)||'visitNumber='||p_visit_number||Chr(38)||'isNew=false">Edit Visit</a></p><br/>';

      v_mess  := v_mess||'<p>Kind Regards,<br/>';
      v_mess  := v_mess||'<strong>RBCT TCS Team</strong></p>';
      v_mess  := v_mess||'</div><br/>';

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc), null);

      COMMIT;

  Exception when others then
    v_sqlerrm := SQLERRM;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR', sysdate, 'shiploadings_emails.Stowplan_Email Error '||p_ship_name||' '||p_visit_number||' - '||v_sqlerrm);
        Exception when others then null;
    end;
  END;


PROCEDURE Stowplan_Accepted_Email(p_ship_name VARCHAR2, p_visit_number NUMBER, p_revision_number number)  is
/***********************************************************************
/ Called from trigger stowplan_submitted_email_trig on stowplan_master
/ when new stowplan is accepted
/***********************************************************************/
    v_sqlerrm                 VARCHAR2(2000);
    v_osuser                  VARCHAR2(30);
    v_terminal                VARCHAR2(64);
    v_email                   VARCHAR2(3000);
    v_emailc                  VARCHAR2(1000);
    v_agentEmail              VARCHAR2(1000);
    v_subject                 VARCHAR2(200);
    vmess                     VARCHAR2(3000);
    v_long_ship_name          VARCHAR2(100);
    v_grades                  VARCHAR2(100);
    v_draft                   NUMBER;
    v_user                    VARCHAR2(50);
    v_mail_string             VARCHAR2(2000);
    v_submission_date         VARCHAR2(50);
    v_revision_number         NUMBER;
    v_controlling_clerk       VARCHAR2(50);
    v_sh_email                VARCHAR2(2000);
    v_cc                      VARCHAR(1000);
    v_stowplan_status         VARCHAR2(50);
    v_accept_reject_time      VARCHAR2(50);
    v_rbct_remarks            VARCHAR2(250);

     CURSOR agents_email IS
          SELECT DISTINCT email
          FROM emails_per_type
          WHERE  ind_active = 'YES' and    user_name IN (
            SELECT  port_agent AS agent
            FROM visits
            WHERE ship_name = p_ship_name AND  visit_number = p_visit_number
            UNION
            SELECT   charters_agent AS agent
            FROM visits
            WHERE ship_name = p_ship_name AND  visit_number = p_visit_number);

     CURSOR parcel_cursor IS
     SELECT user_name
     FROM parcels
     WHERE ship_name = p_ship_name
     AND visit_number = p_visit_number;

  BEGIN
      /*
      select long_ship_name
      INTO  vlong_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      select To_Char(Nvl2(revision_submission_date, revision_submission_date, initial_submission_date),'yyyy/mm/dd  hh24:mi')
      INTO   v_created_date
      FROM  stowplan_master
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number;
      */

      SELECT 'MV '||get_long_ship_name(ship_name) long_ship_name, status, sysdate, rbct_remarks,
        to_char(nvl2(revision_submission_date, revision_submission_date, initial_submission_date), 'yyyy-mm-dd hh24:mi')
      INTO v_long_ship_name, v_stowplan_status, v_accept_reject_time, v_rbct_remarks, v_submission_date
      FROM stowplan_master
      WHERE ship_name     = p_ship_name
      AND visit_number    = p_visit_number
      AND revision_number = p_revision_number;


      SELECT Nvl(clerk_id,'OPS PLANNING')
        INTO v_controlling_clerk
      FROM visits
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number;

      IF v_controlling_clerk = 'OPS PLANNING' THEN
        v_email := 'opsplanninginstructions@rbct.co.za';

      ELSE
         SELECT email INTO v_email
         FROM
           (SELECT upper(substr(full_user_name, 1, 30)) clerk,
                   email
            FROM tcs_users_resources r,tcs_users u
            WHERE r.resource_name = 'TCSOPC'
            AND r.db_user_id LIKE 'SHIP_%'
            AND u.os_user_id = r.os_user_id)
            WHERE clerk = v_controlling_clerk;
      END IF;


      FOR c_agentEmail IN agents_email LOOP
           v_agentEmail := v_agentEmail || c_agentEmail.email || ';';
      END LOOP;

      v_sh_email := '';

      FOR c_sh IN parcel_cursor LOOP
         v_sh_email := v_sh_email||emails_per_user(c_sh.user_name, 'AGENT_DOCS');
      END LOOP;

      v_cc    := 'opsplanninginstructions@rbct.co.za';
      v_email := REPLACE(v_email||';'||v_agentEmail, ';;', ';');
      v_email := REPLACE(v_email||';'||v_sh_email, ';;', ';');

      v_subject := v_long_ship_name||': Stowplan was '||v_stowplan_status;

      vmess := '';
      vmess := vmess||'<div style="font-family: Verdana; font-size: 10pt;">';
      vmess := vmess||'<p>Good day,</p>';
      --vmess := vmess||'<p>Stowplan has been <b>'||lower(v_stowplan_status)||'</b> for vessel <b>'||v_long_ship_name||'</b> - Revision <b>'||p_revision_number||'.</b></p>';
      vmess := vmess||'<p>Stowplan for the vessel <b>'||v_long_ship_name||'</b> - Revision <b>'||p_revision_number||'</b> has been <b>'||lower(v_stowplan_status)||'</b> by <b>RBCT OPS Planning.</b></p>';
      vmess := vmess||'<p>Submission date: <b>'||v_submission_date||'.</b></p>';

      IF v_stowplan_status = 'REJECTED' THEN
        vmess := vmess||'<p>Rejection reasons: <b>'||v_rbct_remarks||'</b></p>';
      END IF;

      vmess := vmess||'<p>For more information : <br/>'||
                            'RBCT Internal : <a href="http://tcsapp01:8001/OPSPlanning/EditVisit?shipName='||REPLACE(p_ship_name,' ','%20')||Chr(38)||'visitNumber='||p_visit_number||Chr(38)||'isNew=false"> Edit Visits </a>'
                    ||'<br/>'||'Agents : <a href="https://info.rbct.co.za/Agents/Stowplan?shipname='||REPLACE(p_ship_name,' ','%20')||Chr(38)||'visitNumber='||p_visit_number||'">Agents dashboard</a>'
                    ||'<br/>'||'Shareholders : <a href="https://info.rbct.co.za/Ships/VesselVisitDetails?ship_name='||REPLACE(p_ship_name,' ','%20')||'">Shareholders dashboard</a></p><br/>';

      vmess    := vmess||'<p>Kind Regards</p>';
      vmess    := vmess||'<p><strong>RBCT Ops Planning Team</strong></p>';
      vmess    := vmess||'</div><br/>';

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, vmess, lower(v_cc), null);


--          INSERT INTO  report_email
--          ( reportname,
--            username,
--            reportparameters,
--            renderformat,
--            email_list,
--            subject,
--            message,
--            email_from)
--          VALUES
--          ('Stow_Plan',
--          'system',
--          'P_SHIP_NAME`'||p_ship_name||'`~P_VISIT_NUMBER`'||p_visit_number||'`',
--          'PDF',
--          v_Email,
--          v_subject,
--          vmess,
--          'OPSPlanningInstructions@rbct.co.za');

        /***  When OPS Planning accepts/rejects Stowplan, send Stowplan PDF version to SA Cargo Services  **/
        opsplanning_dashboard.sp_opsplanning_stowplan_emailer(p_ship_name, p_visit_number, p_revision_number);

        COMMIT;


  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', sysdate, 'shiploadings_emails.Stowplan_Accepted_Email Error '||P_ship_name||' '||p_visit_number||'  - '||v_sqlerrm);
        EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;

PROCEDURE Stowplan_Reminder_Email  is
  /***********************************************************************
/ Job run to remind agents that their stowplans still need to be submitted
/***********************************************************************/
    v_sqlerrm             varchar(2000);
    v_osuser              varchar2(30);
    v_terminal            varchar2(64);
    v_email               VARCHAR2(3000) ;
    v_emailc              VARCHAR2(3000) ;
    v_agentEmail          VARCHAR2(500);
    v_subject             VARCHAR2(200) ;
    vmess                 VARCHAR2(3000);
    vlong_ship_name       VARCHAR2(100);
    v_grades              VARCHAR2(100);
    v_draft               NUMBER;
    v_user                VARCHAR2(50);
    v_mail_string         VARCHAR2(2000);
    v_created_date        VARCHAR2(50);
    v_revision_number     NUMBER;
    v_controlling_clerk   VARCHAR2(50);
    v_sh_email            VARCHAR2(2000);
    v_cc                  VARCHAR(1000);

     CURSOR ship_cursor IS
     SELECT v.ship_name, v.visit_number, estimated_time_of_arrival, port_agent,long_ship_name,
     CASE WHEN s.status='SUBMITTED' OR s.status = 'ACCEPTED' THEN 'NO' ELSE 'YES' END send
     FROM visits v,  stowplan_master  s , ships sh
      WHERE estimated_time_of_arrival < SYSDATE + 5
      AND   estimated_time_of_arrival > SYSDATE - 10
      AND ETA_listing_flag = 'YES'
      AND (v.ship_name,v.visit_number) IN (SELECT ship_name,visit_number FROM parcels)
      AND v.ship_name = s.ship_name(+)
      AND v.visit_number = s.visit_number(+)
      AND v.ship_name = sh.ship_name
      ORDER BY long_ship_name;

  BEGIN

 FOR  c_ship IN ship_cursor LOOP
 IF c_ship.send ='YES' THEN

       SELECT rtrim (xmlagg (xmlelement (e, email || ';')).extract ('//text()'), ';')
       INTO v_agentEmail
       FROM ( SELECT DISTINCT email
              FROM emails_per_type
              WHERE  ind_active = 'YES'
              AND  user_name IN (c_ship.port_agent)
            );

          SELECT long_ship_name
          INTO  vlong_ship_name
          FROM ships
          WHERE ship_name = c_ship.ship_name;

          SELECT Nvl(clerk_id, 'OPS PLANNING')
          INTO v_controlling_clerk
          FROM visits
          WHERE ship_name = c_ship.ship_name
          AND visit_number = c_ship.visit_number;

         IF v_controlling_clerk = 'OPS PLANNING' THEN
              v_email := 'opsplanninginstructions@rbct.co.za';
          else
            SELECT email INTO v_email
            FROM
              (SELECT upper(substr(FULL_USER_NAME,1,30)) Clerk,
                      email
               FROM tcs_users_resources r,tcs_users u
               WHERE r.RESOURCE_NAME = 'TCSOPC'
               AND r.DB_USER_ID LIKE 'SHIP_%'
               AND u.OS_USER_ID = r.OS_USER_ID)
              WHERE clerk = v_controlling_clerk;
          END IF;

         v_email := REPLACE(v_email || ';' || v_agentEmail, ';;',';');
--         v_email := 'nreddy@rbct.co.za' ;

          v_subject := 'MV '||vlong_ship_name||' : Stowplan Reminder';

          vmess := '';

          vmess := vmess||'<div style="font-family: Verdana; font-size: 10pt;">';
          vmess := vmess||'Good day,<br/><br/><p>Please note that the Stowplan for vessel <b>MV '||vlong_ship_name||'</b> has not been submitted to <b>RBCT.</b></p>';
          vmess := vmess||'<p>Please be reminded to submit the Stowplan <b>4 days</b> before the vessels <b>ETA.</b></p>';
          vmess := vmess||'<p>For more information: <br/>'
                        ||'Agents: <a href="https://info.rbct.co.za/Agents/ViewAgentsVisit?shipname='||Upper(REPLACE(c_ship.ship_name,' ','%20'))||Chr(38)||'visitnumber='||c_ship.visit_number||'">Agent Portal</a>' ;
          vmess := vmess||'<br/>';

          --vmess := vmess||'Regards,<br/> <i>The Ops Planning Team</i>';
          vmess := vmess||'<p>Kind Regards</p>';
          vmess := vmess||'<p><strong>RBCT Ops Planning Team</strong></p>';
          vmess := vmess||'</div><br/>';

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, vmess, v_cc, null);

         COMMIT;
         END IF;
  END LOOP;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', sysdate, 'shiploadings_emails.Stowplan_Reminder_Email Error - '||v_sqlerrm);

        EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;


PROCEDURE ETA_Email(p_ship_name VARCHAR2, p_visit_number NUMBER,p_days number)  is
  /***********************************************************************
/ Called from trigger draft_done on parcels
/ when new draft for parcel is entered
/***********************************************************************/
    v_sqlerrm         VARCHAR2(2000);
    v_osuser          varchar2(30);
    v_terminal        varchar2(64);
    v_email           VARCHAR2(1000);
    v_subject         VARCHAR2(200) ;
    vmess             VARCHAR2(3000);
    vlong_ship_name   VARCHAR2(100);
    v_grades          VARCHAR2(100);
    v_draft           NUMBER;
    v_user            VARCHAR2(50);
    v_mail_string     VARCHAR2(2000);
    v_submitted_by    VARCHAR2(50);
    v_eta_notice      VARCHAR2(50);


  BEGIN

      SELECT long_ship_name
      INTO  vlong_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      select submitted_by, To_Char(eta_notice,'yyyy/mm/dd')
      INTO  v_submitted_by, v_eta_notice
      FROM eta_notice_per_visit
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number
      AND   days = p_days;

      --v_email:='nominations@rbct.co.za';
      v_email:='v.naidoo@rbct.co.za; znxumalo@rbct.co.za  ; pmakhathini@rbct.co.za';

      v_subject := 'MV '|| vlong_ship_name ||' : Agents ETA NOTICE - '||p_days || ' days' ;

      vmess :='';
      vmess := vmess || 'Good Day,<br/><br/><p>Agents ETA Notice for  vessel ' || vlong_ship_name ||' - ' || p_days||' days. Submitted by '||v_submitted_by||' for '||v_eta_notice||'.</p>';
      vmess := vmess || '<p>For more information  : <a href="http://tcsapp01:8001/OPSPlanning/EditVisit?shipName='||REPLACE(p_ship_name,' ','%20')||Chr(38)||'visitNumber='||p_visit_number||Chr(38)||'isNew=false"> Edit_Visits </a></p>';

      vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';
      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, vmess);
      COMMIT;


  Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR', sysdate, 'shiploadings_emails.ETA_Email Error - '||v_sqlerrm);
        Exception when others then null;
    end;
  END;


PROCEDURE mail_grades_splits( p_ship_name     VARCHAR2,
                              p_visit_number  NUMBER,
                              p_parcel_code   CHAR,
                              p_result        IN OUT VARCHAR2) IS
/***********************************************************************
/ Called from trigger draft_done on parcels
/ when new draft for parcel is entered
/***********************************************************************/
    v_sqlerrm         VARCHAR2(2000);
    v_osuser          varchar2(30);
    v_terminal        varchar2(64);
    v_email           VARCHAR2(1000);
    v_subject         VARCHAR2(200) ;
    vmess             VARCHAR2(3000);
    vlong_ship_name   VARCHAR2(100);
    v_grades          VARCHAR2(100);
    v_draft           NUMBER;
    v_user            VARCHAR2(50);
    v_mail_string     VARCHAR2(2000);
    v_email_cc        VARCHAR2(1000);

    CURSOR grades_list IS
      SELECT grade_name,
             Sum(tonnage) tons
      FROM batches_to_ship
      WHERE ship_name  = p_ship_name
      AND visit_number = p_visit_number
      AND parcel_code  = p_parcel_code
      AND batch_type IN ('BYP','REC')
      GROUP BY visit_number, grade_name;


     CURSOR grade_owners IS
     SELECT distinct user_name
     FROM rbct_user_grades
     WHERE grade_name IN
     (
       SELECT grade_name
       FROM batches_to_ship
       WHERE ship_name  = p_ship_name
       AND visit_number = p_visit_number
       AND parcel_code  = p_parcel_code
       AND batch_type IN ('BYP','REC')
     )
     AND  grade_owner = 'YES';


  BEGIN
      SELECT  long_ship_name
      INTO  vlong_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      SELECT draft_weight, user_name
      INTO  v_draft, v_user
      FROM parcels
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number
      AND   parcel_code = p_parcel_code;


      v_mail_string := emails_per_user(v_user, 'GRADESPLIT');
      v_email_cc    := 'sgsinstructions@rbct.co.za; OPSStocks@rbct.co.za; OPSPlanningInstructions@rbct.co.za;';

      -- add grade owners
      FOR rec in grade_owners LOOP
        BEGIN
          IF (rec.USER_NAME <>  v_user)  THEN
              v_mail_string := v_mail_string || emails_per_user(rec.USER_NAME, 'GRADESPLIT');
          END IF;
        END;
      END LOOP;

      v_subject := 'MV '|| vlong_ship_name || ' - Parcel Code ' || p_parcel_code ||' : Grades splits for New Parcel Draft Entered' ;

      /* v_email:='shippingopsplanning@rbct.co.za';
      v_email:='hwalters@rbct.co.za';   */
      vmess := '';
      vmess := vmess || 'Good Day,<br/><br/><p>The draft has been entered for the vessel ' || vlong_ship_name ||', Parcel ' || p_parcel_code||'. </p>';
      vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
      vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

      vmess := vmess || '<tr><td colspan="2"><b>GRADES :</td></tr>';


      FOR pp IN grades_list LOOP
          vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>'||pp.grade_name||' :</td><td style="width : 80px;text-align:right">'|| To_Char(pp.tons,'9,999,999') || '</td></tr>';

      END LOOP;

      vmess := vmess || '<tr><td colspan="2"></td></tr>';
      vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Total Draft :</td><td style="width : 80px;text-align:right">'|| To_Char(v_draft,'9,999,999') || '</td></tr>';

      vmess := vmess || '</table><br/>';

      vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

      email('No-Reply-Ops@rbct.co.za', v_mail_string, v_subject, null, vmess, lower(v_email_cc));
      COMMIT;

      p_result := 'Email Successful';


  Exception when others then
    v_sqlerrm := sqlerrm;

    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.mail_grades_splits Error - '||v_sqlerrm);

        Exception when others then null;

    end;
  END;


PROCEDURE draft_entered(p_ship_name VARCHAR2,
                         p_visit_number NUMBER,
                         p_parcel_code CHAR) IS
/***********************************************************************
/ Called from trigger draft_done on parcels
/ when new draft for parcel is entered
/***********************************************************************/
 v_sqlerrm            varchar(2000);
  v_osuser            varchar2(30);
  v_terminal          varchar2(64);
  v_email             VARCHAR2(1000) ;
  v_cc                VARCHAR2(1000) ;
  v_date_count        NUMBER;
  v_subject           VARCHAR2(200) ;
  vmess               VARCHAR2(3000);
  vlong_ship_name     VARCHAR2(100);
  v_grades            VARCHAR2(100);
  v_scale_tons        NUMBER;
  v_diff              NUMBER;
  v_var_perc          NUMBER;
  v_scales            VARCHAR2(200);
  v_shiploader        VARCHAR2(200);
  v_planned_mass      NUMBER;
  v_maximum           NUMBER;
  v_minimum           NUMBER;
  v_temp              VARCHAR2(1000);
  v_user_name         VARCHAR2(50);
  v_draft_weight      NUMBER;
  v_inrange           VARCHAR2(10);
  v_ship_scale_tons   NUMBER;
	v_start_loading     DATE;
	v_end_loading       DATE;
  v_sum_hatch_tons    NUMBER;

  BEGIN

    SELECT Sum(scale_tons)
    INTO v_scale_tons
    FROM batches_to_ship
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code
    AND batch_type IN ('REC','BYP');

    SELECT Sum(scale_tons)
    INTO v_ship_scale_tons
    FROM batches_to_ship
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code
    AND batch_type IN ('SHI');

    SELECT Sum(actual_mass)
    INTO v_sum_hatch_tons
    FROM hatch_rotations
    WHERE  ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code;


    SELECT planned_total_mass,
           maximum_tonnage,
           minimum_tonnage ,
           user_name,
           cro_draft_weight,
           start_loading,
           end_loading
    INTO v_planned_mass,
         v_maximum,
         v_minimum,
         v_user_name,
         v_draft_weight,
         v_start_loading,
         v_end_loading
    FROM parcels
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code;

    /****************************************************************/
    /* Populate draft_weight_calc on hatch rotations                */
    /****************************************************************/
    UPDATE hatch_rotations
    SET draft_weight_calc = actual_mass*v_draft_weight/v_sum_hatch_tons
    WHERE ship_name = p_ship_name
    AND visit_number = p_visit_number
    AND parcel_code = p_parcel_code;


    SELECT Count(*) INTO v_date_count
    FROM visits
    WHERE allocated_month IS NULL
    AND  ship_name = p_ship_name
    AND visit_number = p_visit_number;


    IF v_date_count > 0 then

        UPDATE visits
        SET allocated_month = trunc(last_day(SYSDATE)),
            week_allocation = trunc(SYSDATE, 'month'),
            week_number     = to_number(to_char(SYSDATE, 'w'))
        WHERE   ship_name   = p_ship_name
        AND   visit_number  = p_visit_number;

    END IF;

    COMMIT;

    IF v_start_loading IS NULL OR v_start_loading < SYSDATE - 100 THEN
          /*SELECT Min(first_active_time)
          INTO v_start_loading
          FROM batches_to_ship b, batches bb
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND parcel_code = p_parcel_code
          AND b.batch_number = bb.batch_number; */

          SELECT min(coalflow_start)
          INTO v_start_loading
          FROM hatch_rotations
          WHERE ship_name  = p_ship_name
          AND visit_number = p_visit_number
          AND parcel_code  = p_parcel_code;

    END IF;

    IF v_end_loading IS NULL OR v_end_loading < SYSDATE - 100 THEN
        /*  SELECT Max(last_active_time)
          INTO v_end_loading
          FROM batches_to_ship b, batches bb
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND parcel_code = p_parcel_code
          AND b.batch_number = bb.batch_number;  */

         SELECT max(update_timestamp)
         INTO v_end_loading
         FROM hatch_rotations
         WHERE ship_name  = p_ship_name
         AND visit_number = p_visit_number
         AND parcel_code  = p_parcel_code;

    END IF;

    v_diff     := v_ship_scale_tons - v_draft_weight;
    v_var_perc := Abs(Round((v_diff/v_draft_Weight)  *100 ,2));

    IF v_draft_weight >= v_minimum AND v_draft_weight <= v_maximum THEN
       v_inrange := 'YES';
    ELSE
       v_inrange := 'NO';
    END IF;

    SELECT rtrim(xmlagg(xmlelement (e, source_machine || ', ')).extract ('//text()'), ', ')
    INTO v_shiploader
    FROM   (

      SELECT distinct source_machine
      FROM batches_to_ship
      WHERE ship_name = p_ship_name
      aND visit_number = p_visit_number
      AND parcel_code = p_parcel_code
      AND batch_type = 'SHI'
    );

    SELECT rtrim (xmlagg (xmlelement (e, scale || ', ')).extract ('//text()'), ', ')
    INTO v_scales
    FROM   (

      SELECT distinct group_name||equipment_name scale
      FROM scale_comparisons
      WHERE PRIMARY = 'YES'
      AND batch_number IN (SELECT batch_number
                           FROM batches_to_ship
                           WHERE ship_name = p_ship_name
                           AND  visit_number = p_visit_number
                           AND parcel_code = p_parcel_code )
      ORDER BY 1
    );


    IF  v_draft_weight IS NOT NULL THEN

        SELECT  long_ship_name
        INTO  vlong_ship_name
        FROM ships
        WHERE ship_name = p_ship_name;

        v_cc := 'v.naidoo@rbct.co.za';

        v_grades := grades_per_parcel(p_ship_name , p_visit_number , p_parcel_code );
        IF v_inrange = 'YES' THEN
            v_subject := 'MV '|| vlong_ship_name || ' - Parcel Code ' || p_parcel_code ||': Draft Entered for Parcel' ;

        ELSE
            v_subject := 'MV ' || vlong_ship_name || ' - Parcel Code ' ||    p_parcel_code ||': **Draft Entered for Parcel' ;
        END IF;
        v_email:= emails_per_user('RBCT','DRAFTWEIGHT');
        v_email := v_email || emails_per_user('RBCT','SPLAN_SHIFTMAN');

        --v_email:='hwalters@rbct.co.za';
        vmess :='';
        vmess := vmess || 'Good Day,<br/><br/><p>The draft has been entered for the vessel ' || vlong_ship_name ||' , Parcel ' || p_parcel_code||'. </p>';
        IF v_inrange = 'YES' then
            vmess := vmess || '<table border=1 style="border-color: gray;border-style: solid; border-width: thin; border-collapse: collapse" cellpadding="8" cellspacing="0">';
        ELSE
            vmess := vmess ||'<p><b> **Note:  DRAFT OUT OF RANGE</b></p>';
            vmess := vmess || '<table BORDER=10 BORDERCOLOR=RED style="border-style: solid; border-width: thick; border-collapse: collapse" cellpadding="8" cellspacing="0">';
        END IF;
        vmess := vmess || '<tr><td colspan="2" style="background-color: lightgrey"><b>Details :</b></td></tr>';

        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Ship Long Name :</td><td>'|| vlong_ship_name|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Parcel :</td><td>'|| p_parcel_code|| '</td></tr>';
		    vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Parcel Start Loading :</td><td>'|| To_Char(v_start_loading,'dd MONTH YYYY hh24:mi')|| '</td></tr>';
		    vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Parcel End Loading:</td><td>'|| To_Char(v_end_loading,'dd MONTH YYYY hh24:mi')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Shareholder :</td><td>'|| v_user_name|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Grade(s) :</td><td>'|| v_grades|| '</td></tr>';

        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Draft Tonnage :</td><td>'|| To_Char(v_draft_weight,'9,999,999') || '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Shiploading Scale Tonnage :</td><td>'|| To_Char(v_ship_scale_tons,'9,999,999') || '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Reclaim/Bypass Scale Tonnage :</td><td>'|| To_Char(v_scale_tons,'9,999,999') || '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Difference :</td><td>'|| To_Char(v_diff,'999,999') || '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Variance :</td><td>'|| To_Char(v_var_perc,'990.99') || '%</td></tr>';

        vmess := vmess || '<tr><td colspan="2" style="width: 150px;text-align: left"><b>Planned: </td></tr>'  ;

        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Total Mass :</td><td>'|| To_Char(v_planned_mass,'999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Minimum :</td><td>'|| To_Char(v_minimum,'999,999')|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Maximum :</td><td>'|| To_Char(v_maximum,'999,999')|| '</td></tr>';

        vmess := vmess || '<tr><td colspan="2" style="width: 150px;text-align: left"><b>Equipment Used :</td></tr>'  ;
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Shiploader(s) :</td><td>'|| v_shiploader|| '</td></tr>';
        vmess := vmess || '<tr><td style="width: 150px;text-align: right"><b>Scale(s) :</td><td>'|| v_scales|| '</td></tr>';

        vmess := vmess || '</table><br/>';


        vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

        --tcs.email_files('tcs@rbct.co.za',v_email,v_subject,null,vmess,'lgerber@rbct.co.za');
        email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, vmess, v_cc);

        COMMIT;

        /***  THUNGELA requested auto-emailer when CRO draft weight is entered   ***/
        IF  v_user_name = 'THUNGELA' THEN
          opsplanning_dashboard.sp_email_cro_draft_weight(p_ship_name, p_visit_number, p_parcel_code);
        END IF;

    END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', sysdate, 'shiploadings_emails.draft_entered Error - '||v_sqlerrm);

        EXCEPTION WHEN OTHERS THEN NULL;
    END;

  END;
--END;


/*
PROCEDURE parcel_start_loading (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR)
/***********************************************************************
/ Called from trigger first_shiploading_parcel on shiploadings
/ when new shiploading batch is created
/***********************************************************************
IS
    v_sqlerrm         varchar(2000);
    v_osuser          varchar2(30);
    v_terminal        varchar2(64);
    v_email           VARCHAR2(1000);
    v_subject         VARCHAR2(200);
    vmess             VARCHAR2(4000);
    vlong_ship_name   VARCHAR2(100);
    v_loadings        NUMBER(10);
    v_user_name       VARCHAR2(256);
    v_grades          VARCHAR2(30);
    v_planned_mass    NUMBER(10);
    v_recipient       VARCHAR2(1000);
    v_recipients      VARCHAR2(1500);
    v_actual_berth    NUMBER(2);
    v_parcel_count    NUMBER(2);

    CURSOR other_parcels IS
      SELECT
        p.parcel_code,
        Nvl(tons_loaded,0) tons_loaded,
        (Nvl(master_tonnage, planned_total_mass))  planned_mass
     FROM  parcels p ,
      (SELECT ship_name,
              visit_number,
              parcel_code,
              Sum(tonnage) tons_loaded
      FROM batches_to_ship
      WHERE  batch_type IN (null,'REC','BYP')
      GROUP BY  ship_name, visit_number, parcel_code
     ) s
    WHERE p.ship_name = s.ship_name(+)
    AND p.visit_number = s.visit_number(+)
    AND p.parcel_code = s.parcel_code(+)
    AND p.ship_name = p_ship_name
    AND p.visit_number = p_visit_number
    AND p.parcel_code <> p_parcel_code;


  BEGIN
    --v_recipients := emails_per_user('RBCT','PARCEL_LOADING');
    v_recipients := 'opsplanninginstructions@rbct.co.za;';

    SELECT Nvl(tons_loaded_to_ship, 0)
    INTO v_loadings
    FROM active_parcels
    WHERE ship_name  = p_ship_name
    AND parcel       = p_parcel_code
    AND visit_number = p_visit_number;

    IF  v_loadings = 0 THEN
      SELECT long_ship_name
      INTO  vlong_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      SELECT user_name,
             Nvl(master_tonnage, planned_total_mass)
      INTO v_user_name,
           v_planned_mass
      FROM parcels
      WHERE ship_name = p_ship_name
      AND parcel_code = p_parcel_code
      AND visit_number = p_visit_number;

      SELECT Nvl(actual_berth, 0)
      INTO v_actual_berth
      FROM visits
      WHERE ship_name  = p_ship_name
      AND visit_number = p_visit_number;

      SELECT Count(*)
      INTO v_parcel_count
      FROM parcels
      WHERE  ship_name = p_ship_name
      AND visit_number = p_visit_number
      AND parcel_code <> p_parcel_code;

      v_grades := grades_per_parcel(p_ship_name , p_visit_number , p_parcel_code );

      IF v_actual_berth > 0 then
        v_subject :='MV ' || vlong_ship_name || ' - Parcel Code ' || p_parcel_code||': Shiploading start notification'  ;

        v_email:=  v_recipients;

      ELSE
        v_subject :='MV ' || vlong_ship_name || ' - Parcel Code ' || p_parcel_code ||': Shiploading start notification - Actual berth not entered ';

        v_email:=  v_recipients||'tcs@rbct.co.za';

      END IF;

      vmess :='';
      vmess := vmess||'Good Day,<br/><br/><p>The vessel '||vlong_ship_name||', Parcel '||p_parcel_code||' started loading on '||To_Char(SYSDATE,'dd MONTH YYYY hh24:mi')||'. </p>';
      vmess := vmess||'<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
      vmess := vmess||'<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

      vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| vlong_ship_name|| '</td></tr>';
      vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Parcel :</td><td>'|| p_parcel_code||'</td></tr>';
      vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'||v_grades||'</td></tr>';
      vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Planned Mass :</td><td>'||To_Char(v_planned_mass,'9,999,999')||'</td></tr>';
      vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Shareholder :</td><td>'||v_user_name||'</td></tr>';

      IF v_actual_berth > 0 THEN
        vmess := vmess||'<tr><td style="width : 150px;text-align:right"><b>Berth :</td><td>'||'30'||To_Char(v_actual_berth)||'</td></tr>';
      END IF;

      vmess := vmess||'</table><br/><br/>';

      IF v_parcel_count > 0 THEN
        vmess := vmess||'Tonnage loaded for other parcels for this vessel:';
        vmess := vmess||'<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
        vmess := vmess||'<tr><td style="background-color:lightgrey"><b>Parcel</b></td><td style="background-color:lightgrey"><b>Tonnage Loaded</b></td><td style="background-color:lightgrey"><b>Planned Tonnage</b></td></tr>';

        FOR rec in other_parcels LOOP
            IF rec.tons_loaded > 0 THEN
              vmess := vmess||'<tr><td>'||rec.parcel_code||'</td><td>'||To_Char(rec.tons_loaded,'9,999,999')||'</td><td>'||To_Char(rec.planned_mass,'9,999,999')||'</td></tr>';

            ELSE
              vmess := vmess||'<tr><td>'||rec.parcel_code||'</td><td>'||'Not Loaded</td><td>'||To_Char(rec.planned_mass,'9,999,999')||'</td></tr>';

            END IF;
        END LOOP;

        vmess := vmess||'</table><br/>';

      END IF;

      IF v_actual_berth = 0 THEN
        vmess := vmess||'<b>Please note:  The actual berth for this vessel is not populated, thus the tons will not reflect on the Shift Perforance Statistics.  Please contact Ops Planning to populate the Actual Berth for this vessel.</b><br/>';

      END IF;

      vmess := vmess||'Regards,<br/><i>RBCT Ops Planning Team</i>';

      --tcs.email_files('tcs@rbct.co.za',v_email,v_subject,null,vmess,'lgerber@rbct.co.za');
      email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, null);


    END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
      INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
      VALUES ('ERR', sysdate, 'shiploadings_emails.parcel_start_loading: New shiploading per parcel email - '||' '||v_sqlerrm);

    EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;
  */


/***********  Added by Sam, please do not modify/remove 2021-06-01, still on testing  **********/
PROCEDURE parcel_start_loading (p_ship_name VARCHAR2, p_visit_number NUMBER, p_parcel_code CHAR)
/***********************************************************************
/ Called from trigger first_shiploading_parcel on shiploadings
/ when new shiploading batch is created
/**********************************************************************************************/
IS
    v_sqlerrm             VARCHAR2(2000);
    v_osuser              VARCHAR2(30);
    v_terminal            VARCHAR2(64);
    v_email               VARCHAR2(1000);
    v_email_cc            VARCHAR2(1000);
    v_subject             VARCHAR2(200);
    v_mess                VARCHAR2(4000);
    v_long_ship_name      VARCHAR2(100);
    v_loadings            NUMBER(10);
    v_user_name           VARCHAR2(256);
    v_grades              VARCHAR2(30);
    v_planned_mass        NUMBER(10);
    v_recipient           VARCHAR2(1000);
    v_recipients          VARCHAR2(1500);
    v_actual_berth        NUMBER(2);
    v_parcel_count        NUMBER(2);
    v_counter             NUMBER;
    v_grade_owners        VARCHAR2(100);
    v_shareholder_count   NUMBER;
    v_grade_owner_count   NUMBER;


    CURSOR other_parcels IS
      SELECT
        p.parcel_code,
        Nvl(tons_loaded,0) tons_loaded,
        (Nvl(master_tonnage, planned_total_mass)) planned_mass
      FROM  parcels p,
      ( SELECT ship_name,
              visit_number,
              parcel_code,
              Sum(tonnage) tons_loaded
        FROM batches_to_ship
        WHERE batch_type IN (null, 'REC', 'BYP')
        GROUP BY ship_name, visit_number, parcel_code
      ) s
    WHERE p.ship_name  = s.ship_name(+)
    AND p.visit_number = s.visit_number(+)
    AND p.parcel_code  = s.parcel_code(+)
    AND p.ship_name    = p_ship_name
    AND p.visit_number = p_visit_number
    AND p.parcel_code <> p_parcel_code;

    CURSOR grade_owners_list IS
      SELECT
        p.user_name parcel_shareholder,
        b.grade_name,
        b.planned_mass,
        b.parcel_code,
        g.grade_owner,
        g.user_name grade_owner_name
      FROM parcels p
      INNER JOIN blends b
      ON p.ship_name    = b.ship_name AND p.visit_number = b.visit_number
      AND p.parcel_code = b.parcel_code
      INNER JOIN rbct_user_grades g
      ON b.grade_name   = g.grade_name
      WHERE p.ship_name = p_ship_name AND p.visit_number = p_visit_number
      AND p.parcel_code = p_parcel_code
      AND g.grade_owner = 'YES';


  BEGIN

    SELECT nvl(tons_loaded_to_ship, 0)
    INTO v_loadings
    FROM active_parcels
    WHERE ship_name  = p_ship_name
    AND parcel       = p_parcel_code
    AND visit_number = p_visit_number;

    SELECT Count(*) num_shareholders
      INTO v_shareholder_count
    FROM (  SELECT  DISTINCT
              p.user_name
            FROM parcels p
            INNER JOIN blends b
            ON p.ship_name    = b.ship_name AND p.visit_number = b.visit_number
            AND p.parcel_code = b.parcel_code
            INNER JOIN rbct_user_grades g
            ON b.grade_name   = g.grade_name
            WHERE p.ship_name = p_ship_name AND p.visit_number = p_visit_number
            AND p.parcel_code = p_parcel_code
            AND g.grade_owner = 'YES'
    );

    SELECT Count(*) num_gradeowners
      INTO v_grade_owner_count
    FROM (  SELECT  DISTINCT
              g.user_name
            FROM parcels p
            INNER JOIN blends b
            ON p.ship_name    = b.ship_name AND p.visit_number = b.visit_number
            AND p.parcel_code = b.parcel_code
            INNER JOIN rbct_user_grades g
            ON b.grade_name   = g.grade_name
            WHERE p.ship_name = p_ship_name AND p.visit_number = p_visit_number
            AND p.parcel_code = p_parcel_code
            AND p.user_name <> g.user_name
            AND g.grade_owner = 'YES'
    );

    IF  v_loadings = 0 THEN
      SELECT long_ship_name
      INTO  v_long_ship_name
      FROM ships
      WHERE ship_name = p_ship_name;

      SELECT user_name,
             nvl(master_tonnage, planned_total_mass)
      INTO v_user_name,
           v_planned_mass
      FROM parcels
      WHERE ship_name = p_ship_name
      AND parcel_code = p_parcel_code
      AND visit_number = p_visit_number;

      SELECT nvl(actual_berth, 0)
      INTO v_actual_berth
      FROM visits
      WHERE ship_name  = p_ship_name
      AND visit_number = p_visit_number;

      SELECT Count(*)
      INTO v_parcel_count
      FROM parcels
      WHERE  ship_name = p_ship_name
      AND visit_number = p_visit_number
      AND parcel_code <> p_parcel_code;


      IF v_shareholder_count = 1 THEN
        v_recipients := emails_per_user(v_user_name, 'PARCEL_DETAILS');
        v_email_cc   := 'opsplanninginstructions@rbct.co.za;';
        --v_email_cc   := 'samsonjl@rbct.co.za';

        v_grades     := grades_per_parcel(p_ship_name, p_visit_number, p_parcel_code);

        IF v_actual_berth > 0 THEN
          --v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading start notification';
          v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading Batch Start Notification';
          v_email   := v_recipients;

        ELSE
          v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading Batch Start Notification - Actual berth not entered';
          v_email   := v_recipients||'tcs@rbct.co.za';
        END IF;

        v_mess := '';
        v_mess := v_mess||'<div style="font-family: Calibri; font-size: 12pt;">';
        v_mess := v_mess||'<p>Good day,</p>';
        --v_mess := v_mess||'<p>The vessel MV '||v_long_ship_name||', Parcel '||p_parcel_code||' started loading on '||to_char(SYSDATE, 'dd MONTH YYYY hh24:mi')||'. </p>';
        v_mess := v_mess||'<p>The vessel <b>MV '||v_long_ship_name||', Parcel '||p_parcel_code||'</b> shiploading batch was created on the '||to_char(SYSDATE, 'dd MONTH YYYY hh24:mi')||'.</p>';
        v_mess := v_mess||'<p>Please note, batch start time is not the actual commencement of loading time.</p>';
        v_mess := v_mess||'<table border=1 style="font-family: Calibri; font-size: 12pt; border-color: gray; border-style: solid; border-width: thin; border-collapse: collapse;" cellpadding="8" cellspacing="0">';
        v_mess := v_mess||'<tr><td colspan="2" style="background-color: lightgrey"><b>Details :</b></td></tr>';
        v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Ship Long Name :</td><td style="width: 200px;">'||v_long_ship_name||'</td></tr>';
        v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Parcel :</td><td style="width: 200px;">'||p_parcel_code||'</td></tr>';
        v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Grade(s) :</td><td style="width: 200px;">'||v_grades||'</td></tr>';
        v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Planned Mass :</td><td style="width: 200px;">'||to_char(v_planned_mass, '9,999,999')||'</td></tr>';
        v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Shareholder :</td><td style="width: 200px;">'||upper(v_user_name)||'</td></tr>';

        IF v_actual_berth > 0 THEN
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right;"><b>Berth :</td><td>'||'30'||to_char(v_actual_berth)||'</td></tr>';
        END IF;

        v_mess := v_mess||'</table><br/><br/>';

        IF v_actual_berth = 0 THEN
          v_mess := v_mess||'<b>Please note:  The actual berth for this vessel is not populated, thus the tons will not reflect on the Shift Perforance Statistics.  Please contact Ops Planning to populate the Actual Berth for this vessel.</b><br/>';
        END IF;

        v_mess := v_mess||'<p>Regards,<br/>RBCT Ops Planning Team</p>';
        v_mess := v_mess||'</div>';

        email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, v_mess, v_email_cc);
        --INSERT INTO syslog VALUES ('DEBUG', SYSDATE, 'email recipients: '||v_email||Chr(13)||'email content: '||v_mess);

      END IF;

      IF v_grade_owner_count >= 1 THEN

        FOR gr IN grade_owners_list LOOP
          v_recipients := emails_per_user(gr.grade_owner_name, 'PARCEL_DETAILS');
          v_email_cc   := 'opsplanninginstructions@rbct.co.za;';
          --v_email_cc   := 'samsonjl@rbct.co.za';

          IF v_actual_berth > 0 THEN
            --v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading start notification';
            v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading Batch Start Notification';
            v_email   := v_recipients;

          ELSE
            v_subject := 'MV '||v_long_ship_name||' - Parcel Code '||p_parcel_code||': Shiploading start notification - Actual berth not entered';
            v_email   := v_recipients||'tcs@rbct.co.za';
          END IF;

          v_mess := '';
          v_mess := v_mess||'<div style="font-family: Calibri; font-size: 12pt;">';
          v_mess := v_mess||'<p>Good day,</p>';
          --v_mess := v_mess||'<p>The vessel MV '||v_long_ship_name||', Parcel '||gr.parcel_code||' started loading on '||to_char(SYSDATE, 'dd MONTH YYYY hh24:mi')||'. </p>';
          v_mess := v_mess||'<p>The vessel <b>MV '||v_long_ship_name||', Parcel '||gr.parcel_code||'</b> shiploading batch was created on the '||to_char(SYSDATE, 'dd MONTH YYYY hh24:mi')||'.</p>';
          v_mess := v_mess||'<p>Please note, batch start time is not the actual commencement of loading time.</p>';
          v_mess := v_mess||'<table border=1 style="font-family: Calibri; font-size: 12pt; border-color: gray; border-style: solid; border-width: thin; border-collapse: collapse;" cellpadding="8" cellspacing="0">';
          v_mess := v_mess||'<tr><td colspan="2" style="background-color: lightgrey"><b>Details :</b></td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Ship Long Name :</td><td style="width: 200px;">'||v_long_ship_name||'</td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Parcel :</td><td style="width: 200px;">'||gr.parcel_code||'</td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Shareholder :</td><td style="width: 200px;">'||upper(gr.parcel_shareholder)||'</td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Grade :</td><td style="width: 200px;">'||gr.grade_name||'</td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Planned Mass :</td><td style="width: 200px;">'||to_char(gr.planned_mass, '9,999,999')||'</td></tr>';
          v_mess := v_mess||'<tr><td style="width: 200px; text-align: right"><b>Grade owner :</td><td style="width: 200px;">'||upper(gr.grade_owner_name)||'</td></tr>';

          IF v_actual_berth > 0 THEN
            v_mess := v_mess||'<tr><td style="width: 200px; text-align: right;"><b>Berth :</td><td>'||'30'||to_char(v_actual_berth)||'</td></tr>';
          END IF;

          v_mess := v_mess||'</table><br/><br/>';

          IF v_actual_berth = 0 THEN
            v_mess := v_mess||'<b>Please note:  The actual berth for this vessel is not populated, thus the tons will not reflect on the Shift Perforance Statistics.  Please contact Ops Planning to populate the Actual Berth for this vessel.</b><br/>';
          END IF;

          v_mess := v_mess||'<p>Regards,<br/>RBCT Ops Planning Team</p>';
          v_mess := v_mess||'</div>';

          email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, v_mess, v_email_cc);
          --INSERT INTO syslog VALUES ('DEBUG', SYSDATE, 'email recipients: '||v_email||Chr(13)||'email content: '||v_mess);

        END LOOP;
      END IF;

    END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
      INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
      VALUES ('ERR', sysdate, 'shiploadings_emails.parcel_start_loading: New shiploading per parcel email - '||' '||v_sqlerrm);

    EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;

PROCEDURE rollover_vessels
/***********************************************************************
/ Called from trigger first_shiploading_parcel on shiploadings
/ when new shiploading batch is created
/***********************************************************************/
IS
    v_sqlerrm varchar(2000);
    v_osuser  varchar2(30);
    v_terminal varchar2(64);
    v_email   VARCHAR2(1000) ;
    v_subject  VARCHAR2(200) ;
    vmess VARCHAR2(8000);
    vlong_ship_name VARCHAR2(100);
    v_loadings NUMBER(10);
    v_user_name VARCHAR2(256);
    v_grades VARCHAR2(30);
    v_planned_mass NUMBER(10);
    v_recipient VARCHAR2(1000);
    v_recipients VARCHAR2(1500);
    v_actual_berth NUMBER(2);
    v_parcel_count NUMBER(2);
    v_tons NUMBER(10);
    v_entitlement_left NUMBER(10);
    v_ship_tons NUMBER(10);

    CURSOR rollover IS
   SELECT long_ship_name,   ship_name, visit_number,
          last_issue_resolved,
          remarks,
          vessel_complete,
          tons ,
          estimated_time_of_arrival,
          first_layday,
          last_layday,
          user_name
           FROM
    (
       SELECT long_ship_name,  v.ship_name, v.visit_number,
              v.last_issue_resolved,
              s.remarks,
              vessel_complete,
              s.tons   ,user_name, last_layday, first_layday, estimated_time_of_arrival
      FROM     eta_external_daily_snapshot s, visits v  , parcels p
      WHERE snapshot_date = Trunc(SYSDATE,'month') -1
      AND ((To_Date(flaycan_Date,'yyyy/mm/dd') < snapshot_date+1 )
    --OR  (To_Date(flaycan_Date,'yyyy/mm/dd') >= snapshot_date AND priority IS not null  )  )
    )
    --AND ship_code NOT IN ('Berthed','Berthing Today')
    AND s.ship_name = v.ship_name
    AND s.visit_number = v.visit_number
    AND (v.last_issue_resolved < snapshot_date+1 or v.last_issue_resolved is null)
    AND s.ship_name = p.ship_name
    AND s.visit_number = p.visit_number
    AND s.parcel_code = p.parcel_code
    AND instr_recd = 'Yes'
    AND v.ship_name NOT IN (SELECT ship_name FROM   eta_external_daily_snapshot
    WHERE (remarks LIKE 'LOC%' )
    AND snapshot_date = Trunc(SYSDATE,'month') -1  )
    AND (vessel_complete > snapshot_date+1   OR vessel_complete IS null )
);


  BEGIN

    SELECT Sum(tons) INTO v_tons
    FROM
    (
       SELECT long_ship_name,
              v.last_issue_resolved,
              s.remarks,
              vessel_complete,
              s.tons
      FROM     eta_external_daily_snapshot s, visits v  , parcels p
      WHERE snapshot_date = Trunc(SYSDATE,'month') -1
      AND ((To_Date(flaycan_Date,'yyyy/mm/dd') < snapshot_date+1 )
    --OR  (To_Date(flaycan_Date,'yyyy/mm/dd') >= snapshot_date AND priority IS not null  )  )
    )
    --AND ship_code NOT IN ('Berthed','Berthing Today')
    AND s.ship_name = v.ship_name
    AND s.visit_number = v.visit_number
    AND (v.last_issue_resolved < snapshot_date+1 or v.last_issue_resolved is null)
    AND s.ship_name = p.ship_name
    AND s.visit_number = p.visit_number
    AND s.parcel_code = p.parcel_code
    AND instr_recd = 'Yes'
    AND v.ship_name NOT IN (SELECT ship_name FROM   eta_external_daily_snapshot
    WHERE (remarks LIKE 'LOC%' )
    AND snapshot_date = Trunc(SYSDATE,'month') -1  )
    AND (vessel_complete > snapshot_date+1   OR vessel_complete IS null )
    );


    v_recipients := 'nominations@rbct.co.za; tcs@rbct.co.za;';
    --v_recipients := 'hwalters@rbct.co.za';

    v_subject := 'Rollover on '||To_Char(Trunc(SYSDATE,'month'),'dd MON yyyy')||' - '||To_Char(v_tons,'999,999,999')||' tons' ;

    vmess :='';
    vmess := vmess||'<table border=1 style="border-color: gray;border-style: solid;border-width: thin;border-collapse: collapse" cellpadding="8" cellspacing="0">';
    vmess := vmess||'<tr style="background-color: lightgrey"><td><b>Vessel</b></td><td><b>Last Issue Resolved</b></td><td><b>Date Complete</b></td><td><b>ETA</b></td><td><b>Laycan</b></td><td><b>User</b></td><td align="right"><b>Master Tonnage</b></td></tr>';

    FOR rec IN rollover LOOP
         vmess := vmess || '<tr><td>'||rec.long_ship_name||'</td><td>'|| To_Char(rec.last_issue_resolved,'dd/mm hh24:mi')||'</td><td>'|| To_Char(rec.Vessel_complete,'dd/mm hh24:mi')||'</td><td>'||To_Char(rec.estimated_time_of_arrival,'dd/mm hh24:mi')||'</td><td>'||To_Char(rec.first_layday,'dd/mm')||'-'||To_Char(rec.last_layday,'dd/mm')||'</td><td>'||rec.user_name||'</td><td align="right">'||To_Char(rec.tons,'999,999')||'</td></tr>';


         UPDATE visits SET
         ind_rollover = 'YES',
         entitlement_month = Trunc(first_layday,'month')
         WHERE ship_name = rec.ship_name
         AND visit_number = rec.visit_number;

         COMMIT;

    END LOOP;

    vmess := vmess || '<td align="right" colspan = 6 ><b>Total Rollover tons:</b></td><td align="right"><b>'||To_Char(v_tons,'999,999,999')||'</b></td>' ;
    vmess := vmess || '</table><br/>';


    vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';
  --  email('tcs@rbct.co.za',v_recipients,v_subject,null,vmess,null);

    email('No-Reply-Ops@rbct.co.za',v_recipients,v_subject,null,vmess,null);
    COMMIT;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.rollover_vessels:  - '||' '||v_sqlerrm);
    Exception when others then null;
    end;
  END;


PROCEDURE ETA_first_Notice_Receipt_Email(p_ship_name VARCHAR2, p_visit_number NUMBER)  is
  /***********************************************************************
/ Called from trigger first_eta_notice_trig on ETA_Notices_per_visit
/ when 14 day Notice is added to ETA_Notices_per_visit table
/***********************************************************************/
 v_sqlerrm varchar(2000);
    v_email   VARCHAR2(1000) ;
    v_subject  VARCHAR2(200) ;
    vmess VARCHAR2(3000);
    v_cc VARCHAR2(1000);
    vlong_ship_name VARCHAR2(100);
    vIMO VARCHAR2(50);
    v_eta_notice VARCHAR2(50);
    v_agency VARCHAR2(50);
    v_action VARCHAR2(50) := '14_DAY_NOTICE';


  BEGIN
      SELECT port_agent
      INTO v_agency
      FROM visits
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number;

      IF v_agency IS NOT NULL THEN

          select long_ship_name, To_Char(imo)
          INTO  vlong_ship_name, vIMO
          FROM ships
          WHERE ship_name = p_ship_name;

          select To_Char(eta_notice,'yyyy/mm/dd HH24:MI')
          INTO  v_eta_notice
          FROM eta_notice_per_visit
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND   days = 14;

          v_subject := 'MV '|| vlong_ship_name ||': Agents ETA Notice Receipt' ;

        --  v_cc := 'vdegois@rbct.co.za;';

        vmess :='';


          v_email := shiploadings_emails.emails_per_user(v_agency,'AGENT_FIRST_NOT_REC');

       --   v_email:='hwalters@rbct.co.za;vdegois@rbct.co.za';

          IF (v_email is NULL OR Length(v_email) < 2) THEN
               v_email := 'v.naidoo@rbct.co.za; pmakhathini@rbct.co.za;';
               vmess := 'Opsplanning --> Please note that there are no AGENT_FIRST_NOT_REC email list configured for ' || v_agency || '. See below message that needs to be send to the Agent.<br/><br/>';
          END IF;


          vmess := vmess || 'Good Day, <br/><br/><p>This is to confirm that the first notice of ETA has been received by RBCT and entered into the system.</p>';
          vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
          vmess := vmess || '<tr><td><b>Vessel Name</b></td><td>' || vlong_ship_name ||'</td></tr>';
          vmess := vmess || '<tr><td><b>IMO No</b></td><td>' || vIMO || '</td></tr>';
          vmess := vmess || '<tr><td><b>ETA</b></td><td>' || v_eta_notice ||'</td></tr>';
          vmess := vmess || '</table>';
          vmess := vmess || '<br />';
          vmess := vmess || '7, 5, 4, 3, 2 and 1-day ETA Notices are now open for submission on the <a href="https://info.rbct.co.za">SLS</a>';
          vmess := vmess || '<br />';
          vmess := vmess || '<br />';
          vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';


            email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc);

            IMO_Compliant_ship(p_ship_name,v_action,v_agency);

            COMMIT;
        END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.ETA_first_Notice_Receipt_Email Error - '||v_sqlerrm);

        EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;

PROCEDURE ETA_Notice_Revise_Email(p_ship_name VARCHAR2, p_visit_number NUMBER, p_days NUMBER, p_reason VARCHAR2)  is
/***********************************************************************
/ Called from trigger eta_notice_revise_trig on eta_notice_revisions
/ When notice is revised
/***********************************************************************/
 v_sqlerrm varchar(2000);
    v_email   VARCHAR2(1000) ;
    v_subject  VARCHAR2(200) ;
    vmess VARCHAR2(3000);
    v_cc VARCHAR2(1000);
    vlong_ship_name VARCHAR2(100);
    vIMO VARCHAR2(50);
    v_eta_notice VARCHAR2(50);
    v_agency VARCHAR2(50);


  BEGIN
      SELECT port_agent
      INTO v_agency
      FROM visits
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number;

      IF v_agency IS NOT NULL THEN

          select long_ship_name,
                 To_Char(imo)
          INTO  vlong_ship_name,
                vIMO
          FROM ships
          WHERE ship_name = p_ship_name;

          select To_Char(eta_notice,'yyyy/mm/dd HH24:MI')
          INTO  v_eta_notice
          FROM eta_notice_per_visit
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND   days = p_days;

          v_subject :='MV ' || vlong_ship_name || ': ' || p_days || '-day Notice Revised';

          v_email := 'v.naidoo@rbct.co.za;  pmakhathini@rbct.co.za;';

          vmess :='';
          vmess := vmess || 'Good Day, <br/><br/><p>The ' || p_days || '-day ETA Notice has been Revised by ' || v_agency || '</p>';
          vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
          vmess := vmess || '<tr><td><b>Vessel Name</b></td><td>' || vlong_ship_name ||'</td></tr>';
          vmess := vmess || '<tr><td><b>IMO No</b></td><td>' || vIMO || '</td></tr>';
          vmess := vmess || '<tr><td><b>New ETA</b></td><td>' || v_eta_notice ||'</td></tr>';
          vmess := vmess || '<tr><td><b>Reason</b></td><td>' || p_reason ||'</td></tr>';
          vmess := vmess || '</table>';
          vmess := vmess || '<br />';
          vmess := vmess || '<br />';
          vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

          --v_cc := 'nreddy@rbct.co.za';

          email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc);
          COMMIT;
        END IF;



  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.ETA_Notice_Revise_Email Error - '||v_sqlerrm);
        Exception when others then null;
    end;
  END;

PROCEDURE ETA_Notice_Status_Email(p_ship_name VARCHAR2, p_visit_number NUMBER, p_days NUMBER, p_status VARCHAR2)  is
/***********************************************************************
/ Called from trigger eta_notice_accepted_trig on eta_notice_per_visit
/ When notice is accepted/rejected.
/***********************************************************************/
 v_sqlerrm varchar(2000);
    v_email   VARCHAR2(1000) ;
    v_subject  VARCHAR2(200) ;
    vmess VARCHAR2(3000);
    v_cc VARCHAR2(1000);
    vlong_ship_name VARCHAR2(100);
    vIMO VARCHAR2(50);
    v_eta_notice VARCHAR2(50);
    v_agency VARCHAR2(50);


  BEGIN
      SELECT port_agent
      INTO v_agency
      FROM visits
      WHERE ship_name = p_ship_name
      AND visit_number = p_visit_number;

      IF v_agency IS NOT NULL THEN

          select long_ship_name,
                 To_Char(imo)
          INTO  vlong_ship_name,
                vIMO
          FROM ships
          WHERE ship_name = p_ship_name;

          select To_Char(eta_notice,'yyyy/mm/dd HH24:MI')
          INTO  v_eta_notice
          FROM eta_notice_per_visit
          WHERE ship_name = p_ship_name
          AND visit_number = p_visit_number
          AND   days = p_days;

          v_subject := 'MV '||vlong_ship_name || ' : ' || p_days || '-day Notice ' || InitCap(p_status);

        --  v_cc := 'vdegois@rbct.co.za;';
          v_email := shiploadings_emails.emails_per_user(v_agency,'AGENT_FIRST_NOT_REC');
           vmess :='';

          IF (v_email is NULL OR length(v_email) <= 1) THEN
             v_email := 'ShippingOpsPlanning@rbct.co.za';
             vmess := vmess || 'Opsplaning, please note that the port agent ' ||  v_agency || ' for the subject vessel does not have a "AGENT FIRST NOT REC" email address configured';
             vmess := vmess || '<br /> <br />';
          END IF;


        IF  p_status <> 'REVISED' then
          vmess := vmess || 'Good Day, <br/><br/><p>Your ' || p_days || '-day ETA Notice has been ' || p_status || ' by RBCT</p>';
          vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
          vmess := vmess || '<tr><td><b>Vessel Name</b></td><td>' || vlong_ship_name ||'</td></tr>';
          vmess := vmess || '<tr><td><b>IMO No</b></td><td>' || vIMO || '</td></tr>';
          vmess := vmess || '<tr><td><b>ETA</b></td><td>' || v_eta_notice ||'</td></tr>';
          vmess := vmess || '</table>';
          vmess := vmess || '<br />';
          vmess := vmess || '<br />';
          vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

          ELSIF p_status = 'REVISED' then
          vmess := vmess || 'Good Day, <br/><br/><p>Your REVISED ' || p_days || '-day ETA Notice has been ACCEPTED by RBCT </p>';
          vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
          vmess := vmess || '<tr><td><b>Vessel Name</b></td><td>' || vlong_ship_name ||'</td></tr>';
          vmess := vmess || '<tr><td><b>IMO No</b></td><td>' || vIMO || '</td></tr>';
          vmess := vmess || '<tr><td><b>ETA</b></td><td>' || v_eta_notice ||'</td></tr>';
          vmess := vmess || '</table>';
          vmess := vmess || '<br />';
          vmess := vmess || '<br />';
          vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';
         END IF;

          email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc);
          COMMIT;
        END IF;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
        insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
        values ('ERR',sysdate,'shiploadings_emails.ETA_Notice_Status_Email Error - '||v_sqlerrm);
        Exception when others then null;
    end;
  END;

PROCEDURE parcel_end_loading (p_batch_number NUMBER)
/***********************************************************************
/ Called from trigger shiploading_parcel_end on batches
/ when  shiploading batch cancelled
/***********************************************************************/
IS
    v_sqlerrm           VARCHAR2(2000);
    v_osuser            VARCHAR2(30);
    v_terminal          VARCHAR2(64);
    v_email             VARCHAR2(1000);
    v_subject           VARCHAR2(200);
    vmess               VARCHAR2(1000);
    vlong_ship_name     VARCHAR2(100);
    v_loadings          NUMBER(10);
    v_user_name         VARCHAR2(256);
    v_grades            VARCHAR2(30);
    p_ship_name         VARCHAR2(6);
    p_visit_number      NUMBER(3);
    p_parcel_code       CHAR(1);
    v_planned_mass      NUMBER(10);
    v_recipient         VARCHAR2(1000);
    v_recipients        VARCHAR2(500);


  BEGIN

    v_recipients := emails_per_user('RBCT','PARCEL_LOADING');

    SELECT ship_name,
           visit_number,
           parcel_code
    INTO p_ship_name,
         p_visit_number,
         p_parcel_code
    FROM shiploadings
    WHERE batch_number = p_batch_number;


    SELECT Nvl(tons_loaded_to_ship,0) ,
           planned_total_mass   ,
           user_name
    INTO v_loadings  ,
         v_planned_mass ,
         v_user_name
    FROM active_parcels ap, parcels p
    WHERE ap.ship_name = p_ship_name
    AND ap.parcel = p_parcel_code
    AND ap.visit_number = p_visit_number
    AND ap.ship_name = p.ship_name
    AND ap.visit_number = p.visit_number
    AND ap.parcel = p.parcel_code;

    IF  (v_planned_mass - v_loadings) < 1000 THEN
            select long_ship_name
            INTO  vlong_ship_name
            FROM ships
            WHERE ship_name = p_ship_name;

            v_grades := grades_per_parcel(p_ship_name , p_visit_number , p_parcel_code );

            v_subject := 'MV ' || vlong_ship_name || ' - Parcel Code ' ||p_parcel_code ||': Parcel Complete Notification';

            v_email := v_recipients;
            --v_email:='hwalters@rbct.co.za';
            vmess :='';
            vmess := vmess || 'Good Day,<br/><br/><p>The vessel ' || vlong_ship_name ||', Parcel ' || p_parcel_code||' completed loading on '||To_Char(SYSDATE,'dd MONTH YYYY hh24:mi')||'. </p>';
            vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
            vmess := vmess || '<tr><td colspan="2" style="background-color:lightgrey"><b>Details :</b></td></tr>';

            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Ship Long Name :</td><td>'|| vlong_ship_name|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Parcel :</td><td>'|| p_parcel_code|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Grade(s) :</td><td>'|| v_grades|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Planned Mass :</td><td>'|| To_Char(v_planned_mass,'9,999,999')|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Scale Mass :</td><td>'||  To_Char(v_loadings,'9,999,999')|| '</td></tr>';
            vmess := vmess || '<tr><td style="width : 150px;text-align:right"><b>Shareholder :</td><td>'|| v_user_name|| '</td></tr>';

            vmess := vmess || '</table><br/>';


            vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

            --tcs.email_files('tcs@rbct.co.za',v_email,v_subject,null,vmess,'lgerber@rbct.co.za');
            email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess);

    END IF;

  Exception when others then
    v_sqlerrm := sqlerrm;
    begin
      insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
      values ('ERR',sysdate,'shiploadings_emails.parcel_end_loading: Parcel end loading email - '||v_sqlerrm);
    Exception when others then null;
    end;
  END;


  PROCEDURE pub_sailing_note_recon
  IS
    v_sqlerrm         VARCHAR2(2000);
    v_osuser          VARCHAR2(30);
    v_terminal        VARCHAR2(64);
    v_email           VARCHAR2(1000);
    v_subject         VARCHAR2(200);
    vmess             VARCHAR2(8000);
    vlong_ship_name   VARCHAR2(100);
    v_user            VARCHAR2(50);
    v_count           NUMBER;

    CURSOR published  is
      SELECT get_long_ship_name(p.ship_name) long_ship,p.ship_name,p.visit_number, parcel_code ,p.draft_entered_time, v.clerk_id, 'Published' Pub, event_time  FROM parcels  p, visits v, audit_events a
      WHERE draft_entered_time >SYSDATE -1  AND p.ship_name = v.ship_name AND p.visit_number = v.visit_number
      AND p.ship_name IN (
      SELECT SubStr(description,7, instr(description,':',1,2)-5-8) Vessel_name FROM audit_events WHERE audit_event_code = 'SNPU' AND event_time >SYSDATE -1
      ) AND description LIKE 'Ship: '||p.ship_name||'%' AND event_time > SYSDATE -1 AND audit_event_code = 'SNPU'

      UNION
      SELECT get_long_ship_name(p.ship_name) long_ship, p.ship_name,p.visit_number,parcel_code, p.draft_entered_time,v.clerk_id, 'Not Published' Pub, null FROM parcels p, visits v
      WHERE draft_entered_time >SYSDATE -1 AND p.ship_name = v.ship_name AND p.visit_number = v.visit_number
      AND p.ship_name NOT IN (
        SELECT SubStr(description,7, instr(description,':',1,2)-5-8) Vessel_name FROM audit_events WHERE audit_event_code = 'SNPU' AND event_time >SYSDATE -5
      );

    BEGIN
       SELECT Count(*)
       INTO v_count
       FROM parcels
       WHERE draft_entered_time >SYSDATE -1;

       IF v_count > 0 THEN
            v_email := 'shippingopsplanning@rbct.co.za';
            v_subject := 'Sailing Note Published in the last 24 hours';

            --v_email:='nreddy@rbct.co.za';

          vmess :='';
            vmess := vmess || 'Good Day,<br/><br/><p>The draft weight and sailing note has been published for the below vessels  </p>';

            vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
            vmess := vmess || '<tr style="background-color:lightgrey"><td><b>Vessel</b></td><td><b>Parcel</b></td><td><b>Draft Entered</b></td><td><b>Clerk</b></td><td><b>Status</b></td><td><b>Published time</b></td></tr>';
           FOR p IN published LOOP
               vmess := vmess || '<tr><td>'||p.long_ship||'</td><td>'||p.parcel_code||'</td><td>'|| To_Char(p.draft_entered_time,'yyyy/MM/dd hh24:mi')||'</td><td>'||p.clerk_id||'</td><td>'||p.pub||'</td><td>'|| To_Char(p.event_time,'yyyy/MM/dd hh24:mi')||'</td></tr>';

            END LOOP;

            vmess := vmess || '</table><br/>';

            vmess := vmess || 'Regards,<br/> <i>RBCT Ops Planning Team</i>';

            email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, vmess, NULL, null);

            COMMIT;
        END IF;

    Exception when others then
      v_sqlerrm := sqlerrm;
      begin
          insert into syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
          values ('ERR',sysdate,'shiploadings_emails.pub_sailing_note_recon Error - '||v_sqlerrm);
          Exception when others then null;
      end;
  END;

  PROCEDURE blacklist_ship(p_ship_name VARCHAR2) IS
    --declare
    v_user_name           VARCHAR2(100);
    v_cc                  VARCHAR2(100);
    v_long_ship_name      VARCHAR2(100);
    v_email               VARCHAR2(1000) ;
    v_subject             VARCHAR2(200) ;
    vmess                 VARCHAR2(5000);
    v_sqlerrm             VARCHAR2(1000);
    v_blacklist           VARCHAR2(10);
    v_blacklist_date      DATE;
    v_blacklist_reason    VARCHAR2(1000);

    CURSOR user_cursor is
      SELECT DISTINCT
        Nvl(user_name, 'RBCT') user_name, ship_name
      FROM (
        SELECT pp.user_name, pv.ship_name
        FROM planned_visits pv, planned_parcels pp
        WHERE  laycan_from > SYSDATE - 21
        AND deleted_date IS NULL
        AND  withdrawn_date IS NULL
        AND pv.visit_sequence = pp.visit_sequence
        AND visit_number IS NULL

        UNION
        SELECT p.user_name, v.ship_name
        FROM visits v, parcels p
        WHERE v.ship_name    = p.ship_name
        AND   v.visit_number = p.visit_number
        AND   first_layday   > SYSDATE - 21
        --AND vessel_complete IS NULL

        UNION
        SELECT port_agent, ship_name
        FROM visits
        WHERE  first_layday > SYSDATE - 21
        --AND vessel_complete IS NULL

        UNION
        SELECT charters_agent , ship_name
        FROM visits
        WHERE first_layday > SYSDATE - 21
        --AND vessel_complete IS NULL
      )
      WHERE ship_name = p_ship_name;

  BEGIN
      SELECT long_ship_name, blacklist, blacklist_date, blacklist_reason
      INTO  v_long_ship_name, v_blacklist, v_blacklist_date, v_blacklist_reason
      FROM ships
      WHERE ship_name = p_ship_name;


      FOR u in user_cursor  LOOP

        IF v_blacklist = 'YES' AND v_blacklist_reason IS NOT NULL THEN
          v_email := emails_per_user(u.user_name, 'AGENT_DOCS');
          --v_email := 'samsonjl@rbct.co.za';

          v_subject := 'MV '||v_long_ship_name||' - BLACKLISTED by RBCT';

          vmess     := '';
          vmess     := vmess||'<div style="font-family: Verdana; font-size: 10pt;">';
          vmess     := vmess||'<p>Good day, </p>';
          vmess     := vmess||'<p>This is to inform you that subject vessel is now <b>blacklisted</b> by <b>RBCT</b>.</p>';
          vmess     := vmess||'<p>Blacklisted Date : <b>'||to_char(sysdate, 'dd.MM.yyyy')||'</b></p>';
          vmess     := vmess||'<p>Blacklist Reason(s) : <b>'||v_blacklist_reason||'</b></p>';

          vmess     := vmess||'<p>Kind Regards,<br/><br/>';
          vmess     := vmess||'<strong>RBCT Ops Planning Team</strong></p>';
          vmess     := vmess||'</div>';

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, NULL, vmess, 'opsplanningnominations@rbct.co.za');

        ELSIF v_blacklist = 'NO' AND v_blacklist_reason IS NULL THEN
          v_email := emails_per_user(u.user_name, 'AGENT_DOCS');
          --v_email := 'samsonjl@rbct.co.za';

          v_subject := 'MV '||v_long_ship_name|| ' - BLACKLISTED by RBCT';

          vmess     := '';
          vmess     := vmess||'<div style="font-family: Verdana; font-size: 10pt;">';
          vmess     := vmess||'<p>Good day, </p>';
          --vmess   := vmess||'<p>This is to inform you that subject vessel is now unblacklisted by RBCT.</p>';
          --vmess   := vmess||'<p>UnBlacklisting Date : '||To_Char(v_blacklist_date,'dd.MM.yyyy')||'</p>';
          vmess     := vmess||'<p>This is to inform you that the subject vessel has been <b>removed</b> from the <b>RBCT</b> blacklist.</p>';
          vmess     := vmess||'<p>Date: <b>'||to_char(sysdate, 'dd.MM.yyyy')||'</b></p>';
          --vmess   := vmess ||'Previous blacklist Reason : '||v_blacklist_reason||'<br/>';

          vmess     := vmess||'<p>Kind Regards,<br/><br/>';
          vmess     := vmess||'<strong>RBCT Ops Planning Team</strong></p>';
          vmess     := vmess||'</div>';

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, NULL, vmess, 'opsplanningnominations@rbct.co.za');

        END IF;

      END LOOP;

      EXCEPTION WHEN OTHERS THEN
      v_sqlerrm := sqlerrm;

      BEGIN
          INSERT INTO syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
              VALUES ('ERR', sysdate, 'shiploadings_emails.blacklist_ship Error - Error: ' || v_sqlerrm);
          EXCEPTION WHEN OTHERS THEN NULL;
      END;

  END;

  PROCEDURE sgs_ship_coa_emails_proc (
      p_ship_name       VARCHAR2,
      p_visit_number    NUMBER,
      p_parcel_code     VARCHAR2,
      p_status          VARCHAR2,
      p_document_code   VARCHAR2,
      p_file_standard   VARCHAR2
  ) IS
      v_sqlerrm         VARCHAR2(2000);
      v_subject         VARCHAR2(1000);
      v_mess            VARCHAR2(3000);
      v_email           VARCHAR2(2000);
      v_cc              VARCHAR2(2000);
      v_long_ship_name  VARCHAR2(250);
      v_user_name       VARCHAR2(50);
      v_comments        VARCHAR2(1000);
      v_parcel_code     VARCHAR2(10);
      v_final_by        VARCHAR2(50);
      v_srcount         NUMBER;
      v_frcount         NUMBER;
      v_acceptedrows    NUMBER;
      v_rejectedrows    NUMBER;
      v_coa_pld_count   NUMBER;
      v_clerk_name      VARCHAR2(50);
      v_clerk_email     VARCHAR2(50);

    CURSOR shipping_docs IS
      SELECT * FROM shipping_approval_docs
      WHERE ship_name = p_ship_name AND visit_number = p_visit_number
      AND parcel_code = p_parcel_code;

  BEGIN
      SELECT long_ship_name
        INTO v_long_ship_name
      FROM ships WHERE ship_name = p_ship_name;

      FOR d IN shipping_docs LOOP
        SELECT  DISTINCT user_name, nvl(comments, 'N/A') comments, final_by
          INTO v_user_name , v_comments, v_final_by
        FROM shipping_approval_docs
        WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
        AND parcel_code   = p_parcel_code   AND document_code = p_document_code
        AND file_standard = p_file_standard AND status        = p_status
        FETCH first ROW ONLY;
      END LOOP;

      SELECT REPLACE(p_parcel_code, ',', '')
      INTO v_parcel_code FROM dual;

      SELECT Count(*) rcount
        INTO v_srcount
      FROM shipping_approval_docs
      WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
      AND parcel_code   = p_parcel_code   AND document_code = p_document_code
      AND file_standard = p_file_standard AND status        = 'SUBMITTED';

      SELECT Count(*) rcount
        INTO v_acceptedrows
      FROM shipping_approval_docs
      WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
      AND parcel_code   = p_parcel_code   AND document_code = p_document_code
      AND file_standard = p_file_standard AND status        = 'ACCEPTED';

      SELECT Count(*) rcount
        INTO v_rejectedrows
      FROM shipping_approval_docs
      WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
      AND parcel_code   = p_parcel_code   AND document_code = p_document_code
      AND file_standard = p_file_standard AND status        = 'REJECTED';

      SELECT Count(*) rcount
         INTO v_frcount
      FROM shipping_approval_docs
      WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
      AND parcel_code   = p_parcel_code   AND document_code = p_document_code
      AND file_standard = p_file_standard AND status        = 'FINAL';

      SELECT Count(*) rcount
          INTO v_coa_pld_count
      FROM shipping_pl_document_per_visit
      WHERE ship_name   = p_ship_name AND visit_number = p_visit_number
      AND document_code = 'COA'
      AND document_name = 'SGS ANALYSIS RECEIVED (COA) Parcel(s) '||v_parcel_code;

      /*****  Get the shipping clerk, and Cc clerk in the email when Final COA is uploaded     *****/
      SELECT  DISTINCT
        initcap(full_user_name) clerk_name, lower(email)||';' clerk_email
        INTO v_clerk_name, v_clerk_email
      FROM tcs_users
      WHERE upper(full_user_name) = ( SELECT distinct
                                        Upper(clerk_id)
                                      FROM visits v
                                      --INNER JOIN parcels p
                                      INNER JOIN shipping_approval_docs p
                                      ON v.ship_name    = p.ship_name AND v.visit_number = p.visit_number
                                      WHERE p.ship_name = p_ship_name AND p.visit_number = p_visit_number
                                      AND p.parcel_code = p_parcel_code );

      /********                   FOUND THE SHIPPING CLERK                                  ********/

      v_cc := 'clo-sgs@rbct.co.za; kerasmus@rbct.co.za; SLupuwana@rbct.co.za;';

      IF p_status = 'SUBMITTED' AND v_srcount >= 1  THEN
          v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was submitted';

          v_mess    := '';
          v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
          v_mess    := v_mess||'<p>Good day,<p>';
          v_mess    := v_mess||'<p>Please note that <b>SGS Lab</b> has <b>submitted</b> the draft <b>'||p_document_code||'('||p_file_standard||')</b> for the subject vessel, <b>parcel(s) - '||p_parcel_code||'</b>.</p>';
          v_mess    := v_mess||'<p>Number of COA splits submitted: <b>'||v_srcount||'</b></p>';
          v_mess    := v_mess||'<p>You may follow the link below to view, download and action draft '||p_document_code||': </p>';
          v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/Shareholders/Index">click '||Chr(38)||'rArr; Draft '||p_document_code||'</a></p>';
          v_mess    := v_mess||'<p>Regards<br />';
          v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
          v_mess    := v_mess||'</div>';

          v_email := emails_per_user(v_user_name, 'SHIPS_COA_EMAIL');
          --v_email := 'sam_shareholder@rbct.co.za';

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);

      ELSIF p_status = 'ACCEPTED' AND v_acceptedrows >= 1  THEN
          v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was '||p_status||'';

          v_mess    := '';
          v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
          v_mess    := v_mess||'<p>Good day,</p>';
          v_mess    := v_mess||'<p>Please note that <b>'||v_user_name||'</b> has <b>'||lower(p_status)||'</b> the draft <b>'||p_document_code||'('||p_file_standard||')</b> for the subject vessel, <b>parcel(s) - '||p_parcel_code||'</b>.</p>';
          v_mess    := v_mess||'<p>Comments from shareholder: <b>'||v_comments||'</b></p>';
          v_mess    := v_mess||'<p>Number of COA splits accepted: <b>'||v_acceptedrows||'</b></p>';
          v_mess    := v_mess||'<p>You may follow the link below to upload final/reupload draft: </p>';
          v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/SGS/Index">click '||Chr(38)||'rArr; Final '||p_document_code||' document</a></p>';
          v_mess    := v_mess||'<p>Regards<br />';
          v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
          v_mess    := v_mess||'</div>';

          v_email   := emails_per_user('SGS', 'SGS_DOCS');
          --v_email := 'sam_sgs@rbct.co.za';
          v_cc      := v_cc||emails_per_user(v_user_name, 'SHIPS_COA_EMAIL');

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc));

      ELSIF p_status = 'REJECTED'  AND v_rejectedrows >= 1 THEN
          v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was '||p_status||'';

          v_mess    := '';
          v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
          v_mess    := v_mess||'<p>Good day,</p>';
          v_mess    := v_mess||'<p>Please note that <b>'||v_user_name||'</b> has <b>'||lower(p_status)||'</b> the draft <b>'||p_document_code||'('||p_file_standard||')</b> for the subject vessel, <b>parcel(s) - '||p_parcel_code||'</b>.</p>';
          v_mess    := v_mess||'<p>Comments from shareholder: <b>'||v_comments||'</b></p>';
          v_mess    := v_mess||'<p>Number of COA splits rejected: <b>'||v_rejectedrows||'</b></p>';
          v_mess    := v_mess||'<p>You may follow the link below to upload final/reupload draft: </p>';
          v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/SGS/Index">click '||Chr(38)||'rArr; Reupload '||p_document_code||' document</a></p>';
          v_mess    := v_mess||'<p>Regards<br />';
          v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
          v_mess    := v_mess||'</div>';

          v_email   := emails_per_user('SGS', 'SGS_DOCS');
          --v_email := 'sam_sgs@rbct.co.za';
          v_cc      := v_cc||emails_per_user(v_user_name, 'SHIPS_COA_EMAIL');

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc));

      ELSIF p_status = 'FINAL' AND v_frcount >= 1 THEN
          v_subject := 'MV '||v_long_ship_name||': Final '||p_document_code||' was submitted';

          v_mess    := '';
          v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
          v_mess    := v_mess||'<p>Good day,</p>';
          v_mess    := v_mess||'<p>Please note that <b>SGS Lab</b> has <b>submitted</b> the final <b>'||p_document_code||'('||p_file_standard||')</b> for the subject vessel, <b>parcel(s) - '||p_parcel_code||'</b>.</p>';
          v_mess    := v_mess||'<p>You may follow the link below to view your final '||p_document_code||': </p>' ;
          v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/Shareholders/Index">click '||Chr(38)||'rArr; Final '||p_document_code||'</a></p>';
          v_mess    := v_mess||'<p>Regards<br />';
          v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
          v_mess    := v_mess||'</div>';

          v_email   := emails_per_user(v_user_name, 'SHIPS_COA_EMAIL');
          --v_email := 'sam_shareholder@rbct.co.za';
          v_cc      := v_cc||v_clerk_email;

          email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc));

          /******************** Automating the COA PLD for the clerks ******************/
          IF v_coa_pld_count >= 1 THEN

            UPDATE shipping_pl_document_per_visit
            SET   ind_completed  = 'YES',
                  date_completed = SYSDATE,
                  completed_by   = v_final_by
            WHERE ship_name = p_ship_name AND visit_number = p_visit_number
            AND document_code = 'COA'
            AND document_name = 'SGS ANALYSIS RECEIVED (COA) Parcel(s) '||v_parcel_code;

            COMMIT;

          END IF;
          /****************************************************************************/

      END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;

    BEGIN
      INSERT INTO syslog (priority, time_of_error, message)
      VALUES ('ERR', SYSDATE, 'shiploadings_emails.sgs_ship_coa_emails_proc:  - '||p_ship_name||' - '||v_sqlerrm);

      EXCEPTION WHEN OTHERS THEN NULL;
    END;
  END;


  PROCEDURE sgs_train_coa_emails_proc  (
      p_rbct_train_name             VARCHAR2,
      p_rbct_train_creation_date    DATE,
      p_doc_type                    VARCHAR2,
      p_status                      VARCHAR2
  ) IS
      v_sqlerrm                     VARCHAR2(2000);
      v_subject                     VARCHAR2(1000);
      v_mess                        VARCHAR2(3000);
      v_email                       VARCHAR2(2000);
      v_cc                          VARCHAR2(100);
      v_submitted                   NUMBER;
      v_final                       NUMBER;
      v_user_name                   VARCHAR2(50);
      v_comments                    VARCHAR2(1000);
      v_rbct_train_creation_date    VARCHAR2(50);

      -------- variables for file attachment --------
      v_file_name                   VARCHAR2(200);
      v_mime_type                   VARCHAR2(200);
      v_file_content                VARCHAR2(32767);
      v_draft_uploaded_by           VARCHAR2(50);
      -----------------------------------------------

  BEGIN

    SELECT Count(*) rcount
      INTO v_submitted
    FROM sgs_train_docs
    WHERE rbct_train_name        = p_rbct_train_name
    AND rbct_train_creation_date = p_rbct_train_creation_date
    AND doc_type                 = p_doc_type
    AND status                   = 'SUBMITTED';

    SELECT Count(*) rcount
      INTO v_final
    FROM sgs_train_docs
    WHERE rbct_train_name        = p_rbct_train_name
    AND rbct_train_creation_date = p_rbct_train_creation_date
    AND doc_type                 = p_doc_type
    AND status                   = 'FINAL';

    SELECT user_name INTO v_user_name
    FROM rbct_trains
    WHERE rbct_train_name        = p_rbct_train_name
    AND rbct_train_creation_date = p_rbct_train_creation_date;

    ------  Get file_name, mime_type and draft_uploaded_by  ------
    SELECT file_name, mime_type, draft_uploaded_by
      INTO v_file_name, v_mime_type, v_draft_uploaded_by
    FROM sgs_train_docs
    WHERE rbct_train_name        = p_rbct_train_name
    AND rbct_train_creation_date = p_rbct_train_creation_date
    AND doc_type                 = p_doc_type
    AND status                   = 'SUBMITTED';


    v_rbct_train_creation_date := to_char(p_rbct_train_creation_date, 'yyyy-mm-dd hh24:mi:ss');

    v_file_content := 'SELECT file_content FROM sgs_train_docs'||Chr(10)||'WHERE rbct_train_name = '''|| p_rbct_train_name||
                       ''''||Chr(10)||'AND rbct_train_creation_date = to_date('''||v_rbct_train_creation_date||''', ''yyyy-mm-dd hh24:mi:ss'')'||Chr(10)||'AND doc_type = '''||p_doc_type||''' AND status = ''SUBMITTED''';


    --v_cc := 'shippingopsplanning@rbct.co.za;clo-sgs@rbct.co.za;';
    v_cc := 'clo-sgs@rbct.co.za; kerasmus@rbct.co.za; SLupuwana@rbct.co.za;';

    IF p_status = 'SUBMITTED' AND v_submitted >= 1 THEN
        --v_subject := p_rbct_train_name||': Draft '||p_doc_type||' was submitted';
        v_subject := p_rbct_train_name||': '||p_doc_type||' certificate was submitted';
        v_mess    := '';
        v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
        v_mess    := v_mess||'<p>Good day,</p>';
        v_mess    := v_mess||'<p>Please note that <b>SGS Lab</b> has submitted the <b>'||p_doc_type||' certificate</b> for the subject train.</p>';
        v_mess    := v_mess||'<p>You may follow the link below to view and/or download COA certificate: </p>';
        v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/Shareholders/Index">Click '||Chr(38)||'rArr; '||p_doc_type||' certificate</a></p>';
        v_mess    := v_mess||'<p>Regards<br />';
        v_mess    := v_mess||'<strong>RBCT Ops Planning</strong></p>';
        v_mess    := v_mess||'</div>';

        v_email   := emails_per_user(v_user_name, 'TRAINS_COA_EMAIL');
        --v_email := 'sam_shareholder@rbct.co.za';

        --email('No-Reply-Ops@rbct.co.za', v_email, v_subject, null, v_mess, v_cc);

        ---------------------------         CALL A PROCEDURE TO SEND EMAIL WITH ATTACHMENT          ----------------------------
        email_file_from_db('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, NULL, v_mess, v_cc, NULL, v_file_name, v_file_content);

        -----------------------------     LOG TRAINS COA EMAILS FOR AUDIT   ----------------------------
        INSERT INTO audit_events VALUES(audit_event_seq.nextval, 'TCOA', SYSDATE, 'NOTICE', v_draft_uploaded_by, 'RBCT train '||p_rbct_train_name||': the '||p_doc_type||' certificate was submitted and email with attachment '||lower(v_file_name)||' was sent to '||upper(v_user_name));

        --INSERT INTO syslog VALUES('DEBUG', SYSDATE, 'SGS user '||Upper(v_draft_uploaded_by)||' has submitted train COA: '|| Upper(v_file_name)||Chr(10)||v_file_content);
        --INSERT INTO syslog VALUES('DEBUG', SYSDATE, 'SGS user:- '||upper(v_draft_uploaded_by)||' has submitted train_coa_cert. FileName='||lower(v_file_name)||': '||Chr(10)||v_file_content||Chr(10)||v_sqlerrm);

    ELSIF p_status IN ('ACCEPTED', 'REJECTED') THEN
        --v_subject := p_rbct_train_name||': Draft '||p_doc_type||' was '||p_status||'';
        v_subject := p_rbct_train_name||': '||p_doc_type||' certificate was '||p_status||'';
        v_mess    := '';
        v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
        v_mess    := v_mess||'<p>Good day,</p>';
        v_mess    := v_mess||'<p>Please note that <b>'||v_user_name||'</b> has <b>'||p_status ||'</b> the draft <b>'||p_doc_type||'</b> for the subject train.</p>';
        v_mess    := v_mess||'<p>Comments from shareholder: <b>'||v_comments ||'</b>.</p>';
        v_mess    := v_mess||'<p>You may follow the link below to upload final/reupload draft: </p>';
        v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/SGS/Index">Click '||Chr(38)||'rArr; Final '||p_doc_type||' document</a></p>';
        v_mess    := v_mess||'<p>Regards<br />';
        v_mess    := v_mess||'<strong>RBCT Ops Planning</strong></p>';
        v_mess    := v_mess||'</div>';

        v_email   := emails_per_user('SGS', 'SGS_DOCS');
        --v_email := 'sam_sgs@rbct.co.za';
        v_cc      := v_cc||emails_per_user(v_user_name, 'TRAINS_COA_EMAIL');

        email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);

    END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := SQLERRM;

    BEGIN
      INSERT INTO syslog (priority, time_of_error, message)
      VALUES ('ERR', SYSDATE, 'shiploadings_emails.sgs_train_coa_emails:  - '||p_rbct_train_name||' - '||v_sqlerrm);

      EXCEPTION WHEN OTHERS THEN NULL;
    END;

  END;

  PROCEDURE send_daily_loc_email IS
	  email_list	  VARCHAR(5000);
    email_cc      VARCHAR(5000);
	  v_sqlerrm		  VARCHAR(5000);
    v_mess        VARCHAR2(3000);

    CURSOR c_shareholders IS
      SELECT DISTINCT user_name FROM lack_of_cargo_email_list;

  BEGIN
    v_mess := 'Good Morning,';
    v_mess := v_mess || '<p>As per your stock position as Balance at 09:30, your below arrived/arriving vessel/s will be lack of cargo</p>';
    v_mess := v_mess || '<p>Regards</p><br/>';
    v_mess := v_mess || '<strong>RBCT Ops Planning Team</strong>';

	  FOR	c_sh IN c_shareholders LOOP
	      --email_list := shiploadings_emails.emails_per_user(c_sh.user_name,'LACK_OF_CARGO');
        email_list := 'kerasmus@rbct.co.za; gperumal@rbct.co.za;';

        --email_cc := 'TMkhize@rbct.co.za;SMthembu@rbct.co.za;BMunien@rbct.co.za;BMunien@rbct.co.za';
        email_cc := null;

        IF email_list IS NOT NULL THEN
            INSERT INTO report_email (
              reportname,
              reportdate,
              username,
              status,
              statusdate,
              reportparameters,
              renderformat,
              email_list,
              subject,
              message,
              email_from,
              email_list_cc )
            VALUES (
              'Lack_of_Cargo_Email',
              SYSDATE,
              'TCS',
              'NEW',
              SYSDATE,
              'Shareholder`'||c_sh.user_name||'`',
              'TIFF',
              email_list,
              'Lack of Cargo',
              v_mess,
              'No-Reply-Ops@rbct.co.za',
              email_cc );

        ELSE
  		      BEGIN
				      INSERT INTO	syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
				      VALUES ('ERR', SYSDATE, 'shiploadings_emails.send_daily_loc_email - No email addresses found for '||c_sh.user_name);

            EXCEPTION WHEN OTHERS THEN NULL;
			      END;
        END IF;

	  END	LOOP;
    COMMIT;

  EXCEPTION WHEN OTHERS THEN
	  v_sqlerrm := sqlerrm;

	  BEGIN
			INSERT INTO	syslog (PRIORITY, TIME_OF_ERROR, MESSAGE)
			VALUES('ERR',sysdate,'shiploadings_emails.send_daily_loc_email - '||' '||v_sqlerrm);

      EXCEPTION WHEN OTHERS THEN NULL;
		END;

  END;


  PROCEDURE sgs_cep_ship_coa_emails_proc(
      p_ship_name       VARCHAR2,
      p_visit_number    NUMBER,
      p_parcel_code     VARCHAR2,
      p_grade_name      VARCHAR2,
      p_status          VARCHAR2,
      p_document_code   VARCHAR2,
      p_file_standard   VARCHAR2,
      p_shareholder     VARCHAR2,
      p_cep_name        VARCHAR2
  ) IS
      v_sqlerrm         VARCHAR2(2000);
      v_subject         VARCHAR2(1000);
      v_mess            VARCHAR2(3000);
      v_email           VARCHAR2(2000);
      v_cc              VARCHAR2(2000);
      v_long_ship_name  VARCHAR2(250);
      v_user_name       VARCHAR2(50);
      v_cep_name        VARCHAR2(50);
      v_comments        VARCHAR2(1000);
      v_parcel_code     VARCHAR2(10);
      v_final_by        VARCHAR2(50);
      v_srcount         NUMBER;
      v_frcount         NUMBER;
      v_acceptedrows    NUMBER;
      v_rejectedrows    NUMBER;

  BEGIN
    SELECT long_ship_name
        INTO v_long_ship_name
    FROM ships WHERE ship_name = p_ship_name;

    SELECT  user_name,    cep_name,   nvl(comments, 'N/A') comments, final_by
      INTO  v_user_name,  v_cep_name, v_comments, v_final_by
    FROM shipping_approval_docs
    WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
    AND parcel_code   = p_parcel_code   AND grade_name    = p_grade_name
    AND document_code = p_document_code AND file_standard = p_file_standard
    AND status        = p_status;

    SELECT Count(*) rcount
        INTO v_srcount
    FROM shipping_approval_docs
    WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
    AND parcel_code   = p_parcel_code   AND grade_name    = p_grade_name
    AND document_code = p_document_code AND file_standard = p_file_standard
    AND status        = 'SUBMITTED';

    SELECT Count(*) rcount
        INTO v_rejectedrows
    FROM shipping_approval_docs
    WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
    AND parcel_code   = p_parcel_code   AND grade_name    = p_grade_name
    AND document_code = p_document_code AND file_standard = p_file_standard
    AND status        = 'REJECTED';

    SELECT Count(*) rcount
        INTO v_acceptedrows
    FROM shipping_approval_docs
    WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
    AND parcel_code   = p_parcel_code   AND grade_name    = p_grade_name
    AND document_code = p_document_code AND file_standard = p_file_standard
    AND status        = 'ACCEPTED';

    SELECT Count(*) rcount
        INTO v_frcount
    FROM shipping_approval_docs
    WHERE ship_name   = p_ship_name     AND visit_number  = p_visit_number
    AND parcel_code   = p_parcel_code   AND grade_name    = p_grade_name
    AND document_code = p_document_code AND file_standard = p_file_standard
    AND status        = 'FINAL';

    --v_cc := 'shippingopsplanning@rbct.co.za;clo-sgs@rbct.co.za;';
    v_cc := 'clo-sgs@rbct.co.za; kerasmus@rbct.co.za; samsonjl@rbct.co.za;';

    IF p_status = 'SUBMITTED' AND v_srcount >= 1  THEN
      v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was submitted';

      v_mess    := '';
      v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
      v_mess    := v_mess||'<p>Good day,</p>';
      v_mess    := v_mess||'<p>Please note that <b>SGS Lab</b> has <b>submitted</b> the draft <b>'||p_document_code||'('||p_file_standard||')</b> for the subject vessel <b>parcel-'||p_parcel_code||', grade-'||p_grade_name||'</b>.</p>';
      v_mess    := v_mess||'<p>Number of draft COA documents submitted: <b>'||v_srcount||'</b></p>';
      v_mess    := v_mess||'<p>You may follow the link below to view, download and action draft '||p_document_code||', type '||p_file_standard||': </p>' ;
      v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/Shareholders/Index">click '||Chr(38)||'rArr; Draft '||p_document_code||' for your grade '||p_grade_name||'</a></p>';
      v_mess    := v_mess||'<p>Regards<br />';
      v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
      v_mess    := v_mess||'</div>';

      v_email   := emails_per_user(v_cep_name, 'SHIPS_COA_EMAIL');

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);
      --email('No-Reply-Ops@rbct.co.za', 'sam_shareholder@rbct.co.za', v_subject, null, v_mess, 'krish_shareholder@rbct.co.za;');

    ELSIF p_status = 'REJECTED'  AND v_rejectedrows >= 1 THEN
      v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was '||p_status||'';

      v_mess    := '';
      v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
      v_mess    := v_mess||'<p>Good day,</p>';
      v_mess    := v_mess||'<p>Please note that <b>'||v_cep_name||'</b> has <b>'||p_status||'</b> the draft <b>'||p_document_code
                         ||'('||p_file_standard||')</b> for the subject vessel <b>parcel-'||p_parcel_code||', grade-'||p_grade_name||'</b>.</p>';
      v_mess    := v_mess||'<p>Comments from coal exporter: <b>'||v_comments||'</b></p>';
      v_mess    := v_mess||'<p>Number of draft COA documents rejected: <b>'||v_rejectedrows||'</b></p>';
      v_mess    := v_mess||'<p>You may follow the link below to re-upload/re-submit draft: </p>';
      v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/SGS/Index">click '||Chr(38)||'rArr; Re-upload '||p_document_code||' document</a></p>';
      v_mess    := v_mess||'<p>Regards<br />';
      v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
      v_mess    := v_mess||'</div>';

      v_email   := emails_per_user('SGS', 'SGS_DOCS');
      v_cc      := v_cc||emails_per_user(v_cep_name, 'SHIPS_COA_EMAIL');

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc));

    ELSIF p_status = 'ACCEPTED' AND v_acceptedrows >= 1  THEN
      v_subject := 'MV '||v_long_ship_name||': Draft '||p_document_code||' was '||p_status||'';

      v_mess    := '';
      v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
      v_mess    := v_mess||'<p>Good day,</p>';
      v_mess    := v_mess||'<p>Please note that <b>'||v_cep_name||'</b> has <b>'||p_status||'</b> the draft <b>'||p_document_code
                         ||'('||p_file_standard||')</b> for the subject vessel <b>parcel-'||p_parcel_code||', grade-'||p_grade_name||'</b>.</p>';
      v_mess    := v_mess||'<p>Comments from coal exporter: <b>'||v_comments||'</b></p>';
      v_mess    := v_mess||'<p>Number of draft COA documents accepted: <b>'||v_acceptedrows||'</b></p>';
      v_mess    := v_mess||'<p>You may follow the link below to upload final/reupload draft: </p>';
      v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/SGS/Index">click '||Chr(38)||'rArr; Final '||p_document_code||' document</a></p>';
      v_mess    := v_mess||'<p>Regards<br />';
      v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
      v_mess    := v_mess||'</div>';

      v_email   := emails_per_user('SGS', 'SGS_DOCS');
      v_cc      := v_cc||emails_per_user(v_cep_name, 'SHIPS_COA_EMAIL');

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc));

    ELSIF p_status = 'FINAL' AND v_frcount >= 1 THEN
      v_subject := 'MV '||v_long_ship_name||': Final '||p_document_code||' was submitted';

      v_mess    := '';
      v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
      v_mess    := v_mess||'<p>Good day,</p>';
      v_mess    := v_mess||'<p>Please note that <b>SGS Lab</b> has <b>submitted</b> the final <b>'||p_document_code
                         ||'('||p_file_standard||')</b> for the subject vessel <b>parcel-'||p_parcel_code||', grade-'||p_grade_name||'</b>.</p>';
      v_mess    := v_mess||'<p>Number of final COA certificates submitted: <b>'||v_frcount||'</b></p>';
      v_mess    := v_mess||'<p>You may follow the link below to view your final '||p_document_code||': </p>' ;
      v_mess    := v_mess||'<p><a href="https://info.rbct.co.za/Shareholders/Index">click '||Chr(38)||'rArr; Final '||p_document_code||'</a></p>';
      v_mess    := v_mess||'<p>Regards<br />';
      v_mess    := v_mess||'<strong>RBCT Ops Planning Team</strong></p>';
      v_mess    := v_mess||'</div>';

      v_email   := emails_per_user(v_cep_name, 'SHIPS_COA_EMAIL');
      --v_email := 'sam_shareholder@rbct.co.za';

      email('No-Reply-Ops@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);

      /*
      UPDATE shipping_pl_document_per_visit
        SET ind_completed  = 'YES',
            date_completed = SYSDATE,
            completed_by   = v_final_by
      WHERE ship_name   = p_ship_name AND visit_number = p_visit_number
      AND document_name = 'SGS ANALYSIS RECEIVED (COA) Parcel(s) '||v_parcel_code;
      */

    END IF;

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;

    BEGIN
      INSERT INTO syslog (priority, time_of_error, message)
      VALUES ('ERR', SYSDATE, 'shiploadings_emails.sgs_cep_ship_coa_emails_proc: - '||p_ship_name||' - '||v_sqlerrm);

      EXCEPTION WHEN OTHERS THEN NULL;
    END;

  END;

  PROCEDURE sp_publish_sof_email( p_ship_name VARCHAR2, p_visit_number NUMBER )
  IS
    v_sqlerrm                   VARCHAR2(1000);
    v_email                     VARCHAR2(1000);
    v_cc                        VARCHAR2(1000);
    v_subject                   VARCHAR2(100);
    v_mess                      VARCHAR2(2000);
    v_long_ship_name            VARCHAR2(100);
    v_charters_agent            VARCHAR2(100);
    v_agent_name                VARCHAR2(100);
    v_agent_email               VARCHAR2(100);
    v_shareholder_email         VARCHAR2(100);

    -------- variables for file attachment --------
    v_file_name                 VARCHAR2(200);
    v_mime_type                 VARCHAR2(200);
    v_file_content              VARCHAR2(32767);
    v_draft_uploaded_by         VARCHAR2(50);
    -----------------------------------------------


  BEGIN
    SELECT  get_long_ship_name(ship_name), charters_agent
      INTO  v_long_ship_name,   v_charters_agent
    FROM visits
    WHERE ship_name  = p_ship_name
    AND visit_number = p_visit_number;


    SELECT
       (first_name||' '||last_name) fullName, lower(email_address)
       INTO  v_agent_name,    v_agent_email
    FROM user_web_logins
    WHERE login_id = ( SELECT uploaded_by FROM agent_docs_per_visit
                       WHERE ship_name   = p_ship_name AND visit_number = p_visit_number
                       AND document_type = 'PDF'
                       AND revision_num  = ( SELECT max(revision_num) FROM agent_docs_per_visit
                                             WHERE ship_name   = p_ship_name
                                             AND visit_number  = p_visit_number
                                             AND document_type = 'PDF' )
                     );

    SELECT  file_name INTO  v_file_name
    FROM    agent_docs_per_visit
    WHERE ship_name   = p_ship_name AND visit_number = p_visit_number
    AND document_type = 'PDF'       AND status       = 'PUBLISHED';

    v_file_content := 'SELECT file_content FROM agent_docs_per_visit'||Chr(10)||'WHERE ship_name = '''||p_ship_name||
                       ''''||Chr(10)||'AND visit_number = '||p_visit_number||''||Chr(10)||'AND document_type = ''PDF'' AND status = ''PUBLISHED''';

    v_email   := 'bmunien@rbct.co.za; v.naidoo@rbct.co.za; nzuma@rbct.co.za;';
    v_cc      := 'shippingopsplanning@rbct.co.za; samsonjl@rbct.co.za;';

    v_subject := 'MV '||v_long_ship_name||': Final PDF SOF published';

    v_mess    := '';
    v_mess    := v_mess||'<div style="font-family: Verdana; font-size: 10pt;">';
    v_mess    := v_mess||'<p>Good day,</p>';
    v_mess    := v_mess||'<p>Please find attached.</p>';
    v_mess    := v_mess||'<p>'||initcap(v_agent_name)||' <b>('||upper(v_charters_agent)||')</b> has published the final PDF SOF for <b>MV '||v_long_ship_name||'</b>.</p>';
    v_mess    := v_mess||'<p>Kind Regards<br />';
    v_mess    := v_mess||'<strong>RBCT TCS team</strong></p>';
    v_mess    := v_mess||'</div>';

    email_file_from_db('no-reply@rbct.co.za', lower(v_email), v_subject, null, v_mess, lower(v_cc), null, v_file_name, v_file_content);

  EXCEPTION WHEN OTHERS THEN
    v_sqlerrm   := sqlerrm;

    BEGIN
        INSERT INTO syslog (priority, time_of_error, message)
        VALUES ('ERR', SYSDATE, 'sp_publish_sof_email for MV '||v_long_ship_name||', visit: '||p_visit_number||', failed. Why? '||v_sqlerrm);
    END;

  END;

  PROCEDURE sp_g2_status_emailer
  IS
    v_sqlerrm                   VARCHAR2(1000);
    v_email                     VARCHAR2(1000);
    v_cc                        VARCHAR2(1000);
    v_subject                   VARCHAR2(100);
    v_mess                      VARCHAR2(2000);

    v_status_time               DATE;
    v_time_email_sent           DATE;
    v_count                     NUMBER;
    v_event_seq                 NUMBER;
    v_pct_comms_successful      NUMBER;
    v_pct_comms_unacceptable    NUMBER;
    v_pct_comms_failed          NUMBER;
    v_status                    VARCHAR2(10);
    v_comms_failed_list         VARCHAR2(200);

    --v_pct_comms_acceptable      NUMBER;

  BEGIN

    SELECT  Count(*)
    INTO    v_count
    FROM    g2_current_comms_status;

    IF v_count > 0 THEN

      SELECT    last_time_email_sent
      INTO      v_time_email_sent
      FROM      g2_current_comms_status
      ORDER BY  status_time DESC
      FETCH FIRST 1 ROWS ONLY;

    END IF;

    v_event_seq := v_count + 1;

    WITH cte_dashboard
    AS
    (
    SELECT *
    FROM TABLE (g2_dashboard (To_Char((SYSDATE - INTERVAL '1' HOUR), 'YYYY-MM-DD hh24:mi:ss'),To_Char(SYSDATE , 'YYYY-MM-DD hh24:mi:ss')))
    )

    SELECT
      SYSDATE status_time,
      (
        SELECT
          Round((Sum((less_avg + more_avg + more_avgplusstddev + more_avgplus2stddev)/total_records_processed)/18)*100, 2) AS pct_comms_successful
        FROM cte_dashboard
      ) pct_comms_successful,
      (
        SELECT
          Round((Sum((more_avgplus2stddev)/total_records_processed)/18)*100, 2) AS pct_comms_unnacceptable
        FROM cte_dashboard
      ) pct_comms_unnacceptable,
      (
        SELECT
          Round((Sum((comms_failed + no_data)/total_records_processed)/18)*100, 2) AS pct_comms_failed
        FROM cte_dashboard
      ) pct_comms_failed,
      (
        SELECT
          CASE
            WHEN pct_comms_acptbl >= 80 THEN 'GOOD'
            WHEN pct_comms_acptbl >= 70 THEN 'WARNING'
            ELSE 'BAD'
          END status
        FROM
          (
            SELECT
              Sum(pct_less_avg + pct_more_avg + pct_more_avgplusstddev )/18 AS pct_comms_acptbl
            FROM cte_dashboard
          )
      ) status,
      (
        SELECT
          LISTAGG(sub_plc , ' ; ') WITHIN GROUP (ORDER BY comms_failed) AS sub_plc_list
        FROM cte_dashboard
        GROUP BY issue
        HAVING issue IS NOT NULL
      ) comms_failed_list
--      ,
--      (
--        SELECT
--          Round((Sum((less_avg + more_avg + more_avgplusstddev)/total_records_processed)/18)*100, 2) AS pct_comms_acceptable
--        FROM cte_dashboard
--      ) pct_comms_acceptable
    INTO v_status_time, v_pct_comms_successful, v_pct_comms_unacceptable, v_pct_comms_failed, v_status, v_comms_failed_list --, v_pct_comms_acceptable
    FROM dual;

    IF v_status = 'BAD' THEN
      IF v_pct_comms_failed < v_pct_comms_unacceptable THEN

        v_email       := 'TCS@rbct.co.za';
        v_cc          := '';
        v_subject     := 'WARNING: G2 COMMS STATUS IS BAD';

        v_mess        := '';
        v_mess        := v_mess||'<div style="font-family: Calibri; font-size: 12pt;">';
        v_mess        := v_mess||'<p>Good Day. </p>';
        v_mess        := v_mess||'<p>Please note, the <strong>G2 Comms Status</strong> is currently bad. Please investigate. </p>';
        v_mess        := v_mess||'<p>Possible reason for Alarm: </p>';
        v_mess        := v_mess||'<p>'||Chr(38)||'emsp;<strong>The comms are running slow. </strong></p>';
        v_mess        := v_mess||'<p>List of PLCs and/or Substations that have experienced comms failures in the past hour: </p>';
        v_mess        := v_mess||'<p>'||Chr(38)||'emsp;<strong>'||v_comms_failed_list ||'</strong></p>';
        v_mess        := v_mess||'<br>';
        v_mess        := v_mess||'<p><i><strong>This may be a false alarm due to planned maintenance, power outages etc. </strong></i></p>';
        v_mess        := v_mess||'<p>For more information: <a href="http://tcsapp01:8001/Administration/TCSG2Maint">Click '||Chr(38)||'rArr; TCS G2 Maintenance</a></p>';
        v_mess        := v_mess||'<p>Status calculated using the following procedure. <strong>Shiploadings_emails.sp_g2_status_emailer</strong></p>';
        v_mess        := v_mess||'<p>Regards. </p>';
        v_mess        := v_mess||'<p><strong>RBCT TCS Team</strong></p>';
        v_mess        := v_mess||'</div>';

        IF (v_time_email_sent IS NULL) OR (v_time_email_sent <= (v_status_time - INTERVAL '1' HOUR)) THEN
          v_time_email_sent := v_status_time;

          email('no-reply@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);
        END IF;
      END IF;

      v_email       := 'TCS@rbct.co.za';
      v_cc          := '';
      v_subject     := 'WARNING: G2 COMMS STATUS IS BAD';

      v_mess        := '';
      v_mess        := v_mess||'<div style="font-family: Calibri; font-size: 12pt;">';
      v_mess        := v_mess||'<p>Good Day. </p>';
      v_mess        := v_mess||'<p>Please note, the <strong>G2 Comms Status</strong> is currently bad. Please investigate. </p>';
      v_mess        := v_mess||'<p>Possible reason for Alarm: </p>';
      v_mess        := v_mess||'<p>'||Chr(38)||'emsp;<strong>Multiple Comms Failures on Multiple Substations and/or PLCs. </strong></p>';
      v_mess        := v_mess||'<p>List of PLCs and/or Substations that have experienced comms failures in the past hour: </p>';
      v_mess        := v_mess||'<p>'||Chr(38)||'emsp;<strong>'||v_comms_failed_list ||'</strong></p>';
      v_mess        := v_mess||'<br>';
      v_mess        := v_mess||'<p><i><strong>This may be a false alarm due to planned maintenance, power outages etc. </strong></i></p>';
      v_mess        := v_mess||'<p>For more information: <a href="http://tcsapp01:8001/Administration/TCSG2Maint">Click '||Chr(38)||'rArr; TCS G2 Maintenance</a></p>';
      v_mess        := v_mess||'<p>Status calculated using the following procedure. <strong>Shiploadings_emails.sp_g2_status_emailer</strong></p>';
      v_mess        := v_mess||'<p>Regards. </p>';
      v_mess        := v_mess||'<p><strong>RBCT TCS Team</strong></p>';
      v_mess        := v_mess||'</div>';

      IF (v_time_email_sent IS NULL) OR (v_time_email_sent <= (v_status_time - INTERVAL '1' HOUR)) THEN
        v_time_email_sent := v_status_time;

        email('no-reply@rbct.co.za', lower(v_email), v_subject, null, v_mess, v_cc);
      END IF;

    END IF;

    INSERT INTO g2_current_comms_status(event_seq, status_time, pct_comms_successful, status, last_time_email_sent)
    SELECT
      v_event_seq,
      v_status_time,
      To_Char(v_pct_comms_successful, '990.00'),
      v_status,
      v_time_email_sent
    FROM dual;

  END;

END;
/

GRANT DEBUG,EXECUTE ON shiploadings_emails TO public;
GRANT DEBUG,EXECUTE ON shiploadings_emails TO user_rep;
