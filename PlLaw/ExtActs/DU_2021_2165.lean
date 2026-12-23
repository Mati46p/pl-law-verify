import PlLaw.Ext

/-! DU/2021/2165: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2165
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2021/1122" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/450" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/717" => .uchylony
  | "DU/2021/720" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/463"⟩, ⟨0, "DU/2021/694"⟩, ⟨0, "DU/2021/720"⟩, ⟨0, "DU/2021/1641"⟩, ⟨0, "DU/2021/1997"⟩, ⟨0, "DU/1997/602"⟩, ⟨14, "DU/2021/1901"⟩, ⟨14, "DU/2018/2161"⟩, ⟨17, "DU/2021/802"⟩, ⟨17, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/450"⟩, ⟨14, "DU/2021/1122"⟩, ⟨17, "DU/2021/717"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2165
