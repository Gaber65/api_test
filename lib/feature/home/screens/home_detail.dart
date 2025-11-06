import 'package:api_test/feature/home/controller/home_cubit.dart';
import 'package:api_test/feature/home/controller/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/product_detail.dart';
import '../models/product_model.dart';

class HomeDetails extends StatelessWidget {
  HomeDetails({
    super.key,
    required this.id,
    required this.list,
  });

  int id;
  List<Product> list;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getDateDetail(id: id),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            body: (state is GetHomeDetailsSuccess)
                ? Column(
                    children: [
                      Image.network(
                        state.model.image,
                        height: 80,
                        width: double.infinity,
                      ),
                      Text(state.model.description),
                    ],
                  )
                : const CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
