module.exports = {
  default: {
    requireModule: ['ts-node/register'],
    require: [
      'support/hooks.ts',       // <-- ESTO ES LO QUE FALTA
      'step-definitions/**/*.ts'
    ],
    format: ['progress-bar', 'summary'],
    parallel: 1
  }
}