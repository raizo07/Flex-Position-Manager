"use client";

// WalletConnect/AppKit disabled - using minimal wagmi setup
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import React, { type ReactNode } from "react";
import { createConfig, http, WagmiProvider } from "wagmi";
import { unichain } from "viem/chains";

const queryClient = new QueryClient();

// Minimal wagmi config without WalletConnect
const wagmiConfig = createConfig({
  chains: [unichain],
  transports: {
    [unichain.id]: http(),
  },
});

function Web3Provider({
  children,
  cookies,
}: {
  children: ReactNode;
  cookies: string | null;
}) {
  return (
    <WagmiProvider config={wagmiConfig}>
      <QueryClientProvider client={queryClient}>{children}</QueryClientProvider>
    </WagmiProvider>
  );
}

export default Web3Provider;
