<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="mainPage1.aspx.cs" Inherits="project_singers.HTML.mainPage1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <title>Classic Singers - Golden Era</title>
    
    <!-- EMBEDDED STYLES FOR THIS PAGE ONLY -->
    <style type="text/css">
        /* Google Fonts for an Elegant & Classic Feel */
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');
        /* Playfair Display for Headings (Elegant Serif), Lora for Body (Readable Serif) */

        /* Define a Sophisticated & Calm Color Palette */
        :root {
            --color-primary-dark: #2c3e50; /* Deep Midnight Blue/Charcoal */
            --color-primary-light: #5a7d9a; /* Muted Dusty Blue */
            --color-accent-gold: #b08d57;  /* Soft, Aged Gold */
            --color-background-main: #f5f5f5; /* Clean Off-White */
            --color-background-section: #ffffff; /* Pure White for Blocks */
            --color-text-dark: #333333;   /* Standard Dark Text */
            --color-text-medium: #666666; /* Medium Grey for Subtlety */
            --color-text-light: #fdfdfd; /* Off-white for text on dark backgrounds */
            --color-border-subtle: #e5e5e5; /* Very Light Grey for Borders */
            --color-shadow: rgba(0, 0, 0, 0.1); /* Soft Shadow */
        }

        /* General Reset and Body Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            background-color: var(--color-background-main); /* Project's main background */
            font-family: 'Lora', serif; /* Elegant serif for body text */
            line-height: 1.6;
            color: var(--color-text-dark);
            direction: ltr;
            text-align: left;
        }

        /* Master Container (from Site2.Master) */
        /* Assuming 'master-container' is the class wrapping your main content in Site2.Master */
        .master-container {
            background-color: var(--color-background-section); /* Light background for the content area */
            box-shadow: 0 5px 15px var(--color-shadow); /* More pronounced shadow */
            padding: 30px; /* Generous padding */
            border-radius: 10px; /* Softly rounded corners */
            max-width: 1000px; /* Restrict width for better readability */
            margin: 30px auto; /* Center the container */
        }

        /* Page Title (h1) */
        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.2em; /* Larger, more impactful title */
            color: var(--color-primary-dark);
            text-align: center;
            margin: 20px 0 40px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--color-border-subtle); /* Thicker separator */
        }

        /* Navigation List (topList) */
        ul#topList {
            list-style-type: none;
            padding: 0;
            margin: 0 auto 60px auto;
            text-align: center;
            border-bottom: 1px solid var(--color-border-subtle);
            padding-bottom: 25px;
            font-size: 1.2em; /* Slightly larger text */
        }

            ul#topList li {
                display: inline-block;
                margin: 0 20px;
            }

            ul#topList li a {
                color: var(--color-primary-dark);
                text-decoration: none;
                font-weight: 700; /* Bold links */
                padding: 5px 0;
                transition: color 0.3s ease, border-bottom 0.3s ease;
            }

                ul#topList li a:hover {
                    color: var(--color-accent-gold); /* Gold on hover */
                    border-bottom: 2px solid var(--color-accent-gold);
                }

        /* Individual Singer Sections */
        h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2.5em; /* Larger singer names */
            color: var(--color-primary-dark);
            margin-top: 60px;
            margin-bottom: 20px;
            padding: 20px;
            background-color: var(--color-background-main); /* Light background for h2 for contrast */
            border-left: 6px solid var(--color-accent-gold); /* Gold accent border */
            box-shadow: 0 2px 8px var(--color-shadow);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 6px; /* Softly rounded h2 */
        }

        /* Styles for the div containing the description and "Learn more" link */
        h2 + div { /* Selects the div immediately following an h2 */
            background-color: var(--color-background-section);
            padding: 30px;
            border: 1px solid var(--color-border-subtle);
            border-radius: 6px;
            margin-bottom: 50px;
            color: var(--color-text-medium);
            position: relative;
            min-height: 200px; /* Ensure enough space for image */
            padding-left: 220px; /* Make space for the image */
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0 2px 8px var(--color-shadow);
        }

        /* Singer Images using background-image for subtle integration */
        /* Path assumes 'images' folder is at web application root (e.g., project_singers/images/) */
        /* Using linear-gradient overlay for better text readability on images */
        h2#wadihalsafi + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/wadih_alsafi.jpg') no-repeat left 20px center / 160px auto; }
        h2#fairuz + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/fairuz.jpg') no-repeat left 20px center / 160px auto; }
        h2#abdalhaleemhafez + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/abdalhaleem_hafez.jpg') no-repeat left 20px center / 160px auto; }
        h2#sabahfakhri + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/sabah_fakhri.jpg') no-repeat left 20px center / 160px auto; }
        h2#oumkalthoum + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/oum_kalthoum.jpg') no-repeat left 20px center / 160px auto; }
        h2#melhembarakat + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/melhem_barakat.jpg') no-repeat left 20px center / 160px auto; }
        h2#georgewassouf + div { background: linear-gradient(to right, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.85) 50%, rgba(255,255,255,0.7) 100%), url('/images/george_wassouf.jpg') no-repeat left 20px center / 160px auto; }

        /* Description text inside the div */
        h2 + div p {
            color: var(--color-text-dark);
            margin-bottom: 20px;
            font-size: 1.1em;
        }

        /* "Learn more" link */
        .learn-more {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 22px;
            background-color: var(--color-primary-dark);
            color: var(--color-text-light);
            text-decoration: none;
            border-radius: 5px;
            font-weight: 700;
            letter-spacing: 0.5px;
            transition: background-color 0.3s ease, transform 0.2s ease, color 0.3s ease;
            border: 1px solid var(--color-primary-dark);
        }

            .learn-more:hover {
                background-color: var(--color-accent-gold);
                color: var(--color-primary-dark);
                transform: translateY(-3px);
                border-color: var(--color-accent-gold);
            }

        /* "Back to Top" arrow */
        .back-arrow {
            font-size: 1.2em;
            text-decoration: none;
            color: var(--color-primary-light);
            margin-left: 15px;
            transition: color 0.3s ease;
        }

            .back-arrow:hover {
                color: var(--color-accent-gold);
            }

        /* Footer (from Site2.Master) - adjust if your master page footer has a different class/ID */
        footer {
            background-color: var(--color-primary-dark);
            color: var(--color-text-light);
            border-top: 4px solid var(--color-accent-gold);
            padding: 25px;
            margin-top: 80px;
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .master-container {
                margin: 20px auto;
                padding: 20px;
            }
            h1 { font-size: 2.2em; margin-top: 20px; margin-bottom: 30px; }
            h2 { font-size: 1.8em; margin-top: 40px; margin-bottom: 15px; }
            ul#topList li { margin: 0 10px; font-size: 1em; }
            
            h2 + div {
                padding: 20px;
                background-position: center top 20px; /* Move image to top center for smaller screens */
                padding-top: 180px; /* Make space for top image */
                text-align: center;
                flex-direction: column;
                min-height: 250px; /* Adjust min-height for stacked layout */
            }
            h2 + div p {
                margin-left: 0;
                text-align: center; /* Center text for stacked layout */
                font-size: 1em;
            }
            .learn-more {
                margin-left: 0;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h1>Top 7 Classical Singers of All Time</h1>
        <ul id="topList">
            <li><a href="#wadihalsafi">Wadih Alsafi</a></li>
            <li><a href="#fairuz">Fairuz</a></li>
            <li><a href="#abd alhaleem hafez">Abd Alhaleem Hafez</a></li>
            <li><a href="#sabahfakhri">Sabah Fakhri</a></li>
            <li><a href="#oumkalthoum">Oum Kalthoum</a></li>
            <li><a href="#melhembarakat">Melhem Barakat</a></li>
            <li><a href="#georgewassouf">George Wassouf</a></li>
        </ul>
        <h2 id="wadihalsafi">
            1 - Wadih Alsafi
            <a href="#topList" class="back-arrow" title="Back to the list">🔙</a>
        </h2>
        <div>
            A Lebanese singer and composer (1921–2013), called “The Voice of Lebanon” for his deep, powerful vocals and his role in shaping Lebanese folk and patriotic music.
            <a href="wadihalsafi.aspx" class="learn-more">Learn more</a>
        </div>

        <h2 id="fairuz">
            2 - Fairuz
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            A Lebanese legend born in 1934, whose ethereal voice and collaboration with the Rahbani Brothers made her the Voice of Lebanon and a timeless symbol of love, faith, and national pride.
            <a href="fairuz.aspx" class="learn-more">Learn more</a>
        </div>

        <h2 id="abd alhaleem hafez">
            3 - Abd Alhaleem Hafez
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            An Egyptian singer and actor (1929–1977), known as “The Dark-Skinned Nightingale”, whose romantic and patriotic songs made him one of the Arab world’s most beloved artists.
            <a href="abdalhalimhafez.aspx" class="learn-more">Learn more</a>
        </div>

        <h2 id="sabahfakhri">
            4 - Sabah Fakhri
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            A Syrian tenor (1933–2021) celebrated for preserving Aleppo’s classical muwashahat and qadoud halabiya, renowned for his extraordinary vocal power and 10-hour live performances.
            <a href="sabahfakhri.aspx" class="learn-more">Learn more</a>
        </div>

        <h2 id="oumkalthoum">
            5 - Oum Kalthoum
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            An Egyptian singer and cultural icon (1898–1975), often called “The Star of the East” (كوكب الشرق), revered for her unmatched vocal mastery and emotionally charged performances.
            <a href="oumkalthoum.aspx" class="learn-more">Learn more</a>
        </div>

        <h2 id="melhembarakat">
            6 - Melhem Barakat
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            A Lebanese composer and singer (1942–2016), famous for his powerful voice and unique blend of traditional Lebanese melodies with romantic and theatrical flair.
            <a href="melhembarakat.aspx" class="learn-more">Learn more</a>"
        </div>

        <h2 id="georgewassouf">
            7 - George Wassouf
            <a href="#topList" class="back-arrow">🔙</a>
        </h2>
        <div>
            A Syrian singer born in 1961 in Kafroun, known as “Sultan El Tarab” (The Sultan of Arabic Music) for his deep, soulful voice and emotional performances blending classic and modern Arabic styles.
            <a href="georgewassouf.aspx" class="learn-more">Learn more</a>
        </div>
</asp:Content>
