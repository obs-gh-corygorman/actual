import { run as runMigrations } from './src/migrations.js';

runMigrations()
  .then(() => {
    // Import the app here because initial migrations need to be run first - they are dependencies of the app.js
    // OpenTelemetry is initialized within the app.js module
    import('./src/app.js').then(app => app.run()); // run the app
  })
  .catch(err => {
    console.log('Error starting app:', err);
    process.exit(1);
  });
