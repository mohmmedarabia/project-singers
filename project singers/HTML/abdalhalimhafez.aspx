<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="abdalhalimhafez.aspx.cs" Inherits="project_singers.abdalhalimhafez" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Abd Alhaleem Hafez - The Dark-Skinned Nightingale</title>
    
    <!-- EMBEDDED STYLES FOR THIS PAGE ONLY -->
    <style type="text/css">
        /* Google Fonts for an Elegant & Classic Feel */
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');
        /* Playfair Display for Headings (Elegant Serif), Lora for Body (Readable Serif) */

        /* Define a Sophisticated & Calm LIGHT Color Palette */
        :root {
            --color-primary-light: #6a0e1a; /* Deep Maroon for headings/accents */
            --color-secondary-accent: #c09f80; /* Muted Gold/Tan for subtle highlights */
            --color-background-main: #fcfaf5; /* Very soft cream/off-white background */
            --color-background-section: #ffffff; /* Pure White for content blocks */
            --color-text-dark: #3a3a3a; /* Dark grey for main text */
            --color-text-medium: #6c6c6c; /* Medium grey for secondary text */
            --color-border-light: #e0d9d3; /* Soft light border */
            --color-shadow: rgba(0, 0, 0, 0.1); /* Soft shadow */
        }

        /* General Reset and Body Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background-color: var(--color-background-main) !important; /* Soft cream background for this page */
            font-family: 'Lora', serif;
            line-height: 1.6;
            color: var(--color-text-dark); /* Dark text on light background */
            direction: ltr;
            text-align: left;
        }

        /* Master Container (from Site2.Master) */
        .master-container {
            background-color: var(--color-background-section); /* White background for the content container */
            box-shadow: 0 5px 15px var(--color-shadow);
            padding: 30px;
            border-radius: 10px;
            max-width: 900px; /* Adjust width for biography page */
            margin: 30px auto;
        }

        /* Page Title (h1) */
        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.5em; /* Larger title */
            color: var(--color-primary-light); /* Deep Maroon for the main title */
            text-align: center;
            margin: 20px 0 40px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--color-secondary-accent); /* Muted gold accent */
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1); /* Subtle text shadow */
        }

        /* Singer Image and Bio Section */
        .singer-hero-section {
            display: flex;
            flex-wrap: wrap; /* Allow wrapping on smaller screens */
            align-items: flex-start; /* Align items to the top */
            gap: 30px; /* Space between image and text */
            margin-bottom: 40px;
        }

        .singer-portrait-large {
            width: 300px; /* Fixed width for the portrait */
            height: 380px; /* Adjusted height for a more classic portrait aspect */
            object-fit: cover;
            border-radius: 8px; /* Slightly rounded corners */
            border: 4px solid var(--color-secondary-accent); /* Elegant gold border */
            box-shadow: 0 8px 20px var(--color-shadow);
            flex-shrink: 0; /* Prevent image from shrinking */
        }

        .singer-main-bio {
            flex-grow: 1; /* Allow bio text to take available space */
            color: var(--color-text-dark);
            font-size: 1.1em;
            line-height: 1.7;
            background-color: var(--color-background-section); /* White background for readability */
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px var(--color-shadow);
        }

        .singer-main-bio p {
            margin-bottom: 1em; /* Spacing between paragraphs */
        }

        /* Sub-headings */
        h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2.2em;
            color: var(--color-primary-light); /* Maroon for subheadings */
            margin-top: 50px;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--color-border-light);
        }

        /* Content divs (history, etc.) */
        .content-block {
            background-color: var(--color-background-section);
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px var(--color-shadow);
            color: var(--color-text-dark);
            font-size: 1.1em;
            line-height: 1.7;
            margin-bottom: 30px;
        }
        .content-block p {
            margin-bottom: 1em; /* Spacing between paragraphs */
        }
        
        /* Specific content for 'History' (optional background image) */
        .content-block.history {
            background-image: url('/images/music_notes_subtle_light.png'); /* Optional: Subtle light background image */
            background-repeat: repeat;
            background-size: 150px;
            background-blend-mode: soft-light;
            background-color: var(--color-background-section); /* Ensure solid background even with blend mode */
        }

        /* Link to Master Page Footer */
        footer {
            background-color: var(--color-primary-light); /* Maroon background */
            color: var(--color-text-light); /* Light text */
            border-top: 4px solid var(--color-secondary-accent); /* Gold accent */
            padding: 25px;
            margin-top: 50px;
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .master-container {
                margin: 20px auto;
                padding: 20px;
                max-width: 95%;
            }
            h1 { font-size: 2.5em; margin-top: 15px; margin-bottom: 30px; }
            .singer-hero-section {
                flex-direction: column; /* Stack elements vertically */
                align-items: center;
                gap: 20px;
            }
            .singer-portrait-large {
                width: 80%; /* Make image wider on small screens */
                height: auto; /* Auto height to maintain aspect ratio */
                max-width: 300px;
            }
            .singer-main-bio, .content-block {
                padding: 20px;
                font-size: 1em;
            }
            h2 { font-size: 1.8em; margin-top: 40px; margin-bottom: 20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Abd Alhaleem Hafez</h1>

    <div class="singer-hero-section">
        <img src="/PICS/abdalhaleem_hafez_main.jpg" alt="Abd Alhaleem Hafez" class="singer-portrait-large" />
        <div class="singer-main-bio">
            <p>An Egyptian singer and actor (1929–1977), known as “The Dark-Skinned Nightingale” (العندليب الأسمر), whose romantic and patriotic songs made him one of the Arab world’s most beloved artists.</p>
            <p>Born an orphan — his mother died three days after he was born, and his father soon after. He was raised by relatives in poverty.</p>
            <p>From childhood, he showed musical talent and joined the Arabic Music Institute in Cairo, graduating as an instrumentalist (oboist).</p>
            <p>He began as a music teacher before his singing talent was discovered by composer Mohamed Abdel Wahab, one of the biggest figures in Arabic music.</p>
        </div>
    </div>
        
    <h2>History</h2>
    <div class="content-block history">
      <p>His first public performance was in 1951 on Egyptian radio, where his soft, emotional voice immediately captured listeners.</p>
      <p>His fame skyrocketed with early hits like “Safin El Gamar” (1952) and “Ahwak” (1953).</p>
      <p>By the late 1950s and 1960s, he became a national icon — a symbol of Egypt’s modern identity under Gamal Abdel Nasser.</p>
      <p>In the 1950s, Halim contracted schistosomiasis (bilharzia), a parasitic infection common in the Nile region.</p>
      <p>It caused chronic liver damage, leading to decades of pain, hospitalizations, and risky surgeries.</p>
      <p>Despite illness, he continued to perform until 1977.</p>
      <p>He died in London on March 30, 1977, from complications of his illness.</p>
      <p>His funeral in Cairo was attended by millions, similar to Umm Kulthum’s — a true sign of his deep connection with the people. 🕊️</p>
    </div>
</asp:Content>
