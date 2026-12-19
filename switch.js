let versions = [];
const linkTag = document.getElementById('theme-style');
const btn = document.getElementById('version-switch');

function setVersion(file) {
  linkTag.href = `versions/${file}`;
  const currentIdx = versions.indexOf(file);
  const nextFile = versions[(currentIdx + 1) % versions.length];
  btn.textContent = `${file.replace('.css', '')} -> ${nextFile.replace('.css', '')}`;
  localStorage.setItem('siteVersion', file);
}

function nextVersion() {
  if (!versions.length) return;
  const current = localStorage.getItem('siteVersion') || versions[0];
  const nextIdx = (versions.indexOf(current) + 1) % versions.length;
  setVersion(versions[nextIdx]);
}

btn.addEventListener('click', nextVersion);

fetch('versions/versions.json')
  .then(res => res.json())
  .then(list => {
    versions = list;
    const saved = localStorage.getItem('siteVersion');
    const initial = versions.includes(saved) ? saved : versions[versions.length - 1];
    setVersion(initial);
  });
