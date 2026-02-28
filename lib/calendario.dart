import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class CalendarioNotasPage extends StatefulWidget {
  const CalendarioNotasPage({super.key});

  @override
  State<CalendarioNotasPage> createState() => _CalendarioNotasPageState();
}

class _CalendarioNotasPageState extends State<CalendarioNotasPage> {

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Calendario", style: TextStyle(color: Colors.purpleAccent)),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TableCalendar(
              locale: 'es_ES',
              firstDay: DateTime.utc(2000),
              lastDay: DateTime.utc(2100),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarStyle: const CalendarStyle(
                weekendTextStyle: TextStyle(color: Colors.white),
                defaultTextStyle: TextStyle(color: Colors.white),

                todayDecoration: BoxDecoration(
                  color: Colors.purpleAccent,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.deepPurple,
                  shape: BoxShape.circle,
                ),
              ),

              headerStyle: const HeaderStyle(

                titleCentered: true,
                formatButtonVisible: false,
                titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.white),
                rightChevronIcon: Icon(Icons.chevron_right, color: Colors.white),
              ),

              calendarBuilders: CalendarBuilders(
                
                dowBuilder: (context, day) {
                  final text = DateFormat.E('es_ES').format(day);
                  return Center(
                    child: Text(
                      text.toUpperCase(),
                      style: const TextStyle(color: Colors.purpleAccent),
                    ),
                  );
                },
              ),
              
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
