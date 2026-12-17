using System;
using System.Collections.Generic;
using System.Text;

namespace TypingSpeedTest
{
    /// <summary>
    /// Static, in-memory bank of practice paragraphs.
    /// No database is used anywhere in this project - paragraphs live in code.
    /// </summary>
    public static class ParagraphBank
    {
        private static readonly Random Rng = new Random();

        /// <summary>
        /// Assumed worst-case typing speed used to size the text so that even a
        /// fast typist does not run out of paragraph before the timer ends.
        /// 120 WPM = 120 * 5 = 600 characters/minute.
        /// </summary>
        private const int CharsPerMinuteBuffer = 600;

        /// <summary>
        /// Builds a paragraph whose length is scaled to the chosen test
        /// duration by joining as many random paragraphs as needed.
        /// 30s -> short text, 5 min -> long text (several paragraphs joined).
        /// </summary>
        public static string GetParagraphForDuration(int durationSeconds)
        {
            double minutes = durationSeconds / 60.0;
            int minChars = (int)Math.Ceiling(minutes * CharsPerMinuteBuffer) + 60;

            var usedIndexes = new HashSet<int>();
            var sb = new StringBuilder();

            while (sb.Length < minChars)
            {
                int idx = PickNextIndex(usedIndexes);
                usedIndexes.Add(idx);

                if (sb.Length > 0) sb.Append(' ');
                sb.Append(Paragraphs[idx]);
            }

            return sb.ToString();
        }

        private static int PickNextIndex(HashSet<int> alreadyUsed)
        {
            // Once every paragraph has been used at least once, allow repeats
            // (only matters for very long durations like 5 minutes).
            if (alreadyUsed.Count >= Paragraphs.Count)
            {
                return Rng.Next(Paragraphs.Count);
            }

            int idx;
            do
            {
                idx = Rng.Next(Paragraphs.Count);
            } while (alreadyUsed.Contains(idx));

            return idx;
        }

        public static readonly List<string> Paragraphs = new List<string>
        {
            "The quick brown fox jumps over the lazy dog while the sun sets slowly behind the distant mountains, painting the sky in shades of orange and pink.",

            "Typing quickly and accurately is a skill that improves with regular practice. The more you type every day, the faster and more confident you become.",

            "Technology has changed the way people communicate, work, and learn. Computers, smartphones, and the internet have made information available to everyone instantly.",

            "A journey of a thousand miles begins with a single step. Every big achievement in life starts small, so never be afraid to begin something new.",

            "Programming is the art of telling a computer what to do in a language it understands. Good programmers write code that other humans can also read easily.",

            "The weather today is bright and sunny, with a gentle breeze blowing through the trees. It is the perfect day for a long walk in the park.",

            "Reading books regularly helps improve vocabulary, focus, and imagination. A good story can transport you to another world without ever leaving your chair.",

            "Practice does not make perfect, but it does make progress. Every mistake you make while learning is simply another step toward mastering a new skill.",

            "The ocean covers more than seventy percent of the surface of the earth and is home to millions of species that we have not even discovered yet.",

            "Time management is one of the most valuable skills a person can develop. Planning your day well can help you achieve more with much less stress.",

            "Artificial intelligence is transforming industries around the world, from healthcare and education to transportation and entertainment, at a remarkable pace.",

            "A healthy mind lives in a healthy body. Regular exercise, a balanced diet, and enough sleep are the foundations of a happy and productive life.",

            "The library was silent except for the soft turning of pages and the occasional whisper between students studying quietly for their final examinations.",

            "Music has the power to change our mood instantly. A single song can bring back memories, lift our spirits, or help us relax after a long day.",

            "Success is not final and failure is not fatal; it is the courage to continue that truly counts in the end, no matter how difficult the path.",

            "The chef carefully chopped the fresh vegetables and added them to the sizzling pan, filling the kitchen with a wonderful aroma of herbs and spices.",

            "Space exploration continues to inspire scientists and dreamers alike, pushing the boundaries of what humanity believes is possible beyond our own planet.",

            "Good communication is the foundation of every strong relationship, whether it is between friends, family members, or colleagues at work.",

            "The old wooden bridge creaked softly as the travelers crossed the river, admiring the beautiful green valley stretching out on either side.",

            "Learning a new language opens doors to new cultures, new friendships, and new ways of thinking about the world around you."
        };

    }
}
