(() => {
  const search = document.querySelector('#edition-search');
  const list = document.querySelector('#edition-list');
  const status = document.querySelector('#edition-search-status');
  if (!search || !list || !status) return;

  const editions = Array.from(list.querySelectorAll('li'));
  const updateResults = () => {
    const query = search.value.trim().toLocaleLowerCase();
    let visible = 0;

    for (const edition of editions) {
      const matches = edition.textContent.toLocaleLowerCase().includes(query);
      edition.hidden = !matches;
      if (matches) visible += 1;
    }

    status.textContent = query
      ? `${visible} of ${editions.length} editions shown`
      : `${editions.length} editions available`;
  };

  search.addEventListener('input', updateResults);
  updateResults();
  search.closest('.edition-search').hidden = false;
})();
