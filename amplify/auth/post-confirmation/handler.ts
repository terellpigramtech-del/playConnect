// amplify/auth/post-confirmation/handler.ts
import type { PostConfirmationTriggerHandler } from "aws-lambda";
import { type Schema } from "../../data/resource";
import { Amplify } from "aws-amplify";
import { generateClient } from "aws-amplify/data";
import { env } from "$amplify/env/post-confirmation";

// Configure Amplify inside the isolated Lambda environment
Amplify.configure(
  {
    API: {
      GraphQL: {
        endpoint: env.AMPLIFY_DATA_GRAPHQL_ENDPOINT,
        region: env.AWS_REGION,
        defaultAuthMode: 'iam' // Lambda usually connects via IAM
      }
    }
  },
  {
    Auth: {
      credentialsProvider: {
        getCredentialsAndIdentityId: async () => ({
          credentials: {
            accessKeyId: env.AWS_ACCESS_KEY_ID,
            secretAccessKey: env.AWS_SECRET_ACCESS_KEY,
            sessionToken: env.AWS_SESSION_TOKEN,
          },
        }),
        clearCredentialsAndIdentityId: () => {},
      },
    },
  }
);

const client = generateClient<Schema>();

export const handler: PostConfirmationTriggerHandler = async (event) => {
  // Extract user parameters from Cognito's automatic event payload
  const userEmail = event.request.userAttributes.email;
  const userSub = event.request.userAttributes.sub; // Unique Cognito ID string

  try {
    // Automatically execute a GraphQL mutation to create the Profile table entry
    await client.models.Profile.create({
      email: userEmail,
      profileOwner: `${userSub}::${event.userName}`, 
    });
    
    console.log(`Successfully created a profile record for user: ${userEmail}`);
  } catch (error) {
    console.error("Failed to automatically create profile record:", error);
  }

  // Always return the event object back to Cognito to finish the authorization pipeline
  return event;
};
