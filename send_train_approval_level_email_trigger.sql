PROMPT CREATE OR REPLACE PROCEDURE send_train_approval_level_email_trigger
CREATE OR REPLACE PROCEDURE send_train_approval_level_email_trigger(p_rbct_train_name VARCHAR2, p_rbct_train_creation_date DATE, p_level NUMBER ) AS
v_cc            VARCHAR2(100);
v_email         VARCHAR2(1000);
v_subject       VARCHAR2(200);
vmess           VARCHAR2(2000);
v_sqlerrm       VARCHAR2(1000);
p_count         NUMBER;
v_count         NUMBER;
v_level         NUMBER;

BEGIN
  v_level := p_level;


  SELECT Count(*)
  INTO v_count
  FROM approval_levels_per_train
  WHERE rbct_train_name =  p_rbct_train_name
  AND rbct_train_creation_date = p_rbct_train_creation_date
  AND authority_level = 3
  AND completed = 'NO';

--  IF v_count > 0 THEN
--    v_level := 10;
--  END IF;


  SELECT Count(*)
  INTO p_count
  FROM  approval_levels_per_train i, train_approval_levels l
  WHERE rbct_train_name = p_rbct_train_name
  AND rbct_train_creation_date = p_rbct_train_creation_date
  AND l.authority_level = v_level
  AND l.authority_level = i.authority_level;

  IF p_count > 0 THEN
      SELECT email
      INTO  v_cc
      FROM train_approval_levels
      WHERE authority_level = v_level
      AND Upper(name) = (SELECT Upper(authorised_by)
                         FROM approval_levels_per_train
                          WHERE rbct_train_name = p_rbct_train_name
                          AND rbct_train_creation_date = p_rbct_train_creation_date
                          AND authority_level = v_level);
  ELSE
       v_cc := '';
  END IF;


  IF v_level = 3 THEN
        --v_subject := 'MV '|| v_long_ship_name||' : Shipping Instructions Accepted';
        v_subject := p_rbct_train_name||' : Train Tipping Instructions Accepted';
        --v_cc:=  'ShippingOpsPlanning@rbct.co.za;' || v_cc;
        v_cc:=  'cgowana@rbct.co.za;' || v_cc;
  ELSE
       v_subject := p_rbct_train_name||' : Train Tipping Instructions: Level '|| to_char(v_level+1)||' authorization required';
  END IF;

  --v_email:= v_email;
  v_email:='cgowana@rbct.co.za';
   vmess :='';
   IF v_level = 3  THEN
          vmess := vmess || 'Good Day,<br/><br/><p>Please print Tipping Instructions for ' || p_rbct_train_name ||'.</p> ';
          vmess := vmess || '<br/> Instructions have been accepted for all levels. <br/>' ;

   ELSIF v_level < 3  THEN
          vmess := vmess || 'Good Day,<br/><br/><p>Please review Tipping Instructions for  ' || p_rbct_train_name ||'.</p> ';
   END IF;

  IF v_level < 3  THEN

       vmess := vmess || '<p><b>To action-> Click on: <a href="http://tcsapp01:8002/#/crodlg_TrainsIdentification">Train Identification</a></b></p>';
       --vmess:= vmess || ' Users per grade summary: <br/><br/>';
       --vmess := vmess || '<table border=1 style="border-color:gray;border-style:solid;border-width:thin;border-collapse:collapse" cellpadding="8" cellspacing="0">';
       --vmess := vmess || '<tr style="background-color:lightgrey"><td><b>Parcel</b></td><td><b>Grade </b></td><td><b>User</b></td></tr>';
       --vmess := vmess || '</table><br/>';

   END IF;

   vmess := vmess||'<br/> Regards,<br/>RBCT Ops Team';

   IF v_level < 3 then
       shiploadings_emails.email('No-Reply-Ops@rbct.co.za',v_email,v_subject,null,vmess,v_cc);
   ELSIF v_level = 3  THEN

        INSERT INTO  report_email
         ( reportname,
           username,
           reportparameters,
           renderformat,
           email_list,
           subject,
           message,
           email_from)
         VALUES  ('Written_Train_Instructions',
         'system',
         'P_TRAIN`'|| p_rbct_train_name||'`~P_DATE`'||To_Char(p_rbct_train_creation_date,'yyyy/mm/dd hh24:mi:ss')||'`',
         'PDF',
         v_Email,
         v_subject,
         vmess,
         'No-Reply-Ops@rbct.co.za');

         COMMIT;

    END IF;

   exception
   WHEN OTHERS THEN
    v_sqlerrm := sqlerrm;
    insert into tcs.syslog (PRIORITY,TIME_OF_ERROR,MESSAGE)
                    Values ('ERR',sysdate,'send_train_approval_level_email_trigger SQLERR = '||v_sqlerrm);


END send_train_approval_level_email_trigger;
/

GRANT EXECUTE ON send_train_approval_level_email_trigger TO public;
