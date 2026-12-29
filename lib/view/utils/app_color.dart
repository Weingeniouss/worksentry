// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class AppColor {
  // --- Light Theme Colors ---
  static const Color background = Color(0xFFF7F8FD);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color titleText = Color(0xFF1E2432);
  static const Color subtitleText = Color(0xFF6B7280);
  static const Color inputBorder = Color(0xFFE2E8F0);
  static const Color inputFill = Color(0xFFFFFFFF);
  static const Color inputHint = Color(0xFF94A3B8);
  static const Color labelText = Color(0xFF334155);

  // --- Dark Theme Colors ---
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkCardBackground = Color(0xFF1E293B);
  static const Color darkTitleText = Color(0xFFF8FAFC);
  static const Color darkSubtitleText = Color(0xFF94A3B8);
  static const Color darkInputBorder = Color(0xFF334155);
  static const Color darkInputFill = Color(0xFF1E293B);
  static const Color darkInputHint = Color(0xFF64748B);
  static const Color darkLabelText = Color(0xFFCBD5E1);

  // --- Universal Brand & Card Colors ---
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;
  static const Color primaryButton = Color(0xFF2B3AEB);
  static const Color buttonText = Color(0xFFFFFFFF);
  static const Color linkBlue = Color(0xFF3B82F6);
  static const Color primaryBlue = Color(0xFF2B3AEB);

  // --- Productivity Chart Colors ---
  static const Color productiveGreen = Color(0xFF52B788);
  static const Color nonProductiveRed = Color(0xFFE53E3E);
  static const Color neutralSlate = Color(0xFF94A3B8);
  static const Color inactiveAmber = Color(0xFFF59E0B);

  // --- Trial Banner & Nav Colors ---
  static const Color trialCardBg = Color(0xFFFFFBEB);
  static const Color darkTrialCardBg = Color(0xFF2A2215);
  static const Color trialText = Color(0xFF92400E);
  static const Color darkTrialText = Color(0xFFFDE68A);
  static const Color navActiveBg = Color(0xFFEEF2FF);
  static const Color darkNavActiveBg = Color(0xFF312E81);

  // --- Status & Toast Notification Colors ---
  static const Color errorRed = Color(0xFFEF4444);
  static const Color successGreen = Color(0xFF10B981);
  static const Color warningOrange = Color(0xFFF59E0B);
  static const Color infoBlue = Color(0xFF3B82F6);

  // --- Segment Track & Slate Colors ---
  static const Color segmentTrack = Color(0xFFF1F5F9);
  static const Color darkSegmentTrack = Color(0xFF1E293B);
  static const Color segmentToggleBg = Color(0xFFEBEFF8);
  static const Color slatePreview = Color(0xFFE2E8F0);
  static const Color darkSlatePreview = Color(0xFF334155);

  // --- Approved, Pending & Reject Badge Colors ---
  static const Color greenText = Color(0xFF059669);
  static const Color emeraldText = Color(0xFF047857);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color greenBadgeBg = Color(0xFFE6F4EA);
  static const Color approvedBadgeBg = Color(0xFFDCFCE7);
  static const Color darkGreenBadgeBg = Color(0xFF064E3B);
  static const Color darkApproveText = Color(0xFF34D399);
  static const Color redBadgeBg = Color(0xFFFCE8E6);
  static const Color rejectedBadgeBg = Color(0xFFFEE2E2);
  static const Color darkRedBadgeBg = Color(0xFF7F1D1D);
  static const Color darkRejectText = Color(0xFFFCA5A5);
  static const Color amberText = Color(0xFFD97706);
  static const Color pendingBadgeBg = Color(0xFFFEF3C7);

  // --- Progress bar ---
  static const Color progressTrack = Color(0xFFE2E8F0);
  static const Color progressFillStart = Color(0xFF3B82F6);
  static const Color progressFillEnd = Color(0xFF4338CA);

  // --- Logo Brand Colors ---
  static const Color logoOrange = Color(0xFFFF5722);
  static const Color logoYellow = Color(0xFFFFC107);
  static const Color logoGreen = Color(0xFF00C853);
  static const Color logoBlue = Color(0xFF1E88E5);

  // --- Decorative Waves ---
  static const Color waveLight = Color(0xFFC7D2FE);
  static const Color waveMedium = Color(0xFFA5B4FC);
  static const Color waveDark = Color(0xFF818CF8);

  // --- Theme Getters ---
  static Color getBackgroundColor(bool isDark) =>
      isDark ? darkBackground : background;

  static Color getCardColor(bool isDark) =>
      isDark ? darkCardBackground : cardBackground;

  static Color getTitleTextColor(bool isDark) =>
      isDark ? darkTitleText : titleText;

  static Color getSubtitleTextColor(bool isDark) =>
      isDark ? darkSubtitleText : subtitleText;

  static Color getInputBorderColor(bool isDark) =>
      isDark ? darkInputBorder : inputBorder;

  static Color getInputFillColor(bool isDark) =>
      isDark ? darkInputFill : inputFill;

  static Color getInputHintColor(bool isDark) =>
      isDark ? darkInputHint : inputHint;

  static Color getLabelTextColor(bool isDark) =>
      isDark ? darkLabelText : labelText;

  static Color getTrialBgColor(bool isDark) =>
      isDark ? darkTrialCardBg : trialCardBg;

  static Color getTrialTextColor(bool isDark) =>
      isDark ? darkTrialText : trialText;

  static Color getNavActiveBgColor(bool isDark) =>
      isDark ? darkNavActiveBg : navActiveBg;

  static Color getSegmentTrackColor(bool isDark) =>
      isDark ? darkSegmentTrack : segmentTrack;

  static Color getSlatePreviewColor(bool isDark) =>
      isDark ? darkSlatePreview : slatePreview;
}
