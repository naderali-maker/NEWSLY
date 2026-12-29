import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/errors/app_failure.dart';
import 'package:newsly/domain/entities/news_source.dart';
import 'package:newsly/domain/usecases/get_sources.dart';

abstract class SourcesState extends Equatable {
  const SourcesState();

  @override
  List<Object?> get props => [];
}

class SourcesInitial extends SourcesState {
  const SourcesInitial();
}

class SourcesLoading extends SourcesState {
  const SourcesLoading();
}

class SourcesLoaded extends SourcesState {
  final List<NewsSource> sources;

  const SourcesLoaded(this.sources);

  @override
  List<Object?> get props => [sources];
}

class SourcesEmpty extends SourcesState {
  const SourcesEmpty();
}

class SourcesError extends SourcesState {
  final String message;

  const SourcesError(this.message);

  @override
  List<Object?> get props => [message];
}

class SourcesCubit extends Cubit<SourcesState> {
  final GetSourcesUseCase _getSources;

  SourcesCubit(this._getSources) : super(const SourcesInitial());

  Future<void> loadSources({
    required String category,
    required String language,
  }) async {
    emit(const SourcesLoading());
    try {
      final List<NewsSource> sources = await _getSources(
        category: category,
        language: language,
      );
      if (isClosed) return;
      if (sources.isEmpty) {
        emit(const SourcesEmpty());
      } else {
        emit(SourcesLoaded(sources));
      }
    } on AppFailure catch (e) {
      if (isClosed) return;
      emit(SourcesError(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const SourcesError('Failed to load sources.'));
    }
  }
}
