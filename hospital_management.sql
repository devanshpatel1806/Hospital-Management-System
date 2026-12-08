create database hospital_management;
use hospital_management;
select database();


create table patients (
    patient_id int primary key,
    name varchar(100),
    dob date,
    gender varchar(10),
    phone_number varchar(15),
    email varchar(100),
    address varchar(150),
    registration_date date
);


insert into patients values
(1, 'rahul patel', '2001-05-12', 'male', '9876543210', 'rahul@gmail.com', 'valsad', '2025-01-15'),
(2, 'priya sharma', '1999-08-20', 'female', '9876543211', 'priya@gmail.com', 'vapi', '2025-02-10'),
(3, 'amit shah', '1985-03-15', 'male', '9876543212', 'amit@gmail.com', 'surat', '2025-03-05'),
(4, 'neha desai', '2000-11-25', 'female', '9876543213', 'neha@gmail.com', 'bilimora', '2025-04-12'),
(5, 'jay mehta', '1995-06-18', 'male', '9876543214', 'jay@gmail.com', 'navsari', '2025-05-20'),
(6, 'anjali patel', '2002-01-30', 'female', '9876543215', 'anjali@gmail.com', 'vapi', '2025-06-15'),
(7, 'karan joshi', '1988-09-10', 'male', '9876543216', 'karan@gmail.com', 'valsad', '2025-07-22'),
(8, 'meera shah', '1997-12-05', 'female', '9876543217', 'meera@gmail.com', 'surat', '2025-08-18'),
(9, 'rohit patel', '1992-04-14', 'male', '9876543218', 'rohit@gmail.com', 'navsari', '2025-09-10'),
(10, 'isha desai', '2003-07-22', 'female', '9876543219', 'isha@gmail.com', 'bilimora', '2025-10-05');

select * from patients;
select count(*) from patients;


create table doctors (
    doctor_id int primary key,
    name varchar(100),
    specialization varchar(100),
    phone_number varchar(15),
    email varchar(100),
    experience_years int,
    consultation_fee decimal(10,2)
);

insert into doctors values
(1, 'dr. amit shah', 'cardiology', '9876500011', 'amit.shah@gmail.com', 12, 800),
(2, 'dr. neha patel', 'neurology', '9876500012', 'neha.patel@gmail.com', 10, 700),
(3, 'dr. raj mehta', 'orthopedics', '9876500013', 'raj.mehta@gmail.com', 8, 600),
(4, 'dr. priya desai', 'dermatology', '9876500014', 'priya.desai@gmail.com', 6, 500),
(5, 'dr. karan joshi', 'pediatrics', '9876500015', 'karan.joshi@gmail.com', 9, 550),
(6, 'dr. isha shah', 'gynecology', '9876500016', 'isha.shah@gmail.com', 11, 750),
(7, 'dr. rohit patel', 'general medicine', '9876500017', 'rohit.patel@gmail.com', 5, 400),
(8, 'dr. meera shah', 'cardiology', '9876500018', 'meera.shah@gmail.com', 15, 900),
(9, 'dr. jay desai', 'neurology', '9876500019', 'jay.desai@gmail.com', 7, 650),
(10, 'dr. anjali mehta', 'pediatrics', '9876500020', 'anjali.mehta@gmail.com', 4, 450);

select count(*) from doctors;
desc doctors;

create table departments (
    department_id int primary key,
    department_name varchar(100),
    location varchar(100)
);


insert into departments values
(1, 'cardiology', 'first floor'),
(2, 'neurology', 'second floor'),
(3, 'orthopedics', 'first floor'),
(4, 'dermatology', 'third floor'),
(5, 'pediatrics', 'second floor'),
(6, 'gynecology', 'third floor');

select * from departments;

create table doctor_department (
    doctor_id int,
    department_id int,
    primary key (doctor_id, department_id),
    foreign key (doctor_id) references doctors(doctor_id),
    foreign key (department_id) references departments(department_id)
);

insert into doctor_department values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 1),
(8, 1),
(9, 2),
(10, 5);

select * from doctor_department;

select d.name,dp.department_name
from doctors d
join doctor_department dd
on d.doctor_id = dd.doctor_id
join departments dp
on dd.department_id = dp.department_id;


create table appointments (
    appointment_id int primary key,
    patient_id int,
    doctor_id int,
    appointment_date date,
    status varchar(20),
    foreign key (patient_id) references patients(patient_id),
    foreign key (doctor_id) references doctors(doctor_id)
);


insert into appointments values
(1, 1, 1, '2025-11-05', 'Completed'),
(2, 2, 2, '2025-11-10', 'Completed'),
(3, 3, 3, '2025-11-15', 'Completed'),
(4, 4, 4, '2025-12-01', 'Cancelled'),
(5, 5, 5, '2025-12-05', 'Completed'),
(6, 6, 6, '2025-12-10', 'Scheduled'),
(7, 7, 7, '2025-12-15', 'Completed'),
(8, 8, 8, '2026-01-05', 'Scheduled'),
(9, 9, 9, '2026-01-10', 'Completed'),
(10, 10, 10, '2026-01-15', 'Cancelled'),
(11, 1, 3, '2026-02-05', 'Scheduled'),
(12, 2, 1, '2026-02-10', 'Completed'),
(13, 3, 4, '2026-02-15', 'Scheduled'),
(14, 5, 2, '2026-03-01', 'Completed'),
(15, 7, 3, '2026-03-05', 'Scheduled');

select * from appointments;

select a.appointment_id,p.name,a.appointment_date,a.status
from appointments a
join patients p
on a.patient_id = p.patient_id;


create table medical_records (
    record_id int primary key,
    patient_id int,
    doctor_id int,
    diagnosis varchar(150),
    prescription varchar(200),
    treatment_date date,
    foreign key (patient_id) references patients(patient_id),
    foreign key (doctor_id) references doctors(doctor_id)
);


insert into medical_records values
(1, 1, 1, 'heart problem', 'heart medicine', '2025-11-05'),
(2, 1, 1, 'high blood pressure', 'bp tablets', '2025-11-15'),
(3, 1, 3, 'back pain', 'pain relief tablets', '2025-12-01'),
(4, 1, 1, 'chest pain', 'regular checkup', '2025-12-10'),
(5, 1, 8, 'high cholesterol', 'cholesterol medicine', '2026-01-05'),
(6, 1, 1, 'heart checkup', 'heart care medicine', '2026-02-05'),

(7, 2, 2, 'migraine', 'migraine tablets', '2025-11-10'),
(8, 2, 2, 'headache', 'pain relief medicine', '2025-12-10'),
(9, 2, 9, 'nerve pain', 'nerve medicine', '2026-01-10'),
(10, 2, 2, 'migraine checkup', 'regular medication', '2026-02-10'),

(11, 3, 3, 'knee pain', 'pain relief tablets', '2025-11-15'),
(12, 3, 3, 'joint pain', 'calcium tablets', '2025-12-15'),
(13, 3, 3, 'bone weakness', 'vitamin supplements', '2026-01-15'),

(14, 4, 4, 'skin allergy', 'skin cream', '2025-12-01'),
(15, 5, 5, 'fever', 'fever medicine', '2025-12-05'),
(16, 6, 6, 'general checkup', 'health supplements', '2025-12-10'),
(17, 7, 7, 'cold and cough', 'cough syrup', '2025-12-15'),
(18, 8, 8, 'blood pressure', 'bp medicine', '2026-01-05'),
(19, 9, 9, 'headache', 'pain relief medicine', '2026-01-10'),
(20, 10, 10, 'general checkup', 'regular medication', '2026-01-15');

select * from medical_records;

select p.name,m.diagnosis,m.prescription,m.treatment_date
from patients p
join medical_records m
on p.patient_id = m.patient_id;


create table billing (
    invoice_id int primary key,
    patient_id int,
    appointment_id int,
    amount decimal(10,2),
    payment_status varchar(20),
    payment_date date,
    foreign key (patient_id) references patients(patient_id),
    foreign key (appointment_id) references appointments(appointment_id)
);


insert into billing values
(1, 1, 1, 800, 'Paid', '2025-11-05'),
(2, 2, 2, 700, 'Paid', '2025-11-10'),
(3, 3, 3, 600, 'Paid', '2025-11-15'),
(4, 4, 4, 500, 'Cancelled', '2025-12-01'),
(5, 5, 5, 550, 'Paid', '2025-12-05'),
(6, 6, 6, 750, 'Pending', '2025-12-10'),
(7, 7, 7, 400, 'Paid', '2025-12-15'),
(8, 8, 8, 900, 'Pending', '2026-01-05'),
(9, 9, 9, 650, 'Paid', '2026-01-10'),
(10, 10, 10, 450, 'Cancelled', '2026-01-15'),
(11, 1, 11, 600, 'Paid', '2026-02-05'),
(12, 2, 12, 800, 'Paid', '2026-02-10'),
(13, 3, 13, 500, 'Pending', '2026-02-15'),
(14, 5, 14, 700, 'Paid', '2026-03-01'),
(15, 7, 15, 600, 'Pending', '2026-03-05');

select * from billing;

select sum(amount) as total_revenue
from billing
where payment_status = 'Paid';

select payment_status, count(*) as total
from billing
group by payment_status;

use hospital_management;
show tables;

desc patients;
desc doctors;
desc departments;
desc doctor_department;
desc appointments;
desc medical_records;
desc billing;

show create table appointments;
show create table medical_records;
show create table billing;
show create table doctor_department;

alter table patients
add admission_date date,
add discharge_date date;

update patients
set admission_date = '2025-11-01',
    discharge_date = '2025-11-05'
where patient_id = 1;

update patients
set admission_date = '2025-11-10',
    discharge_date = '2025-11-14'
where patient_id = 2;

update patients
set admission_date = '2025-12-01',
    discharge_date = '2025-12-06'
where patient_id = 3;
select * from patients;
use hospital_management;

insert into patients values
(11, 'sahil patel', '2000-04-15', 'male', '9876543220',
'sahil@gmail.com', 'vapi', '2026-04-10', null, null);

insert into doctors values
(11, 'dr. harsh shah', 'cardiology', '9876500021',
'harsh.shah@gmail.com', 6, 650);

insert into appointments values
(16, 11, 11, '2026-04-15', 'Scheduled');

select * from patients where patient_id = 11;

select * from doctors where doctor_id = 11;

select * from appointments where appointment_id = 16;

update patients
set address = 'valsad'
where patient_id = 11;

select * from patients where patient_id = 11;

select *
from appointments
where status = 'Cancelled'
and appointment_date < date_sub(curdate(), interval 6 month);

delete from billing
where appointment_id in (
    select appointment_id
    from appointments
    where status = 'Cancelled'
    and appointment_date < date_sub(curdate(), interval 6 month)
);

set sql_safe_updates = 0;
delete from appointments
where status = 'Cancelled'
and appointment_date < date_sub(curdate(), interval 6 month);

select * from appointments
where status = 'Cancelled';

select * from patients;

select * from doctors;

select * from appointments;

use hospital_management;

select *
from patients
where registration_date >= date_sub(curdate(), interval 1 year);

select p.patient_id,p.name,sum(b.amount) as total_payment
from patients p
join billing b
on p.patient_id = b.patient_id
where b.payment_status = 'Paid'
group by p.patient_id, p.name
order by total_payment desc
limit 5;

select *
from doctors
where consultation_fee > 1000;


use hospital_management;

select *
from appointments
where status = 'Scheduled'
and doctor_id = 3;

select *
from doctors
where specialization = 'cardiology'
or specialization = 'neurology';

select *
from patients
where patient_id not in (
    select patient_id
    from appointments
    where status = 'Completed'
    and appointment_date >= date_sub(curdate(), interval 1 year)
);


use hospital_management;

select *
from doctors
order by specialization;


select
    d.doctor_id,
    d.name,
    count(distinct a.patient_id) as total_patients
from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.doctor_id, d.name
order by total_patients desc;


select
    dp.department_name,
    sum(b.amount) as total_revenue
from departments dp
join doctor_department dd
on dp.department_id = dd.department_id
join appointments a
on dd.doctor_id = a.doctor_id
join billing b
on a.appointment_id = b.appointment_id
where b.payment_status = 'Paid'
group by dp.department_id, dp.department_name
order by total_revenue desc;

use hospital_management;

select sum(amount) as total_revenue
from billing
where payment_status = 'Paid';


select
    d.doctor_id,
    d.name,
    count(a.appointment_id) as total_visits
from doctors d
join appointments a
on d.doctor_id = a.doctor_id
where a.status = 'Completed'
group by d.doctor_id, d.name
order by total_visits desc
limit 1;


select
    avg(consultation_fee) as average_fee,
    max(consultation_fee) as highest_fee,
    min(consultation_fee) as lowest_fee,
    count(*) as total_doctors
from doctors;

use hospital_management;

show create table medical_records;

show create table billing;

select
    m.record_id,
    p.name as patient_name,
    d.name as doctor_name,
    m.diagnosis,
    m.treatment_date
from medical_records m
join patients p
on m.patient_id = p.patient_id
join doctors d
on m.doctor_id = d.doctor_id;


select
    b.invoice_id,
    p.name as patient_name,
    a.appointment_id,
    a.appointment_date,
    b.amount,
    b.payment_status
from billing b
join patients p
on b.patient_id = p.patient_id
join appointments a
on b.appointment_id = a.appointment_id;


select
    d.doctor_id,
    d.name,
    dp.department_name
from doctors d
inner join doctor_department dd
on d.doctor_id = dd.doctor_id
inner join departments dp
on dd.department_id = dp.department_id;


select
    p.patient_id,
    p.name,
    a.appointment_id,
    a.appointment_date,
    a.status
from patients p
left join appointments a
on p.patient_id = a.patient_id
and a.status = 'Completed';


select
    a.appointment_id,
    a.patient_id,
    a.appointment_date,
    b.invoice_id,
    b.payment_status
from billing b
right join appointments a
on b.appointment_id = a.appointment_id
where b.invoice_id is null;

select *
from doctors
where doctor_id in (
    select doctor_id
    from medical_records
    group by doctor_id
    having count(distinct patient_id) > 50
);


select
    patient_id,
    name
from patients
where patient_id = (
    select patient_id
    from billing
    group by patient_id
    order by sum(amount) desc
    limit 1
);


select *
from appointments
where doctor_id in (
    select doctor_id
    from doctors
    where specialization = 'dermatology'
);



select
    month(appointment_date) as month_number,
    count(*) as total_visits
from appointments
group by month(appointment_date)
order by month_number;


select
    patient_id,
    name,
    admission_date,
    discharge_date,
    datediff(discharge_date, admission_date) as stay_duration
from patients
where admission_date is not null
and discharge_date is not null;


select
    record_id,
    diagnosis,
    date_format(treatment_date, '%d-%m-%Y') as treatment_date
from medical_records;


select
    patient_id,
    upper(name) as patient_name
from patients;

select
    doctor_id,
    trim(name) as doctor_name
from doctors;

update patients
set phone_number = 'Not Available'
where phone_number is null;

update doctors
set phone_number = 'Not Available'
where phone_number is null;

select
    patient_id,
    name,
    coalesce(phone_number, 'Not Available') as phone_number
from patients;

select
    doctor_id,
    name,
    coalesce(phone_number, 'Not Available') as phone_number
from doctors;

select
    doctor_id,
    name,
    total_patients,
    rank() over (order by total_patients desc) as doctor_rank
from (
    select
        d.doctor_id,
        d.name,
        count(distinct m.patient_id) as total_patients
    from doctors d
    left join medical_records m
    on d.doctor_id = m.doctor_id
    group by d.doctor_id, d.name
) as doctor_count;

select
    appointment_id,
    patient_id,
    appointment_date,
    count(*) over (
        order by appointment_date, appointment_id
    ) as running_total
from appointments
order by appointment_date, appointment_id;

select
    p.patient_id,
    p.name,
    count(m.record_id) as total_records,
    case
        when count(m.record_id) > 5 then 'High'
        when count(m.record_id) between 3 and 5 then 'Medium'
        else 'Low'
    end as patient_risk_level
from patients p
left join medical_records m
on p.patient_id = m.patient_id
group by p.patient_id, p.name
order by p.patient_id;

select
    doctor_id,
    name,
    experience_years,
    case
        when experience_years > 15 then 'Senior'
        when experience_years between 5 and 15 then 'Mid-Level'
        else 'Junior'
    end as experience_level
from doctors
order by doctor_id;
