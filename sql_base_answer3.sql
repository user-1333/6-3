USE worldcup;

-- 22
SELECT * FROM players
    ORDER BY height DESC, weight DESC;
-- 23
SELECT country_id,uniform_num,SUBSTRING(position,1,1),name FROM players;
-- 24
SELECT name,LENGTH(name) FROM countries
    ORDER BY LENGTH(name) DESC;
-- 25
SELECT name,DATE_FORMAT(birth,"%Y年%m月%d日") AS 'bithday' FROM players;
-- 26
SELECT IFNULL(player_id,9999) AS player_id,goal_time FROM goals;
-- 27
SELECT 
    CASE 
        WHEN player_id IS NULL THEN 9999
        ELSE player_id
    END 
AS pairing_id,
goal_time
FROM goals;
-- 28
SELECT 
    AVG(height) AS height,
    AVG(weight) AS weight 
FROM players;
-- 29
SELECT COUNT(*) AS "日本のゴール数"
FROM goals
WHERE player_id BETWEEN 714 AND 736;
-- 30
SELECT COUNT(*) AS 'オウンゴール以外のゴール数' FROM goals
    WHERE player_id IS NOT NULL;
-- 31
SELECT MAX(height) AS "最大身長",MAX(weight) AS "最大体重" FROM players;