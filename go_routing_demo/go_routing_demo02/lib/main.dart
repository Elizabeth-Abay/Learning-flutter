import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title : const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () =>  context.go('/product/42?filter=popular'),
          // means to go to this 
          // navigators the old one - push and pop
          // go_router means move to that path
          child: const Text('Go to Details')
          ),
      ),

    );
    
  }
}


// context object
// it tells flutter where a widget sits and know who its parents are



class DetailsScreen extends StatelessWidget{
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  const Text('Details')),
      body : const Center(child: Text('This is the details screen!'),)
    );
  }
}



class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // MaterialApp.router - I have a router for navigation purposes
      title: 'go_router Lesson 1',
      routerConfig : _router,
      // this is the routes configuration
      debugShowCheckedModeBanner: false,

    );
    
  }
}


void main() => runApp(const MyApp());

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder:  (context , state ) => const HomeScreen()
      ),
    GoRoute(
      path: '/product/:id',
      builder: (context , state) {
        final id = state.pathParameters['id']! ;
        final filter = state.uri.queryParameters['filter'] ?? 'all';
        // it sets up the default value to be all
        // state.uri - wld classify the uri into parts
        // queryParameters - means ? 
        // path parameters - means /path/:id
        // u need uri to access queryParameters


        return ProductDetailScreen(
          id : id ,
          filter : filter
        );

      }
    )
  ]
);

// the MaterialApp.router( routerConfig : _router )
// _router obj is made from GoRouter( router : GoRoute( path , builder))
// buidler - ( context , state ) => return an instance of the screen 
// context - means where the app is in widget tree
// state - GoRouterState object ie the metadata abt the route 
// may hold some data abt the state




class ProductDetailScreen extends StatelessWidget{
  final String id;
  final String filter;
  
  const ProductDetailScreen({
    super.key,
    required this.id,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title : Text('Product $id'),
      ),
      body: Center(
        child: Text('Showing Product $id \nFilter : $filter'),
      ),
    );
    
  }
}

