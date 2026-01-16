-- Using the travel_manifests table, extract the passenger information from the XML data and produce a report that shows
-- all of the departure times for "CARGO" vehicles that have more than 20 passengers booked. 
-- Include in the results:
-- The vehicle_id
-- The departure_time
-- The total number of passengers on that departure
-- Order the results by departure_time.

SELECT vehicle_id, departure_time, count(p)
FROM travel_manifests
CROSS JOIN LATERAL XMLTABLE ('/manifest/passengers/passenger' passing manifest_xml columns name text path 'name') AS p
WHERE vehicle_id ILIKE 'cargo%'
GROUP BY vehicle_id, departure_time
HAVING count(p) > 20
ORDER BY departure_time;