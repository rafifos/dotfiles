#!/usr/bin/env zsh
# Sends npm, pnpm and yarn through npq-hero to audit a package before the
# install.
# @see: https://github.com/lirantal/npq#embed-in-your-day-to-day
alias npm='npq-hero'
alias pnpm='NPQ_PKG_MGR=pnpm npq-hero'
alias yarn='NPQ_PKG_MGR=yarn npq-hero'
