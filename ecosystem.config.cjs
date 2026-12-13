/**
 * PM2 process config — runs OutreachFlow as a background daemon.
 *   start:  pm2 start ecosystem.config.cjs
 *   status: pm2 status        logs: pm2 logs outreachflow
 *   stop:   pm2 stop outreachflow
 */
module.exports = {
  apps: [
    {
      name: "outreachflow",
      cwd: __dirname,
      script: "node_modules/next/dist/bin/next",
      args: "start -p 3006",
      env: {
        NODE_ENV: "production",
        NEXT_DIST_DIR: ".next-prod",
      },
      autorestart: true, // crash → back up in ~2s
      max_restarts: 50,
      restart_delay: 2000,
      out_file: "logs/pm2-out.log",
      error_file: "logs/pm2-err.log",
      merge_logs: true,
      time: true,
    },
  ],
};
