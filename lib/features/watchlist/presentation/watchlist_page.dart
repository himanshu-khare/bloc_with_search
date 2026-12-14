import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_test/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:flutter_bloc_test/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:flutter_bloc_test/features/watchlist/presentation/bloc/watchlist_state.dart';

class ShowWatchListPage extends StatefulWidget {
  const ShowWatchListPage({super.key});

  @override
  State<ShowWatchListPage> createState() => _ShowWatchListPageState();
}

class _ShowWatchListPageState extends State<ShowWatchListPage> {


  @override
  initState() {
    super.initState();
    context.read<WatchListBloc>().add(GetWatchlistEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist')),
      body: BlocBuilder<WatchListBloc, WatchlistState>(
        builder: (context, state) {
          if (state is WatchlistInitial) {
            return const Center(child: Text('Initial State'));
          }
          if (state is WatchListLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is WatchListLoaded) {
            return Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Search',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    context.read<WatchListBloc>().add(SearchWatchlistEvent(query: value));
                  },
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.watchlist.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(state.watchlist[index].toString()),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          if (state is WatchListError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Unexpected state'));
        },
      ),
    );
  }
}
