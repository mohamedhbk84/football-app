import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/match_service.dart';
import '../../widgets/match_tile.dart';
import '../../core/app_router.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MatchesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('مباريات اليوم'),
        actions: [
          IconButton(
            onPressed: () => AppRouterDelegate.of(context).go(AppRoute.rooms),
            icon: const Icon(Icons.mic),
            tooltip: 'غرف التعليق',
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: provider.loadLiveMatches,
        child: provider.loading
            ? const Center(child: CircularProgressIndicator())
            : provider.error != null
            ? ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('حدث خطأ: ${provider.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: provider.retry,
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          ],
        )
            : ListView.builder(
          itemCount: provider.matches.length,
          itemBuilder: (_, i) => MatchTile(match: provider.matches[i],
            showTime: true,
            showLeague: true,),
        ),
      ),
    );
  }
}
