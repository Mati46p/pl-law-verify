import PlLaw.Ext

/-! DU/2015/238: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_238
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/2005/1538"⟩, ⟨86, "DU/2000/1037"⟩, ⟨94, "DU/1964/93"⟩, ⟨101, "DU/1964/296"⟩, ⟨106, "DU/2019/1572"⟩, ⟨107, "DU/2019/1572"⟩, ⟨111, "DU/1994/627"⟩, ⟨146, "DU/1964/93"⟩, ⟨233, "DU/2017/1089"⟩, ⟨248, "DU/1982/147"⟩, ⟨253, "DU/1964/93"⟩, ⟨263, "DU/2005/1539"⟩, ⟨266, "DU/1994/591"⟩, ⟨424, "DU/2016/996"⟩, ⟨451, "DU/2016/996"⟩, ⟨488, "DU/2005/1539"⟩, ⟨536, "DU/2025/1069"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨534, "DU/1995/420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_238
