document.querySelectorAll('.share-button').forEach((button) => {
  button.addEventListener('click', async () => {
    const status = button.parentElement.querySelector('.share-status');
    try {
      const designUrl = new URL(window.location.href);
      designUrl.hash = '';
      await navigator.clipboard.writeText(designUrl.href);
      status.textContent = 'Link copied. Ready to share.';
    } catch {
      status.textContent = 'Copy the address from your browser to share this design.';
    }
  });
});
