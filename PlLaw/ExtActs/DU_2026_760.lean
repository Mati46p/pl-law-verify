import PlLaw.Ext

/-! DU/2026/760: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_760
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1990/179"⟩, ⟨12, "DU/2019/125"⟩, ⟨73, "DU/2011/1371"⟩, ⟨79, "DU/1997/555"⟩, ⟨80, "DU/1997/555"⟩, ⟨81, "DU/1997/555"⟩, ⟨82, "DU/1997/553"⟩, ⟨83, "DU/2016/904"⟩, ⟨152, "DU/1990/179"⟩, ⟨158, "DU/2013/628"⟩, ⟨159, "DU/2013/628"⟩, ⟨160, "DU/2013/628"⟩, ⟨177, "DU/2012/161"⟩, ⟨181, "DU/2003/1176"⟩, ⟨185, "DU/2013/1650"⟩, ⟨210, "DU/2019/125"⟩, ⟨215, "DU/1960/168"⟩, ⟨235, "DU/2018/1000"⟩, ⟨261, "DU/1990/179"⟩, ⟨284, "DU/1997/555"⟩, ⟨287, "DU/2000/580"⟩, ⟨292, "DU/2011/1371"⟩, ⟨298, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_760
