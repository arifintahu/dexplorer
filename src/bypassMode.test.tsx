import { Provider } from 'react-redux'
import { MemoryRouter } from 'react-router-dom'
import { fireEvent, render, screen, waitFor } from '@testing-library/react'
import App from './App'
import { store } from '@/store'
import { setConnectState, setRPCAddress } from '@/store/connectSlice'
import { ThemeProvider } from '@/theme/ThemeProvider'
import TopNavigation from '@/components/Layout/TopNavigation'

const RPC = 'http://localhost:26657'

vi.mock('@/config', () => ({
  config: {
    rpcAddress: 'http://localhost:26657',
    chainName: 'Local Chain',
    isBypassMode: true,
  },
}))

const renderNav = () =>
  render(
    <Provider store={store}>
      <ThemeProvider>
        <MemoryRouter>
          <TopNavigation />
        </MemoryRouter>
      </ThemeProvider>
    </Provider>
  )

describe('bypass mode locks the endpoint', () => {
  beforeEach(() => {
    localStorage.clear()
    store.dispatch(setRPCAddress(RPC))
    store.dispatch(setConnectState(true))
  })

  afterEach(() => {
    store.dispatch(setConnectState(false))
    store.dispatch(setRPCAddress(''))
    window.history.pushState({}, '', '/')
  })

  it('hides Disconnect and keeps the RPC switcher closed', () => {
    renderNav()

    expect(
      screen.queryByRole('button', { name: 'Disconnect' })
    ).not.toBeInTheDocument()

    const status = screen.getByRole('button', { name: /connected/i })
    expect(status).toBeDisabled()
    expect(status).toHaveAttribute('title', `Locked to ${RPC}`)

    fireEvent.click(status)
    expect(screen.queryByText('RPC Connection')).not.toBeInTheDocument()
  })

  it('redirects /connect to the dashboard instead of reconnecting', async () => {
    window.history.pushState({}, '', '/connect')
    render(<App />)

    await waitFor(() => expect(window.location.pathname).toBe('/'))
    expect(screen.queryByText(/Connecting to/)).not.toBeInTheDocument()
  })
})
