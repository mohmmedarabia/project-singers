using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project_singers
{
    public partial class Game : System.Web.UI.Page
    {
        [Serializable]
        public class TriviaQuestion
        {
            public int Mode { get; set; } // 1: Match Singer, 2: Complete Lyric, 3: Who Am I
            public string QuestionText { get; set; }
            public List<string> Options { get; set; } // Multiple choice options
            public string CorrectAnswer { get; set; }
        }

        private List<TriviaQuestion> AllQuestions = new List<TriviaQuestion>
        {
            // Mode 1
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Alf Leila Wa Leila' (ألف ليلة وليلة)?", Options = new List<string> { "Fairuz", "Oum Kalthoum", "Sabah Fakhri", "George Wassouf" }, CorrectAnswer = "Oum Kalthoum" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who is famous for 'Ahwak' (أهواك)?", Options = new List<string> { "Wadih Alsafi", "Abdalhaleem Hafez", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "Abdalhaleem Hafez" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which artist sang 'Zay El Hawa' (زي الهوا)?", Options = new List<string> { "Abdalhaleem Hafez", "Oum Kalthoum", "Fairuz", "George Wassouf" }, CorrectAnswer = "Abdalhaleem Hafez" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who performed 'Ana Wel Aazab Hawak' (أنا والعذاب وهواك)?", Options = new List<string> { "Melhem Barakat", "Fairuz", "Wadih Alsafi", "George Wassouf" }, CorrectAnswer = "Melhem Barakat" },
            new TriviaQuestion { Mode = 1, QuestionText = "The iconic song 'Ana Ba'asheqak' (أنا بعشقك) is by?", Options = new List<string> { "Fairuz", "Melhem Barakat", "Sabah Fakhri", "George Wassouf" }, CorrectAnswer = "Melhem Barakat" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Jebaly' (جيبالي)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Oum Kalthoum", "Wadih Alsafi" }, CorrectAnswer = "Sabah Fakhri" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which singer is known for 'El Hawa Ghalab' (الهوى غلاب)?", Options = new List<string> { "Oum Kalthoum", "Fairuz", "Abdalhaleem Hafez", "Wadih Alsafi" }, CorrectAnswer = "Oum Kalthoum" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Saken Khayali' (ساكن خيالي)?", Options = new List<string> { "George Wassouf", "Abdalhaleem Hafez", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "George Wassouf" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which singer famously performed 'Betwannes Beek' (بتونس بيك)?", Options = new List<string> { "Sabah Fakhri", "Oum Kalthoum", "Wadih Alsafi", "George Wassouf" }, CorrectAnswer = "George Wassouf" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who is known for 'Bhebbak Ya Lebanon' (بحبك يا لبنان)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Wadih Alsafi", "Melhem Barakat" }, CorrectAnswer = "Fairuz" },
            new TriviaQuestion { Mode = 1, QuestionText = "The song 'Ya Dara Douri' (يا دارة دوري) is by?", Options = new List<string> { "Wadih Alsafi", "Fairuz", "Melhem Barakat", "Sabah Fakhri" }, CorrectAnswer = "Fairuz" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Hawwa Ya Hawwa' (هوا يا هوا)?", Options = new List<string> { "Fairuz", "Sabah Fakhri", "Wadih Alsafi", "Abdalhaleem Hafez" }, CorrectAnswer = "Sabah Fakhri" },
            new TriviaQuestion { Mode = 1, QuestionText = "Which artist famously performed 'Ya Wardat El Houb' (يا وردة الحب)?", Options = new List<string> { "Abdalhaleem Hafez", "Wadih Alsafi", "George Wassouf", "Oum Kalthoum" }, CorrectAnswer = "Wadih Alsafi" },
            new TriviaQuestion { Mode = 1, QuestionText = "Who sang 'Asmar ya Asmarani' (أسمر يا أسمراني)?", Options = new List<string> { "Abdalhaleem Hafez", "Fairuz", "George Wassouf", "Oum Kalthoum" }, CorrectAnswer = "Abdalhaleem Hafez" },

            // Mode 2
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Fairuz): أعطني الناي وغنِّ...", Options = new List<string> { "فالغنّا سرّ الوجود", "فالعود صديق الروح", "فالموسيقى دواء القلوب", "فالنغم يحيي النفوس" }, CorrectAnswer = "فالغنّا سرّ الوجود" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Oum Kalthoum): أنت عمري اللي إبتدا ...", Options = new List<string> { "بنوره صباحه", "بمجدك ليالي", "بنورك صباحه", "بفجرك أيامي" }, CorrectAnswer = "بنورك صباحه" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Abdalhaleem Hafez): أهواك وأتمنى لو ...", Options = new List<string> { "أراك كل حين", "أنساك يوماً ما", "أن أكون قربك", "أن أكون مع الفرح" }, CorrectAnswer = "أنساك يوماً ما" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Melhem Barakat): على بابي واقف قمرين ...", Options = new List<string> { "واحد شمس والتاني قمر", "واحد أنت والتاني أنت", "واحد أنا والتاني قلبك", "واحد عم يستنا" }, CorrectAnswer = "واحد أنت والتاني أنت" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Wadih Alsafi): على رمش عيونها ...", Options = new List<string> { "قابلتني عينيها", "بكل سهولة قلبي مال", "وعنيها رميوني", "قابلت هوى" }, CorrectAnswer = "قابلت هوى" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (Sabah Fakhri): خمرة الحب اسقنيها ...", Options = new List<string> { "مداماً من ريقِك", "يا روحي يا عيوني", "بكأسٍ من يدك", "فالشوق لا ينتهي" }, CorrectAnswer = "بكأسٍ من يدك" },
            new TriviaQuestion { Mode = 2, QuestionText = "Complete the lyric (George Wassouf): كلام الناس لا بيقدم ...", Options = new List<string> { "ولا بيأخر", "ولا بيغيرني", "ولا بيزيد همي", "ولا بيرجعني" }, CorrectAnswer = "ولا بيأخر" },

            // Mode 3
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
            // Restrict to logged-in users only
            if (Session["uName"] == null || Session["uName"].ToString() == "אורח")
            {
                Response.Redirect("LogIn.aspx");
                return;
            }

            if (!IsPostBack)
            {
                Session["CurrentQuestion"] = null;
            }
        }

        protected void btnStart_Click(object sender, EventArgs e)
        {
            int selectedMode = int.Parse(ddlModes.SelectedValue);
            LoadRandomQuestion(selectedMode);

            pnlSelectMode.Visible = false;
            pnlGame.Visible = true;
            lblResult.Text = "";
            btnSubmit.Visible = true;
            btnNext.Visible = false;
            btnBackToMenu.Visible = false;
        }

        private void LoadRandomQuestion(int mode)
        {
            var modeQuestions = AllQuestions.Where(q => q.Mode == mode).ToList();

            if (!modeQuestions.Any())
            {
                lblQuestion.Text = "No questions available for this mode. Please select another.";
                rblOptions.DataSource = null;
                rblOptions.DataBind();
                btnSubmit.Visible = false;
                btnNext.Visible = true;
                btnBackToMenu.Visible = true;
                return;
            }

            Random rnd = new Random();
            TriviaQuestion selectedQuestion = modeQuestions[rnd.Next(modeQuestions.Count)];

            Session["CurrentQuestion"] = selectedQuestion;

            lblQuestion.Text = selectedQuestion.QuestionText;
            rblOptions.DataSource = selectedQuestion.Options;
            rblOptions.DataBind();
            rblOptions.ClearSelection();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (rblOptions.SelectedIndex == -1)
            {
                lblResult.Text = "Please select an answer!";
                lblResult.ForeColor = System.Drawing.Color.Orange;
                return;
            }

            TriviaQuestion currentQ = (TriviaQuestion)Session["CurrentQuestion"];
            string selectedAnswer = rblOptions.SelectedValue;

            if (selectedAnswer == currentQ.CorrectAnswer)
            {
                lblResult.Text = "Correct!";
                lblResult.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblResult.Text = "Incorrect. The right answer was: " + currentQ.CorrectAnswer;
                lblResult.ForeColor = System.Drawing.Color.Red;
            }

            btnSubmit.Visible = false;
            btnNext.Visible = true;
            btnBackToMenu.Visible = true;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            TriviaQuestion currentQ = (TriviaQuestion)Session["CurrentQuestion"];
            if (currentQ != null)
            {
                LoadRandomQuestion(currentQ.Mode);
                lblResult.Text = "";
                btnSubmit.Visible = true;
                btnNext.Visible = false;
                btnBackToMenu.Visible = false;
            }
        }

        protected void btnBackToMenu_Click(object sender, EventArgs e)
        {
            pnlSelectMode.Visible = true;
            pnlGame.Visible = false;
            lblResult.Text = "";
            Session["CurrentQuestion"] = null;
        }
    }
}
