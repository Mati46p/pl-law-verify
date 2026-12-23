import PlLaw.Ext

/-! DU/2018/1567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2017/8" => .obowiazujacy
  | "DU/2017/973" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1379" => .uchylony
  | "DU/2018/400" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | "DU/2018/975" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2303"⟩, ⟨0, "DU/2018/650"⟩, ⟨15, "DU/2018/730"⟩, ⟨15, "DU/1992/450"⟩, ⟨18, "DU/2017/8"⟩, ⟨19, "DU/2017/973"⟩, ⟨24, "DU/2018/1000"⟩, ⟨24, "DU/2018/1076"⟩, ⟨24, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2018/400"⟩, ⟨18, "DU/2018/975"⟩, ⟨19, "DU/2018/1379"⟩, ⟨24, "DU/2018/917"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1567
