import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:patients_management/core/routes/route_constants.dart';
import 'package:patients_management/core/shared_widgets/common_button.dart';
import 'package:patients_management/core/shared_widgets/common_textfield.dart';
import 'package:patients_management/core/utils/extensions.dart';
import 'package:patients_management/core/utils/responsive.dart';
import 'package:patients_management/features/patients/data/models/patient_model.dart';
import 'package:patients_management/features/patients/presentation/provider/patients_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/payment_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/treatment_provider.dart';
import 'package:patients_management/features/patients/presentation/widgets/common_dropdown.dart';
import 'package:patients_management/features/patients/presentation/widgets/payment_option_row.dart';
import 'package:patients_management/features/patients/presentation/widgets/selected_treatment_widget.dart';
import 'package:patients_management/features/patients/presentation/widgets/treatment_count_dialog.dart';
import 'package:provider/provider.dart';

class PatientRegisterScreen extends StatefulWidget {
  const PatientRegisterScreen({super.key});

  @override
  State<PatientRegisterScreen> createState() => _PatientRegisterScreenState();
}

class _PatientRegisterScreenState extends State<PatientRegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController executiveController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController totalAmountController = TextEditingController();
  final TextEditingController discountAmountController =
      TextEditingController();
  final TextEditingController advanceAmountController = TextEditingController();
  final TextEditingController balanceAmountController = TextEditingController();
  final TextEditingController dateTimeController = TextEditingController();
  final TextEditingController maleController = TextEditingController();
  final TextEditingController femaleController = TextEditingController();
  late TreatmentProvider treatmentProvider;

  @override
  void dispose() {
    nameController.dispose();
    executiveController.dispose();
    phoneController.dispose();
    addressController.dispose();
    totalAmountController.dispose();
    discountAmountController.dispose();
    advanceAmountController.dispose();
    balanceAmountController.dispose();
    dateTimeController.dispose();
    maleController.dispose();
    femaleController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    treatmentProvider = context.read<TreatmentProvider>();
    treatmentProvider.fetchTreatments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.height * 6),
                Padding(
                  padding: context.paddingHorizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back),
                      ),
                      Icon(CupertinoIcons.bell),
                    ],
                  ),
                ),
                SizedBox(height: Responsive.height * 3),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text("Register", style: context.textTheme.titleLarge),
                ),
                SizedBox(height: Responsive.height * 3),
                Container(
                  width: double.infinity,
                  height: 2,
                  color: Colors.grey,
                ),
                SizedBox(height: Responsive.height * 3),
                Padding(
                  padding: context.paddingHorizontal,
                  child: Column(
                    children: [
                      CommonTextField(
                        controller: nameController,
                        label: "Name",
                        hint: "Enter name",
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: executiveController,
                        label: "Executive",
                        hint: "Enter executive",
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Location",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      CommonDropdown(
                        dropdownKey: "location",
                        label: "Choose your location",
                        items: ["Calicut", "Kannur", "Wayanad"],
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: phoneController,
                        label: "Phone",
                        hint: "Enter phone number",
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: addressController,
                        label: "Address",
                        hint: "Enter address",
                      ),
                      SizedBox(height: 16),
                      Consumer<TreatmentProvider>(
                        builder: (context, tp, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Show added treatments as chips/cards
                              if (tp.selectedTreatments.isNotEmpty) ...[
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      tp.selectedTreatments.map((st) {
                                        return SelectedTreatmentWidget(
                                          title: st.treatmentName,
                                          maleCount: st.maleCount,
                                          femaleCount: st.femaleCount,
                                          onDeleted: () {
                                            tp.removeSelectedTreatment(
                                              st.treatmentId,
                                            );
                                          },
                                        );
                                      }).toList(),
                                ),
                                SizedBox(height: Responsive.height * 2),
                              ],

                              // Add Treatment button
                              InkWell(
                                onTap: () {
                                  showTreatmentCountDialog(context);
                                },
                                child: Container(
                                  height: Responsive.height * 5.5,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      195,
                                      247,
                                      228,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.add),
                                      Text("Add Treatment"),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: totalAmountController,
                        label: "Total Amount",
                        hint: "Enter total amount",
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: discountAmountController,
                        label: "Discount Amount",
                        hint: "Enter discount",
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: advanceAmountController,
                        label: "Advance Amount",
                        hint: "Enter advance",
                      ),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: balanceAmountController,
                        label: "Balance Amount",
                        hint: "Enter balance",
                      ),
                      SizedBox(height: 16),
                      PaymentOptionRow(),
                      SizedBox(height: 16),
                      CommonTextField(
                        controller: dateTimeController,
                        label: "Date & Time",
                        hint: "01/02/2024 - 10:24 AM",
                      ),
                      SizedBox(height: Responsive.height * 4),
                      Consumer2<TreatmentProvider, PaymentProvider>(
                        builder: (
                          context,
                          treatmentProvider,
                          paymentProvider,
                          _,
                        ) {
                          return CommonButton(
                            onPressed: () {
                              final treatments =
                                  treatmentProvider.selectedTreatmentIds;
                              final maleCount =
                                  treatmentProvider.selectedMaleCounts;
                              final femaleCount =
                                  treatmentProvider.selectedFemaleCounts;
                              final payment = paymentProvider.selectedPayment;

                              // Parse string to double safely
                              final totalAmount =
                                  double.tryParse(totalAmountController.text) ??
                                  0.0;
                              final discountAmount =
                                  double.tryParse(
                                    discountAmountController.text,
                                  ) ??
                                  0.0;
                              final advanceAmount =
                                  double.tryParse(
                                    advanceAmountController.text,
                                  ) ??
                                  0.0;
                              final balanceAmount =
                                  double.tryParse(
                                    balanceAmountController.text,
                                  ) ??
                                  0.0;

                              log(payment);

                              context.read<PatientsProvider>().registerPatient(
                                context: context,
                                name: nameController.text,
                                executive: executiveController.text,
                                payment: payment,
                                phone: phoneController.text,
                                address: addressController.text,
                                totalAmount: totalAmount,
                                discountAmount: discountAmount,
                                advanceAmount: advanceAmount,
                                balanceAmount: balanceAmount,
                                dateAndTime: dateTimeController.text,
                                treatments: treatments,
                                male: maleCount,
                                female: femaleCount,
                              );

                              context.pushNamed(
                                RouteConstants.pdfScreen,
                                extra: PatientModel(
                                  name: nameController.text,
                                  phone: phoneController.text,
                                  address: addressController.text,
                                ),
                              );
                            },
                            widget: Text("Register"),
                          );
                        },
                      ),
                      SizedBox(height: Responsive.height * 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
