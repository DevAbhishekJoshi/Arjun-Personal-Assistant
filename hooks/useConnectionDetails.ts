import { useEffect, useState } from 'react';

const API_BASE_URL = process.env.EXPO_PUBLIC_API_BASE_URL?.replace(/\/$/, '');
const TOKEN_ENDPOINT = API_BASE_URL ? `${API_BASE_URL}/getToken` : undefined;
const LIVEKIT_CLOUD_URL = process.env.EXPO_PUBLIC_LIVEKIT_URL;

/**
 * Retrieves a LiveKit token from the configured token service and returns
 * the connection details required by the LiveKit client.
 */
export function useConnectionDetails(userId?: string): ConnectionDetails | undefined {
  const [details, setDetails] = useState<ConnectionDetails | undefined>();

  useEffect(() => {
    let cancelled = false;

    fetchToken(userId).then(connectionDetails => {
      if (!cancelled) {
        setDetails(connectionDetails);
      }
    });

    return () => {
      cancelled = true;
    };
  }, [userId]);

  return details;
}

export async function fetchToken(userId?: string): Promise<ConnectionDetails | undefined> {
  if (!TOKEN_ENDPOINT || !LIVEKIT_CLOUD_URL) {
    console.error('[ConnectionDetails] Missing API or LiveKit configuration');
    return undefined;
  }

  const participantName = userId || 'default_user';
  const requestUrl = `${TOKEN_ENDPOINT}?name=${encodeURIComponent(participantName)}`;

  try {
    const response = await fetch(requestUrl);

    if (!response.ok) {
      console.error('[ConnectionDetails] Token request failed:', response.status);
      return undefined;
    }

    const data = await response.json();

    if (typeof data.token !== 'string' || !data.token) {
      console.error('[ConnectionDetails] Token service returned an invalid response');
      return undefined;
    }

    return {
      url: LIVEKIT_CLOUD_URL,
      token: data.token,
    };
  } catch (error) {
    console.error(
      '[ConnectionDetails] Unable to retrieve connection details:',
      error instanceof Error ? error.message : 'Unknown error',
    );
    return undefined;
  }
}

export type ConnectionDetails = {
  url: string;
  token: string;
};
