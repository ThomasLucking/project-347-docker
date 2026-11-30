// PUBLIC_DEBUG est injecté par Rsbuild (variables préfixées PUBLIC_)
export const DEBUG = import.meta.env.PUBLIC_DEBUG === 'true';

export const debugLog = (...args: unknown[]) => {
  if (DEBUG) console.log('[DEBUG]', ...args);
};
