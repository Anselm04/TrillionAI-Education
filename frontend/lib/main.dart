import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
void main()=>runApp(const EducationApp());
class EducationApp extends StatelessWidget {
 const EducationApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(title:'TrillionAI Education',theme:ThemeData(colorSchemeSeed:Colors.amber,useMaterial3:true),home:const Catalogue());
}
class Catalogue extends StatefulWidget {
 const Catalogue({super.key});
 @override State<Catalogue> createState()=>_CatalogueState();
}
class _CatalogueState extends State<Catalogue>{
 static const base=String.fromEnvironment('EDUCATION_API',defaultValue:'http://127.0.0.1:8080');
 late Future<List<dynamic>> tracks;
 @override void initState(){super.initState();tracks=load();}
 Future<List<dynamic>> load() async {
 final response=await http.get(Uri.parse('$base/v1/catalog')).timeout(const Duration(seconds:10));
 if(response.statusCode!=200)throw Exception('Catalogue unavailable');
 return (jsonDecode(response.body) as Map<String,dynamic>)['tracks'] as List<dynamic>;
 }
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('TrillionAI Education')),body:FutureBuilder<List<dynamic>>(future:tracks,builder:(context,snapshot){
 if(snapshot.hasError)return Center(child:FilledButton(onPressed:()=>setState(()=>tracks=load()),child:const Text('Retry catalogue')));
 if(!snapshot.hasData)return const Center(child:CircularProgressIndicator());
 return ListView(children:[const Padding(padding:EdgeInsets.all(16),child:Text('Professional learning catalogue — development preview')),for(final track in snapshot.data!) ListTile(title:Text(track['title'] as String),subtitle:Text((track['levels'] as List).join(' · ')))]);
 }));
}
