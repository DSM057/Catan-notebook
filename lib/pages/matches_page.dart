import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/matches.dart';
import 'package:flutter_application_1/repositories/match_repository.dart';
import 'package:flutter_application_1/widgets/matches_form_widget.dart';


class MatchesPage extends StatefulWidget {
  const MatchesPage({super.key});

  @override
  State<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends State<MatchesPage> {

  List<Matches> _matches = [];

  Future<void> loadMatches() async {
    final matches = await MatchRepository.getAllMatches();
    setState(() {
      _matches = matches;
    });
  }


  @override 
  void initState() {
    super.initState();
    loadMatches();
  }

  Future<void> _showMatchesForm(Matches? match) async {
  final title = match == null ? 'Add New Match' : 'Edit Match';
  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title),
        content: MatchesFormWidget(match: match),
      );
    },
  );

  if (result == true) {
    loadMatches(); 
  }
}

  Future<void> _deleteMatch(int id) async {
    await MatchRepository.deleteMatch(id);
    loadMatches();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
  children: [
  
    Positioned.fill(
  child: Image.asset(
    'assets/background/bcg.gif', 
    fit: BoxFit.cover,       
  ),
),

   
        Positioned.fill(
        child: Container(
        padding: const EdgeInsets.all(16),
      
child: Column(
  children: [

    
    Container(
      margin: const EdgeInsets.only(top: 40, bottom: 0),
      child: Image.asset(
        'assets/background/catan_logo.png',
        height: 110,
        fit: BoxFit.contain,
      ),
    ),

    
    Flexible(
      child: ListView.builder(
        padding: EdgeInsets.only(top: 18),
        itemCount: _matches.length,
        itemBuilder: (context, index) {
              final match = _matches[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12), 
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(12), 
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
                child: ListTile(
                  title: Text(match.matchName),
                  subtitle: Text('Date: ${match.date} - Winner: ${match.winner}'),
                  onTap: () {
                    _showMatchesForm(match);
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete , color: Colors.red),
                    onPressed: (){
                      _deleteMatch(match.id!);
                    }
                    
                    )
                          
                ),
              );
            },
          ),
    ),
  ],
),
        ),
      ),
  ],
  ),
  
        
      floatingActionButton: FloatingActionButton(
       onPressed: () => _showMatchesForm(null),
       child: const Icon(Icons.add),
    ),
    );
  }
}