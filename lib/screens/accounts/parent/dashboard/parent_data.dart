final List<Map<String, dynamic>> classroom = [
  {
    'id': 1,
    'title': '',
    'data': [
      {
        'routeName': '/parent/profile',
        'label': 'family_profile',
        'image': 'assets/images/dashboard/family_profile.png',
      },
      {
        'routeName': '/parent/payment',
        'label': 'tuitionfees',
        'image': 'assets/images/dashboard/school_fee.png',
      },
      {
        'routeName': 'e_wallet',
        'label': 'e_wallet',
        'image': 'assets/images/dashboard/wallet.png',
      },
    ],
  },
  {
    'id': 2,
    'title': 'my_classroom',
    'data': [
      {
        'routeName': '/parent/children',
        'label': 'attendance',
        'image': 'assets/images/dashboard/attendance.png',
        'nextRoute': '/parent/attendance',
      },
      {
        'routeName': '/parent/children',
        'label': 'homework',
        'image': 'assets/images/dashboard/homework.png',
        'nextRoute': '/student/classsroom',
        'otherRoute': '/parent/homework',
      },
      {
        'routeName': '/parent/children',
        'label': 'study_result',
        'image': 'assets/images/dashboard/study_result.png',
        'nextRoute': '/student/classsroom',
        'otherRoute': '/student/classsroom/study_result',
      },
      {
        'routeName': '/parent/children',
        'label': 'class_schedule',
        'image': 'assets/images/dashboard/class_schedule.png',
        'nextRoute': '/student/classsroom',
        'otherRoute': '/parent/class_schedule',
      },
      {
        'routeName': '/parent/children',
        'label': 'exam_schedule',
        'image': 'assets/images/dashboard/exam_schedule.png',
        'nextRoute': '/student/classsroom',
        'otherRoute': '/parent/exam_schedule',
      },
      {
        'routeName': 'StudentAchievement',
        'label': 'achievements',
        'image': 'assets/images/dashboard/achievement.png',
      },
      {
        'routeName': '/parent/resource',
        'label': 'student_resource',
        'image': 'assets/images/dashboard/resource.png',
      },
      {
        'routeName': '/parent/feedback',
        'label': 'feedback',
        'image': 'assets/images/dashboard/feedback.png',
      },
      {
        'routeName': '/schoolcalendar',
        'label': 'calendar',
        'image': 'assets/images/dashboard/calendar.png',
      },
    ],
  },
];
