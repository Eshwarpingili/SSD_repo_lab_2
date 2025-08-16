DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE newId INT;

    SELECT IFNULL(MAX(SubscriberID),0) + 1 INTO newId FROM Subscribers;

    IF NOT EXISTS (SELECT 1 FROM Subscribers WHERE SubscriberName = subName) THEN
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (newId, subName, CURDATE());
    END IF;
END $$

DELIMITER ;
