import PlLaw.Ext

/-! DU/2023/203: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_203
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2016/2259"⟩, ⟨25, "DU/2006/1658"⟩, ⟨48, "DU/2019/1572"⟩, ⟨51, "DU/2004/1291"⟩, ⟨141, "DU/2009/1240"⟩, ⟨145, "DU/1997/484"⟩, ⟨167, "DU/2009/100"⟩, ⟨168, "DU/2009/1240"⟩, ⟨178, "DU/2009/100"⟩, ⟨180, "DU/2009/1240"⟩, ⟨185, "DU/1994/591"⟩, ⟨186, "DU/2009/1240"⟩, ⟨192, "DU/2004/1546"⟩, ⟨193, "DU/1994/591"⟩, ⟨202, "DU/2015/1240"⟩, ⟨210, "DU/2011/1385"⟩, ⟨220, "DU/2016/2259"⟩, ⟨221, "DU/2016/2259"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_203
