import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/errors/app_failure.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/usecases/get_featured_article.dart';

abstract class FeaturedNewsState extends Equatable {
  const FeaturedNewsState();

  @override
  List<Object?> get props => [];
}

class FeaturedNewsInitial extends FeaturedNewsState {
  const FeaturedNewsInitial();
}

class FeaturedNewsLoading extends FeaturedNewsState {
  const FeaturedNewsLoading();
}

class FeaturedNewsLoaded extends FeaturedNewsState {
  final Article article;

  const FeaturedNewsLoaded(this.article);

  @override
  List<Object?> get props => [article.url, article.title];
}

class FeaturedNewsEmpty extends FeaturedNewsState {
  const FeaturedNewsEmpty();
}

class FeaturedNewsError extends FeaturedNewsState {
  final String message;

  const FeaturedNewsError(this.message);

  @override
  List<Object?> get props => [message];
}

class FeaturedNewsCubit extends Cubit<FeaturedNewsState> {
  final GetFeaturedArticleUseCase _getFeaturedArticle;

  FeaturedNewsCubit(this._getFeaturedArticle)
      : super(const FeaturedNewsInitial());

  Future<void> loadFeatured({String category = 'technology'}) async {
    emit(const FeaturedNewsLoading());
    try {
      final Article? article = await _getFeaturedArticle(category: category);
      if (isClosed) return;
      if (article == null) {
        emit(const FeaturedNewsEmpty());
      } else {
        emit(FeaturedNewsLoaded(article));
      }
    } on AppFailure catch (e) {
      if (isClosed) return;
      emit(FeaturedNewsError(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const FeaturedNewsError('Failed to load featured briefing.'));
    }
  }
}
