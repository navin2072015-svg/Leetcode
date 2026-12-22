# Write your MySQL query statement below
select 
    s.stock_name,
    s.sell - s.buy as capital_gain_loss
    from (
        select *,
            sum(case when operation = 'Buy' then price else 0 end) as buy,
            sum(case when operation = 'Sell' then price else 0 end) as sell
            from Stocks
            group by stock_name
    )s