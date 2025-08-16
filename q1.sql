DELIMITER //

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS temp_subscribers (SubscriberName VARCHAR(100));

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO sub_name;
        IF done THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO temp_subscribers (SubscriberName) VALUES (sub_name);
    END LOOP;

    CLOSE cur;

    SELECT * FROM temp_subscribers;

    DROP TEMPORARY TABLE IF EXISTS temp_subscribers;
END //

DELIMITER ;

