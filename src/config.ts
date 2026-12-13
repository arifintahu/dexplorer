// Configuration for the application.
// Bypass mode can be set in two ways; the first one found wins:
//   1. Runtime: window.__DEXPLORER_CONFIG__, loaded from /config.js. The Docker
//      image writes that file from DEXPLORER_* env vars at container start.
//   2. Build time: RPC_ADDRESS / CHAIN_NAME, injected by Vite.

export interface RuntimeConfig {
  rpcAddress?: string
  chainName?: string
}

export interface AppConfig {
  rpcAddress: string
  chainName: string
  isBypassMode: boolean
}

interface BuildEnv {
  RPC_ADDRESS?: string
  CHAIN_NAME?: string
}

declare global {
  interface Window {
    __DEXPLORER_CONFIG__?: RuntimeConfig
  }
}

const normalizeEnvValue = (value: unknown) => {
  if (typeof value !== 'string') return ''

  const trimmedValue = value.trim()
  if (
    !trimmedValue ||
    trimmedValue === 'undefined' ||
    trimmedValue === 'null'
  ) {
    return ''
  }

  return trimmedValue
}

export const resolveConfig = (
  runtime: RuntimeConfig | undefined,
  buildEnv: BuildEnv
): AppConfig => {
  const runtimeRpc = normalizeEnvValue(runtime?.rpcAddress)
  // Name and address come from the same source so they never mismatch.
  const rpcAddress = runtimeRpc || normalizeEnvValue(buildEnv.RPC_ADDRESS)
  const chainName = runtimeRpc
    ? normalizeEnvValue(runtime?.chainName)
    : normalizeEnvValue(buildEnv.CHAIN_NAME)

  return {
    rpcAddress,
    chainName,
    isBypassMode: Boolean(rpcAddress),
  }
}

export const config: AppConfig = resolveConfig(
  typeof window !== 'undefined' ? window.__DEXPLORER_CONFIG__ : undefined,
  {
    RPC_ADDRESS: process.env.RPC_ADDRESS,
    CHAIN_NAME: process.env.CHAIN_NAME,
  }
)
