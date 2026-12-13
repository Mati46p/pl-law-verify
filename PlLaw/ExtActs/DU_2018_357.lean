import PlLaw.Ext

/-! DU/2018/357: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_357
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2017/1383" => .uchylony
  | "DU/2017/1386" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1778" => .uchylony
  | "DU/2017/2120" => .obowiazujacy
  | "DU/2017/680" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/108" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/217" => .uchylony
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/4"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/305"⟩, ⟨0, "DU/1974/141"⟩, ⟨10, "DU/1983/173"⟩, ⟨13, "DU/2018/106"⟩, ⟨13, "DU/2018/138"⟩, ⟨13, "DU/1998/887"⟩, ⟨25, "DU/2017/1386"⟩, ⟨25, "DU/2017/2120"⟩, ⟨25, "DU/2018/138"⟩, ⟨25, "DU/1998/1118"⟩, ⟨31, "DU/2017/1529"⟩, ⟨31, "DU/2000/948"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/108"⟩, ⟨10, "DU/2018/217"⟩, ⟨13, "DU/2017/1778"⟩, ⟨25, "DU/2017/1383"⟩, ⟨31, "DU/2017/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_357
