import PlLaw.Ext

/-! DU/1998/1126: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1126
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1978/130" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1960/168"⟩, ⟨68, "DU/1966/151"⟩, ⟨135, "DU/1978/130"⟩, ⟨138, "DU/1980/18"⟩, ⟨147, "DU/1985/60"⟩, ⟨148, "DU/1989/163"⟩, ⟨149, "DU/1990/95"⟩, ⟨183, "DU/1990/198"⟩, ⟨199, "DU/1991/351"⟩, ⟨200, "DU/1991/425"⟩, ⟨208, "DU/1992/254"⟩, ⟨211, "DU/1995/59"⟩, ⟨226, "DU/1996/3"⟩, ⟨231, "DU/1996/492"⟩, ⟨233, "DU/1997/348"⟩, ⟨235, "DU/1997/679"⟩, ⟨242, "DU/1997/776"⟩, ⟨250, "DU/1998/576"⟩, ⟨252, "DU/1998/668"⟩, ⟨267, "DU/1998/872"⟩, ⟨275, "DU/1998/887"⟩, ⟨288, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨96, "DU/1967/220"⟩, ⟨144, "DU/1981/23"⟩, ⟨179, "DU/1990/124"⟩, ⟨186, "DU/1990/506"⟩, ⟨209, "DU/1997/591"⟩, ⟨210, "DU/1995/1"⟩, ⟨219, "DU/1995/368"⟩, ⟨234, "DU/1997/739"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1126
