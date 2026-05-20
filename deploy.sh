#!/bin/bash
set -e
npm run build
netlify deploy --prod --dir dist
