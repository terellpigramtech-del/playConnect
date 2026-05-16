import Foundation
import OSLog

extension PlayConnect {
	
	/// A centralized logging system for the PlayConnect application.
	///
	/// This module provides structured logging capabilities using Apple's unified logging system (OSLog).
	/// It organizes logs by subsystem and category, making it easier to filter and debug issues.
	///
	/// ## Topics
	///
	/// ### Logging Categories
	/// - ``auth`` - Authentication and authorization related logs
	/// - ``network`` - Network requests and responses
	/// - ``general`` - General application logs
	///
	/// ## Usage
	///
	/// ```swift
	/// // Log authentication events
	/// PlayConnect.Logger.auth.info("User signed in successfully")
	/// PlayConnect.Logger.auth.error("Sign in failed: \(error.localizedDescription)")
	///
	/// // Log with privacy
	/// PlayConnect.Logger.auth.debug("Processing login for: \(email, privacy: .private)")
	/// ```
	///
	/// - Note: Use appropriate log levels:
	///   - `.debug`: Detailed information for debugging
	///   - `.info`: General informational messages
	///   - `.notice`: Important but routine events
	///   - `.warning`: Warning messages for potentially harmful situations
	///   - `.error`: Error messages for failures
	///   - `.fault`: Critical failures requiring immediate attention
	enum Logger {
		
		// MARK: - Subsystem
		
		/// The subsystem identifier for all PlayConnect logs.
		///
		/// This helps group all logs from the PlayConnect application together
		/// in Console.app and other logging tools.
		private static let subsystem = Bundle.main.bundleIdentifier ?? "com.playconnect.app"
		
		// MARK: - Logger Categories
		
		/// Logger for authentication and authorization operations.
		///
		/// Use this logger for:
		/// - Sign in/sign out events
		/// - User registration and verification
		/// - Password reset operations
		/// - Session management
		/// - Authentication errors and status changes
		///
		/// ## Example
		///
		/// ```swift
		/// Logger.auth.info("User authentication started")
		/// Logger.auth.error("Authentication failed: \(error.localizedDescription)")
		/// Logger.auth.debug("Username: \(username, privacy: .private)")
		/// ```
		static let auth = os.Logger(subsystem: subsystem, category: "Authentication")
		
		/// Logger for network operations.
		///
		/// Use this logger for:
		/// - API requests and responses
		/// - Network errors
		/// - Data synchronization
		/// - Remote configuration updates
		///
		/// ## Example
		///
		/// ```swift
		/// Logger.network.info("API request started: \(endpoint)")
		/// Logger.network.error("Network request failed: \(error)")
		/// ```
		static let network = os.Logger(subsystem: subsystem, category: "Network")
		
		/// Logger for general application events.
		///
		/// Use this logger for:
		/// - App lifecycle events
		/// - UI state changes
		/// - General debugging information
		/// - Non-specific operations
		///
		/// ## Example
		///
		/// ```swift
		/// Logger.general.info("Application launched")
		/// Logger.general.debug("View appeared: \(viewName)")
		/// ```
		static let general = os.Logger(subsystem: subsystem, category: "General")
		
		// MARK: - Convenience Methods
		
		/// Logs a debug message for development purposes.
		///
		/// Debug messages are only captured when a debugger is attached and are
		/// not persisted to disk. Use for verbose logging during development.
		///
		/// - Parameters:
		///   - message: The message to log.
		///   - logger: The logger to use (defaults to `.general`).
		static func debug(_ message: String, logger: os.Logger = Self.general) {
			logger.debug("\(message)")
		}
		
		/// Logs an informational message.
		///
		/// Info messages are persisted to disk and are useful for tracking
		/// normal application behavior.
		///
		/// - Parameters:
		///   - message: The message to log.
		///   - logger: The logger to use (defaults to `.general`).
		static func info(_ message: String, logger: os.Logger = Self.general) {
			logger.info("\(message)")
		}
		
		/// Logs a warning message.
		///
		/// Use for potentially harmful situations that don't prevent the
		/// application from functioning.
		///
		/// - Parameters:
		///   - message: The message to log.
		///   - logger: The logger to use (defaults to `.general`).
		static func warning(_ message: String, logger: os.Logger = Self.general) {
			logger.warning("\(message)")
		}
		
		/// Logs an error message.
		///
		/// Use for error conditions that affect functionality but don't
		/// require immediate attention.
		///
		/// - Parameters:
		///   - message: The message to log.
		///   - logger: The logger to use (defaults to `.general`).
		static func error(_ message: String, logger: os.Logger = Self.general) {
			logger.error("\(message)")
		}
		
		/// Logs a critical fault message.
		///
		/// Use for critical failures that require immediate attention.
		/// These are always captured and persisted.
		///
		/// - Parameters:
		///   - message: The message to log.
		///   - logger: The logger to use (defaults to `.general`).
		static func fault(_ message: String, logger: os.Logger = Self.general) {
			logger.fault("\(message)")
		}
	}
}

// MARK: - Logger Extension for Amplify Errors

extension PlayConnect.Logger {
	
	/// Logs an Amplify configuration error with detailed context.
	///
	/// - Parameters:
	///   - error: The error that occurred during Amplify configuration.
	///   - context: Additional context about where the error occurred.
	static func logAmplifyConfigurationError(_ error: Error, context: String = "Amplify Configuration") {
		auth.error("\(context) failed: \(error.localizedDescription)")
		
		// Dump detailed error information in debug builds
#if DEBUG
		dump(error, name: context)
#endif
	}
	
	/// Logs an authentication error with appropriate privacy handling.
	///
	/// - Parameters:
	///   - error: The authentication error.
	///   - operation: The operation that failed (e.g., "Sign In", "Sign Up").
	///   - username: Optional username (logged with privacy protection).
	static func logAuthError(_ error: Error, operation: String, username: String? = nil) {
		if let username = username {
			auth.error("\(operation) failed for user '\(username, privacy: .private)': \(error.localizedDescription)")
		} else {
			auth.error("\(operation) failed: \(error.localizedDescription)")
		}
	}
}
