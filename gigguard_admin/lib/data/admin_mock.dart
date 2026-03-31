class AdminStats {
  const AdminStats({
    required this.totalWorkers,
    required this.activePolicies,
    required this.totalPayouts,
    required this.pendingClaims,
  });

  final int totalWorkers;
  final int activePolicies;
  final double totalPayouts;
  final int pendingClaims;
}

class DisruptionEvent {
  const DisruptionEvent({
    required this.title,
    required this.zone,
    required this.severity,
    required this.triggered,
  });

  final String title;
  final String zone;
  final String severity;
  final bool triggered;
}

class RiskZone {
  const RiskZone({required this.name, required this.riskScore, required this.lat, required this.lng});

  final String name;
  final int riskScore;
  final double lat;
  final double lng;
}

class AdminMock {
  static const stats = AdminStats(
    totalWorkers: 12840,
    activePolicies: 9321,
    totalPayouts: 4280000,
    pendingClaims: 42,
  );

  static const events = <DisruptionEvent>[
    DisruptionEvent(title: 'Heavy rain — Mumbai West', zone: 'Bandra-Kurla', severity: 'High', triggered: true),
    DisruptionEvent(title: 'AQI severe — Delhi NCR', zone: 'Noida Sec 62', severity: 'High', triggered: true),
    DisruptionEvent(title: 'Zone closure drill', zone: 'Koramangala', severity: 'Medium', triggered: false),
  ];

  static const zones = <RiskZone>[
    RiskZone(name: 'Mumbai', riskScore: 78, lat: 19.07, lng: 72.87),
    RiskZone(name: 'Delhi', riskScore: 71, lat: 28.61, lng: 77.20),
    RiskZone(name: 'Bengaluru', riskScore: 54, lat: 12.97, lng: 77.59),
    RiskZone(name: 'Jaipur', riskScore: 36, lat: 26.91, lng: 75.78),
  ];
}
