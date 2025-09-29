import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://api.mooninnovations.com';
  static const String version = 'v1';
  
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  String? _authToken;
  
  // Headers
  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  // Initialize service
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString('auth_token');
  }

  // Save auth token
  Future<void> _saveAuthToken(String token) async {
    _authToken = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // Clear auth token
  Future<void> clearAuthToken() async {
    _authToken = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // Generic HTTP methods
  Future<ApiResponse<T>> _request<T>(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParams,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/$version/$endpoint')
          .replace(queryParameters: queryParams);
      
      late http.Response response;
      
      switch (method.toUpperCase()) {
        case 'GET':
          response = await http.get(uri, headers: _headers);
          break;
        case 'POST':
          response = await http.post(
            uri,
            headers: _headers,
            body: body != null ? jsonEncode(body) : null,
          );
          break;
        case 'PUT':
          response = await http.put(
            uri,
            headers: _headers,
            body: body != null ? jsonEncode(body) : null,
          );
          break;
        case 'DELETE':
          response = await http.delete(uri, headers: _headers);
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        T? data;
        if (fromJson != null && responseData['data'] != null) {
          data = fromJson(responseData['data']);
        }
        
        return ApiResponse<T>(
          success: true,
          data: data,
          message: responseData['message'] as String?,
          statusCode: response.statusCode,
        );
      } else {
        return ApiResponse<T>(
          success: false,
          error: responseData['error'] as String? ?? 'Unknown error',
          message: responseData['message'] as String?,
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse<T>(
        success: false,
        error: e.toString(),
        statusCode: 0,
      );
    }
  }

  // Authentication
  Future<ApiResponse<AuthUser>> login(String email, String password) async {
    final response = await _request<AuthUser>(
      'POST',
      'auth/login',
      body: {
        'email': email,
        'password': password,
      },
      fromJson: (json) => AuthUser.fromJson(json),
    );

    if (response.success && response.data?.token != null) {
      await _saveAuthToken(response.data!.token);
    }

    return response;
  }

  Future<ApiResponse<void>> logout() async {
    final response = await _request<void>('POST', 'auth/logout');
    if (response.success) {
      await clearAuthToken();
    }
    return response;
  }

  Future<ApiResponse<void>> forgotPassword(String email) async {
    return await _request<void>(
      'POST',
      'auth/forgot-password',
      body: {'email': email},
    );
  }

  // Dashboard data
  Future<ApiResponse<DashboardData>> getDashboardData() async {
    return await _request<DashboardData>(
      'GET',
      'dashboard',
      fromJson: (json) => DashboardData.fromJson(json),
    );
  }

  Future<ApiResponse<List<SystemMetric>>> getSystemMetrics() async {
    return await _request<List<SystemMetric>>(
      'GET',
      'metrics/system',
      fromJson: (json) => (json['metrics'] as List)
          .map((item) => SystemMetric.fromJson(item))
          .toList(),
    );
  }

  Future<ApiResponse<List<Alert>>> getActiveAlerts() async {
    return await _request<List<Alert>>(
      'GET',
      'alerts/active',
      fromJson: (json) => (json['alerts'] as List)
          .map((item) => Alert.fromJson(item))
          .toList(),
    );
  }

  // Analytics
  Future<ApiResponse<AnalyticsData>> getAnalyticsData({
    String timeRange = '7d',
  }) async {
    return await _request<AnalyticsData>(
      'GET',
      'analytics',
      queryParams: {'timeRange': timeRange},
      fromJson: (json) => AnalyticsData.fromJson(json),
    );
  }

  // User management
  Future<ApiResponse<List<User>>> getUsers() async {
    return await _request<List<User>>(
      'GET',
      'users',
      fromJson: (json) => (json['users'] as List)
          .map((item) => User.fromJson(item))
          .toList(),
    );
  }

  Future<ApiResponse<User>> createUser(Map<String, dynamic> userData) async {
    return await _request<User>(
      'POST',
      'users',
      body: userData,
      fromJson: (json) => User.fromJson(json),
    );
  }

  Future<ApiResponse<User>> updateUser(String userId, Map<String, dynamic> userData) async {
    return await _request<User>(
      'PUT',
      'users/$userId',
      body: userData,
      fromJson: (json) => User.fromJson(json),
    );
  }

  Future<ApiResponse<void>> deleteUser(String userId) async {
    return await _request<void>('DELETE', 'users/$userId');
  }

  // Messages and notifications
  Future<ApiResponse<List<Message>>> getMessages({
    String? filter,
    bool? unreadOnly,
  }) async {
    final queryParams = <String, String>{};
    if (filter != null) queryParams['filter'] = filter;
    if (unreadOnly != null) queryParams['unread'] = unreadOnly.toString();

    return await _request<List<Message>>(
      'GET',
      'messages',
      queryParams: queryParams,
      fromJson: (json) => (json['messages'] as List)
          .map((item) => Message.fromJson(item))
          .toList(),
    );
  }

  Future<ApiResponse<void>> markMessageAsRead(String messageId) async {
    return await _request<void>('PUT', 'messages/$messageId/read');
  }

  Future<ApiResponse<void>> markAllMessagesAsRead() async {
    return await _request<void>('PUT', 'messages/mark-all-read');
  }

  // System operations
  Future<ApiResponse<void>> restartSystem(String systemId) async {
    return await _request<void>(
      'POST',
      'systems/$systemId/restart',
    );
  }

  Future<ApiResponse<void>> shutdownSystem(String systemId) async {
    return await _request<void>(
      'POST',
      'systems/$systemId/shutdown',
    );
  }

  Future<ApiResponse<SystemDiagnostics>> runDiagnostics(String systemId) async {
    return await _request<SystemDiagnostics>(
      'POST',
      'systems/$systemId/diagnostics',
      fromJson: (json) => SystemDiagnostics.fromJson(json),
    );
  }

  // Settings
  Future<ApiResponse<AppSettings>> getSettings() async {
    return await _request<AppSettings>(
      'GET',
      'settings',
      fromJson: (json) => AppSettings.fromJson(json),
    );
  }

  Future<ApiResponse<AppSettings>> updateSettings(Map<String, dynamic> settings) async {
    return await _request<AppSettings>(
      'PUT',
      'settings',
      body: settings,
      fromJson: (json) => AppSettings.fromJson(json),
    );
  }
}

// Response wrapper
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? error;
  final String? message;
  final int statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.error,
    this.message,
    required this.statusCode,
  });
}

// Data models
class AuthUser {
  final String id;
  final String name;
  final String email;
  final String role;
  final String token;

  AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      token: json['token'] as String,
    );
  }
}

class DashboardData {
  final int totalSystems;
  final int activeAlerts;
  final double uptime;
  final double responseTime;
  final List<SystemMetric> recentMetrics;

  DashboardData({
    required this.totalSystems,
    required this.activeAlerts,
    required this.uptime,
    required this.responseTime,
    required this.recentMetrics,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalSystems: json['totalSystems'] as int,
      activeAlerts: json['activeAlerts'] as int,
      uptime: (json['uptime'] as num).toDouble(),
      responseTime: (json['responseTime'] as num).toDouble(),
      recentMetrics: (json['recentMetrics'] as List)
          .map((item) => SystemMetric.fromJson(item))
          .toList(),
    );
  }
}

class SystemMetric {
  final String id;
  final String name;
  final String type;
  final double value;
  final String unit;
  final DateTime timestamp;

  SystemMetric({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.unit,
    required this.timestamp,
  });

  factory SystemMetric.fromJson(Map<String, dynamic> json) {
    return SystemMetric(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}

class Alert {
  final String id;
  final String title;
  final String message;
  final String severity;
  final String system;
  final DateTime timestamp;
  final bool acknowledged;

  Alert({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.system,
    required this.timestamp,
    required this.acknowledged,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      severity: json['severity'] as String,
      system: json['system'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      acknowledged: json['acknowledged'] as bool,
    );
  }
}

class AnalyticsData {
  final Map<String, double> performanceMetrics;
  final Map<String, int> errorDistribution;
  final List<DataPoint> responseTimeTrends;
  final List<DataPoint> systemUsage;

  AnalyticsData({
    required this.performanceMetrics,
    required this.errorDistribution,
    required this.responseTimeTrends,
    required this.systemUsage,
  });

  factory AnalyticsData.fromJson(Map<String, dynamic> json) {
    return AnalyticsData(
      performanceMetrics: Map<String, double>.from(json['performanceMetrics']),
      errorDistribution: Map<String, int>.from(json['errorDistribution']),
      responseTimeTrends: (json['responseTimeTrends'] as List)
          .map((item) => DataPoint.fromJson(item))
          .toList(),
      systemUsage: (json['systemUsage'] as List)
          .map((item) => DataPoint.fromJson(item))
          .toList(),
    );
  }
}

class DataPoint {
  final DateTime timestamp;
  final double value;
  final String? label;

  DataPoint({
    required this.timestamp,
    required this.value,
    this.label,
  });

  factory DataPoint.fromJson(Map<String, dynamic> json) {
    return DataPoint(
      timestamp: DateTime.parse(json['timestamp'] as String),
      value: (json['value'] as num).toDouble(),
      label: json['label'] as String?,
    );
  }
}

class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String status;
  final DateTime lastActive;
  final List<String> permissions;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    required this.lastActive,
    required this.permissions,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      status: json['status'] as String,
      lastActive: DateTime.parse(json['lastActive'] as String),
      permissions: List<String>.from(json['permissions']),
    );
  }
}

class Message {
  final String id;
  final String title;
  final String message;
  final String type;
  final String priority;
  final String sender;
  final DateTime timestamp;
  final bool read;
  final List<String> actions;

  Message({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.priority,
    required this.sender,
    required this.timestamp,
    required this.read,
    required this.actions,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      type: json['type'] as String,
      priority: json['priority'] as String,
      sender: json['sender'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      read: json['read'] as bool,
      actions: List<String>.from(json['actions']),
    );
  }
}

class SystemDiagnostics {
  final String systemId;
  final String status;
  final Map<String, dynamic> results;
  final DateTime timestamp;

  SystemDiagnostics({
    required this.systemId,
    required this.status,
    required this.results,
    required this.timestamp,
  });

  factory SystemDiagnostics.fromJson(Map<String, dynamic> json) {
    return SystemDiagnostics(
      systemId: json['systemId'] as String,
      status: json['status'] as String,
      results: json['results'] as Map<String, dynamic>,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}

class AppSettings {
  final Map<String, bool> notifications;
  final Map<String, String> preferences;
  final Map<String, dynamic> integrations;

  AppSettings({
    required this.notifications,
    required this.preferences,
    required this.integrations,
  });

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      notifications: Map<String, bool>.from(json['notifications']),
      preferences: Map<String, String>.from(json['preferences']),
      integrations: json['integrations'] as Map<String, dynamic>,
    );
  }
}