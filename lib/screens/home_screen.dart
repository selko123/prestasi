import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF3525CD);
    const Color backgroundColor = Color(0xFFFCF8FF);
    const Color onSurfaceVariant = Color(0xFF464555);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCjdaiVOBGO0hfrpEBYSTuvi3PKNdfxk2o4ZqkjC8dzCnZnLjLjZm1aY8ZrvnOz_FQu9QklQCwVoQs0TpH0AlJHbK-_OjkAUSrL_44R1ZyszUTZpcfpl6PsYbCGFIPNqplbil_Y73ta8Z-KVqM6grFAFZtuzigrLkZf_NTrdjMPmMUd45zeYEoCaVDoPO9gbExrqZI7-5HkWCz4XNvd75r0FDEhqMhPXi39Soysbw5W_fIvfENzrmDKL_0XNkuCRxrVH6k-tgCx0pXy'),
            ),
            const SizedBox(width: 12),
            Text(
              'Activity',
              style: GoogleFonts.plusJakartaSans(
                color: primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined, color: primaryColor, size: 20),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined, color: primaryColor, size: 24),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Contributions Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contributions', 
                      style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('342 total this year', 
                      style: GoogleFonts.plusJakartaSans(fontSize: 14, color: onSurfaceVariant)),
                  ],
                ),
                Text('2024', 
                  style: GoogleFonts.jetBrainsMono(color: primaryColor, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            _buildContributionCard(),

            const SizedBox(height: 32),
            // Recent Activity Section
            Text('Recent Activity', 
              style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildActivityFeed(),
            
            const SizedBox(height: 24),
            Center(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.expand_more),
                label: const Text('Load more'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryColor,
                  side: const BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      
      // Navigasi bawah tetap konsisten
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: primaryColor,
        unselectedItemColor: onSurfaceVariant,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.folder_special), label: 'Projects'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Blog'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildContributionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE4E1EE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Wrap(
              direction: Axis.vertical,
              spacing: 3,
              runSpacing: 3,
              children: List.generate(70, (index) { // Simulasi grid 7x10
                final colors = [
                  const Color(0xFFEEF2FF),
                  const Color(0xFFC7D2FE),
                  const Color(0xFF818CF8),
                  const Color(0xFF4F46E5),
                ];
                return Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: colors[Random().nextInt(4)],
                    borderRadius: BorderRadius.circular(1),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFF0ECF9)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text('Less ', style: TextStyle(fontSize: 10, color: Color(0xFF464555))),
                  ...List.generate(4, (i) {
                    final colors = [const Color(0xFFEEF2FF), const Color(0xFFC7D2FE), const Color(0xFF818CF8), const Color(0xFF4F46E5)];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      width: 10, height: 10, color: colors[i],
                    );
                  }),
                  const Text(' More', style: TextStyle(fontSize: 10, color: Color(0xFF464555))),
                ],
              ),
              const Text('Mon - Sun', style: TextStyle(fontSize: 10, color: Color(0xFF464555))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActivityFeed() {
    return Stack(
      children: [
        Positioned(
          left: 19,
          top: 20,
          bottom: 20,
          child: Container(width: 2, color: const Color(0xFFE4E1EE)),
        ),
        Column(
          children: [
            _buildActivityItem(
              icon: Icons.account_tree_outlined,
              color: const Color(0xFF4F46E5),
              title: 'Created repository netbeans',
              subtitle: 'Oct 24, 2023 • 2:45 PM',
            ),
            _buildActivityItem(
              icon: Icons.commit,
              color: const Color(0xFF57DFFE),
              title: 'Committed to brainhub',
              subtitle: 'Oct 23, 2023 • 11:12 AM',
            ),
            _buildActivityItem(
              icon: Icons.assignment_turned_in_outlined,
              color: const Color(0xFFA44100),
              title: 'Completed Data Science 101',
              subtitle: 'Oct 21, 2023 • 09:30 AM',
            ),
            _buildActivityItem(
              icon: Icons.article_outlined,
              color: const Color(0xFF4F46E5),
              title: 'Published blog post UX Trends',
              subtitle: 'Oct 18, 2023 • 4:20 PM',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActivityItem({required IconData icon, required Color color, required String title, required String subtitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.plusJakartaSans(color: Colors.black, fontSize: 15, fontWeight: FontWeight.w600),
                    children: [
                      TextSpan(text: title.split(' ').sublist(0, 2).join(' ') + ' '),
                      TextSpan(text: title.split(' ').sublist(2).join(' '), style: const TextStyle(color: Color(0xFF3525CD))),
                    ],
                  ),
                ),
                Text(subtitle, style: GoogleFonts.plusJakartaSans(color: const Color(0xFF464555), fontSize: 13)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFFC7C4D8)),
        ],
      ),
    );
  }
}