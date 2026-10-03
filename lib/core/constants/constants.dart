class FormConfig {
  FormConfig._();

  static const formId =
      '1FAIpQLSdzbTsjLxedhNOWcdpV7jIiuLHUaCgvg3xuby22YTYAOij0eg';
  static final submitUrl = Uri.parse(
    'https://docs.google.com/forms/d/e/$formId/formResponse',
  );

  static const eDate = 'entry.1153628772';
  static const eNameAr = 'entry.1195460843';
  static const eNameEn = 'entry.1025384270';
  static const eWhatsapp = 'entry.2079113228';
  static const eMobile = 'entry.1645916448';
  static const eStudentId = 'entry.1531496113';
  static const eEmail = 'entry.317575942';
  static const eAge = 'entry.776641829';
  static const eGender = 'entry.793315835';
  static const eDegree = 'entry.245578100';
  static const eCollege = 'entry.320196665';
  static const eGovernorate1 = 'entry.466011976';
  static const eGovernorate2 = 'entry.1476012215';

  static const openHour = 22;

  static const blockedWeekday = DateTime.thursday;
}

class Options {
  Options._();

  static const ages = ['16 - 18', '18 - 25', '25 - 35', '35 - 45', '+45'];
  static const genders = ['Male', 'Female'];
  static const degrees = ['Student', "Bachelor's degree", "Master's degree"];

  static final colleges = _numbered(_collegeNames);
  static final governorates = _numbered(_governorateNames);

  static List<String> _numbered(List<String> names) => [
    for (var i = 0; i < names.length; i++) '${i + 1}. ${names[i]}',
  ];

  static const _governorateNames = [
    'Cairo',
    'Giza',
    'Alexandria',
    'Dakahlia',
    'Beheira',
    'Sharqia',
    'Gharbia',
    'Kafr El-Sheikh',
    'Qena',
    'Monufia',
    'Qalyubia',
    'Luxor',
    'Ismailia',
    'Assiut',
    'Red Sea',
    'New Valley',
    'Sohag',
    'South Sinai',
    'Port Said',
    'Minya',
    'Suez',
    'Faiyum',
    'North Sinai',
    'Damietta',
    'Matrouh',
  ];

  static const _collegeNames = [
    'Al-Azhar Girls Faculty',
    'Applied Arts',
    'Business Information Systems',
    'College of Early Childhood Education',
    'College of General Education',
    'College of Islamic Studies',
    'College of Specific Education, Department Home Economics',
    'Egyptian Academy for engineering and advanced technology',
    'Engineering',
    'Faculty of Agricultural',
    'Faculty of Agriculture',
    'Faculty of Alson',
    'Faculty of Archaeology',
    'Faculty of Arts',
    'Faculty of Arts, Department of Surveying and Information Systems',
    'Faculty of Business Administration',
    'Faculty of Commerce',
    'Faculty of Commerce, English Department',
    'Faculty of Computers and Artificial Intelligence',
    'Faculty of Computers and Information',
    'Faculty of Dentistry',
    'Faculty of Education',
    'Faculty Of Engineering',
    'Faculty of Engineering, Al-Azhar University in Qena',
    'Faculty of Fine Arts',
    'Faculty of General Education',
    'Faculty of General education _ Biology and Geology',
    'Faculty of Industrial and Energy Technology',
    'Faculty of Languages and Translation',
    'Faculty Of Law',
    'Faculty of Media and Communication',
    'Faculty of medicine',
    'Faculty Of Nursing',
    'Faculty Of Pharmacy',
    'Faculty of Physical Education',
    'Faculty of Politics and Economics',
    'Faculty of Sciences',
    'Faculty of Sharia and Law',
    'Faculty of Specific Education',
    'Faculty of Specific Education,Department of Arts Education',
    'Faculty of Specific Education,Department of Educational Technology',
    'Faculty of Veterinary',
    'Health Technical Institute',
    'High School',
    'Higher Institute Of Electronic Commerce and Programming System',
    'Higher Institute Of Electronic Commerce and Programming System - Sohag',
    'Institute of Administrative Sciences',
    'Institute of Health Technology',
    'Institute of Social Service',
    'Institute of Surveying',
    'Institutes',
    'Technical Institute of Commerce',
    'Technical Institute of Health',
    'Technology',
    'The Higher Institute for E-Commerce Systems',
    'The Higher Institute for Electronic Commerce Systems',
    'The Higher Institute of Administrative Sciences',
    'The Higher Institute of Engineering and Technology',
    'The Higher Institute of Management and Accounting',
    'Therapy',
    'Tourism and hotels higher institution',
  ];
}
