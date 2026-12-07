import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:math_heroes/core/curriculum/grade04_p2_unit6_bank.dart';
import 'package:math_heroes/core/curriculum/topic_seed.dart';
import 'package:math_heroes/core/services/topic_question_factory.dart';

void main() {
  test('only authored textbook questions carry page verification metadata', () {
    final random = Random(23);
    for (final topic in curriculumTopicSeed.where((t) => t.generationReady)) {
      final question = TopicQuestionFactory.question(
        topic: topic,
        strength: TopicStrength.medium,
        random: random,
      );
      final authored = Unit6QuestionBank.lessonNames.containsKey(topic.id);
      if (authored) {
        expect(question.verificationStatus,
            Unit6QuestionBank.verifiedStatus,
            reason: topic.id);
        expect(question.sourcePage, isNotNull, reason: topic.id);
        expect(question.isAuthoredBankQuestion, isTrue, reason: topic.id);
      } else {
        expect(question.verificationStatus, isNull,
            reason: '${topic.id} is heuristic, not textbook-verified');
        expect(question.sourcePage, isNull,
            reason: '${topic.id} has no verified printed page');
      }
    }
  });

  test('Grade 7 Part 2 topics stay not-ready while the source PDF is missing', () {
    final g7p2 =
        curriculumTopicSeed.where((t) => t.grade == 7 && t.part == 2).toList();
    expect(g7p2, hasLength(4));
    expect(g7p2.map((t) => t.id), containsAll([
          'g7_p2_t1',
          'g7_p2_t2',
          'g7_p2_t3',
          'g7_p2_t4',
        ]));
    expect(g7p2.every((t) => !t.generationReady), isTrue,
        reason: 'no local Grade 7 Part 2 textbook to verify against');
  });

  test('TOC outline topic ids stay consistent with the seed', () {
    final file = File('docs/curriculum_grade04_part2_titles.json');
    expect(file.existsSync(), isTrue, reason: 'TOC outline must be versioned');

    final decoded = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final seedIds = curriculumTopicSeed.map((topic) => topic.id).toSet();
    final referencedIds = <String>{};

    for (final unit in decoded['units'] as List<dynamic>) {
      final unitMap = unit as Map<String, dynamic>;
      for (final id in (unitMap['seedTopicIds'] as List<dynamic>?) ??
          <dynamic>[]) {
        referencedIds.add(id as String);
      }
      for (final lesson in unitMap['lessons'] as List<dynamic>) {
        final lessonMap = lesson as Map<String, dynamic>;
        for (final id in (lessonMap['seedTopicIds'] as List<dynamic>?) ??
            <dynamic>[]) {
          referencedIds.add(id as String);
        }
        for (final skill in (lessonMap['subskills'] as List<dynamic>?) ??
            <dynamic>[]) {
          referencedIds.add((skill as Map<String, dynamic>)['topicId'] as String);
        }
        expect(lessonMap['printedPageRef'], isNull, reason: lessonMap['id']);
        expect(lessonMap['pageRefStatus'], 'unverified_page_ref',
            reason: lessonMap['id']);
      }
    }

    expect(referencedIds.difference(seedIds), isEmpty,
        reason: 'outline must not reference unknown topic ids');
    expect((decoded['meta'] as Map<String, dynamic>)['containsQuestions'],
        isFalse);
  });

  test('page references belong to topics with a wired source', () {
    final referenced =
        curriculumTopicSeed.where((topic) => topic.pageReference != null).toList();
    for (final topic in referenced) {
      expect(topic.generationReady, isTrue, reason: topic.id);
    }
    for (final id in Unit6QuestionBank.lessonIds) {
      final topic = curriculumTopicSeed.firstWhere((t) => t.id == id);
      expect(topic.pageReference, isNotNull, reason: id);
    }
    expect(referenced, hasLength(12));
  });
}
