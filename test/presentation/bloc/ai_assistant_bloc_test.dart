import 'package:book_drive_car/core/di/injection_container.dart';
import 'package:book_drive_car/features/ai_assistant/domain/entities/ai_response_entity.dart';
import 'package:book_drive_car/features/ai_assistant/domain/repositories/ai_repository.dart';
import 'package:book_drive_car/features/ai_assistant/domain/usecases/send_ai_chat_message.dart';
import 'package:book_drive_car/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart';
import 'package:book_drive_car/features/ai_assistant/presentation/bloc/ai_assistant_event.dart';
import 'package:book_drive_car/features/ai_assistant/presentation/bloc/ai_chat_message.dart';
import 'package:book_drive_car/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../helpers/test_helper.dart';

class _Ai extends Mock implements AiRepository {}

void main() {
  late _Ai ai;
  late AiAssistantBloc bloc;
  setUp(() {
    ai = _Ai();
    bloc = AiAssistantBloc(SendAiChatMessage(ai));
  });
  tearDown(() async {
    await bloc.close();
    await sl.reset();
  });

  test('Empty recommendations resolve repeated car IDs only once', () async {
    final home = MockHomeRepository();
    sl.registerSingleton<HomeRepository>(home);
    when(() => home.getCars()).thenAnswer((_) async => [testCarEntity]);
    when(() => ai.sendChatMessage('Mazda')).thenAnswer(
      (_) async => const AiResponseEntity(
        aiProvider: 'test',
        aiStatus: 'OK',
        reply: 'Mazda (ID: 10), ID: 10',
        recommendations: [],
      ),
    );
    final states = bloc.stream.take(2).toList();
    bloc.add(const AiSendMessageEvent('  Mazda  '));
    final result = await states;
    expect(result.first.isThinking, isTrue);
    expect(result.last.isThinking, isFalse);
    expect(result.last.messages.last.type, AiMessageType.carRecommendation);
    expect(result.last.messages.last.recommendedCars, [testCarEntity]);
    verify(() => home.getCars()).called(1);
  });

  test('Retry clears the connection error, reset clears the query', () async {
    when(() => ai.sendChatMessage('Xe')).thenThrow(Exception('offline'));
    final failed = bloc.stream.firstWhere((s) => s.errorMessage != null);
    bloc.add(const AiSendMessageEvent('Xe'));
    expect((await failed).messages.last.isError, isTrue);
    when(() => ai.sendChatMessage('Xe')).thenAnswer(
      (_) async => const AiResponseEntity(
        aiProvider: 'test',
        aiStatus: 'OK',
        reply: '',
        recommendations: [testCarEntity],
      ),
    );
    final retried = bloc.stream.firstWhere((s) => !s.isThinking);
    bloc.add(const AiRetryLastMessageEvent());
    final data = await retried;
    expect(data.errorMessage, isNull);
    expect(data.messages.last.text, isNotEmpty);
    expect(data.messages.last.recommendedCars, [testCarEntity]);
    verify(() => ai.sendChatMessage('Xe')).called(2);
    final reset = bloc.stream.first;
    bloc.add(const AiResetChatEvent());
    final clean = await reset;
    expect(clean.lastUserQuery, isNull);
    expect(clean.messages.single.id, 'welcome_msg');
  });
}
