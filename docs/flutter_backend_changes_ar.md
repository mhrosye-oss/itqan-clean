# توثيق تعديلات Flutter وتوافقه مع الخادم

يوثق هذا الملف التعديلات التي أُجريت خلال جلسة مراجعة توافق تطبيق Flutter مع API الخادم، وما تم التحقق من وجوده مسبقاً. المسارات أدناه نسبية إلى مجلد `lib/` أو `test/` ما لم يذكر خلاف ذلك.

## 1. مهام الدوائر والإسنادات

### جلب المهام الخاصة بالمستخدم

في `lib/features/circles/data/circles_api.dart`، يجلب `fetchMyTasks` الدوائر ثم المهام عبر مسار كل دائرة، ويحتفظ بالمهام المسندة إلى المستخدم الحالي:

```dart
final currentUserId = await AuthService.getUserId();
if (currentUserId == null) return const [];

final circles = await fetchMyCircles();
final tasksByCircle = await Future.wait(
  circles.map((circle) => fetchCircleTasks(circle.uuid)),
);
return tasksByCircle
    .expand((tasks) => tasks)
    .where((task) => task.assignedToUserId == currentUserId)
    .toList();
```

### قراءة حالة المهمة وتقدمها

في `lib/features/circles/data/models/circle_task.dart`، يتم اختيار عنصر `assignments` الذي يطابق `currentUserId`. تُقرأ الحالة والتقدم من ذلك الإسناد. عندما تكون مصفوفة الإسنادات موجودة، لا يُستخدم تقدم الجذر بديلاً عن إسناد المستخدم:

```dart
if (currentUserId != null && userId == currentUserId) {
  assignment = item;
  break;
}

final rawProgress = assignment?['progress_value'] ??
    (assignments is List
        ? null
        : json['progress_value'] ?? json['progress']);

status: TaskStatus.fromString(assignment?['status']?.toString()),
```

بطاقات الأنواع المختلفة موجودة في `lib/features/circles/presentation/widgets/task_tile.dart`: القرآن، والأذكار/الدعاء، والعداد، والمهام المخصصة. العداد يستخدم callback لإرسال الزيادة إلى الخادم.

### إنشاء مهمة

في `lib/features/circles/data/circles_api.dart`، حُصرت أنواع المهام في قيم الخادم، ويُرسل الإسناد كمصفوفة `assigned_to`:

```dart
const allowedTaskTypes = {
  'quran', 'adhkar', 'dua', 'custom', 'tasbih', 'counter',
};
if (!allowedTaskTypes.contains(taskType)) {
  throw ArgumentError.value(taskType, 'taskType', 'Unsupported task type');
}

final payload = <String, dynamic>{
  'task_type': taskType,
  'assigned_to': assignedTo,
  if (targetValue != null) 'target_value': targetValue,
  if (targetUnit != null && targetUnit.trim().isNotEmpty)
    'target_unit': targetUnit.trim(),
};
```

## 2. دعوة الأعضاء والبحث بالاسم

في `lib/features/circles/data/circles_api.dart`، يستخدم البحث UUID الدائرة ويقرأ المستخدمين من `data` كقائمة. تُقبل القائمة الفارغة كحالة لا نتائج، ويُستخدم الاسم أو البريد المقنّع عند غياب الاسم:

```dart
final response = await dio.get(
  '/circles/$circleUuid/search-user',
  queryParameters: {'email': email.trim()},
);
return parseCircleUserSearchResponse(response.data);
```

تُعرض النتيجة في `lib/features/circles/presentation/invite_by_email_dialog.dart` بالاسم، ثم البريد المقنّع كبديل:

```dart
final name = user['name']?.toString().trim();
final maskedEmail = user['email_masked']?.toString().trim();
final displayName = name?.isNotEmpty == true
    ? name!
    : maskedEmail?.isNotEmpty == true
        ? maskedEmail!
        : 'مستخدم';
```

## 3. أعضاء الدائرة وبطاقة العضو

عولج اختلاف أسماء الحقول في استجابة الأعضاء داخل `lib/features/circles/domain/circle_models.dart`: يقبل النموذج `id` إضافة إلى `user_id`، ويعطي أولوية للاسم الحقيقي `name` على `display_name`، ويحوّل `role` إلى تسمية صلاحية منفصلة.

```dart
final rawUserId = json['user_id'] ?? json['app_user_id'] ?? json['id'];
final name = json['name']?.toString().trim();
final displayName = json['display_name']?.toString().trim();

displayName: name?.isNotEmpty == true
    ? name!
    : displayName?.isNotEmpty == true
        ? displayName!
        : 'مستخدم',
```

في `lib/features/circles/presentation/screens/members/circle_members_screen.dart`، تعرض الصورة الرمزية الحرف الأول من الاسم المعروض، وتبقى الصلاحية في سطر منفصل:

```dart
final displayName = member.displayName.trim();
final avatarInitial = displayName.isNotEmpty ? displayName[0] : '?';

CircleAvatar(child: Text(avatarInitial));
Text(displayName);
Text(member.roleNames.join('، '));
```

## 4. قوالب الهمسات وإرسالها

تمت مراجعة `lib/features/circles/data/circle_api_service.dart` و`lib/features/circles/presentation/screens/whispers/whispers_sheet.dart`. جلب القوالب يستخدم المسار العام `/api/v1/whisper-templates`، ويقرأ القائمة من `data`؛ تعرض الواجهة `text_ar` وتحفظ `key` لاستخدامه عند الإرسال:

```dart
final r = await _client.get(
  Uri.parse('$_base/api/v1/whisper-templates'),
  headers: await _headers(),
);
final d = _decode(r);
final rawList = d['data'];
```

تُحلّل بيانات الأعضاء بالاسم الحقيقي من `name`، مع دعم `user.name` و`app_user.name` في الاستجابات المتداخلة. لا تعرض قائمة المستلمين حساب المستخدم المرسل نفسه.

```dart
title: Text(template['text_ar'].toString()),

api.sendWhisper(
  widget.circleUuid,
  templateKey: template['key'].toString(),
  recipientUserId: recipientUserId,
  isAnonymous: isAnonymous,
);
```

للتوافق مع إصدار الخادم الموجود في المستودع، يرسل التطبيق الحقول `recipient_ids` و`custom_text` التي يقرأها Laravel، بالإضافة إلى `recipient_user_id` و`message_text` و`is_anonymous` في الإصدارات الأحدث:

```dart
final body = {
  'recipient_user_id': recipientUserId,
  'recipient_ids': recipientUserId == null ? null : [recipientUserId],
  'template_key': templateKey,
  'is_anonymous': isAnonymous,
  'message_text': normalizedMessage,
  'custom_text': normalizedMessage,
};
```

الخادم المحلي في `backend2` لا يقرأ `is_anonymous` حالياً ويخزن القيمة `false` دائماً؛ يلزم تحديث الخادم لدعم خيار إخفاء الهوية. تغطي الاختبارات حقول التوافق، اختيار الاسم، والاستجابة لأخطاء 422.

## 5. رسائل FCM والتوجيه

لم تُجرَ تعديلات على هذا الجزء في جلسة التوثيق؛ تمت مراجعة التدفق الموجود. في `lib/core/services/fcm_service.dart` تُعالج رسائل الخلفية والواجهة وفتح الإشعار، وفي `lib/app.dart` يوجه `type` إلى شاشة الهمسات أو المهام أو الدعوات أو الختمة. يعتمد التوجيه الخاص على بيانات الإشعار، مثل `circle_uuid` و`khatmah_uuid`.

## 6. الختمة الجماعية

تعرض `lib/features/circles/presentation/circle_khatmah_screen.dart` الختمات النشطة وشريط تقدمها، وتبني شبكة الأجزاء من الإسنادات التي يعيدها الخادم. يُشتق نطاق المستخدم من أرقام الأجزاء المسندة فعلياً؛ فإذا كانت متتالية عُرضت ككتلة، وإلا عُرضت الأرقام منفردة. فتح الجزء يبدأ المصحف عند صفحته، وبعد تأكيد القراءة يُحدّث الإسناد عبر المسار الذي يعرّفه الخادم: `POST /khatmah-assignments/{assignmentUuid}/complete`.

## 7. أخطاء التحقق والدعوات

يعالج `lib/features/circles/data/circles_api.dart` تفاصيل `errors` في أخطاء API، ويضع رسائل الخادم في الاستثناء المعروض. عُدّل `lib/features/circles/domain/circles_providers.dart` كي لا يبتلع أخطاء قبول ورفض الدعوات، وتعرض `lib/features/circles/presentation/invitations_screen.dart` نص الخطأ بدلاً من إخفائه برسالة عامة.

## 8. الاختبارات

أضيفت أو حدّثت اختبارات في:

- `test/unit/circles/circle_models_test.dart`: تحليل بيانات العضو، قراءة الإسناد الصحيح، وعدم استخدام تقدم الجذر عند وجود الإسنادات.
- `test/unit/circles/direct_invitation_response_test.dart`: استجابة البحث، والقائمة الفارغة، والبريد المقنّع.
- `test/unit/circles/direct_invitation_api_test.dart`: مسار البحث، وإنشاء المهمة، وأنواعها، وأخطاء 422، ومسار الختمة.
- `test/unit/circles/circle_api_service_test.dart`: جلب القوالب، أسماء الأعضاء، حقول إرسال الهمسة المتوافقة مع الخادم، والإجابة على أخطاء 422.

نجحت الاختبارات الموجهة التي شُغّلت، ونجح `flutter analyze` على الملفات المعدّلة وقت التحقق.