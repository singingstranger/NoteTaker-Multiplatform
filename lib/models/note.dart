class Note { 
  int? id; 
  String text; 
  int createdDateTime;

  Note({
    this.id, 
    required this.text, 
    required this.createdDateTime
    }); 
                                        
  Map<String, dynamic> toMap() => {
    'id': id, 
    'text': text,
    'createdDateTime': createdDateTime
    }; 
                                        
  factory Note.fromMap(Map<String, dynamic> map) => 
      Note(id: map['id'], text: map['text'], createdDateTime: map['createdDateTime']);
} 

//in dart, classes model data
//? means it can be null
//content of the note, I guess in dart it's String, unlike C# with lowercase string
//constructor, required means text must be provided, id can be provided
//example: Note myNote = Note(text: 'buy milk');
//map = key value pair!
//sqlite in flutter uses Map<String, dynamic> for database rows
//example: {'id': 1, 'text': 'buy milk'}
//factory constructor = create an object (here, a Note object) from a map
