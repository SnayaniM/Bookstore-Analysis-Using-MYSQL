use besant;
CREATE TABLE Outletsale (
    sale_date int ,
    Outlet_id DECIMAL(10,2),
    outlet varchar(60),
    outlet_category varchar(60),
    city varchar(30),
    state varchar(30),
	brand_Category varchar(30),
    quantity decimal(10,3),
    Day_by_Day_Outlet_Profit DECIMAL(10,2));
drop table outletsale;
describe OutletSale;
insert into outletsale values
(01-02-24,67047,"Avenue supermarts Ltd-Kandivli West","MT - D MART","Greater Mumbai","MAHARASHTRA","Hair Oil",48,0.11),
(02-02-24,42704,"Regimental Store","GENERAL MERCHANT","Srinagar","JAMMU AND KASHMIR","Hair Oil",12,0.02),
(01-02-24,21534,"RAAJ BEAUTY","WH - COSMETIC","Coimbatore","TAMIL NADU","Hair Oil",12,0.05),
(02-02-24,98856,"Lemon Departmental store","GENERAL MERCHANT","Allahabad","UTTAR PRADESH","Skin care",1,0.00),
(03-02-24,103945,"GIFT CENTRE","COSMETIC","Kolkata","WEST BENGAL","Facewash",3,0.00),
(01-02-24,98838,"KAMAL STORE","GENERAL MERCHANT","Kolkata","WEST BENGAL","Facewash",3,0.00),
(02-02-24,98823,"ZIGZAG LAXMI STORS","COSMETIC","Kolkata","WEST BENGAL","Facewash",3,0.00),
(03-02-24,98822,"GUPTA BHANDAR","GROCERY / KIRANA","Kolkata","WEST BENGAL","Facewash",3,0.00),
(04-02-24,98821,"KAMRAN JUG MUG STORES (NO-2)","COSMETIC","Kolkata","WEST BENGAL","Facewash",3,0.00),
(01-02-24,98055,"ROOP COLLECTION","GENERAL MERCHANT","Kolkata","WEST BENGAL","Facewash",3,0.00),
(02-02-24,102672,"Om Sai medical","CHEMIST","Ahmedabad","GUJARAT","Shampoo & Cond",1,0.00),
(03-02-24,7368,"Giriraj medical","CHEMIST","Ahmedabad","GUJARAT","Hair Oil",1,0.00),
(04-02-24 ,7367 ,"SHRIJI NOVELTY" ,"COSMETIC" ,"Ahmedabad","GUJARAT","EDP",1,0.00),
(05-02-24,7370,"KAMAL PHARMACY","CHEMIST","Ahmedabad","GUJARAT","Facewash",2,0.00),
(01-02-24,7762,"Hari om medical","CHEMIST","Ahmedabad","GUJARAT","Life science",2,0.01),
(02-02-24,7371,"Maheswari medical & Ganeral store","CHEMIST","Ahmedabad","GUJARAT","Shampoo & Cond",1,0.00),
(03-02-24,98915,"Paras healthcare","CHEMIST","Ahmedabad","GUJARAT","Life science",2,0.01),
(04-02-24,7369,"Shree Laxmi cosmetics","COSMETIC","Ahmedabad","GUJARAT","Skin care",2,0.00),
(05-02-24,72725,"Suryash Medical Store","CHEMIST","Lucknow","UTTAR PRADESH","Skin care",3,0.01),
(06-02-24,75270,"Faishion Bangel","COSMETIC","Lucknow","UTTAR PRADESH","Skin care",3,0.01);
select COUNT(*) FROM outletsale
where Brand_Category in ('Facewash','EDP','Skin care');
select COUNT(*) FROM outletsale
where Brand_Category ='Hair Oil' and quantity>5;
select * from outletsale
order by outlet_id DESC;
SELECT COUNT(*) FROM outletsale
WHERE Brand_Category !='EDP' and quantity>4;
select sale_date, sum( Day_by_Day_Outlet_Profit) as Day_by_Day_Outlet_Profit
from outletsale
group by sale_date;