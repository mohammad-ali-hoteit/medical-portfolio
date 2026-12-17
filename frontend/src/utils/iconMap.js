const ICON_CLASS_MAP = {
  clipboard: 'bi bi-clipboard-data',
  gem: 'bi bi-gem',
  inbox: 'bi bi-inboxes',
  vial: 'bi bi-eyedropper',
  'pump-medical': 'bi bi-capsule',
  'heart-pulse': 'bi bi-heart-pulse',
  'user-doctor': 'bi bi-person-badge',
  hospital: 'bi bi-hospital',
  flask: 'bi bi-flask',
  award: 'bi bi-award',
  pills: 'bi bi-capsule-pill',
  'hospital-user': 'bi bi-hospital',
  dna: 'bi bi-activity',
  wheelchair: 'bi bi-universal-access',
  'notes-medical': 'bi bi-file-earmark-medical',
};

export function getIconClass(iconKey) {
  return ICON_CLASS_MAP[iconKey] || 'bi bi-plus-circle';
}