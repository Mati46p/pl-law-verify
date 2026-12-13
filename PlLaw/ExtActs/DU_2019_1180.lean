import PlLaw.Ext

/-! DU/2019/1180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2012/1155" => .uchylony
  | "DU/2013/567" => .obowiazujacy
  | "DU/2016/2206" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2018/1990" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/58" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/60"⟩, ⟨0, "DU/2019/125"⟩, ⟨0, "DU/2019/690"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1123"⟩, ⟨0, "DU/2001/1371"⟩, ⟨55, "DU/1997/602"⟩, ⟨56, "DU/2013/567"⟩, ⟨56, "DU/2016/2206"⟩, ⟨56, "DU/2018/1480"⟩, ⟨56, "DU/2004/879"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/58"⟩, ⟨55, "DU/2018/1990"⟩, ⟨56, "DU/2012/1155"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1180
