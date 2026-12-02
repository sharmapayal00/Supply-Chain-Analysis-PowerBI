SELECT * FROM supply_chain_db.supply_chain_analytics;

#Total_Orders
select count(distinct Order_ID) as Total_Orders from supply_chain_analytics;

# OTIF Percentage
select round(sum(On_Time_In_Full_Flag) * 100.0 /
count(*), 1
) as OTIF_Percentage
from supply_chain_analytics;

# average Late Days
select round(avg(Late_Days), 1) as Avg_Late_Days
from supply_chain_analytics
where Late_Days >0;

# Average Lead Time
select round(avg(Lead_Time_Days), 1) as Avg_Lead_Time
from supply_chain_analytics;

# Return Rate
Select round(sum(Return_Units) * 100.0 / 
sum(Units_shipped), 2
) as Return_Rate
from supply_chain_analytics;

# Quality Issues
Select round(avg(quality_Issue_Flag) * 100,1)
as Quality_Issues
from supply_chain_analytics;

#WareHouse Inventory Health
select Warehouse,
Max(Stock_On_Hand) as stock,
Max(Reorder_Point) as Reorder_Point,
max(Stock_Ratio) as Stock_Ratio,
max(Inventory_Status) as Status
from supply_chain_analytics
group by Warehouse
order by Stock_Ratio;

#Average Lead Time by Category
Select Category,round(avg(Lead_Time_Days), 1) as Avg_Lead_Time
from supply_chain_analytics
group by Category
order by Avg_Lead_Time desc;

# Monthly Late Order Rate
Select date_format(Order_Date, '%Y-%M') as Month,
round(
avg(1- On_Time_In_Full_Flag) * 100,2
) as Late_Order_Rate
from supply_chain_analytics
group by date_format(Order_Date, '%Y-%M')
order by Month;

#Returns And Quality Issue by Category
Select Category,
sum(Return_Units) as Total_Returns,
sum(Quality_Issue_Flag) As Quality_Issues
from supply_chain_analytics
group by Category
order by Quality_Issues desc;

#Waste Analysis by Month
select date_format(Order_Date, '%Y-%m') as Month,
round(Sum(Waste_Value_USD), 2) as Total_Waste,
round(sum(Revenue_USD), 2) as Total_Revenue,
round(sum(Waste_Value_USD) * 100.0/
nullif(sum(Revenue_USD),0), 2
) as Waste_Rate
from supply_chain_analytics
group by date_format(Order_Date ,'%Y-%m')
order by Month; 

#Revenue and Profit by Category
select Category ,round(Sum(Revenue_USD), 2) as Total_Revenue,
round(Sum(Profit_USD), 2) as Total_Profit
from supply_chain_analytics
group by Category
order by Total_Revenue desc;

#Warewhouse Performance
select Warehouse,
count(*) as Total_Shipments,
round(avg(On_Time_In_Full_Flag)*100, 1) as OTIF_Percentage,
round(avg(Lead_Time_Days),1) as Avg_Lead_Time
from supply_chain_analytics
group by Warehouse
order by OTIF_Percentage desc;