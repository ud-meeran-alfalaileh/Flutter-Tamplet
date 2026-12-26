class UserProfileModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final bool isActive;
  final int? institutionId;
  final List<String> roles;
  final InstitutionData? institution;
  final InterpreterProfile? interpreterProfile;
  final AccountDeletion accountDeletion;

  UserProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.isActive,
    this.institutionId,
    required this.roles,
    this.institution,
    this.interpreterProfile,
    this.accountDeletion = const AccountDeletion(),
  });

  bool get isInterpreter => interpreterProfile != null;
  bool get isInstitutionUser => institution != null;
  bool hasRole(String role) => roles.contains(role);

  /// Pass the `data` object, not the whole response.
  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      isActive: json['is_active'] ?? false,
      institutionId: json['institution_id'],
      roles: List<String>.from(json['roles'] ?? []),
      institution: json['institution'] != null
          ? InstitutionData.fromJson(json['institution'])
          : null,
      interpreterProfile: json['interpreter_profile'] != null
          ? InterpreterProfile.fromJson(json['interpreter_profile'])
          : null,
      accountDeletion: json['account_deletion'] != null
          ? AccountDeletion.fromJson(json['account_deletion'])
          : const AccountDeletion(),
    );
  }
}

class InterpreterProfile {
  final int id;
  final String availabilityStatus;
  final DateTime? availabilityUpdatedAt;

  InterpreterProfile({
    required this.id,
    required this.availabilityStatus,
    this.availabilityUpdatedAt,
  });

  factory InterpreterProfile.fromJson(Map<String, dynamic> json) {
    return InterpreterProfile(
      id: json['id'] ?? 0,
      availabilityStatus: json['availability_status'] ?? '',
      availabilityUpdatedAt: parseDate(json['availability_updated_at']),
    );
  }
}

class InstitutionData {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? address;
  final String status;
  final bool recordingEnabled;
  final bool recordingNoticeRequired;
  final int? recordingRetentionDays;
  final DateTime? activatedAt;
  final DateTime? suspendedAt;
  final DateTime? createdAt;

  InstitutionData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.address,
    required this.status,
    required this.recordingEnabled,
    required this.recordingNoticeRequired,
    this.recordingRetentionDays,
    this.activatedAt,
    this.suspendedAt,
    this.createdAt,
  });

  factory InstitutionData.fromJson(Map<String, dynamic> json) {
    return InstitutionData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'],
      status: json['status'] ?? '',
      recordingEnabled: json['recording_enabled'] ?? false,
      recordingNoticeRequired: json['recording_notice_required'] ?? false,
      recordingRetentionDays: json['recording_retention_days'],
      activatedAt: parseDate(json['activated_at']),
      suspendedAt: parseDate(json['suspended_at']),
      createdAt: parseDate(json['created_at']),
    );
  }
}

class AccountDeletion {
  final bool hasRequest;
  final String? status;
  final String? reference;
  final DateTime? requestedAt;
  final DateTime? dueAt;
  final DateTime? completedAt;

  const AccountDeletion({
    this.hasRequest = false,
    this.status,
    this.reference,
    this.requestedAt,
    this.dueAt,
    this.completedAt,
  });

  factory AccountDeletion.fromJson(Map<String, dynamic> json) {
    return AccountDeletion(
      hasRequest: json['has_request'] ?? false,
      status: json['status'],
      reference: json['reference'],
      requestedAt: parseDate(json['requested_at']),
      dueAt: parseDate(json['due_at']),
      completedAt: parseDate(json['completed_at']),
    );
  }
}

DateTime? parseDate(dynamic value) =>
    value == null ? null : DateTime.tryParse(value.toString());