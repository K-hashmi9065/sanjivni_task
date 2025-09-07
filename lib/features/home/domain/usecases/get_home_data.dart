import 'package:equatable/equatable.dart';
import '../entities/home_data.dart';
import '../repositories/home_repository.dart';

class GetHomeData implements UseCase<HomeData, NoParams> {
  final HomeRepository repository;

  GetHomeData(this.repository);

  @override
  Future<HomeData> call(NoParams params) async {
    return await repository.getHomeData();
  }
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}

abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}
