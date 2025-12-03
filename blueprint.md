# Privé By Nahila Hedayet - Website Blueprint

## 1. Project Overview

This document outlines the design, features, and technical plan for the development of a premium, elegant, and responsive website for "Privé By Nahila Hedayet," a bridal makeover salon. The goal is to create a digital presence that reflects the brand's luxurious and sophisticated aesthetic.

## 2. Style & Design Guide

### Color Palette
- **Primary/Neutrals:** Champagne (`#F7E7CE`), Ivory (`#FFFFF0`), Light Beige (`#F5F5DC`)
- **Accent:** Rose Gold (`#B76E79`), Blush (`#EAC7C7`)
- **Text/Deep Accent:** Charcoal (`#36454F`), Dark Taupe (`#483C32`)
- **Background:** Soft off-white or a very light neutral.

### Typography
- **Headings & Brand Name:** A refined, elegant serif font.
  - **Choice:** `Playfair Display` or `Cormorant Garamond` from Google Fonts.
- **Body Text:** A clean, highly-readable sans-serif font.
  - **Choice:** `Lato` or `Montserrat` from Google Fonts.

### UI Components
- **Buttons:** Prominent but elegant CTA buttons with a solid fill (Rose Gold or Charcoal) and clean typography. On hover, they will have a subtle glow or lift effect.
- **Cards (Services):** Cards with a soft, multi-layered drop shadow to look "lifted." On hover, the shadow will deepen, and a border may appear.
- **Forms (Contact):** Minimalist design with clear labels and styled input fields that match the theme.
- **Icons:** Subtle and elegant iconography, potentially from FontAwesome.

## 3. Page Architecture & Features

### Navigation
A top navigation bar will provide access to the main pages. On mobile, it will collapse into a hamburger menu. A comprehensive footer will be on every page.

- **/ (Home):** Hero section, brief intro, featured services/portfolio highlights.
- **/services:** Detailed breakdown of makeover packages.
- **/portfolio:** A gallery of real brides and makeup looks.
- **/testimonials:** Customer reviews to build trust.
- **/about:** The story behind the artist and the salon.
- **/contact:** Booking form and contact information.

### Page-by-Page Details

#### Home Page
- **Hero Section:** Full-width placeholder for a background video or image slider.
- **Overlay:** The salon name "Privé By Nahila Hedayet" and tagline "Where Bridal Dreams Come Alive" in the elegant serif font.
- **Content:** A brief welcome message and calls-to-action to view the portfolio or book a session.

#### Services Page
- **Layout:** A grid or wrapped layout of visually distinct `Card` components.
- **Interactivity:** On hover, cards will lift and show a subtle accent color. Clicking could reveal a modal or navigate to a detailed page (initially, details will appear on hover/click within the same page).

#### Portfolio/Gallery Page
- **Layout:** Masonry-style grid to showcase images of varying sizes.
- **Functionality:** Clicking a thumbnail will open a full-screen lightbox overlay to display the high-resolution image.

#### Testimonials Page
- **Layout:** A vertically scrolling list.
- **Styling:** Each testimonial will be presented in a styled block with the quote, the bride's name, and a small (placeholder) portrait.

#### Contact/Booking Page
- **Form:** A clean, easy-to-use form for booking inquiries.
- **Fields:** Name, Email, Phone Number, Event Date, Message.
- **Information:** Salon address, a map embed (placeholder), phone number, and email will be clearly displayed.

#### About Us Page
- **Content:** A section titled "Meet Nahila Hedayet" with a professional photo and a bio.
- **Philosophy:** Text describing the salon's mission and approach to bridal beauty.

## 4. Technical Plan

- **Framework:** Flutter Web
- **Dependencies:**
  - `google_fonts`: For typography.
  - `go_router`: For declarative routing.
  - `provider`: For theme and state management.
  - `flutter_staggered_grid_view`: For the portfolio gallery.
  - `font_awesome_flutter`: For social media and other icons.
  - `video_player`: (Optional, for hero video).
- **Structure:**
  - `lib/main.dart`: App entry point, theme definition, router configuration.
  - `lib/pages/`: Directory for all main page widgets.
  - `lib/widgets/`: Directory for shared/reusable widgets (e.g., `CustomAppBar`, `Footer`).
  - `assets/`: For local images, fonts, or videos.

## 5. Current Task: Initial Project Setup

- **Action:** Add required dependencies to `pubspec.yaml`.
- **Action:** Create the main application structure in `lib/main.dart`, including the theme and router.
- **Action:** Create placeholder files for all pages and widgets.
