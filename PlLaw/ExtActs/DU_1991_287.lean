import PlLaw.Ext

/-! DU/1991/287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1938/597" => .uchylony
  | "DU/1939/370" => .uchylony
  | "DU/1945/271" => .uchylony
  | "DU/1945/273" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/318" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2014/1726" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1435" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1991/287"⟩, ⟨1, "DU/2022/1700"⟩, ⟨10, "DU/2022/1700"⟩, ⟨10, "DU/1989/155"⟩, ⟨74, "DU/1964/59"⟩, ⟨230, "DU/1950/87"⟩, ⟨253, "DU/1945/279"⟩, ⟨289, "DU/1990/191"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1726"⟩, ⟨10, "DU/2022/1435"⟩, ⟨229, "DU/1939/370"⟩, ⟨287, "DU/1947/318"⟩, ⟨296, "DU/1938/597"⟩, ⟨296, "DU/1945/271"⟩, ⟨296, "DU/1945/273"⟩, ⟨297, "DU/1939/370"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_287
