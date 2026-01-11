import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/matches.dart';
import 'package:flutter_application_1/repositories/match_repository.dart';

class MatchesFormWidget extends StatefulWidget {
  final Matches? match;
  const MatchesFormWidget({super.key, this.match});

  @override
  State<MatchesFormWidget> createState() => _MatchesFormWidgetState();
}

class _MatchesFormWidgetState extends State<MatchesFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _matchNameController;
  late TextEditingController _dateController;
  late TextEditingController _winnerController;
  late TextEditingController _p1Controller;
  late TextEditingController _p2Controller;
  late TextEditingController _p3Controller;
  late TextEditingController _p4Controller;


@override
void initState() {
  super.initState();

  _matchNameController =
      TextEditingController(text: widget.match?.matchName ?? '');
  _dateController =
      TextEditingController(text: widget.match?.date ?? '');
  _winnerController =
      TextEditingController(text: widget.match?.winner ?? '');

  _p1Controller =
      TextEditingController(text: widget.match?.player1Score.toString() ?? '');
  _p2Controller =
      TextEditingController(text: widget.match?.player2Score.toString() ?? '');
  _p3Controller =
      TextEditingController(text: widget.match?.player3Score?.toString() ?? '');
  _p4Controller =
      TextEditingController(text: widget.match?.player4Score?.toString() ?? '');
}


  void _save() async{
    if(_formKey.currentState!.validate()) {   
      _formKey.currentState!.save();
      final matches = Matches(
        id: widget.match?.id, 
        matchName: _matchNameController.text,
        date: _dateController.text,
        winner: _winnerController.text,
        player1Score: int.tryParse(_p1Controller.text) ?? 0,
        player2Score: int.tryParse(_p2Controller.text) ?? 0,
        player3Score: int.tryParse(_p3Controller.text),
        player4Score: int.tryParse(_p4Controller.text),
        
      );
      if (widget.match == null) {
        await MatchRepository.insertMatch(matches);
      } else {
        await MatchRepository.updateMatch(matches);
      }

      Navigator.of(context).pop(true);
    }
  }


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _matchNameController,          
                decoration: const InputDecoration(
                  labelText: 'Match Name',                
                ),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null, 
              ),
             TextFormField(
                controller: _dateController,
                decoration: const InputDecoration(labelText: 'Date'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _winnerController,
                decoration: const InputDecoration(labelText: 'Winner'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
                TextFormField(
                  controller: _p1Controller,
                  decoration: const InputDecoration(labelText: 'Player 1 Score'),
                  keyboardType: TextInputType.number,
                ),

             TextFormField(
              controller: _p2Controller,
              decoration: const InputDecoration(labelText: 'Player 2 Score'),
              keyboardType: TextInputType.number,
            ),

          TextFormField(
              controller: _p3Controller,
              decoration: const InputDecoration(labelText: 'Player 3 Score'),
              keyboardType: TextInputType.number,
            ),

              TextFormField(
              controller: _p4Controller,
              decoration: const InputDecoration(labelText: 'Player 4 Score'),
              keyboardType: TextInputType.number,
            ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}