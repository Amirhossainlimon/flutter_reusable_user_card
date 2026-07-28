import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Application Starts here
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Card Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      home: const HomeScreen(),
    );
  }
}


class UserModel {
  UserModel({
    required this.name,
    required this.role,
  });

  final String name;
  final String role;
}


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.lightGreenAccent,
        elevation: 4.0,
      ),
      body: const ListViewWithDynamicDataExample(),
    );
  }
}


class ListViewWithDynamicDataExample extends StatelessWidget {
  const ListViewWithDynamicDataExample({super.key});

  @override
  Widget build(BuildContext context) {

    final List<UserModel> users = [
      UserModel(
        name: 'John Doe',
        role: 'Admin',
      ),
      UserModel(
        name: 'Jane Smith',
        role: 'User',
      ),
      UserModel(
        name: 'Alice Johnson',
        role: 'Moderator',
      ),
      UserModel(
        name: 'Bob Brown',
        role: 'User',
      ),
      UserModel(
        name: 'Charlie Davis',
        role: 'Admin',
      ),
      UserModel(
        name: 'Eve Wilson',
        role: 'User',
      ),
    ];


    return ListView.separated(
      padding: const EdgeInsets.all(16.0),
      itemCount: users.length,

      itemBuilder: (context, index) {

        return UserCard.withValue(
          name: users[index].name,
          role: users[index].role,
        );

      },

      separatorBuilder: (context, index) {

        return const SizedBox(
          height: 16,
        );

      },
    );
  }
}



class GridViewBuilderExample extends StatelessWidget {

  const GridViewBuilderExample({super.key});


  @override
  Widget build(BuildContext context) {

    return GridView.builder(

      padding: const EdgeInsets.all(16.0),

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 2,

        childAspectRatio: 1.0,

        mainAxisSpacing: 16.0,

        crossAxisSpacing: 16.0,

      ),

      itemCount: 10,

      itemBuilder: (context, index) {

        return const UserCard.card();

      },

    );
  }
}




class GridViewExample extends StatelessWidget {

  const GridViewExample({super.key});


  @override
  Widget build(BuildContext context) {

    return GridView(

      padding: const EdgeInsets.all(16.0),

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 2,

        childAspectRatio: 1.0,

        mainAxisSpacing: 16.0,

        crossAxisSpacing: 16.0,

      ),


      children: const [

        UserCard.card(),
        UserCard.card(),
        UserCard.card(),
        UserCard.card(),
        UserCard.card(),
        UserCard.card(),

      ],

    );
  }
}





class ListViewBuilderExample extends StatelessWidget {

  const ListViewBuilderExample({super.key});


  @override
  Widget build(BuildContext context) {


    return ListView.builder(

      padding: const EdgeInsets.all(16.0),

      itemCount: 10,


      itemBuilder: (context, index) {

        return const UserCard();

      },

    );
  }
}






class ListViewExample extends StatelessWidget {

  const ListViewExample({super.key});


  @override
  Widget build(BuildContext context) {


    return ListView(

      padding: const EdgeInsets.all(16.0),

      children: const [

        UserCard(),
        UserCard(),
        UserCard(),
        UserCard(),
        UserCard(),
        UserCard(),

      ],

    );
  }
}





class SingleChildScrollViewExample extends StatelessWidget {

  const SingleChildScrollViewExample({super.key});


  @override
  Widget build(BuildContext context) {


    return SingleChildScrollView(

      child: Padding(

        padding: const EdgeInsets.all(16.0),

        child: Column(

          children: const [

            UserCard(),
            UserCard(),
            UserCard(),
            UserCard(),

          ],

        ),

      ),

    );
  }
}







class UserCard extends StatelessWidget {

  const UserCard({
    super.key,
  })  : isCard = false,
        name = null,
        role = null;


  const UserCard.card({
    super.key,
  })  : isCard = true,
        name = null,
        role = null;



  const UserCard.withValue({
    super.key,
    required this.name,
    required this.role,
  }) : isCard = false;



  final bool isCard;

  final String? name;

  final String? role;



  @override
  Widget build(BuildContext context) {


    final Size size = MediaQuery.sizeOf(context);


    final double width =
    isCard ? size.width * 0.40 : double.infinity;



    return Container(

      width: width,


      color: Colors.blue,


      padding: const EdgeInsets.all(16),



      child: Flex(

        direction: isCard
            ? Axis.vertical
            : Axis.horizontal,


        crossAxisAlignment:
        CrossAxisAlignment.center,


        children: [


          CircleAvatar(

            radius: 30,


            backgroundImage: NetworkImage(

              'https://images.unsplash.com/photo-1682685794700-1f3c7e5b8d4e?q=80&w=1740&auto=format&fit=crop',

            ),

          ),



          isCard

              ? const SizedBox(
            height: 16,
          )

              : const SizedBox(
            width: 16,
          ),



          Column(

            crossAxisAlignment: isCard

                ? CrossAxisAlignment.center

                : CrossAxisAlignment.start,


            children: [


              Text(

                name ?? 'John Doe',


                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 18,

                  fontWeight: FontWeight.bold,

                ),

              ),



              Text(

                role ?? 'Admin',


                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 14,

                ),

              ),


            ],

          ),


        ],

      ),

    );
  }
}