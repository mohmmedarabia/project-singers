<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="oumkalthoum.aspx.cs" Inherits="project_singers.oumkalthoum" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>oum kaltoum</title>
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
        <h1>oum kaltoum</h1>

        <div class="singer-hero-section">
            <img src="/PICS/oum_kalthoum.jpg" alt="oum kaltoum" class="singer-portrait-large" />
            <div class="singer-main-bio">
                <p>
                    An Egyptian singer and cultural icon (1898–1975), often called “The Star of the East” (كوكب الشرق), revered for her unmatched vocal mastery and emotionally charged performances.
                </p>
                <p>
                    Umm Kulthūm was born as Fatima Ibrahim al-Sayyid al-Beltāgī (فاطمة إبراهيم السيد البلتاجي) in a village in Egypt’s Nile Delta (often given as Tummāy al-Zahāyrah) around 1904 (some sources say 1904; others 1898) and died on 3 February 1975 in Cairo. 
                </p>
                <p>
                    Her father was an imam and sang religious songs at weddings and holidays; she began singing with him at a young age, sometimes disguised as a boy to avoid social stigma for female performers at the time. 
                </p>
                <p>
                    Around 1923 her family moved to Cairo, Egypt’s cultural centre, where she studied music and refined her style.
                </p>
            </div>
        </div>

        <h2>History :</h2>
        <div class="content-block">
            <p>
                Her professional recording career began in the mid-1920s and she became a major star across the Arab world over the next decades. 
            </p>
            <p>
                She is often called Kawkab al-Sharq (كوكب الشرق) “Star of the East” and sometimes “The Voice of Egypt”. 
            </p>
            <p>
                One of her hallmarks: regular monthly concerts, often broadcast on radio. The concerts often extended for hours with songs where she would stretch and improvise the material, eliciting deep emotional responses (“tarab”) from the audience. 
            </p>
            <p>
                Major collaborations with leading composers and poets (for instance Mohammed Abdel Wahab) and major songs such as Enta Omri (“You Are My Life”), Alf Leila wa Leila, and Al‑Atlāl (“The Ruins”) remain classics.
            </p>
            <p>
                She continued performing into the 1970s, though health issues limited her activity. 
            </p>
            <p>
                Her death on 3 Feb 1975 triggered one of the largest popular outpourings in Egyptian history. 
            </p>
            <p>
                Today her recordings continue to sell, her influence remains strong, and she occupies a symbolically huge place in Arab cultural memory. 
            </p>
            <p>
                She is studied not just as a singer but as a phenomenon of Arab modernity, media, gender, and national identity.
            </p>
        </div>
    </div>
</asp:Content>
