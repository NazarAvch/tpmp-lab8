

import CoreData

class CoreDataManager {
    
    static let shared = CoreDataManager()
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "BusModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("CoreData error: \(error)")
            }
        }
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }
    
    func addRoute(city: String, bus: String, price: Double, seats: Int16) {
        let route = Route(context: context)
        route.cityName = city
        route.busNumber = bus
        route.price = price
        route.freeSeats = seats
        saveContext()
    }
    
    func fetchRoutes() -> [Route] {
        let request: NSFetchRequest<Route> = Route.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }
    
    func fetchRoutes(for city: String) -> [Route] {
        let request: NSFetchRequest<Route> = Route.fetchRequest()
        request.predicate = NSPredicate(format: "cityName == %@", city)
        return (try? context.fetch(request)) ?? []
    }
    
    func seedData() {
        let routes: [(String, String, Double, Int16)] = [
            ("Гродно", "101", 5.0, 20),
            ("Гродно", "202", 7.5, 15),
            ("Лида", "303", 4.0, 10),
            ("Лида", "404", 6.0, 8),
            ("Волковыск", "505", 3.5, 12)
        ]
        for route in routes {
            addRoute(city: route.0, bus: route.1, price: route.2, seats: route.3)
        }
    }
}


