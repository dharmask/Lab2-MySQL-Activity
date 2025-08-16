Steps to execute the scripts:

Open MySQL Workbench and connect to your database.
Run the setup script: table creation and inserts from Activity.pdf, plus the following ALTER commands for compatibility (to enable AUTO_INCREMENT on Subscribers.SubscriberID):

ALTER TABLE WatchHistory DROP FOREIGN KEY WatchHistory_ibfk_2;
ALTER TABLE Subscribers MODIFY SubscriberID INT AUTO_INCREMENT;
ALTER TABLE WatchHistory ADD CONSTRAINT WatchHistory_ibfk_2 FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID);


Execute q1.sql, q2.sql, q3.sql, q4.sql, q5.sql in order.
Test procedures:

For Q1: CALL ListAllSubscribers();
For Q2: CALL GetWatchHistoryBySubscriber(1); (or any subscriber ID)
For Q3: CALL AddSubscriberIfNotExists('New User');
For Q4: CALL SendWatchTimeReport();
For Q5: CALL PrintAllWatchHistories();



Git repository link: https://github.com/yourusername/cs6302-lab2 (make public after deadline).
Assumptions and Interpretations:

Altered Subscribers table to use AUTO_INCREMENT for SubscriberID to simplify ID generation in Q3; required dropping/re-adding FK in WatchHistory to avoid errors.
For Q1, used temp table to output all subscriber names in a single table (multiple tables also acceptable, but single preferred for clarity).
For Q2, output in one table.
For Q3, do not add if subscriber name exists; used CURDATE() for SubscriptionDate as appropriate for new adds.
For Q4 and Q5, different outputs expected: Q4 only processes subscribers with watch history (from DISTINCT WatchHistory), Q5 processes all (from Subscribers, including empties); used temp tables for single-table outputs in both (multiple acceptable, but single preferred); in Q5, added 'No Watch History' row with 0 time for subscribers without watches to differentiate from Q4 and show all explicitly.
Named Q5 procedure PrintAllWatchHistories.
All procedures use cursors as required; outputs enhanced for clarity where felt appropriate.
