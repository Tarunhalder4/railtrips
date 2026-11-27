import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/network/pg_master_api.dart';
import '../../core/widgets/utils/common_text_widget.dart';

class PaymentWebViewScreen extends StatefulWidget {
  final String paymentUrl;
  final String orderId;
  final String agentId;
  final String pgCode;


  const PaymentWebViewScreen({
    Key? key,
    required this.paymentUrl,
    required this.orderId,
    required this.agentId,
    required this.pgCode,
  }) : super(key: key);

  @override
  State<PaymentWebViewScreen> createState() => _PaymentWebViewScreenState();
}

class _PaymentWebViewScreenState extends State<PaymentWebViewScreen> {
  late final WebViewController _webViewController;
  final RxBool _isLoading = true.obs;
  Timer? _statusPollingTimer;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
    // Start checking order status after a delay
    _startStatusPolling();
  }

  void _initializeWebView() {
    try {
      _webViewController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (String url) {
              print("tarun page started: $url");
              if (mounted) {
                  _isLoading.value = true;
              }
            },

            onNavigationRequest: (NavigationRequest request) async {
              print("tarun page on Navigation Request");

              final uri = Uri.parse(request.url);

              if (uri.scheme == 'upi') {
                await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication,
                );

                return NavigationDecision.prevent;
              }

              return NavigationDecision.navigate;
            },

            onPageFinished: (String url) {
              print("tarun page finished: $url");

              if(url == "https://go2trip.in/" || url == "https://agents.tripelco.com/"){
                // Close the WebView screen when return URL is reached
                if (mounted) {
                  Navigator.of(context).pop();
                }
                _isLoading.value = false;
                return;
              }

              if (mounted) {
                  _isLoading.value = false;
              }
              // Check if URL contains success/failure indicators
              _checkUrlForPaymentStatus(url);
            },
            onWebResourceError: (WebResourceError error) {
              print("tarun webview error: ${error.description}");
              if (mounted) {
                  _isLoading.value = false;
                Get.snackbar(
                  'Error',
                  'Failed to load payment page: ${error.description}',
                  backgroundColor: Colors.red.shade600,
                  colorText: Colors.white,
                  snackPosition: SnackPosition.TOP,
                );
              }
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.paymentUrl));
      print("tarun WebView initialized successfully");
    } catch (e) {
      print("tarun WebView initialization error: $e");
      if (mounted) {
        Get.snackbar(
          'Error',
          'Failed to initialize WebView: ${e.toString()}',
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      }
    }
  }

  void _checkUrlForPaymentStatus(String url) {
    // Check if URL contains success or failure indicators
    if (url.contains('success') || url.contains('payment-success') || 
        url.contains('payment_success')) {
      // Payment might be successful, check status
      _checkOrderStatus();
    } else if (url.contains('failure') || url.contains('payment-failed') || 
               url.contains('payment_failed') || url.contains('cancel')) {
      // Payment might have failed, check status
      _checkOrderStatus();
    }
  }

  void _startStatusPolling() {
    // Start polling after 5 seconds to allow payment to process
    Future.delayed(Duration(seconds: 5), () {
      _checkOrderStatus();
    });
  }

  Future<void> _checkOrderStatus() async {
    try {
      final statusResponse = await PgMasterApi.getOrderStatus(
        agentId: widget.agentId,
        orderId: widget.orderId,
        pgCode: widget.pgCode,
      );

      if (statusResponse.status == "1" && statusResponse.payment != null) {
        final paymentStatus = statusResponse.payment!.status.toLowerCase();

        if (paymentStatus == "success" || paymentStatus == "failed") {
          // Stop polling and get payment details
          _statusPollingTimer?.cancel();
          _statusPollingTimer = null;

          // Get payment details and show dialog
          _getAndShowPaymentDetails();
        } else if (paymentStatus == "pending") {
          // Continue polling after 3 seconds
          _statusPollingTimer?.cancel();
          _statusPollingTimer = Timer(Duration(seconds: 3), () {
            _checkOrderStatus();
          });
        }
      }
    } catch (e) {
      // Continue polling even if there's an error
      _statusPollingTimer?.cancel();
      _statusPollingTimer = Timer(Duration(seconds: 5), () {
        _checkOrderStatus();
      });
    }
  }

  Future<void> _getAndShowPaymentDetails() async {
    try {
      final paymentDetails = await PgMasterApi.getPaymentDetails(
        agentId: widget.agentId,
        orderId: widget.orderId,
        pgCode: widget.pgCode,
      );

      // Show payment details in dialog
      _showPaymentDetailsDialog(paymentDetails);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to get payment details: ${e.toString()}',
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3),
      );
    }
  }

  void _showPaymentDetailsDialog(Map<String, dynamic> paymentDetails) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          padding: EdgeInsets.all(20),
          constraints: BoxConstraints(
            maxWidth: 500,
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        Get.back(); // Close dialog
                        Get.back(); // Close WebView screen
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Payment Details
                _buildDetailRow('Order ID', paymentDetails['id']?.toString() ?? paymentDetails['orderId']?.toString() ?? 'N/A'),
                _buildDetailRow('Agent ID', paymentDetails['AgentId']?.toString() ?? 'N/A'),
                _buildDetailRow('Mobile', paymentDetails['mobile']?.toString() ?? 'N/A'),
                _buildDetailRow('Amount', paymentDetails['Amount']?.toString() ?? 'N/A'),
                _buildDetailRow('Surcharge', paymentDetails['surcharge']?.toString() ?? '0'),
                _buildDetailRow('Status', paymentDetails['TransStatus']?.toString() ?? paymentDetails['status']?.toString() ?? 'N/A'),
                _buildDetailRow('Payment ID', paymentDetails['payment_id']?.toString() ?? 'N/A'),
                _buildDetailRow('RRN', paymentDetails['rrn']?.toString() ?? 'N/A'),
                _buildDetailRow('Bank', paymentDetails['bank']?.toString() ?? 'N/A'),
                _buildDetailRow('Request Time', paymentDetails['request_time']?.toString() ?? 'N/A'),
                _buildDetailRow('Response Time', paymentDetails['response_time']?.toString() ?? 'N/A'),
                _buildDetailRow('Remark', paymentDetails['remark']?.toString() ?? 'N/A'),

                SizedBox(height: 20),

                // Close Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back(); // Close dialog
                      Get.back(); // Close WebView screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade900,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _statusPollingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CommonTextWidget.PoppinsBold(
          text: 'Payment Gateway',
          color: Colors.white,
          fontSize: 18,
        ),
        backgroundColor: Colors.blue.shade900,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body:  SafeArea(
        child: Stack(
          children: [
            WebViewWidget(controller: _webViewController),

            Obx(() {
              return _isLoading.value
                  ? Container(
                color: Colors.white,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.blue.shade900,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading payment page...',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              )
                  : SizedBox.shrink();
            })

          ],
        ),
      ),
    );
  }
}

