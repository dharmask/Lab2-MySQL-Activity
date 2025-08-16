DELIMITER //

CREATE PROCEDURE PrintAllWatchHistories()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_id INT;
    DECLARE sub_name VARCHAR(100);
    DECLARE history_count INT;
    DECLARE cur CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS temp_report (SubscriberName VARCHAR(100), Title VARCHAR(100), WatchTime INT);

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT SubscriberName INTO sub_name FROM Subscribers WHERE SubscriberID = sub_id;
        SELECT COUNT(*) INTO history_count FROM WatchHistory WHERE SubscriberID = sub_id;
        IF history_count > 0 THEN
            INSERT INTO temp_report (SubscriberName, Title, WatchTime)
            SELECT sub_name, s.Title, wh.WatchTime
            FROM WatchHistory wh
            JOIN Shows s ON wh.ShowID = s.ShowID
            WHERE wh.SubscriberID = sub_id;
        ELSE
            INSERT INTO temp_report (SubscriberName, Title, WatchTime) VALUES (sub_name, 'No Watch History', 0);
        END IF;
    END LOOP;

    CLOSE cur;

    SELECT * FROM temp_report ORDER BY SubscriberName;

    DROP TEMPORARY TABLE IF EXISTS temp_report;
END //

DELIMITER ;

-- call PrintAllWatchHistories();