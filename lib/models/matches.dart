class Matches {
  int? id;
  String matchName;
  String date;
  String winner;

  int player1Score;
  int player2Score;
  int? player3Score;
  int? player4Score;
  

  Matches({
    this.id, 
    required this.matchName, 
    required this.date,
    required this.winner,
    required this.player1Score,
    required this.player2Score,
    this.player3Score,
    this.player4Score,
    
    });


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'matchName': matchName,
      'date': date,
      'winner': winner,
      'player1Score': player1Score,
      'player2Score': player2Score,
      'player3Score': player3Score,
      'player4Score': player4Score,
      
    };
  }
  factory Matches.fromMap(Map<String, dynamic> map) {
    return Matches(
      id: map['id'],
      matchName: map['matchName'],
      date: map['date'],
      winner: map['winner'],
      player1Score: map['player1Score'],
      player2Score: map['player2Score'],
      player3Score: map['player3Score'],
      player4Score: map['player4Score'],
      
    );
  }

}