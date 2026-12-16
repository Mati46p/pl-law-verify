import PlLaw.Ext

/-! DU/2010/1591: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1591
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1591" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2016/1047" => .uchylony
  | "DU/2016/1764" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/843" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/633" => .uchylony
  | "DU/2017/791" => .obowiazujacy
  | "DU/2017/933" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/1591"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2012/1512"⟩, ⟨2, "DU/2016/2260"⟩, ⟨4, "DU/2010/1591"⟩, ⟨5, "DU/2012/1512"⟩, ⟨6, "DU/2016/2260"⟩, ⟨10, "DU/2009/1240"⟩, ⟨17, "DU/2017/1238"⟩, ⟨17, "DU/2012/1512"⟩, ⟨17, "DU/2003/1300"⟩, ⟨43, "DU/2012/1512"⟩, ⟨54, "DU/2017/933"⟩, ⟨54, "DU/2001/1198"⟩, ⟨77, "DU/1964/93"⟩, ⟨101, "DU/2016/2255"⟩, ⟨101, "DU/2017/61"⟩, ⟨101, "DU/2017/245"⟩, ⟨101, "DU/2017/791"⟩, ⟨101, "DU/2017/1089"⟩, ⟨101, "DU/1994/591"⟩, ⟨129, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨10, "DU/2016/1870"⟩, ⟨17, "DU/2017/633"⟩, ⟨17, "DU/2016/843"⟩, ⟨54, "DU/2016/1764"⟩, ⟨101, "DU/2016/1047"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1591
