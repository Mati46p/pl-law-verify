import PlLaw.Ext

/-! DU/2019/1905: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1905
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2019/1096" => .obowiazujacy
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1694" => .obowiazujacy
  | "DU/2019/1726" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/408" => .uchylony
  | "DU/2019/499" => .uchylony
  | "DU/2019/662" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/784" => .uchylony
  | "DU/2019/999" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1381"⟩, ⟨20, "DU/2019/1394"⟩, ⟨20, "DU/2019/1590"⟩, ⟨20, "DU/2019/1694"⟩, ⟨20, "DU/2019/1726"⟩, ⟨20, "DU/2019/1818"⟩, ⟨20, "DU/2004/2135"⟩, ⟨23, "DU/2011/451"⟩, ⟨24, "DU/2019/730"⟩, ⟨24, "DU/2019/1590"⟩, ⟨24, "DU/2011/657"⟩, ⟨25, "DU/2019/999"⟩, ⟨25, "DU/2019/1096"⟩, ⟨25, "DU/2019/1590"⟩, ⟨25, "DU/2011/696"⟩, ⟨30, "DU/2019/399"⟩, ⟨30, "DU/2019/999"⟩, ⟨30, "DU/2019/1096"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/499"⟩, ⟨20, "DU/2019/1373"⟩, ⟨23, "DU/2019/662"⟩, ⟨24, "DU/2019/408"⟩, ⟨25, "DU/2019/784"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1905
