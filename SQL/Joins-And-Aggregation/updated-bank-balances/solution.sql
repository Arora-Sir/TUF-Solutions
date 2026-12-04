SELECT u.name,
      SUM(t.amount) as balance
FROM Users u
JOIN Transactions t ON u.account=t.account
GROUP BY u.name,u.account -- Added this instead of t.account as we selected u.name in SELECT statement and we need the account grouping to check overall balance
Having SUM(t.amount)>10000 -- Will give error in balance>1000 as in other SQL's other than MySql's have execution order of Having<Select but MySql supports it to use the alias even though order of execution is same