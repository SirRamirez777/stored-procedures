CREATE OR REPLACE VIEW active_grades (
  grade_name
) AS
select GRADE_NAME
from GRADES
where ACTIVE = 'YES'
/

GRANT SELECT ON active_grades TO g2_oracle;
GRANT SELECT ON active_grades TO operations_operate;
GRANT SELECT ON active_grades TO view_cro;
GRANT SELECT ON active_grades TO view_tables;
