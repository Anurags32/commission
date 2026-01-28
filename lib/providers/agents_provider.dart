import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/agent.dart';
import '../services/database_service.dart';
import 'database_provider.dart';

// State notifier for agents
class AgentsNotifier extends StateNotifier<AsyncValue<List<Agent>>> {
  AgentsNotifier(this._databaseService) : super(const AsyncValue.loading()) {
    loadAgents();
  }

  final DatabaseService _databaseService;
  final _uuid = const Uuid();

  Future<void> loadAgents() async {
    try {
      state = const AsyncValue.loading();
      final agents = await _databaseService.getAllAgents();
      state = AsyncValue.data(agents);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addAgent({
    required String name,
    required String level,
    required String email,
  }) async {
    try {
      final agent = Agent(
        id: _uuid.v4(),
        name: name,
        level: level,
        email: email,
      );

      await _databaseService.insertAgent(agent);
      await loadAgents();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateAgent(Agent agent) async {
    try {
      await _databaseService.updateAgent(agent);
      await loadAgents();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteAgent(String id) async {
    try {
      await _databaseService.deleteAgent(id);
      await loadAgents();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Agent? getAgentById(String id) {
    return state.whenOrNull(
      data: (agents) => agents.firstWhere(
        (agent) => agent.id == id,
        orElse: () => throw Exception('Agent not found'),
      ),
    );
  }
}

// Provider for agents
final agentsProvider =
    StateNotifierProvider<AgentsNotifier, AsyncValue<List<Agent>>>((ref) {
      final databaseService = ref.watch(databaseServiceProvider);
      return AgentsNotifier(databaseService);
    });

// Provider for a specific agent
final agentByIdProvider = Provider.family<Agent?, String>((ref, id) {
  final agentsAsync = ref.watch(agentsProvider);
  return agentsAsync.whenOrNull(
    data: (agents) {
      try {
        return agents.firstWhere((agent) => agent.id == id);
      } catch (e) {
        return null;
      }
    },
  );
});
