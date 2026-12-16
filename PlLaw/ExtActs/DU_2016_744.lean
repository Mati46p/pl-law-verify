import PlLaw.Ext

/-! DU/2016/744: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_744
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2016/744" => .obowiazujacy
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1868" => .uchylony
  | "DU/2017/1875" => .uchylony
  | "DU/2017/2096" => .uchylony
  | "DU/2018/130" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/744"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2017/1389"⟩, ⟨1, "DU/2017/2495"⟩, ⟨2, "DU/2017/2495"⟩, ⟨4, "DU/2017/1389"⟩, ⟨4, "DU/2017/2495"⟩, ⟨5, "DU/2017/2495"⟩, ⟨19, "DU/2017/2232"⟩, ⟨19, "DU/2018/130"⟩, ⟨19, "DU/1990/95"⟩, ⟨19, "DU/1998/578"⟩, ⟨19, "DU/1998/576"⟩, ⟨37, "DU/2018/149"⟩, ⟨37, "DU/2018/650"⟩, ⟨37, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨19, "DU/2017/1875"⟩, ⟨19, "DU/2017/1868"⟩, ⟨19, "DU/2017/2096"⟩, ⟨37, "DU/2017/1257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_744
