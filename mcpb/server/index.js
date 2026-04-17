#!/usr/bin/env node
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import { server } from './server.js';

console.error('Starting Klaviyo API MCP server...');

const transport = new StdioServerTransport();
await server.connect(transport);
