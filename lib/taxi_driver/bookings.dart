import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import 'package:mobilecabpartnerr/widgets/build_vehicle_card.dart';
import '../config/drawer_menu.dart';
import '../controller/all_booking_controller.dart';
import '../controller/kyc_controller.dart';
import '../controller/subscription_controller.dart';
import '../controller/wallet_controller.dart';
import '../routes/app_pages.dart';
import '../widgets/build_booking_card.dart';
import '../widgets/my_drawer.dart';
import 'build_accept_booking_screen.dart';

class TaxiDriverBookingsScreen extends StatelessWidget {

  final menu = menuItems['taxi_owner'] ?? [];

  TaxiDriverBookingsScreen({super.key});
  // Inject bookings controller


  @override
  Widget build(BuildContext context) {
    // This ensures the dependency injection system is ready before we ask for data.
    final AllBookingsController controller = Get.find<AllBookingsController>();
    final KycController kycController = Get.find<KycController>();
    final AuthService auth = Get.find<AuthService>();
    final WalletController walletController = Get.find<WalletController>();
    final int userId = auth.userId;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Obx(() {
          final kycData = kycController.kycData.value;
          final currentKycStatus = auth.kycStatus;
          final name = (currentKycStatus.toLowerCase() == "completed")
              ? (kycData?['name'] ?? 'User')
              : 'User';

          return Text(
            'Hello $name ($userId)',
            style: GoogleFonts.lato(
              fontSize: 20,
              color: const Color(0xFFFF7F50),
              fontWeight: FontWeight.bold,
            ),
          );
        }),
        actions: [
          Obx(() {
            final balance = Get.find<WalletController>().walletBalance.value;
            return Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.deepOrange.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.account_balance_wallet, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      '₹ $balance',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),

      drawer: MyDrawer(menuItems: menu,name: kycController.kycPersonName.value),
      body: SafeArea(
        child: Column(
          children: [

            //filter bars
            _buildFilterBar(controller),

            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.filteredBookings.isEmpty) {
                  return const Center(child: Text('No bookings found'));
                }

                return RefreshIndicator(
                  onRefresh: () async{
                    await controller.fetchBookings();
                  },

                  child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      //item count
                      itemCount: controller.selectedFilter.value ==
                          'Cabs Available'
                          ? controller.cabs.length
                          : controller.filteredBookings.length,

                      itemBuilder: (context, index) {
                        //Showing All the vehicles
                        if (controller.selectedFilter.value == 'Cabs Available') {
                          final cabs = controller.cabs[index];
                          // Compose full image URL here (adjust base URL accordingly)

                          final imageUrl = 'https://mobilecabpartner.com/views/admin/${cabs
                              .image}';
                          return GestureDetector(
                            onTap: () {
                              // Handle cab item tap if needed
                            },
                            child: BuildVehicleCard(
                              imageUrl: imageUrl,
                              name: cabs.name,
                              description: cabs.description,
                              onewayFare: cabs.onewayFare,
                              roundFare: cabs.roundFare,

                            ),
                          );
                        }

                        //Showing All Bookings
                        else {
                          final booking = controller.filteredBookings[index];
                          final isCreator = booking.userId == userId.toString();
                          //booking status should be requested
                          final isAccepted = booking.status.toLowerCase() == 'request';
                          final isRequest = booking.bookingStatus?.toLowerCase() == 'request';
                          final isAvailable = booking.status.toLowerCase() == 'available';


                          //function if he want to accept the booking
                          return GestureDetector(
                            onTap: () {
                              if(!isCreator && booking.status.toLowerCase()=="completed"){
                                Get.snackbar(
                                  'Access Denied',
                                  'This Booking is already accepted',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.green,
                                  colorText: Colors.white,
                                );
                                return;
                              }

                              //go to accept booking screen
                              if (!isCreator) {
                                final subscriptionController = Get.find<SubscriptionController>();

                                 subscriptionController.canPerformBookingActions().then((allowed) {
                                  if (allowed) {
                                    Get.to(() => BuildAcceptBookingScreen(), arguments: booking);
                                  }
                                });

                                return;
                              }
                              if (isCreator) {
                                Get.snackbar(
                                  'Access Denied',
                                  'You can not accept your own booking ',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.redAccent,
                                  colorText: Colors.white,
                                );
                                return;
                              }

                            },
                            child: Stack(
                                children:[
                                  BuildBookingCard(
                                    status: booking.status,
                                    statusColor: _getStatusColor(booking.status),
                                    pickup: booking.pickupLocation,
                                    drop: booking.dropoffLocation,
                                    date: '${booking.pickupDate} • ${booking
                                        .pickupTime}',
                                    price: '₹ ${booking.price}',
                                    commission: '₹ ${booking.commission}',
                                    bookingId: booking.bookingId,
                                    driverId: booking.driverId,
                                    currentUserId: userId.toString(),

                                  ),
                                  if (isCreator && isRequest && isAvailable)
                                    Positioned(
                                      right: 12,
                                      top: 80,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                                        ),
                                        onPressed: () {
                                          // We'll implement this function next
                                          Get.toNamed('/vehicle-detail-screen', arguments: {'booking_id': booking.bookingId});
                                        },
                                        child: Text(
                                          'Verify Vehicle Detail',
                                          style: GoogleFonts.lato(
                                            fontSize: 14,
                                            color: Colors.deepOrange,
                                          ),
                                        ),
                                      ),
                                    ),

                                  if (isCreator && isAccepted)
                                    Positioned(
                                      right: 12,
                                      top: 80,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13),),

                                        ),
                                        onPressed: () {
                                          Get.toNamed('/customer-detail-form', arguments: {'booking_id': booking.bookingId});
                                        },
                                        child: Text('Fill Details',
                                          style: GoogleFonts.lato(
                                              fontSize: 14,
                                              color: Colors.deepOrange
                                          ),),
                                      ),
                                    ),
                                  // Only show the button if booking is verified AND the current user is the assigned driver
                                  if (booking.status.toLowerCase() == 'completed' &&
                                      (booking.driverId ?? '')== userId.toString())
                                    Positioned(
                                      right: 12,
                                      top: 80,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(13),
                                          ),
                                        ),
                                        onPressed: () {
                                          // Navigate to the driver verification screen
                                          Get.toNamed('/customer-detail-screen', arguments: {
                                            'booking_id': booking.bookingId,
                                          });
                                        },
                                        child: const Text(
                                          'Customer Detail',
                                          style: TextStyle(color: Colors.deepOrange),
                                        ),
                                      ),
                                    ),

                                ]
                            ),
                          );
                        }
                      }
                  ),
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: Obx(
            () => FloatingActionButton.extended(
          onPressed: () {
            if (controller.selectedFilter.value == "Cabs Available") {
              Get.toNamed(Routes.addCabs);
            } else {
              final subscriptionController = Get.find<SubscriptionController>();

              subscriptionController.canPerformBookingActions().then((allowed) {
                if (allowed) {
                  Get.toNamed(Routes.taxiDriverAddBooking);
                }
              });
            }
          },
          backgroundColor: const Color(0xFF0D47A1),
          icon: const Icon(Icons.add, color: Colors.white, size: 18),
          label: Text(
            controller.selectedFilter.value == "Cabs Available"
                ? 'Add Cabs'
                : 'Add Bookings',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.black;
    }
  }

  Widget _buildFilterBar(AllBookingsController controller) {
    final filters = ['All', 'Cabs Available', 'New Booking', 'Booked Cab'];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Obx(() =>
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((filter) {
                final isSelected = controller.selectedFilter.value == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: const Color(0xFF0D47A1),
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : const Color(
                          0xFF0D47A1),
                    ),
                    onSelected: (_) {
                      controller.changeFilter(filter);
                    },
                  ),
                );
              }).toList(),
            ),
          )),
    );
  }


}
