# STRATEGY MEMO: GlobalTech Retail Multi-Lingual Chatbot Upgrade

**To:** GlobalTech Retail Leadership Team  
**From:** Mohamed Fawzy, Junior AI Consultant, NexusGen AI  
**CC:** Marcus Chen, Senior AI Solutions Architect  
**Date:** 17 December 2026  
**Subject:** Generative AI Customer Support Strategy

---

## Section 1: Why Generative AI?

GlobalTech's current rule-based system follows predefined rules and responses. While it works for common questions, it struggles with unexpected requests, different ways of expressing the same issue, and multilingual conversations.

Discriminative models classify information or predict outcomes, while generative models can create new content, such as natural-sounding answers and translations.

We recommend using a generative model like Gemini because it can understand different customer requests, respond in multiple languages, and handle follow-up questions more naturally without needing a separate rule for every situation.

For important matters such as refunds, warranties, and compensation, the chatbot should use approved company information or refer customers to a human representative rather than guess.

## Section 2: Prompting Strategy

Negative prompting means telling the AI what it must avoid, not just what it should do.

For GlobalTech, our prompt will instruct the chatbot:

- Do not use slang, profanity, insults, or aggressive language.
- Do not provide legal advice.
- Do not invent company policies or make unsupported promises.
- Do not present uncertain information as fact.
- Do not request unnecessary sensitive information.

The chatbot should remain polite, professional, and helpful, even when dealing with angry customers. If it cannot answer confidently, it should explain the limitation and offer to connect the customer with a human agent.

These instructions help reduce inappropriate responses and hallucinations, but they cannot guarantee complete safety. We should also use approved information sources, monitor responses, and review sensitive cases before expanding the system.

## Section 3: Evaluation Plan

We will evaluate translation quality and customer conversations separately because each requires a different approach.

**Translation Evaluation – BLEU Score**

The provided `sample_translations.csv` contains 20 English sentences, their reference French translations, and machine-generated French translations.

We will use the BLEU score to compare the machine translations against the reference translations. It measures how closely their wording matches by comparing groups of words.

We will use the score to compare translation quality across model versions. However, BLEU is not perfect: a translation can have different wording but still communicate the correct meaning. Therefore, human review should also be used to check accuracy, fluency, and meaning.

**Chat Evaluation – Human Review and A/B Testing**

BLEU is not suitable for open-ended conversations because there can be many correct ways to answer the same question. Matching a reference sentence does not necessarily mean the response is helpful or accurate.

Instead, human reviewers should evaluate conversations based on accuracy, helpfulness, tone, language quality, and compliance with company policies.

We should also conduct A/B testing by comparing the existing support system with the Gemini-powered chatbot. We can measure customer satisfaction, resolution rates, response times, and the number of incorrect or inappropriate responses.

The chatbot should only be introduced gradually once it meets the agreed quality and safety standards. 