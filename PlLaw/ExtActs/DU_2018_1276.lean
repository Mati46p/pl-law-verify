import PlLaw.Ext

/-! DU/2018/1276: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1276
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1202" => .uchylony
  | "DU/2018/1269" => .uchylony
  | "DU/2018/362" => .uchylony
  | "DU/2018/622" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/755" => .uchylony
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/478"⟩, ⟨46, "DU/2000/1099"⟩, ⟨159, "DU/1994/414"⟩, ⟨166, "DU/2016/961"⟩, ⟨182, "DU/2018/650"⟩, ⟨182, "DU/2018/685"⟩, ⟨182, "DU/2018/771"⟩, ⟨182, "DU/1997/348"⟩, ⟨182, "DU/2004/1291"⟩, ⟨182, "DU/2000/1099"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1269"⟩, ⟨159, "DU/2018/1202"⟩, ⟨182, "DU/2018/755"⟩, ⟨182, "DU/2018/362"⟩, ⟨182, "DU/2018/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1276
