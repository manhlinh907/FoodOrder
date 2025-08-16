import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}
class _ProfileState extends State<Profile> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Center(
          child:Column(
            children: [
              SizedBox(height: 50,),
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/logo.jpg')
              ),
              SizedBox(height: 30,),
              Text(
                'Trần Mạnh Linh',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 50,),
              GestureDetector(
                onTap:(){},
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(
                        Icons.person,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Account',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(width: 140),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade100
                      )
                    ]
                  )
                )
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap:(){},
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(
                        Icons.settings,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Settings',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(width: 140),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade100
                      )
                    ]
                  )
                )
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap:(){},
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(
                        Icons.settings,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Settings',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(width: 140),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade100
                      )
                    ]
                  )
                )
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap:(){},
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(
                        Icons.settings,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Settings',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(width: 140),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade100
                      )
                    ]
                  )
                )
              ),
              SizedBox(height: 30,),
              GestureDetector(
                onTap: (){},
                child: Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child:Text(
                      'Log out',
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  )
                )
              )
            ]
          )
        )
      )
    );
  }
}