List getClassroomData = [
  {
    'id': 1,
    'title': '',
    'data': [
      {
        'routeName': '/student/profile',
        'label': 'profile',
        'image': 'assets/images/dashboard/profile.png',
      },
      {
        'routeName': '/student/payment',
        'label': 'tuitionfees',
        'image': 'assets/images/dashboard/school_fee_1.png',
      },
      {
        'routeName': '/student/wallet',
        'label': 'e_wallet',
        'image': 'assets/images/dashboard/wallet_1.png',
      },
    ],
  },
  {
    'id': 2,
    'title': 'my_classroom',
    'data': [
      {
        'routeName': '/student/attendance',
        'label': 'attendance',
        'image': 'assets/images/dashboard/attendance_1.png',
      },
      {
        'routeName': '/student/classsroom',
        'label': 'class_schedule',
        'image': 'assets/images/dashboard/class_schedule_1.png',
        'nextRoute': '/student/classsroom/class_schedule',
      },
      {
        'routeName': '/student/classsroom',
        'label': 'exam_schedule',
        'image': 'assets/images/dashboard/exam_schedule_1.png',
        'nextRoute': '/student/classsroom/exam_schedule',
      },
      {
        'routeName': '/student/classsroom',
        'label': 'homework',
        'image': 'assets/images/dashboard/homework_1.png',
        'nextRoute': '/student/classsroom/homework',
      },
      {
        'routeName': '/student/classsroom',
        'label': 'study_result',
        'image': 'assets/images/dashboard/study_result_1.png',
        'nextRoute': '/student/classsroom/study_result',
      },
      {
        'routeName': '/student/achievement',
        'label': 'achievements',
        'image': 'assets/images/dashboard/achievements_1.png',
      },
      {
        'routeName': '/student/course',
        'label': 'student_resource',
        'image': 'assets/images/dashboard/resource_1.png',
      },
      {
        'routeName': '/student/todo',
        'label': 'todo',
        'image': 'assets/images/dashboard/todo_1.png',
      },
      {
        'routeName': '/schoolcalendar',
        'label': 'calendar',
        'image': 'assets/images/dashboard/calendar_1.png',
      },
    ],
  },
];
