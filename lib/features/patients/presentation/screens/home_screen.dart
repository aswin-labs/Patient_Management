import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:patients_management/core/routes/route_constants.dart';
import 'package:patients_management/core/shared_widgets/common_button.dart';
import 'package:patients_management/core/utils/extensions.dart';
import 'package:patients_management/core/utils/responsive.dart';
import 'package:patients_management/features/patients/presentation/provider/patients_provider.dart';
import 'package:patients_management/features/patients/presentation/widgets/booked_details_container.dart';
import 'package:patients_management/features/patients/presentation/widgets/common_searchbar.dart';
import 'package:patients_management/features/patients/presentation/widgets/patient_container.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  late PatientsProvider patientsProvider;

  @override
  void initState() {
    super.initState();
    patientsProvider = context.read<PatientsProvider>();
    patientsProvider.fetchAllPatients();
  }

  Future<void> _onRefresh() async {
    await patientsProvider.fetchAllPatients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: const Color(0xFF006837),
        onRefresh: _onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: Responsive.height * 6),
                  Padding(
                    padding: context.paddingHorizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: const [Icon(CupertinoIcons.bell)],
                    ),
                  ),
                  SizedBox(height: Responsive.height * 4),

                  Padding(
                    padding: context.paddingHorizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonSearchbar(
                          controller: searchController,
                          hintText: "Search",
                        ),
                        SizedBox(
                          height: Responsive.height * 5,
                          width: Responsive.width * 24,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF006837),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Search",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Responsive.height * 3),

                  Padding(
                    padding: context.paddingHorizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Sort by:"),
                        Container(
                          height: Responsive.height * 5,
                          width: Responsive.width * 38,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 4),
                                  child: Text("Date"),
                                ),
                                Icon(Icons.keyboard_arrow_down),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Responsive.height * 3),
                  Container(
                    width: double.infinity,
                    height: 2,
                    color: Colors.grey,
                  ),
                  SizedBox(height: Responsive.height * 3),

                  // Patients list
                  Consumer<PatientsProvider>(
                    builder: (context, provider, _) {
                      if (provider.isLoading) {
                        return const Center(child: CircularProgressIndicator(color: Color(0xFF006837),));
                      }

                      if (provider.patients.isEmpty) {
                        return const Center(
                          child: Text(
                            "No patients available",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        );
                      }

                      final limitedPatients =
                          provider.patients.take(2).toList();

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: limitedPatients.length,
                        itemBuilder: (context, index) {
                          final patient = limitedPatients[index];
                          return Padding(
                            padding: const EdgeInsets.all(16),
                            child: PatientContainer(
                              index: patient.id ?? 0,
                              name: patient.name ?? "",
                              package:
                                  patient.patientdetailsSet?[0].treatmentName ??
                                  "",
                              date: "31/01/2024",
                              bookedBy: patient.user ?? "",
                              onViewDetails: () {},
                            ),
                          );
                        },
                      );
                    },
                  ),

                  SizedBox(height: Responsive.height * 20),
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: BookedDetailsContainer(),
                  ),
                  SizedBox(height: Responsive.height * 20),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(16),
        child: CommonButton(
          onPressed: () {
            context.pushNamed(RouteConstants.patientRegister);
          },
          widget: const Text("Register Now"),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
