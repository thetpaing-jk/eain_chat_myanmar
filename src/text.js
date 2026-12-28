export const formatNumber = (value) => String(value).replace(/\d/g, (digit) => '၀၁၂၃၄၅၆၇၈၉'[digit]);

export const escape = (value) => String(value ?? '').replace(/[&<>"']/g, (char) => ({
  '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
})[char]);
