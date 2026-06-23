<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="sabahfakhri.aspx.cs" Inherits="project_singers.sabahfakhri" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>sabah fakhri</title>
    <link href="../Style%20Sheet/StyleSheet.css" rel="stylesheet" />

    <style type="text/css">
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lora:wght@400;500;700&display=swap');
        :root {
            --color-primary-light: #6a0e1a;
            --color-secondary-accent: #c09f80;
            --color-background-main: #fcfaf5;
            --color-background-section: #ffffff;
            --color-text-dark: #3a3a3a;
            --color-text-medium: #6c6c6c;
            --color-border-light: #e0d9d3;
            --color-shadow: rgba(0, 0, 0, 0.1);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            background-color: var(--color-background-main) !important;
            font-family: 'Lora', serif;
            line-height: 1.6;
            color: var(--color-text-dark);
            direction: ltr;
            text-align: left;
        }
        .master-container {
            background-color: var(--color-background-section);
            box-shadow: 0 5px 15px var(--color-shadow);
            padding: 30px;
            border-radius: 10px;
            max-width: 900px;
            margin: 30px auto;
        }
        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.2em;
            color: var(--color-primary-light);
            text-align: center;
            margin: 20px 0 35px;
            padding-bottom: 18px;
            border-bottom: 2px solid var(--color-secondary-accent);
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
        }
        .singer-hero-section {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-start;
            gap: 30px;
            margin-bottom: 40px;
        }
        .singer-portrait-large {
            width: 280px;
            height: 360px;
            object-fit: cover;
            border-radius: 8px;
            border: 4px solid var(--color-secondary-accent);
            box-shadow: 0 8px 20px var(--color-shadow);
            flex-shrink: 0;
        }
        .singer-main-bio {
            flex-grow: 1;
            color: var(--color-text-dark);
            font-size: 1.1em;
            line-height: 1.7;
            background-color: var(--color-background-section);
            padding: 22px;
            border-radius: 8px;
            box-shadow: 0 2px 10px var(--color-shadow);
        }
        .singer-main-bio p { margin-bottom: 1em; }

        h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2.2em;
            color: var(--color-primary-light);
            margin-top: 45px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--color-border-light);
        }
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
        .content-block p { margin-bottom: 1em; }

        @media (max-width: 768px) {
            .master-container { margin: 20px auto; padding: 20px; max-width: 95%; }
            h1 { font-size: 2.5em; margin-bottom: 30px; }
            .singer-hero-section { flex-direction: column; align-items: center; gap: 20px; }
            .singer-portrait-large { width: 80%; height: auto; max-width: 280px; }
            .singer-main-bio, .content-block { padding: 20px; font-size: 1em; }
            h2 { font-size: 1.8em; margin-top: 35px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="master-container">
        <h1>sabah fakhri</h1>

        <div class="singer-hero-section">
            <img src="/PICS/sabah_fakhri.jpg" alt="sabah fakhri" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    A Syrian tenor (1933–2021) celebrated for preserving Aleppo’s classical muwashahat and qadoud halabiya, renowned for his extraordinary vocal power and 10-hour live performances.
                </p>
                <p>
                    Born in Aleppo, one of the world’s oldest and most musically rich cities, known for its strong traditions of maqam and tarab singing.
                </p>
                <p>
                    Studied at the Institute of Arabic Music in Aleppo, where he learned maqamat (Arabic scales), muwashahat (Andalusian-style sung poetry), and religious recitations.
                </p>
                <p>
                    His stage name, Sabah Fakhri, was reportedly given to him by Syrian politician Fakhri al-Baroudi, who helped launch his career.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                Sabah Fakhri became world-famous for preserving and revitalizing traditional Syrian and Arabic classical music.
            </p>
            <p>
                He performed for over six decades, giving concerts across the Arab world, Europe, the Americas, and Asia.
            </p>
            <p>
                He broke a world record for singing continuously for 10 hours in a live concert in Caracas, Venezuela — without repeating a single song.
            </p>
            <p>
                His voice was powerful, resonant, and agile, capable of long improvisations (mawwal) that captivated audiences.
            </p>
            <p>
                He also performed religious chants, qasidah poetry, and love songs written by classical Arabic poets like Ibn Zaydun, Ibn Arabi, and Abu Nuwas.
            </p>
            <p>
                Honored by multiple Arab governments for his cultural impact.
            </p>
            <p>
                Served as Director of the Syrian Radio and Director of the National Music Conservatory in Aleppo.
            </p>
            <p>
                Received the Order of Merit from Syria and numerous other cultural awards.
            </p>
            <p>
                Recognized by UNESCO for his role in preserving Arab musical heritage.
            </p>
            <p>
                Sabah Fakhri was admired not only for his voice but for his discipline and deep knowledge of music theory.
            </p>
            <p>
                He trained and inspired many younger singers who continue Aleppo’s musical traditions.
            </p>
            <p>
                His son, Anas Fakhri, is also a singer who performs many of his father’s works.
            </p>
            <p>
                After his passing in 2021, tributes poured in from all over the Arab world, calling him “The Voice of Aleppo” and a “National Treasure of Arab music.”
            </p>
        </div>
    </div>
</asp:Content>
