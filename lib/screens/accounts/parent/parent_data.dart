final String data = 'data';
final String payment = 'payment';
final String empty = 'empty';

final List<Map<String, dynamic>> classroom = [
  {
    'id': 1,
    'title': '',
    'data': [
      {
        'routeName': 'StudentProfile',
        'label': 'profile',
        'image': 'assets/images/dashboard/family_profile.png',
        'params': {
          'students': data,
        },
      },
      {
        'routeName': 'StudentPayment',
        'label': 'tuitionfees',
        'image': 'assets/images/dashboard/school_fee.png',
        'params': {
          'students': data,
          'payment': payment,
          'empty': empty,
        },
      },
      {
        'routeName': 'StudentWallet',
        'label': 'e_wallet',
        'image': 'assets/images/dashboard/wallet.png',
        'params': {
          'students': data,
        },
      },
    ],
  },
  {
    'id': 2,
    'title': 'my_classroom',
    'data': [
      {
        'routeName': 'StudentAttendance',
        'label': 'attendance',
        'image': 'assets/images/dashboard/attendance.png',
        'params': {},
      },
      {
        'routeName': 'ChildrenClassListScreen',
        'label': 'homework',
        'image': 'assets/images/dashboard/homework.png',
        'params': {
          'item': data,
          'nextRoute': 'StudentHomework',
          'label': 'homework',
          'account': 0,
        },
      },
      {
        'routeName': 'StudentStudyResult',
        'label': 'study_result',
        'image': 'assets/images/dashboard/study_result.png',
        'params': {
          'item': data,
        },
      },
      {
        'routeName': 'ChildrenClassListScreen',
        'label': 'class_schedule',
        'image': 'assets/images/dashboard/class_schedule.png',
        'params': {
          'item': data,
          'nextRoute': 'ClassScheduleScreen',
          'label': 'class_schedule',
          'account': 0,
        },
      },
      {
        'routeName': 'ChildrenClassListScreen',
        'label': 'exam_schedule',
        'image': 'assets/images/dashboard/exam_schedule.png',
        'params': {
          'item': data,
          'nextRoute': 'StudentExamScheduleDetail',
          'label': 'exam_schedule',
          'account': 0,
        },
      },
      {
        'routeName': 'StudentAchievement',
        'label': 'achievements',
        'image': 'assets/images/dashboard/achievement.png',
        'params': {
          'item': data,
          'account': 0,
        },
      },
      {
        'routeName': 'StudentCourses',
        'label': 'student_resource',
        'image': 'assets/images/dashboard/resource.png',
        'params': {},
      },
      {
        'routeName': 'ToDo',
        'label': 'todo',
        'image': 'assets/images/dashboard/todo.png',
        'params': {},
      },
      {
        'routeName': 'Calendar',
        'label': 'calendar',
        'image': 'assets/images/dashboard/calendar.png',
        'params': {},
      },
    ],
  },
];
