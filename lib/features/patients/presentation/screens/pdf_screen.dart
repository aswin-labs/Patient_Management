import 'package:flutter/material.dart';
import 'package:patients_management/core/utils/responsive.dart';
import 'package:patients_management/features/patients/data/models/patient_model.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfScreen extends StatefulWidget {
  final PatientModel patient;
  const PdfScreen({super.key, required this.patient
 });

  @override
  State<PdfScreen> createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {
  void generatePdf(BuildContext context) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(height: Responsive.height * 10),
              // Header with logo and company details
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    height: 80,
                    width: 80,
                    child:
                        pw.PdfLogo(), // Replace with pw.MemoryImage for your asset
                  ),
                  pw.Spacer(),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        widget.patient.name??"",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        'Cheepunkal P.O, Kumarakom, Kottayam, Kerala - 686563',
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(color: PdfColors.grey),
                      ),
                      pw.Text(
                        'e-mail: unknown@gmail.com',
                        style: pw.TextStyle(color: PdfColors.grey),
                      ),
                      pw.Text(
                        'Mob: ${widget.patient.phone??""}',
                        style: pw.TextStyle(color: PdfColors.grey),
                      ),
                      pw.Text(
                        'GST No: 32AABCU9603R1ZW',
                        style: pw.TextStyle(
                          color: PdfColors.grey700,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 20),
              pw.Text(
                'Patient Details',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.green,
                ),
              ),
              pw.SizedBox(height: 10),

              // Patient details row
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        children: [
                          pw.Text(
                            'Name',
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text('Salih T'),
                        ],
                      ),
                      pw.Row(
                        children: [
                          pw.Text(
                            'Address',
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text(widget.patient.address??""),
                        ],
                      ),
                      pw.Row(
                        children: [
                          pw.Text(
                            'WhatsApp Number',
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text('+91 987654321'),
                        ],
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Row(
                        children: [
                          pw.Text(
                            'Booked On',
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text(
                            '31/01/2024 | 12:12pm',
                            style: pw.TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      pw.Row(
                        children: [
                          pw.Text(
                            'Treatment Date',
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text(
                            '21/02/2024',
                            style: pw.TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      pw.Row(
                        children: [
                          pw.Text(
                            'Treatment Time',
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Text(
                            '11:00 am',
                            style: pw.TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              pw.Divider(thickness: 1),
              // Treatment headers
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Treatment',
                    style: pw.TextStyle(color: PdfColors.green),
                  ),
                  pw.Text('Price', style: pw.TextStyle(color: PdfColors.green)),
                  pw.Text('Male', style: pw.TextStyle(color: PdfColors.green)),
                  pw.Text(
                    'Female',
                    style: pw.TextStyle(color: PdfColors.green),
                  ),
                  pw.Text('Total', style: pw.TextStyle(color: PdfColors.green)),
                ],
              ),
              // Treatment rows
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Panchakarma'),
                  pw.Text('₹230'),
                  pw.Text('4'),
                  pw.Text('4'),
                  pw.Text('₹2,540'),
                ],
              ),

              pw.Divider(thickness: 1),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [pw.Text('Total Amount  '), pw.Text('₹7,620')],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [pw.Text('Discount  '), pw.Text('₹500')],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [pw.Text('Advance  '), pw.Text('₹1,200')],
              ),
              pw.Divider(thickness: 1),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [pw.Text('Balance  '), pw.Text('₹5,920')],
              ),

              pw.SizedBox(height: 20),
              // Thank you note aligned left
              pw.Align(
                alignment: pw.Alignment.centerLeft,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Thank you for choosing us',
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.green,
                      ),
                    ),
                    pw.Text(
                      'Your well-being is our commitment, and we\'re honored ',
                      style: pw.TextStyle(color: PdfColors.grey),
                    ),
                    pw.Text(
                      'you\'ve entrusted us with your health journey.',
                      style: pw.TextStyle(color: PdfColors.grey),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Image.asset('assets/logo.png', height: 40)),
                  Spacer(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'KUMARAKOM',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Cheepunkal P.O',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(height: 2, width: double.infinity, color: Colors.grey),

              SizedBox(height: 20),
              Text(
                'Patient Details',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Name: ',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('Salih'),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Address:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 20),
                          Text('Nadakkave, Kozhikode'),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'WhatsApp Number:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 20),
                          Text('+91 987654321'),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              Divider(thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Treatment', style: TextStyle(color: Colors.green)),
                  Text('Price', style: TextStyle(color: Colors.green)),
                  Text('Male', style: TextStyle(color: Colors.green)),
                  Text('Female', style: TextStyle(color: Colors.green)),
                  Text('Total', style: TextStyle(color: Colors.green)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Panchakarma'),
                  Text('₹230'),
                  Text('4'),
                  Text('4'),
                  Text('₹2,540'),
                ],
              ),

              Divider(thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text('Total Amount'), Text('₹7,620')],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text('Discount'), Text('₹500')],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text('Advance'), Text('₹1,200')],
              ),
              Divider(thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text('Balance'), Text('₹5,920')],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          generatePdf(context);
        },
        child: Icon(Icons.download),
      ),
    );
  }
}
