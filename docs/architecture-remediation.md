# Ownership and network boundaries

The UI now depends on OwnershipRepository and TripNetwork, not SQLite or HTTP implementations. The composition root selects LocalStore and HttpTripNetwork; screens own and close their network instances. Existing geometry exports remain compatible with tests. No live data is fabricated; OSRM still requires explicit configuration. The data schema and backup format are unchanged.

Release gates: flutter analyze, all existing unit and SQLite migration tests, Android release build, offline/online charging and trip smoke tests. No local Flutter SDK was available during this refactor.
