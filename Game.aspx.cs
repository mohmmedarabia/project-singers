using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project_singers.HTML
{
    public partial class Game : System.Web.UI.Page
    {
        // Class to hold a single trivia question
        [Serializable] // Important for storing in Session state
        public class TriviaQuestion
        {
            public int Mode { get; set; } // 1: Match Singer, 2: Complete Lyric, 3: Who Am I
            public string QuestionText { get; set; }
            public List<string> Options { get; set; } // Multiple choice options
            public string CorrectAnswer { get; set; }
            public string SingerHint { get; set; } // Optional: For "Who Am I" or other hints
        }

        // List of all questions for the game
        // In a real application, this would come from a database or XML file.
        private List<TriviaQuestion> AllQuestions = new List<TriviaQuestion>
        {
            // --- Mode 1: Match the Masterpiece (Guess the Singer) ---
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Alf Leila Wa Leila' (??? ???? ?????)?", Options = new List<string> { "Fairuz", "Oum Kalthoum", "Sabah Fakhri", "George Wassouf" }, CorrectAnswer = "Oum Kalthoum" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who is famous for 'Ahwak' (?????)?", Options = new List<string> { "Wadih Alsafi", "Abdalhaleem Hafez", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "Abdalhaleem Hafez" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which artist sang 'Zay El Hawa' (?? ?????)?", Options = new List<string> { "Abdalhaleem Hafez", "Oum Kalthoum", "Fairuz", "George Wassouf" }, CorrectAnswer = "Abdalhaleem Hafez" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who performed 'Ana Wel Aazab Hawak' (??? ??????? ?????)?", Options = new List<string> { "Melhem Barakat", "Fairuz", "Wadih Alsafi", "George Wassouf" }, CorrectAnswer = "Melhem Barakat" },
            new TriviaQuestion { Mode = 1, QuestionText = "The iconic song 'Ana Ba'asheqak' (??? ?????) is by?", Options = new List<string> { "Fairuz", "Melhem Barakat", "Sabah Fakhri", "George Wassouf" }, CorrectAnswer = "Melhem Barakat" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Jebaly' (??????)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Oum Kalthoum", "Wadih Alsafi" }, CorrectAnswer = "Sabah Fakhri" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which singer is known for 'El Hawa Ghalab' (????? ????)?", Options = new List<string> { "Oum Kalthoum", "Fairuz", "Abdalhaleem Hafez", "Wadih Alsafi" }, CorrectAnswer = "Oum Kalthoum" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Saken Khayali' (???? ?????)?", Options = new List<string> { "George Wassouf", "Abdalhaleem Hafez", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "George Wassouf" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which singer famously performed 'Betwannes Beek' (????? ???)?", Options = new List<string> { "Sabah Fakhri", "Oum Kalthoum", "Wadih Alsafi", "George Wassouf" }, CorrectAnswer = "George Wassouf" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who is known for 'Bhebbak Ya Lebanon' (???? ?? ?????)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Wadih Alsafi", "Melhem Barakat" }, CorrectAnswer = "Fairuz" },
            new TriviaQuestion { Mode = 1, QuestionText = "The song 'Ya Dara Douri' (?? ???? ????) is by?", Options = new List<string> { "Wadih Alsafi", "Fairuz", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "Fairuz" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Hawwa Ya Hawwa' (??? ?? ???)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Wadih Alsafi", "Abdalhaleem Hafez" }, CorrectAnswer = "Sabah Fakhri" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which artist famously performed 'Ya Wardat El Houb' (?? ???? ????)?", Options = new List<string> { "Abdalhaleem Hafez", "Wadih Alsafi", "George Wassouf", "Oum Kalthoum" }, CorrectAnswer = "Wadih Alsafi" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Asmar ya Asmarani' (???? ?? ???????)?", Options = new List<string> { "Abdalhaleem Hafez", "Fairuz", "George Wassouf", "Oum Kalthoum" }, CorrectAnswer = "Abdalhaleem Hafez" },

            // --- Mode 2: Complete the Lyric ---
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Fairuz): ????? ????? ?????...", Options = new List<string> { "??????? ??? ??????", "?????? ???? ?????", "????????? ???? ??????", "?????? ???? ??????" }, CorrectAnswer = "??????? ??? ??????" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Oum Kalthoum): ??? ???? ???? ????? ...", Options = new List<string> { "????? ?????", "????? ?????", "????? ?????", "????? ?????" }, CorrectAnswer = "????? ?????" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Abdalhaleem Hafez): ????? ?????? ?? ...", Options = new List<string> { "???? ?? ???", "????? ????? ??", "?? ????? ?? ???", "?? ???? ????" }, CorrectAnswer = "????? ????? ??" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Melhem Barakat): ??? ???? ???? ????? ...", Options = new List<string> { "???? ??? ??????? ???", "???? ??? ??????? ???", "???? ??? ??????? ????", "???? ?? ?????" }, CorrectAnswer = "???? ??? ??????? ???" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Wadih Alsafi): ??? ??? ?????? ...", Options = new List<string> { "??????? ??????", "??? ????? ???? ???", "?????? ??????", "????? ???" }, CorrectAnswer = "????? ???" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Sabah Fakhri): ???? ???? ??????? ...", Options = new List<string> { "?????? ?? ?????", "?? ???? ?? ?????", "????? ?? ???", "?????? ?? ?????" }, CorrectAnswer = "????? ?? ???" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (George Wassouf): ???? ????? ?? ????? ...", Options = new List<string> "??? ?????", "??? ???????", "??? ????? ???", "??? ???????" }, CorrectAnswer = "??? ?????" },

            // --- Mode 3: Who Am I? (Biography & History) ---
            new TriviaQuestion { Mode = 3, QuestionText = "I am known as the 'Voice of Lebanon' and my real name is Wadih Francis. Who am I?", Options = new List<string> { "Wadih Alsafi", "Melhem Barakat", "Sabah Fakhri", "George Wassouf" }, CorrectAnswer = "Wadih Alsafi" },
            new TriviaQuestion { Mode = 3, QuestionText = "I am often referred to as 'Sultan El Tarab' (Sultan of Enchantment). Who am I?", Options = new List<string> { "Sabah Fakhri", "Melhem Barakat", "Abdalhaleem Hafez", "George Wassouf" }, CorrectAnswer = "George Wassouf" },
            new TriviaQuestion { Mode = 3, QuestionText = "Born Fatima Ibrahim El-Beltagy, I am the 'Star of the East'. Who am I?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Oum Kalthoum", "Abdalhaleem Hafez" }, CorrectAnswer = "Oum Kalthoum" },
            new TriviaQuestion { Mode = 3, QuestionText = "I am known for my distinctive powerful voice and for combining classical Arabic music with more modern styles. I'm sometimes called 'The Melhem of Tarab'. Who am I?", Options = new List<string> { "Wadih Alsafi", "Melhem Barakat", "George Wassouf", "Abdalhaleem Hafez" }, CorrectAnswer = "Melhem Barakat" },
            new TriviaQuestion { Mode = 3, QuestionText = "My full name is Nouhad Wadi Haddad, and I am a living legend of Lebanese and Arab music, known for my morning songs. Who am I?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Oum Kalthoum", "Melhem Barakat" }, CorrectAnswer = "Fairuz" },
            new TriviaQuestion { Mode = 3, QuestionText = "Born in Aleppo, Syria, I am considered one of the most prominent performers of traditional Syrian music (muwashahat and qudud). Who am I?", Options = new List<string> { "Wadih Alsafi", "Sabah Fakhri", "George Wassouf", "Abdalhaleem Hafez" }, CorrectAnswer = "Sabah Fakhri" },
            new TriviaQuestion { Mode = 3, QuestionText = "I am often called 'The Brown Nightingale' (Al-Andaleeb Al-Asmar) and was a major figure in Egyptian music from the 1950s to 1970s. Who am I?", Options = new List<string> { "George Wassouf", "Abdalhaleem Hafez", "Wadih Alsafi", "Melhem Barakat" }, CorrectAnswer = "Abdalhaleem Hafez" }
        };

protected void Page_Load(object sender, EventArgs e)
{
    if (!IsPostBack)
    {
        // Clear any previous game state on initial page load
        Session["CurrentQuestion"] = null;
    }
}

protected void btnStart_Click(object sender, EventArgs e)
{
    int selectedMode = int.Parse(ddlModes.SelectedValue);
    LoadRandomQuestion(selectedMode);

    pnlSelectMode.Visible = false; // Hide mode selection
    pnlGame.Visible = true;        // Show game panel
    lblResult.Text = "";           // Clear previous result
    btnSubmit.Visible = true;      // Show submit button
    btnNext.Visible = false;       // Hide next button until answer is submitted
}

private void LoadRandomQuestion(int mode)
{
    // Filter questions based on the selected mode
    var modeQuestions = AllQuestions.Where(q => q.Mode == mode).ToList();

    // Handle case where no questions are found for a mode (shouldn't happen with current data)
    if (!modeQuestions.Any())
    {
        lblQuestion.Text = "No questions available for this mode.";
        rblOptions.DataSource = null;
        rblOptions.DataBind();
        btnSubmit.Visible = false;
        btnNext.Visible = true;
        return;
    }

    // Pick a random question from the filtered list
    Random rnd = new Random();
    TriviaQuestion selectedQuestion = modeQuestions[rnd.Next(modeQuestions.Count)];

    // Store the selected question in Session so we can check the answer after postback
    Session["CurrentQuestion"] = selectedQuestion;

    // Update UI elements
    lblQuestion.Text = selectedQuestion.QuestionText;
    rblOptions.DataSource = selectedQuestion.Options;
    rblOptions.DataBind();
    rblOptions.ClearSelection(); // Ensure no option is pre-selected
}

protected void btnSubmit_Click(object sender, EventArgs e)
{
    // Check if an option was selected
    if (rblOptions.SelectedIndex == -1)
    {
        lblResult.Text = "Please select an answer!";
        lblResult.ForeColor = System.Drawing.Color.Orange;
        return;
    }

    // Retrieve the current question from Session
    TriviaQuestion currentQ = (TriviaQuestion)Session["CurrentQuestion"];
    string selectedAnswer = rblOptions.SelectedValue;

    // Check if the selected answer is correct
    if (selectedAnswer == currentQ.CorrectAnswer)
    {
        lblResult.Text = "Correct! ??";
        lblResult.ForeColor = System.Drawing.Color.Green;
    }
    else
    {
        lblResult.Text = $"Incorrect. The right answer was: {currentQ.CorrectAnswer}";
        lblResult.ForeColor = System.Drawing.Color.Red;
    }

    btnSubmit.Visible = false; // Hide submit button
    btnNext.Visible = true;    // Show next button
}

protected void btnNext_Click(object sender, EventArgs e)
{
    // Reset to mode selection or load a new question
    // For simplicity, this example goes back to mode selection.
    // You could modify this to load another random question for the *same* mode
    // For that, you'd call LoadRandomQuestion(currentQ.Mode) again and add a "Continue playing" button.
    pnlSelectMode.Visible = true;
    pnlGame.Visible = false;
    lblResult.Text = ""; // Clear result when going back to menu
}
    }
}
