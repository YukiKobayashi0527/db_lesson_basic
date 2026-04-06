Q1
create table departments (
department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(20) not null,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


Q2
alter table people add department_id INT unsigned after email;

Q3
 /departments
insert into departments (name)
values
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');


/people
insert into people (name, email, department_id, age, gender)
values
('清水雅人', 'shimizu@beyond-works.co.jp', 2, 38, 1),
('天城太一', 'amagi@beyond-works.co.jp', 2, 25, 1),
('浜田裕子', 'hamda@beyond-works.co.jp', '1', 34, 2),
('島田智子', 'shimada@beyond-works.co.jp', '3', 31, 2),
('神宮寺真理子', 'jinguji@beyond-works.co.jp', '4', 42, 2),
('獅子王裕子', 'shishiou@beyond-works.co.jp', '2', 24, 2),
('氷室陽翔', 'himuro@beyond-works.co.jp', '1', 35, 1),
('本田真由美', 'honda@beyond-works.co.jp', '1', 40, 2),
('河野徹', 'kono@beyond-works.co.jp', '5', 36, 1),
('遠藤胡桃', 'endou@beyond-works.co.jp', '2', 22, 2);


/reporta
insert into reports (person_id, content)
values
(7, 'ログインページの作成着手'),
(8, '商品ページにおいて詳細検索システム生成'),
(11, '新入社員の研修内容と目標確認'),
(10, '納品書と発注書の管理登録'),
(4, '新規の配置変更と人数の調整'),
(3, '社内のwifiを追加。アクセス用のパスワード変更'),
(16, '申込ページに不備あった際のエラー表示設定'),
(15, '社内の情報登録システム変更'),
(9, '既存顧客に対して新商品の詳細ご案内'),
(14, '新規顧客向けのキャンペーン追加');


Q4

update people set department_id = 1 where person_id = 1;
update people set department_id = 1 where person_id = 2;
update people set department_id = 5 where person_id = 3;
update people set department_id = 4 where person_id = 4;
update people set department_id = 2 where person_id = 6;

Q5

select name, age from people where gender =1 order by age desc;


Q6
people テーブルから
部署IDカラムが1の人の
名前、メールアドレス、年齢を
レコードが作成された順に取得してください。

Q7
select name from people 
where
(gender = 2 and age between 20 and 29)
or
(gender = 1 and age between 40 and 49);

Q8
select * from people where department_id = 1 order by age asc;

Q9
select avg(age) as average_age 
from people 
where gender = 2;

Q10名前と部署名とその人が提出した日報の内容を同時に取得してください。（日報を提出していない人は含めない）
select p.name, d.name, r.content  
from people p
inner join departments d on p.department_id = d.department_id
inner join reports r on p.person_id = r.person_id;

Q11 日報を一つも提出していない人の名前一覧を取得してください
select  p.name 
from people p
left join reports r on p.person_id = r.person_id
where r.person_id
is null;