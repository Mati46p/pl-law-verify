import PlLaw.Ext

/-! DU/2021/1642: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1642
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/411" => .uchylony
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/133" => .uchylony
  | "DU/2021/1355" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/716" => .uchylony
  | "DU/2021/784" => .obowiazujacy
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/694"⟩, ⟨0, "DU/2021/1093"⟩, ⟨0, "DU/2006/1200"⟩, ⟨64, "DU/2021/868"⟩, ⟨64, "DU/2021/1093"⟩, ⟨64, "DU/2021/1505"⟩, ⟨64, "DU/1997/348"⟩, ⟨67, "DU/2001/627"⟩, ⟨70, "DU/2006/1199"⟩, ⟨73, "DU/2021/255"⟩, ⟨73, "DU/2021/1093"⟩, ⟨73, "DU/2007/343"⟩, ⟨74, "DU/2021/234"⟩, ⟨74, "DU/2021/784"⟩, ⟨74, "DU/2021/1093"⟩, ⟨75, "DU/2021/694"⟩, ⟨76, "DU/2021/1093"⟩, ⟨76, "DU/2021/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/133"⟩, ⟨64, "DU/2021/716"⟩, ⟨67, "DU/2020/1219"⟩, ⟨70, "DU/2021/1355"⟩, ⟨73, "DU/2020/411"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1642
