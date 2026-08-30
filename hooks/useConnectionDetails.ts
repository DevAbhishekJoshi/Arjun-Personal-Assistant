import { useEffect, useState } from 'react';

// ============================================
// VPS CONFIGURATION
// ============================================
// Replace with your VPS IP address or domain
const VPS_IP = '147.93.105.133'; // Update with your VPS IP address
const VPS_PORT = '3001'; // Update if your VPS uses a different port
const VPS_TOKEN_ENDPOINT = `http://${VPS_IP}:${VPS_PORT}/getToken`;

// LiveKit Cloud URL - Replace with your LiveKit Cloud project URL
const LIVEKIT_CLOUD_URL = 'wss://little-engineer-expiriment-1-svyndhbv.livekit.cloud'; // Update with your LiveKit Cloud URL

/**
 * Retrieves a LiveKit token from your VPS and returns connection details.
 *
 * The VPS should return a JSON response with a 'token' field:
 * { "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..." }
 */
export function useConnectionDetails(userId?: string): ConnectionDetails | undefined {
  const [details, setDetails] = useState<ConnectionDetails | undefined>(() => {
    console.log('[ConnectionDetails] Initializing connection details hook');
    return undefined;
  });

  useEffect(() => {
    console.log('[ConnectionDetails] Starting token fetch...');
    fetchToken(userId).then(details => {
      if (details) {
        console.log('[ConnectionDetails] Token fetched successfully');
        console.log('[ConnectionDetails] Server URL:', details.url);
        console.log('[ConnectionDetails] Token length:', details.token.length);
        console.log('[ConnectionDetails] Token preview:', details.token.substring(0, 50) + '...');
      } else {
        console.error('[ConnectionDetails] Failed to fetch token - details are undefined');
      }
      setDetails(details);
    });
  }, [userId]);

  return details;
}

export async function fetchToken(userId?: string): Promise<ConnectionDetails | undefined> {
  const participantName = userId || 'default_user';
  const requestUrl = `${VPS_TOKEN_ENDPOINT}?name=${participantName}`;
  console.log('[fetchToken] Starting token fetch from VPS');
  console.log('[fetchToken] Request URL:', requestUrl);
  console.log('[fetchToken] Participant name:', participantName);
  console.log('[fetchToken] LiveKit URL:', LIVEKIT_CLOUD_URL);

  try {
    const startTime = Date.now();
    // 1. Ask your VPS for a token
    console.log('[fetchToken] Sending fetch request...');
    const response = await fetch(requestUrl);
    const fetchDuration = Date.now() - startTime;

    console.log('[fetchToken] Response received');
    console.log('[fetchToken] Response status:', response.status);
    console.log('[fetchToken] Response statusText:', response.statusText);
    console.log('[fetchToken] Response headers:', JSON.stringify(Object.fromEntries(response.headers.entries())));
    console.log('[fetchToken] Fetch duration:', fetchDuration + 'ms');

    if (!response.ok) {
      const errorText = await response.text().catch(() => 'Unable to read error response');
      console.error('[fetchToken] Failed to fetch token from VPS');
      console.error('[fetchToken] Status:', response.status, response.statusText);
      console.error('[fetchToken] Error response body:', errorText);
      return undefined;
    }

    console.log('[fetchToken] Parsing JSON response...');
    const data = await response.json();
    console.log('[fetchToken] Response data keys:', Object.keys(data));
    console.log('[fetchToken] Response data (token hidden):', { ...data, token: data.token ? '***' + data.token.substring(data.token.length - 10) : undefined });

    if (data.token) {
      const tokenLength = data.token.length;
      console.log('[fetchToken] Token received successfully');
      console.log('[fetchToken] Token length:', tokenLength);
      console.log('[fetchToken] Token preview (first 30 chars):', data.token.substring(0, 30) + '...');

      const connectionDetails = {
        url: LIVEKIT_CLOUD_URL,
        token: data.token,
      };
      console.log('[fetchToken] Connection details prepared');
      return connectionDetails;
    } else {
      console.error('[fetchToken] VPS response missing token field');
      console.error('[fetchToken] Full response data:', JSON.stringify(data, null, 2));
      return undefined;
    }
  } catch (error) {
    console.error('[fetchToken] Exception occurred while fetching token');
    console.error('[fetchToken] Error type:', error instanceof Error ? error.constructor.name : typeof error);
    console.error('[fetchToken] Error message:', error instanceof Error ? error.message : String(error));
    console.error('[fetchToken] Error stack:', error instanceof Error ? error.stack : 'No stack trace');
    if (error instanceof TypeError) {
      console.error('[fetchToken] Network error - possible causes:');
      console.error('[fetchToken]   - VPS server is not reachable');
      console.error('[fetchToken]   - Network connectivity issues');
      console.error('[fetchToken]   - CORS issues (if running on web)');
      console.error('[fetchToken]   - Invalid URL format');
    }
    return undefined;
  }
}

export type ConnectionDetails = {
  url: string;
  token: string;
};
