/// Answer of POST /authentication/sign-in.
class AuthenticatedUser {
  const AuthenticatedUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    required this.studentVerified,
    required this.token,
  });

  factory AuthenticatedUser.fromJson(Map<String, dynamic> json) => AuthenticatedUser(
        id: json['id'] as String,
        email: json['email'] as String,
        fullName: json['fullName'] as String,
        role: json['role'] as String,
        studentVerified: json['studentVerified'] as bool? ?? false,
        token: json['token'] as String,
      );

  final String id;
  final String email;
  final String fullName;
  final String role;
  final bool studentVerified;
  final String token;

  bool get isStudent => role == 'STUDENT';

  String get firstName => fullName.split(' ').first;

  AuthenticatedUser copyWith({bool? studentVerified}) => AuthenticatedUser(
        id: id,
        email: email,
        fullName: fullName,
        role: role,
        studentVerified: studentVerified ?? this.studentVerified,
        token: token,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'fullName': fullName,
        'role': role,
        'studentVerified': studentVerified,
        'token': token,
      };
}
