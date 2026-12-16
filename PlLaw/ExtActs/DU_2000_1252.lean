import PlLaw.Ext

/-! DU/2000/1252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2025/1191" => .obowiazujacy
  | "DU/2026/331" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/939"⟩, ⟨7, "DU/1982/210"⟩, ⟨12, "DU/1974/141"⟩, ⟨38, "DU/1994/591"⟩, ⟨60, "DU/2011/1175"⟩, ⟨84, "DU/2015/1513"⟩, ⟨108, "DU/2017/1089"⟩, ⟨163, "DU/2016/996"⟩, ⟨191, "DU/2000/1037"⟩, ⟨220, "DU/2016/996"⟩, ⟨241, "DU/2016/996"⟩, ⟨287, "DU/2006/1119"⟩, ⟨374, "DU/2016/996"⟩, ⟨399, "DU/2026/331"⟩, ⟨402, "DU/2000/1252"⟩, ⟨403, "DU/2003/844"⟩, ⟨408, "DU/2025/1191"⟩, ⟨416, "DU/2015/1513"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1994/369"⟩, ⟨11, "DU/1990/19"⟩, ⟨331, "DU/1994/369"⟩, ⟨397, "DU/1994/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1252
