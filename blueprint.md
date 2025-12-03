# Privé by Nahila Hedayet - Website Blueprint

## Overview

This document outlines the design, features, and structure of the Privé by Nahila Hedayet website. The website is a sophisticated and elegant platform designed to showcase the interior design services of Nahila Hedayet. It is built with Flutter and features a modern, responsive design that is consistent across all pages.

## Style and Design

*   **Color Palette**:
    *   Primary: Rose Gold (`#B76E79`)
    *   Secondary: Blush (`#EAC7C7`)
    *   Surface: Ivory (`#FFFFF0`)
    *   Background: Champagne (`#F7E7CE`)
    *   Text: Charcoal (`#36454F`), Taupe (`#483C32`)
*   **Typography**:
    *   Headings: `Playfair Display` (serif, elegant)
    *   Body: `Lato` (sans-serif, clean)
*   **Overall Aesthetic**: Modern, luxurious, and timeless. The design emphasizes clean lines, beautiful imagery, and a user-friendly interface.

## Implemented Features

*   **Consistent Layout**: A `MainLayout` widget provides a consistent header (AppBar) and footer across all pages.
*   **Navigation**: A clear and intuitive navigation bar in the AppBar allows users to easily navigate between pages.
*   **Routing**: `go_router` is used for declarative routing, enabling seamless navigation and deep linking.
*   **Responsive Design**: The layout is designed to be responsive and adapt to different screen sizes, ensuring a great experience on both web and mobile.
*   **Theming**: A centralized theme is used to maintain a consistent look and feel throughout the app. A `ThemeProvider` is implemented to allow for future theme toggling (e.g., light/dark mode).
*   **Hover Effects**: Interactive hover effects are used on service cards and portfolio items to enhance the user experience.

## Page Structure

*   **`HomePage`**: A full-screen hero section with a background image, a title, a subtitle, and a call-to-action button.
*   **`AboutPage`**: A two-column layout with an image on the left and a bio and accolades on the right.
*   **`ServicesPage`**: A grid of service cards, each with an icon, title, and description.
*   **`PortfolioPage`**: A responsive grid of portfolio items, each with an image and a hover effect that reveals the project title and description.
*   **`TestimonialsPage`**: A list of testimonial cards, each with a client photo, quote, and name.
*   **`ContactPage`**: A two-column layout with contact information on the left and a contact form on the right.

## Current Task: Initial Development

*   **Status**: Completed
*   **Steps Taken**:
    1.  Created the basic Flutter application structure.
    2.  Set up the color palette, typography, and theme.
    3.  Implemented the main layout with a consistent AppBar and footer.
    4.  Set up routing using `go_router`.
    5.  Created all the main pages with their initial content and design.
    6.  Added responsive elements to the portfolio and services pages.
    7.  Fixed all initial analysis errors and warnings.
