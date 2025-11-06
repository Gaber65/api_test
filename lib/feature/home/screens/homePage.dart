import 'package:api_test/feature/home/controller/home_cubit.dart';
import 'package:api_test/feature/home/controller/home_state.dart';
import 'package:api_test/feature/home/screens/home_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/product_model.dart';

class HomePageScreen extends StatelessWidget {
  HomePageScreen({super.key});

  List<Product> products = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getDate(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is GetHomeSuccess) {
            products.addAll(state.model.data);
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: ListView.builder(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return HomeDetails(
                            id: products[index].id,
                            list: products,
                          );
                        },
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Image.network(
                        products[index].image,
                        height: 111,
                        width: double.infinity,
                      ),
                      Text(products[index].name),
                    ],
                  ),
                );
              },
              itemCount: products.length,
            ),
          );
        },
      ),
    );
  }
}
