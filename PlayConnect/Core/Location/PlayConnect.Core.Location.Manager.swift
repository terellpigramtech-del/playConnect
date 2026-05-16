import CoreLocation
import Combine

extension PlayConnect.Core.Location {
    
    public class Manager: NSObject, ObservableObject, CLLocationManagerDelegate {
        
        // MARK: - Published Properties
        @Published public private(set) var currentLocation: CLLocation?
        @Published public private(set) var authorizationStatus: CLAuthorizationStatus
        @Published public private(set) var isTracking: Bool = false
        @Published public private(set) var locationError: Error?
        @Published public private(set) var heading: CLHeading?
        
        // MARK: - Private Properties
        private let locationManager: CLLocationManager
        private var sessionStartTime: Date?
        
        // MARK: - Configuration
        public var desiredAccuracy: CLLocationAccuracy = kCLLocationAccuracyBest {
            didSet {
                locationManager.desiredAccuracy = desiredAccuracy
            }
        }
        
        public var distanceFilter: CLLocationDistance = kCLDistanceFilterNone {
            didSet {
                locationManager.distanceFilter = distanceFilter
            }
        }
        
        public let shared = Manager()
        
        // MARK: - Initialization
        private override init() {
            self.locationManager = CLLocationManager()
            self.authorizationStatus = locationManager.authorizationStatus
            
            super.init()
            
            locationManager.delegate = self
            locationManager.desiredAccuracy = desiredAccuracy
            locationManager.distanceFilter = distanceFilter
            locationManager.activityType = .other
        }
        
        // MARK: - Public Methods
        
        /// Request location authorization
        public func requestAuthorization() {
            locationManager.requestWhenInUseAuthorization()
        }
        
        /// Request always authorization (for background tracking)
        public func requestAlwaysAuthorization() {
            locationManager.requestAlwaysAuthorization()
        }
        
        /// Start tracking location updates
        public func startTracking() {
            guard authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways else {
                print("Location authorization not granted")
                return
            }
            
            locationManager.startUpdatingLocation()
            isTracking = true
            sessionStartTime = Date()
        }
        
        /// Stop tracking location updates
        public func stopTracking() {
            locationManager.stopUpdatingLocation()
            isTracking = false
            sessionStartTime = nil
        }
        
        /// Request a single location update
        public func requestLocation() {
            guard authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways else {
                print("Location authorization not granted")
                return
            }
            
            locationManager.requestLocation()
        }
        
        /// Start monitoring heading updates
        public func startUpdatingHeading() {
            guard CLLocationManager.headingAvailable() else {
                print("Heading not available on this device")
                return
            }
            locationManager.startUpdatingHeading()
        }
        
        /// Stop monitoring heading updates
        public func stopUpdatingHeading() {
            locationManager.stopUpdatingHeading()
        }
        
        /// Start monitoring significant location changes (battery efficient)
        public func startMonitoringSignificantLocationChanges() {
            guard CLLocationManager.significantLocationChangeMonitoringAvailable() else {
                print("Significant location change monitoring not available")
                return
            }
            locationManager.startMonitoringSignificantLocationChanges()
            isTracking = true
        }
        
        /// Stop monitoring significant location changes
        public func stopMonitoringSignificantLocationChanges() {
            locationManager.stopMonitoringSignificantLocationChanges()
            isTracking = false
        }
        
        /// Calculate distance from current location to a coordinate
        public func distance(to coordinate: CLLocationCoordinate2D) -> CLLocationDistance? {
            guard let currentLocation = currentLocation else { return nil }
            let targetLocation = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
            return currentLocation.distance(from: targetLocation)
        }
        
        /// Get session duration (for playdate tracking)
        public var sessionDuration: TimeInterval? {
            guard let startTime = sessionStartTime else { return nil }
            return Date().timeIntervalSince(startTime)
        }
        
        // MARK: - CLLocationManagerDelegate Methods
        
        public func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            guard let location = locations.last else { return }
            
            // Filter out old or inaccurate locations
            guard location.horizontalAccuracy >= 0,
                  location.horizontalAccuracy <= 100 else {
                return
            }
            
            currentLocation = location
            locationError = nil
        }
        
        public func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
            locationError = error
            
            if let clError = error as? CLError {
                switch clError.code {
                case .denied:
                    print("Location access denied by user")
                    stopTracking()
                case .locationUnknown:
                    print("Location unknown, will keep trying")
                case .network:
                    print("Network error retrieving location")
                default:
                    print("Location error: \(clError.localizedDescription)")
                }
            }
        }
        
        public func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
            authorizationStatus = manager.authorizationStatus
            
            switch authorizationStatus {
            case .notDetermined:
                print("Location authorization not determined")
            case .restricted:
                print("Location authorization restricted")
            case .denied:
                print("Location authorization denied")
                stopTracking()
            case .authorizedAlways:
                print("Location authorization: Always")
            case .authorizedWhenInUse:
                print("Location authorization: When In Use")
            @unknown default:
                print("Unknown authorization status")
            }
        }
        
        public func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
            guard newHeading.headingAccuracy >= 0 else { return }
            heading = newHeading
        }
        
        public func locationManagerDidPauseLocationUpdates(_ manager: CLLocationManager) {
            print("Location updates paused")
        }
        
        public func locationManagerDidResumeLocationUpdates(_ manager: CLLocationManager) {
            print("Location updates resumed")
        }
        
        // MARK: - Region Monitoring (for geofencing playdate locations)
        
        public func startMonitoring(region: CLRegion) {
            guard CLLocationManager.isMonitoringAvailable(for: type(of: region)) else {
                print("Region monitoring not available for this region type")
                return
            }
            locationManager.startMonitoring(for: region)
        }
        
        public func stopMonitoring(region: CLRegion) {
            locationManager.stopMonitoring(for: region)
        }
        
        public func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
            print("Entered region: \(region.identifier)")
            // Could post notification or trigger playdate session start
        }
        
        public func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
            print("Exited region: \(region.identifier)")
            // Could trigger playdate session end
        }
        
        public func locationManager(_ manager: CLLocationManager, monitoringDidFailFor region: CLRegion?, withError error: Error) {
            print("Region monitoring failed: \(error.localizedDescription)")
        }
        
        public func locationManager(_ manager: CLLocationManager, didStartMonitoringFor region: CLRegion) {
            print("Started monitoring region: \(region.identifier)")
        }
    }
}
