import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/Material.dart';
import 'package:livescoreapp/model/football_match.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List<FootballMatch> footbalMatchList = [];

  // bool _getFootballMatchesProgress = false;

  // @override
  // void initestate() {
  //   super.initState();
  //   _getFootbalMaches();
  // }

  // Future<void> _getFootbalMaches() async {
  //   _getFootballMatchesProgress = true;
  //   setState(() {});

  //   QuerySnapshot<Map<String, dynamic>> querySnapshot = await FirebaseFirestore
  //       .instance
  //       .collection('football')
  //       .get();

  //   for (DocumentSnapshot doc in querySnapshot.docs) {
  //     footbalMatchList.add(
  //       FootballMatch.fromJson(doc.id, doc.data() as Map<String, dynamic>),
  //     );
  //   }

  //   _getFootballMatchesProgress = false;
  //   setState(() {});
  // }

  @override
  void initState() {
    super.initState();
    //FirebaseCrashlytics.instance.log('Opened home screen');
    FirebaseAnalytics.instance.setUserId(
      id: FirebaseAuth.instance.currentUser?.uid,
    );

    //FirebaseAnalytics.instance.logEvent(name: "Home Screen");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(onPressed: _logOutButton, icon: Icon(Icons.logout)),
        ],
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('football').snapshots(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == .waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (asyncSnapshot.hasError) {
            return Center(child: Text(asyncSnapshot.error.toString()));
          }
          List<FootballMatch> footballMatchList = [];

          for (DocumentSnapshot doc in asyncSnapshot.data!.docs) {
            footballMatchList.add(
              FootballMatch.fromJson(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            );
          }

          return ListView.separated(
            itemCount: footballMatchList.length,
            itemBuilder: (context, index) {
              final FootballMatch match = footballMatchList[index];
              return Dismissible(
                key: Key(match.id),
                onDismissed: (_) {
                  _onDismissed(match.id);
                },
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 8,
                    backgroundColor: match.isRunning
                        ? Colors.green
                        : Colors.grey,
                  ),
                  title: Text('${match.team1Name} vs ${match.team2Name}'),
                  subtitle: Text('Winner Team : ${match.winnerTeam}'),
                  trailing: Text(
                    '${match.team1Score} - ${match.team2Score}',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(height: 8),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewMatch,
        child: Icon(Icons.add),
      ),
    );
  }

  void _onTapAddNewMatch() {
    FootballMatch footballMatch = FootballMatch(
      id: 'morvseng',
      team1Name: 'Iran',
      team2Name: 'England',
      team1Score: 1,
      team2Score: 4,
      isRunning: true,
      winnerTeam: 'England',
    );

    // add
    // FirebaseFirestore.instance
    //     .collection('football')
    //     .doc(footballMatch.id)
    //     .set(footballMatch.toJson());

    // FirebaseFirestore.instance
    //     .collection('football')
    //     .add(footballMatch.toJson());

    // update
    FirebaseFirestore.instance
        .collection('football')
        .doc(footballMatch.id)
        .update(footballMatch.toJson());
  }

  Future<void> _logOutButton() async {
    FirebaseCrashlytics.instance.log('on tapped log out button');
    throw Exception('My custom exception');
    await FirebaseAuth.instance.signOut();
  }

  void _onDismissed(String docId) {
    FirebaseAnalytics.instance.logEvent(name: 'Deleted match!');
    FirebaseFirestore.instance.collection('football').doc(docId).delete();
  }
}
