SELECT payroll_no,
       biz_no,
       payroll_name,
       project_id,
       sign_subject_id,
       create_time,
       update_time,
       pay_date
from salary_payroll
where payroll_no in ('RJ202603131028540025');

SELECT id,
       payroll_no,
       biz_no,
       payroll_name,
       project_id,
       sign_subject_id,
       create_time,
       update_time,
       pay_date
from salary_payroll
where payroll_no in ('RJ202603101417180128');

SELECT SUM(IFNULL(spde.actual_salary, 0.00)) + SUM(IFNULL(spde.cur_payable_tax, 0.00)) -
       SUM(IFNULL(spde.tax_adjustment, 0.00))
FROM salary_payroll_detail_ext spde
         LEFT JOIN salary_payroll_detail spd ON spde.payroll_detail_id = spd.id
WHERE spd.payroll_id = 1480932568388255758
  AND spd.delete_flag = 0
  AND spde.delete_flag = 0
  AND spd.data_status = 'FORMAL'
  AND spd.payment_status = 'CANCEL'