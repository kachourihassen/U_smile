// To parse this JSON data, do
//
//     final levels = levelsFromJson(jsonString);

import 'dart:convert';

Levels levelsFromJson(String str) => Levels.fromJson(json.decode(str));

String levelsToJson(Levels data) => json.encode(data.toJson());

class Levels {
  List<Level>? levels;
  CurrentUserLevel? currentUserLevel;
  int? userLeadsCount;
  int? appUsersCount;

  Levels({
    this.levels,
    this.currentUserLevel,
    this.userLeadsCount,
    this.appUsersCount,
  });

  factory Levels.fromJson(Map<String, dynamic> json) => Levels(
        levels: json["levels"] == null
            ? []
            : List<Level>.from(json["levels"]!.map((x) => Level.fromJson(x))),
        currentUserLevel: json["current_user_level"] == null
            ? null
            : CurrentUserLevel.fromJson(json["current_user_level"]),
        userLeadsCount: json["user_leads_count"],
        appUsersCount: json["app_users_count"],
      );

  Map<String, dynamic> toJson() => {
        "levels": levels == null
            ? []
            : List<dynamic>.from(levels!.map((x) => x.toJson())),
        "current_user_level": currentUserLevel?.toJson(),
        "user_leads_count": userLeadsCount,
        "app_users_count": appUsersCount,
      };
}

class CurrentUserLevel {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? position;
  int? hasReward;
  String? reward;
  dynamic medal;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  CurrentUserLevel({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.position,
    this.hasReward,
    this.reward,
    this.medal,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory CurrentUserLevel.fromJson(Map<String, dynamic> json) =>
      CurrentUserLevel(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        position: json["position"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        medal: json["medal"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "position": position,
        "has_reward": hasReward,
        "reward": reward,
        "medal": medal,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Level {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? position;
  int? hasReward;
  String? reward;
  dynamic medal;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  List<QuestElement>? quests;
  LessonTranslation? translation;

  Level({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.position,
    this.hasReward,
    this.reward,
    this.medal,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.quests,
    this.translation,
  });

  factory Level.fromJson(Map<String, dynamic> json) => Level(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        position: json["position"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        medal: json["medal"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        quests: json["quests"] == null
            ? []
            : List<QuestElement>.from(
                json["quests"]!.map((x) => QuestElement.fromJson(x))),
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "position": position,
        "has_reward": hasReward,
        "reward": reward,
        "medal": medal,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "quests": quests == null
            ? []
            : List<dynamic>.from(quests!.map((x) => x.toJson())),
        "translation": translation?.toJson(),
      };
}

class QuestElement {
  int? id;
  int? levelId;
  int? positionInLevel;
  int? userId;
  String? name;
  String? description;
  int? hasReward;
  String? reward;
  dynamic badge;
  dynamic deletedAt;
  dynamic createdAt;
  String? updatedAt;
  List<dynamic>? conditionBlocs;
  LessonTranslation? translation;
  UserQuest? userQuest;
  List<Content>? contents;

  QuestElement({
    this.id,
    this.levelId,
    this.positionInLevel,
    this.userId,
    this.name,
    this.description,
    this.hasReward,
    this.reward,
    this.badge,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.conditionBlocs,
    this.translation,
    this.userQuest,
    this.contents,
  });

  factory QuestElement.fromJson(Map<String, dynamic> json) => QuestElement(
        id: json["id"],
        levelId: json["level_id"],
        positionInLevel: json["position_in_level"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        badge: json["badge"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        conditionBlocs: json["condition_blocs"] == null
            ? []
            : List<dynamic>.from(json["condition_blocs"]!.map((x) => x)),
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
        userQuest: json["user_quest"] == null
            ? null
            : UserQuest.fromJson(json["user_quest"]),
        contents: json["contents"] == null
            ? []
            : List<Content>.from(
                json["contents"]!.map((x) => Content.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "level_id": levelId,
        "position_in_level": positionInLevel,
        "user_id": userId,
        "name": name,
        "description": description,
        "has_reward": hasReward,
        "reward": reward,
        "badge": badge,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "condition_blocs": conditionBlocs == null
            ? []
            : List<dynamic>.from(conditionBlocs!.map((x) => x)),
        "translation": translation?.toJson(),
        "user_quest": userQuest?.toJson(),
        "contents": contents == null
            ? []
            : List<dynamic>.from(contents!.map((x) => x.toJson())),
      };
}

class Content {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? questId;
  int? surveyId;
  int? lessonId;
  dynamic questCustomActionId;
  String? type;
  String? value;
  int? requiredLeadsCount;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? requiredAppUsersCount;
  bool? userHasAccess;
  LessonTranslation? translation;
  Survey? survey;
  dynamic customAction;
  Lesson? lesson;
  UserQuestContent? userQuestContent;
  ContentQuest? quest;

  Content({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.questId,
    this.surveyId,
    this.lessonId,
    this.questCustomActionId,
    this.type,
    this.value,
    this.requiredLeadsCount,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.requiredAppUsersCount,
    this.userHasAccess,
    this.translation,
    this.survey,
    this.customAction,
    this.lesson,
    this.userQuestContent,
    this.quest,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        questId: json["quest_id"],
        surveyId: json["survey_id"],
        lessonId: json["lesson_id"],
        questCustomActionId: json["quest_custom_action_id"],
        type: json["type"],
        value: json["value"],
        requiredLeadsCount: json["required_leads_count"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        requiredAppUsersCount: json["required_app_users_count"],
        userHasAccess: json["user_has_access"],
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
        survey: json["survey"] == null ? null : Survey.fromJson(json["survey"]),
        customAction: json["custom_action"],
        lesson: json["lesson"] == null ? null : Lesson.fromJson(json["lesson"]),
        userQuestContent: json["user_quest_content"] == null
            ? null
            : UserQuestContent.fromJson(json["user_quest_content"]),
        quest:
            json["quest"] == null ? null : ContentQuest.fromJson(json["quest"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "quest_id": questId,
        "survey_id": surveyId,
        "lesson_id": lessonId,
        "quest_custom_action_id": questCustomActionId,
        "type": type,
        "value": value,
        "required_leads_count": requiredLeadsCount,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "required_app_users_count": requiredAppUsersCount,
        "user_has_access": userHasAccess,
        "translation": translation?.toJson(),
        "survey": survey?.toJson(),
        "custom_action": customAction,
        "lesson": lesson?.toJson(),
        "user_quest_content": userQuestContent?.toJson(),
        "quest": quest?.toJson(),
      };
}

class Lesson {
  int? id;
  int? userId;
  int? languageId;
  String? name;
  String? description;
  int? visible;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic picture;
  LessonTranslation? translation;
  List<Course>? courses;

  Lesson({
    this.id,
    this.userId,
    this.languageId,
    this.name,
    this.description,
    this.visible,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.picture,
    this.translation,
    this.courses,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        id: json["id"],
        userId: json["user_id"],
        languageId: json["language_id"],
        name: json["name"],
        description: json["description"],
        visible: json["visible"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        picture: json["picture"],
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
        courses: json["courses"] == null
            ? []
            : List<Course>.from(
                json["courses"]!.map((x) => Course.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "language_id": languageId,
        "name": name,
        "description": description,
        "visible": visible,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "picture": picture,
        "translation": translation?.toJson(),
        "courses": courses == null
            ? []
            : List<dynamic>.from(courses!.map((x) => x.toJson())),
      };
}

class Course {
  int? id;
  int? userId;
  int? lessonId;
  int? position;
  String? name;
  String? body;
  int? visible;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? gradiantStartWhite;
  String? gradiantEndWhite;
  String? gradiantStartBlack;
  String? gradiantEndBlack;
  CourseTranslation? translation;
  UserReader? userReader;

  Course({
    this.id,
    this.userId,
    this.lessonId,
    this.position,
    this.name,
    this.body,
    this.visible,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.gradiantStartWhite,
    this.gradiantEndWhite,
    this.gradiantStartBlack,
    this.gradiantEndBlack,
    this.translation,
    this.userReader,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        id: json["id"],
        userId: json["user_id"],
        lessonId: json["lesson_id"],
        position: json["position"],
        name: json["name"],
        body: json["body"],
        visible: json["visible"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        gradiantStartWhite: json["gradiant_start_white"],
        gradiantEndWhite: json["gradiant_end_white"],
        gradiantStartBlack: json["gradiant_start_black"],
        gradiantEndBlack: json["gradiant_end_black"],
        translation: json["translation"] == null
            ? null
            : CourseTranslation.fromJson(json["translation"]),
        userReader: json["user_reader"] == null
            ? null
            : UserReader.fromJson(json["user_reader"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "lesson_id": lessonId,
        "position": position,
        "name": name,
        "body": body,
        "visible": visible,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "gradiant_start_white": gradiantStartWhite,
        "gradiant_end_white": gradiantEndWhite,
        "gradiant_start_black": gradiantStartBlack,
        "gradiant_end_black": gradiantEndBlack,
        "translation": translation?.toJson(),
        "user_reader": userReader?.toJson(),
      };
}

class CourseTranslation {
  int? id;
  PurpleData? data;
  String? createdAt;
  String? updatedAt;

  CourseTranslation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory CourseTranslation.fromJson(Map<String, dynamic> json) =>
      CourseTranslation(
        id: json["id"],
        data: json["data"] == null ? null : PurpleData.fromJson(json["data"]),
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "data": data?.toJson(),
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class PurpleData {
  List<Description>? body;
  List<Description>? name;

  PurpleData({
    this.body,
    this.name,
  });

  factory PurpleData.fromJson(Map<String, dynamic> json) => PurpleData(
        body: json["body"] == null
            ? []
            : List<Description>.from(
                json["body"]!.map((x) => Description.fromJson(x))),
        name: json["name"] == null
            ? []
            : List<Description>.from(
                json["name"]!.map((x) => Description.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "body": body == null
            ? []
            : List<dynamic>.from(body!.map((x) => x.toJson())),
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
      };
}

class Description {
  String? value;
  String? codeLangue;
  int? languageId;

  Description({
    this.value,
    this.codeLangue,
    this.languageId,
  });

  factory Description.fromJson(Map<String, dynamic> json) => Description(
        value: json["value"],
        codeLangue: json["code_langue"],
        languageId: json["language_id"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
        "code_langue": codeLangue,
        "language_id": languageId,
      };
}

class UserReader {
  int? id;
  int? userId;
  int? courseId;
  int? readed;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  UserReader({
    this.id,
    this.userId,
    this.courseId,
    this.readed,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory UserReader.fromJson(Map<String, dynamic> json) => UserReader(
        id: json["id"],
        userId: json["user_id"],
        courseId: json["course_id"],
        readed: json["readed"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "course_id": courseId,
        "readed": readed,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class LessonTranslation {
  int? id;
  FluffyData? data;
  String? createdAt;
  String? updatedAt;

  LessonTranslation({
    this.id,
    this.data,
    this.createdAt,
    this.updatedAt,
  });

  factory LessonTranslation.fromJson(Map<String, dynamic> json) =>
      LessonTranslation(
        id: json["id"],
        data: json["data"] == null ? null : FluffyData.fromJson(json["data"]),
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "data": data?.toJson(),
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class FluffyData {
  List<Description>? name;
  List<Description>? description;

  FluffyData({
    this.name,
    this.description,
  });

  factory FluffyData.fromJson(Map<String, dynamic> json) => FluffyData(
        name: json["name"] == null
            ? []
            : List<Description>.from(
                json["name"]!.map((x) => Description.fromJson(x))),
        description: json["description"] == null
            ? []
            : List<Description>.from(
                json["description"]!.map((x) => Description.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name == null
            ? []
            : List<dynamic>.from(name!.map((x) => x.toJson())),
        "description": description == null
            ? []
            : List<dynamic>.from(description!.map((x) => x.toJson())),
      };
}

class ContentQuest {
  int? id;
  int? levelId;
  int? positionInLevel;
  int? userId;
  String? name;
  String? description;
  int? hasReward;
  String? reward;
  dynamic badge;
  dynamic deletedAt;
  dynamic createdAt;
  String? updatedAt;

  ContentQuest({
    this.id,
    this.levelId,
    this.positionInLevel,
    this.userId,
    this.name,
    this.description,
    this.hasReward,
    this.reward,
    this.badge,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ContentQuest.fromJson(Map<String, dynamic> json) => ContentQuest(
        id: json["id"],
        levelId: json["level_id"],
        positionInLevel: json["position_in_level"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        badge: json["badge"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "level_id": levelId,
        "position_in_level": positionInLevel,
        "user_id": userId,
        "name": name,
        "description": description,
        "has_reward": hasReward,
        "reward": reward,
        "badge": badge,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Survey {
  int? id;
  int? userId;
  String? name;
  String? description;
  int? hasReward;
  String? reward;
  String? validation;
  dynamic deletedAt;
  dynamic createdAt;
  dynamic updatedAt;
  String? type;
  int? requiredMcqPercentage;
  LessonTranslation? translation;
  List<Slide>? slides;

  Survey({
    this.id,
    this.userId,
    this.name,
    this.description,
    this.hasReward,
    this.reward,
    this.validation,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.type,
    this.requiredMcqPercentage,
    this.translation,
    this.slides,
  });

  factory Survey.fromJson(Map<String, dynamic> json) => Survey(
        id: json["id"],
        userId: json["user_id"],
        name: json["name"],
        description: json["description"],
        hasReward: json["has_reward"],
        reward: json["reward"],
        validation: json["validation"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        type: json["type"],
        requiredMcqPercentage: json["required_mcq_percentage"],
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
        slides: json["slides"] == null
            ? []
            : List<Slide>.from(json["slides"]!.map((x) => Slide.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name": name,
        "description": description,
        "has_reward": hasReward,
        "reward": reward,
        "validation": validation,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "type": type,
        "required_mcq_percentage": requiredMcqPercentage,
        "translation": translation?.toJson(),
        "slides": slides == null
            ? []
            : List<dynamic>.from(slides!.map((x) => x.toJson())),
      };
}

class Slide {
  int? id;
  int? userId;
  int? position;
  String? name;
  String? description;
  int? surveyId;
  int? slideTypeId;
  String? dataType;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  LessonTranslation? translation;
  UserResponse? userResponse;

  Slide({
    this.id,
    this.userId,
    this.position,
    this.name,
    this.description,
    this.surveyId,
    this.slideTypeId,
    this.dataType,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.translation,
    this.userResponse,
  });

  factory Slide.fromJson(Map<String, dynamic> json) => Slide(
        id: json["id"],
        userId: json["user_id"],
        position: json["position"],
        name: json["name"],
        description: json["description"],
        surveyId: json["survey_id"],
        slideTypeId: json["slide_type_id"],
        dataType: json["data_type"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        translation: json["translation"] == null
            ? null
            : LessonTranslation.fromJson(json["translation"]),
        userResponse: json["user_response"] == null
            ? null
            : UserResponse.fromJson(json["user_response"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "position": position,
        "name": name,
        "description": description,
        "survey_id": surveyId,
        "slide_type_id": slideTypeId,
        "data_type": dataType,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "translation": translation?.toJson(),
        "user_response": userResponse?.toJson(),
      };
}

class UserResponse {
  int? id;
  int? userId;
  int? slideId;
  dynamic response;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  UserResponse({
    this.id,
    this.userId,
    this.slideId,
    this.response,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) => UserResponse(
        id: json["id"],
        userId: json["user_id"],
        slideId: json["slide_id"],
        response: json["response"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "slide_id": slideId,
        "response": response,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class UserQuestContent {
  int? id;
  int? userId;
  int? questContentId;
  int? rewarded;
  dynamic approverId;
  dynamic acceptedAt;
  dynamic rejectedAt;
  String? finishedAt;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  UserQuestContent({
    this.id,
    this.userId,
    this.questContentId,
    this.rewarded,
    this.approverId,
    this.acceptedAt,
    this.rejectedAt,
    this.finishedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory UserQuestContent.fromJson(Map<String, dynamic> json) =>
      UserQuestContent(
        id: json["id"],
        userId: json["user_id"],
        questContentId: json["quest_content_id"],
        rewarded: json["rewarded"],
        approverId: json["approver_id"],
        acceptedAt: json["accepted_at"],
        rejectedAt: json["rejected_at"],
        finishedAt: json["finished_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "quest_content_id": questContentId,
        "rewarded": rewarded,
        "approver_id": approverId,
        "accepted_at": acceptedAt,
        "rejected_at": rejectedAt,
        "finished_at": finishedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "deleted_at": deletedAt,
      };
}

class UserQuest {
  int? id;
  int? userId;
  int? questId;
  int? rewarded;
  dynamic finishedAt;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  UserQuest({
    this.id,
    this.userId,
    this.questId,
    this.rewarded,
    this.finishedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory UserQuest.fromJson(Map<String, dynamic> json) => UserQuest(
        id: json["id"],
        userId: json["user_id"],
        questId: json["quest_id"],
        rewarded: json["rewarded"],
        finishedAt: json["finished_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "quest_id": questId,
        "rewarded": rewarded,
        "finished_at": finishedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "deleted_at": deletedAt,
      };
}
