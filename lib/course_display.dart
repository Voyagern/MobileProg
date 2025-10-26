import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class CourseDisplay extends StatelessWidget {
  final String courseTitle;
  const CourseDisplay({Key? key, required this.courseTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double w = size.width;
    final double h = size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF00434C)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.bookmark_border, color: Color(0xFF00434C)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- Imagine + Play Button ----------
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/img/laptopcurs.jpg",
                    width: w,
                    height: h * 0.25,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00707E),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ---------- Titlu + instituție + preț ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Typography and Layout Design",
                        style: TextStyle(
                          color: const Color(0xFF00434C),
                          fontSize: w * 0.055,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Visual Communication College",
                        style: TextStyle(
                          color: Color(0xFF00707E),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          Icon(Icons.people, color: Color(0xFF00707E), size: 14),
                          SizedBox(width: 4),
                          Text(
                            "3.4k students already enrolled",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  "35\$",
                  style: TextStyle(
                    color: const Color(0xFF00434C),
                    fontSize: w * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ---------- Course Details ----------
            const Text(
              "Course Details",
              style: TextStyle(
                color: Color(0xFF00707E),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                    "Visual Communication College's Typography and Layout Design course explores the art and science of typography and layout composition. Learn how to effectively use typefaces, hierarchy, alignment, and grid systems to create visually compelling designs. Gain hands-on experience in editorial design, branding, and digital layouts ",
                    style: TextStyle(
                      color: Color(0xFF6C6C6C),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  TextSpan(
                    text: "Read More...",
                    style: TextStyle(
                      color: Color(0xFF00434C),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 25),

            // ---------- Informații Lectures / Time / Certification ----------
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(
                  icon: Icons.menu_book_outlined,
                  label: "Lectures",
                  value: "50+ Lectures",
                ),
                const SizedBox(height: 10),
                const InfoRow(
                  icon: Icons.access_time,
                  label: "Learning Time",
                  value: "4 Weeks",
                ),
                const SizedBox(height: 10),
                const InfoRow(
                  icon: Icons.workspace_premium_outlined,
                  label: "Certification",
                  value: "Online Certificate",
                ),
              ],
            ),

            const SizedBox(height: 25),

            // ---------- Skills ----------
            const Text(
              "Skills",
              style: TextStyle(
                color: Color(0xFF00707E),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                SkillChip(label: "Typography"),
                SkillChip(label: "Layout composition"),
                SkillChip(label: "Branding"),
                SkillChip(label: "Visual communication"),
                SkillChip(label: "Editorial design"),
              ],
            ),

            const SizedBox(height: 40),

            // ---------- Buton Enroll ----------
            Center(
              child: SizedBox(
                width: w * 0.85,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00707E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    "ENROLL NOW",
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0.4,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ---------- Trial ----------
            const Center(
              child: Text(
                "Start your 7-day free Trial",
                style: TextStyle(
                  color: Color(0xFF6C6C6C),
                  fontSize: 13,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ---------- Componentă pentru rânduri de informații ----------
class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF00434C), size: 20),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF00434C),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF6C6C6C),
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

// ---------- Chip pentru Skills ----------
class SkillChip extends StatelessWidget {
  final String label;
  const SkillChip({Key? key, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(color: Color(0xFF00434C)),
      ),
      backgroundColor: const Color(0xFFF0F0F0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFDDDDDD)),
      ),
    );
  }
}
