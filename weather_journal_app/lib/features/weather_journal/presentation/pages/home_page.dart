import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/weather_bloc.dart';
import '../widgets/journal_card.dart';
import 'add_edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();

    context.read<WeatherBloc>().add(
          FetchWeatherEvent("Addis Ababa"),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050B18),

      appBar: AppBar(
        backgroundColor: const Color(0xFF050B18),
        elevation: 0,
        titleSpacing: 20,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(
                'https://i.pravatar.cc/300',
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "SkyJournal",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Good morning 👋",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // WEATHER CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF304FFE),
                        Color(0xFF1A237E),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: const Text(
                          "CURRENT SKY",
                          style: TextStyle(
                            color: Colors.white70,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        state is WeatherLoaded
                            ? state.weather?.city ?? "Loading..."
                            : "Loading...",
                        style: TextStyle(
                          fontSize: 42,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        state is WeatherLoaded
                            ? state.weather?.description ?? ""
                            : "",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 30),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          Text(
                            state is WeatherLoaded
                                ? "${state.weather?.temperature.toStringAsFixed(0)}°C"
                                : "--°C",
                            style: TextStyle(
                              fontSize: 72,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Icon(
                            Icons.cloud_outlined,
                            size: 90,
                            color: Colors.white,
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          weatherInfo(
                            Icons.thermostat,
                            "18°C",
                            "Temp",
                          ),

                          weatherInfo(
                            Icons.water_drop,
                            "64%",
                            "Humidity",
                          ),

                          weatherInfo(
                            Icons.air,
                            "12 km/h",
                            "Wind",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                const SizedBox(height: 36),

                // TITLE
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: const [

                    Text(
                      "Recent Entries",
                      style: TextStyle(
                        fontSize: 34,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.lightBlueAccent,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // JOURNAL LIST
                if (state is WeatherLoaded)

                  ListView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: state.journals.length,
                    itemBuilder: (context, index) {

                      final journal =
                          state.journals[index];

                      return Padding(
                        padding:
                            const EdgeInsets.only(bottom: 20),
                        child: JournalCard(
                          journal: journal,

                          onDelete: () {
                            context
                                .read<WeatherBloc>()
                                .add(
                                  DeleteJournalEvent(
                                    journal.id,
                                  ),
                                );
                          },

                          onEdit: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditPage(
                                  isEdit: true,
                                  id: journal.id,
                                  city: journal.city,
                                  mood: journal.mood,
                                  note: journal.note,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),

                if (state is WeatherLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: CircularProgressIndicator(),
                    ),
                  ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurpleAccent,

        child: const Icon(
          Icons.edit,
          color: Colors.white,
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditPage(),
            ),
          );
        },
      ),
    );
  }
}

// WEATHER INFO ITEM
Widget weatherInfo(
  IconData icon,
  String value,
  String label,
) {
  return Column(
    children: [
      Icon(
        icon,
        color: Colors.white,
      ),
      const SizedBox(height: 6),
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(
        label,
        style: const TextStyle(
          color: Colors.white70,
        ),
      ),
    ],
  );
}

// MINI CARD
Widget miniCard({
  required IconData icon,
  required String title,
  required String subtitle,
  required Color color,
}) {
  return Container(
    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient: LinearGradient(
        colors: [
          color.withOpacity(0.4),
          const Color(0xFF1A1F2E),
        ],
      ),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    ),
  );
}

// NAV ITEM
Widget navItem(
  IconData icon,
  String label,
  bool active,
) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      Icon(
        icon,
        color:
            active ? Colors.lightBlueAccent : Colors.white54,
      ),

      const SizedBox(height: 4),

      Text(
        label,
        style: TextStyle(
          color: active
              ? Colors.lightBlueAccent
              : Colors.white54,
        ),
      ),
    ],
  );
}