/**
 * Connects a button to an async action.
 * Expects .btn__label elements with data-for="idle|loading|success|error".
 *
 * @param {HTMLButtonElement} button
 * @param {() => Promise<unknown>} action
 * @param {{
 *   status: HTMLElement,
 *   messages: { loading: string, success: string, error: string },
 *   holdMs?: number
 * }} options status must already be in the page with role="status"
 */
export function bindAction(button, action, { status, messages, holdMs = 1500 }) {
  let busy = false;
  let timer;

  const show = (state) => {
    button.dataset.state = state;
    if (state === 'loading') button.setAttribute('aria-disabled', 'true');
    else button.removeAttribute('aria-disabled');
    if (messages[state]) status.textContent = messages[state];
  };

  button.addEventListener('click', async (event) => {
    event.preventDefault();
    if (busy) return;
    busy = true;
    clearTimeout(timer);
    show('loading');
    try {
      await action();
      show('success');
      navigator.vibrate?.(10);
      timer = setTimeout(() => {
        show('idle');
        status.textContent = '';
      }, holdMs);
    } catch {
      show('error');
    } finally {
      busy = false;
    }
  });
}
