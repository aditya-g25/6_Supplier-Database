create database supplier;
use supplier;

create table supplier
(sid int,
sname varchar(20),
city varchar(20),
primary key(sid));


create table parts
(pid int,
pname varchar(20),
color varchar(20),
primary key(pid));


create table catalog
(sid int,
pid int,
cost int,
primary key(sid,pid),
foreign key(sid) references supplier(sid),
foreign key(pid) references parts(pid));

insert into supplier
values(121,'AAA','Bangaluru'),
(122,'BBB','Chennai'),
(123,'CCC','Mumbai'),
(124,'DDD','Delhi'),
(125,'EEE','Mumbai');

insert into parts 
values(221,'VVV','Blue'),
(222,'WWW','Yellow'),
(223,'XXX','Green'),
(224,'YYY','Blue'),
(225,'ZZZ','Red');

insert into catalog 
values(121,221,200),
(121,223,150),
(121,225,110),
(122,222,120),
(123,223,150),
(125,223,110),
(125,221,150),
(125,222,175),
(125,224,100),
(125,225,200);


select * from supplier;
select * from parts;
select * from catalog;

select distinct pname from parts
where pid in(select pid from catalog);

select sname from supplier
where not exists(select pid from parts where pid not in (select pid from catalog where catalog.sid=supplier.sid));

select sname from supplier
where not exists(select pid from parts where color='Red'
and pid not in (select pid from catalog where catalog.sid=supplier.sid));

select pname from parts 
where pid in (select pid from catalog 
where sid=(select sid from supplier where sname='EEE')) 
and pid not in(select pid from catalog 
where sid!=(select sid from supplier where sname='EEE'));

select distinct c.sid from catalog c
join(select pid, avg(cost) as avg_cost from catalog
group by pid) avg_table on c.pid=avg_table.pid
where c.cost>avg_table.avg_cost; 

select p.pname, p.pid, s.sname from parts p
join catalog c on p.pid=c.pid
join supplier s on c.sid=s.sid
where (p.pid, c.cost) in (select pid, max(cost) from catalog group by pid);
