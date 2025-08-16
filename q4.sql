DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_id INT;
    DECLARE sub_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT DISTINCT SubscriberID FROM WatchHistory;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS temp_report (SubscriberName VARCHAR(100), Title VARCHAR(100), WatchTime INT);

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT SubscriberName INTO sub_name FROM Subscribers WHERE SubscriberID = sub_id;
        INSERT INTO temp_report (SubscriberName, Title, WatchTime)
        SELECT sub_name, s.Title, wh.WatchTime
        FROM WatchHistory wh
        JOIN Shows s ON wh.ShowID = s.ShowID
        WHERE wh.SubscriberID = sub_id;
    END LOOP;

    CLOSE cur;

    SELECT * FROM temp_report ORDER BY SubscriberName;

    DROP TEMPORARY TABLE IF EXISTS temp_report;
END //

DELIMITER ;

-- CALL SendWatchTimeReport();