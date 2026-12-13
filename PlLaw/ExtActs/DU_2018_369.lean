import PlLaw.Ext

/-! DU/2018/369: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_369
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2016/1541" => .uchylony
  | "DU/2016/1575" => .uchylony
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2017/681" => .obowiazujacy
  | "DU/2017/724" => .obowiazujacy
  | "DU/2017/933" => .obowiazujacy
  | "DU/2017/972" => .uchylony
  | "DU/2018/5" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/5"⟩, ⟨0, "DU/1998/1016"⟩, ⟨9, "DU/2017/681"⟩, ⟨9, "DU/1933/311"⟩, ⟨10, "DU/2017/1086"⟩, ⟨10, "DU/1997/24"⟩, ⟨11, "DU/2017/724"⟩, ⟨11, "DU/2017/933"⟩, ⟨11, "DU/2002/1661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1575"⟩, ⟨10, "DU/2017/972"⟩, ⟨11, "DU/2016/1541"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_369
