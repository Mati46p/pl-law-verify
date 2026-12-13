import PlLaw.Ext

/-! DU/2021/720: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_720
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1268" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2021/281" => .uchylony
  | "DU/2021/450" => .uchylony
  | "DU/2021/54" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/463"⟩, ⟨0, "DU/2021/694"⟩, ⟨0, "DU/1997/602"⟩, ⟨43, "DU/1971/114"⟩, ⟨44, "DU/2020/471"⟩, ⟨44, "DU/2020/1087"⟩, ⟨44, "DU/2020/2338"⟩, ⟨44, "DU/2021/54"⟩, ⟨44, "DU/1985/60"⟩, ⟨45, "DU/2020/1517"⟩, ⟨45, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/450"⟩, ⟨43, "DU/2021/281"⟩, ⟨44, "DU/2020/470"⟩, ⟨45, "DU/2020/1268"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_720
