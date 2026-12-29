
const {onCall, HttpsError} = require("firebase-functions/v2/https");
const {defineSecret} = require("firebase-functions/params");
const {setGlobalOptions} = require("firebase-functions");

setGlobalOptions({maxInstances: 5});

const groqApiKey = defineSecret("GROQ_API_KEY");

exports.analyzeClothing = onCall(
    {secrets: [groqApiKey]},
    async (request) => {
      // Allow unauthenticated requests only in local emulator.
      if (!request.auth &&
          process.env.FUNCTIONS_EMULATOR !== "true") {
        throw new HttpsError(
            "unauthenticated",
            "Please sign in first.",
        );
      }

      // Get image from Flutter.
      const image = request.data && request.data.image;

      if (typeof image !== "string" ||
          !/^data:image\/(jpeg|png|webp);base64,/.test(image) ||
          image.length > 4000000) {
        throw new HttpsError(
            "invalid-argument",
            "Please provide a valid, smaller image.",
        );
      }

      try {
        const response = await fetch(
            "https://api.groq.com/openai/v1/chat/completions",
            {
              method: "POST",
              headers: {
                "Authorization": `Bearer ${groqApiKey.value()}`,
                "Content-Type": "application/json",
              },
              body: JSON.stringify({
                model: "qwen/qwen3.8-27b",
                messages: [
                  {
                    role: "user",
                    content: [
                      {
                        type: "text",
                        text: "Identify the main clothing item in the image. " +
                          "Return JSON with name, category, and color. " +
                          "The category MUST be exactly one of these: " +
                          "T-Shirts, Shirts, Pants, Jackets, Hoodies, " +
                          "Pullovers, Shorts, Skirts, Dresses & One-Piece, " +
                          "Sets & Co-ords, Footwear, Accessories, " +
                          "Activewear. " +
                          "Choose the closest matching category.",
                      },
                      {
                        type: "image_url",
                        image_url: {url: image},
                      },
                    ],
                  },
                ],
                response_format: {type: "json_object"},
                max_completion_tokens: 1024,
              }),
            },
        );

        if (!response.ok) {
          const errorText = await response.text();

          console.error(
              "Groq API Error:",
              response.status,
              errorText,
          );

          throw new Error("Groq API request failed");
        }

        const result = await response.json();
        const clothing = JSON.parse(
            result.choices[0].message.content,
        );

        return {
          name: clothing.name || "",
          category: clothing.category || "",
          color: clothing.color || "",
        };
      } catch (error) {
        console.error("Clothing analysis failed:", error);

        throw new HttpsError(
            "internal",
            "Could not analyse the clothing image.",
        );
      }
    },
);
