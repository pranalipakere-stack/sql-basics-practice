use insurance_claims;
select * from policyholders limit 10;

select first_name,last_name,town
from policyholders
where town = 'New Lomaworth';

select * from policyholders 
where birth_year between 1980 and 2000;

select * from policyholders
where town = 'New Lomaworth' or town='London';

select * from policyholders 
where birth_year not between 1980 and 2000;

select * from policyholders
where first_name like 'A%';

select * from policyholders
where first_name like '%N';

select * from policyholders 
where town is NULL;

select * from policyholders 
where town is NOT NULL;

select * from policyholders 
order by birth_year asc;

select * from policyholders 
order by birth_year desc limit 5;

select town,count(id) as total_count
from policyholders 
group by town 
order by total_count desc;

select town,count(id) as total_count
from policyholders 
group by town
having total_count > 5 ;

select avg(birth_year) 
from policyholders;

select * from policyholders
order by customer_since asc limit 1;
select min(customer_since)
from policyholders;

select line,count(holder_id) as total_count
from policies 
group by line;

select line,count(holder_id) as total_count
from policies 
group by line
order by total_count desc limit 1;

select line,sum(annual_premium) as total_premium
from policies 
group by line 
having total_premium > 100000;

select min(annual_premium) as minimum_premium,
max(annual_premium) as maximum_premium 
from policies;

select holder_id,count(policy_number) as total_count
from policies 
group by holder_id 
having total_count > 2;

select e.first_name,e.last_name,p.policy_number
from policyholders e 
inner join policies p
on e.id = p.holder_id;

select e.first_name,e.last_name,p.policy_number
from policyholders e 
left join policies p
on e.id = p.holder_id;

select e.first_name,e.last_name,
p.policy_number,p.line
from policyholders e 
right join policies p
on e.id = p.holder_id;

select e.*,p.*
from policyholders e
left join policies p
on e.id = p.holder_id
union 
select e.*,p.*
from policyholders e
right join policies p
on e.id = p.holder_id;

select p1.first_name,p2.first_name,
p1.town
from policyholders p1
join policyholders p2
on p1.town = p2.town 
where p1.id <> p2.id;
