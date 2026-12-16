import PlLaw.Ext

/-! DU/2026/203: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_203
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨1, "DU/1991/425"⟩, ⟨9, "DU/1997/152"⟩, ⟨12, "DU/2003/1176"⟩, ⟨33, "DU/2003/2255"⟩, ⟨47, "DU/2004/593"⟩, ⟨51, "DU/2004/2135"⟩, ⟨57, "DU/2010/675"⟩, ⟨60, "DU/2010/1427"⟩, ⟨64, "DU/2011/887"⟩, ⟨70, "DU/2003/1176"⟩, ⟨70, "DU/2010/1427"⟩, ⟨70, "DU/2016/195"⟩, ⟨71, "DU/2011/1039"⟩, ⟨74, "DU/2013/1650"⟩, ⟨99, "DU/2016/195"⟩, ⟨114, "DU/2017/59"⟩, ⟨115, "DU/2018/1668"⟩, ⟨116, "DU/2021/255"⟩, ⟨117, "DU/2022/583"⟩, ⟨166, "DU/2003/1176"⟩, ⟨168, "DU/2003/1176"⟩, ⟨169, "DU/2003/1176"⟩, ⟨172, "DU/2010/1427"⟩, ⟨179, "DU/2003/1176"⟩, ⟨208, "DU/2024/858"⟩, ⟨215, "DU/2025/621"⟩, ⟨252, "DU/2019/1818"⟩, ⟨293, "DU/1997/943"⟩, ⟨296, "DU/2009/1240"⟩, ⟨306, "DU/2018/647"⟩, ⟨310, "DU/1960/168"⟩, ⟨327, "DU/1991/24"⟩, ⟨338, "DU/2008/1458"⟩, ⟨372, "DU/2024/854"⟩, ⟨372, "DU/1991/350"⟩, ⟨372, "DU/2003/1176"⟩, ⟨372, "DU/2004/2135"⟩, ⟨372, "DU/2011/887"⟩, ⟨372, "DU/2016/195"⟩, ⟨372, "DU/2021/255"⟩, ⟨372, "DU/2025/621"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_203
