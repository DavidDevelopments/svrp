// Dracula quiet startup: keep diagnostics, suppress routine script/browser logging.
(() => {
    if (globalThis.__drQuietConsole) return;
    globalThis.__drQuietConsole = true;
    const diagnostic = /error|fail|exception|invalid|traceback|not found|missing|unable|cannot|could not|timed out|timeout|denied|refused|fatal|corrupt|does not exist|not started/i;
    for (const method of ['log', 'info', 'debug']) {
        const original = console[method].bind(console);
        console[method] = (...args) => {
            if (typeof args[0] === 'string' && /\[debug|\/status\]/i.test(args[0])) return;
            if (args.some(value => value instanceof Error || (typeof value === 'string' && diagnostic.test(value)))) original(...args);
        };
    }
    // console.error, console.warn, uncaught exceptions and promise rejections stay available.
})();
