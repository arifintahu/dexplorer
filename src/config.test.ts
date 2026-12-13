import { resolveConfig } from './config'

describe('resolveConfig', () => {
  it('is not in bypass mode without any RPC address', () => {
    expect(resolveConfig(undefined, {})).toEqual({
      rpcAddress: '',
      chainName: '',
      isBypassMode: false,
    })
  })

  it('uses build-time env when no runtime config is present', () => {
    expect(
      resolveConfig(undefined, {
        RPC_ADDRESS: 'https://rpc.example',
        CHAIN_NAME: 'Example',
      })
    ).toEqual({
      rpcAddress: 'https://rpc.example',
      chainName: 'Example',
      isBypassMode: true,
    })
  })

  it('prefers the runtime config over build-time env', () => {
    expect(
      resolveConfig(
        { rpcAddress: 'http://localhost:26657', chainName: 'Local' },
        { RPC_ADDRESS: 'https://rpc.example', CHAIN_NAME: 'Example' }
      )
    ).toEqual({
      rpcAddress: 'http://localhost:26657',
      chainName: 'Local',
      isBypassMode: true,
    })
  })

  it('falls back to build-time env when the runtime config is empty', () => {
    expect(
      resolveConfig({}, { RPC_ADDRESS: 'https://rpc.example' })
    ).toMatchObject({ rpcAddress: 'https://rpc.example', isBypassMode: true })
  })

  it('does not mix a runtime RPC address with a build-time chain name', () => {
    expect(
      resolveConfig(
        { rpcAddress: 'http://localhost:26657' },
        { RPC_ADDRESS: 'https://rpc.example', CHAIN_NAME: 'Example' }
      )
    ).toEqual({
      rpcAddress: 'http://localhost:26657',
      chainName: '',
      isBypassMode: true,
    })
  })

  it('trims values and ignores "undefined"/"null" strings', () => {
    expect(
      resolveConfig(
        { rpcAddress: '  http://localhost:26657  ', chainName: 'null' },
        { RPC_ADDRESS: 'undefined' }
      )
    ).toEqual({
      rpcAddress: 'http://localhost:26657',
      chainName: '',
      isBypassMode: true,
    })
  })

  it('ignores non-string runtime values', () => {
    expect(
      resolveConfig({ rpcAddress: 42 } as unknown as object, {})
    ).toMatchObject({ rpcAddress: '', isBypassMode: false })
  })
})
