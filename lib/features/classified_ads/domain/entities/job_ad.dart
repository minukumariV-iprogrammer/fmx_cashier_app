class JobAd {
  final String jobId;
  final String uniqueId;
  final String status;
  final String title;
  final String companyName;
  final String companyLogoUrl;
  final String location;
  final String experience;
  final String employmentType;
  final double? salary;
  final String description;
  final DateTime postedDate;
  final DateTime validTillDate;
  final String? email;
  final String? phoneNumber;
  final String? whatsappNumber;

  JobAd({
    required this.jobId,
    required this.uniqueId,
    required this.status,
    required this.title,
    required this.companyName,
    required this.companyLogoUrl,
    required this.location,
    required this.experience,
    required this.employmentType,
    required this.description, required this.postedDate, required this.validTillDate, this.salary,
    this.email,
    this.phoneNumber,
    this.whatsappNumber,
  });
}