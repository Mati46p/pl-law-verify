import PlLaw.Ext

/-! DU/1998/1126: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1126
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1960/168"⟩, ⟨70, "DU/1966/151"⟩, ⟨137, "DU/1978/130"⟩, ⟨140, "DU/1980/18"⟩, ⟨149, "DU/1985/60"⟩, ⟨150, "DU/1989/163"⟩, ⟨152, "DU/1990/95"⟩, ⟨184, "DU/1990/198"⟩, ⟨259, "DU/1991/351"⟩, ⟨268, "DU/1992/254"⟩, ⟨271, "DU/1995/59"⟩, ⟨286, "DU/1996/3"⟩, ⟨291, "DU/1996/492"⟩, ⟨294, "DU/1997/348"⟩, ⟨296, "DU/1997/679"⟩, ⟨303, "DU/1997/776"⟩, ⟨313, "DU/1998/576"⟩, ⟨316, "DU/1998/668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨182, "DU/1990/124"⟩, ⟨263, "DU/1990/506"⟩, ⟨269, "DU/1997/591"⟩, ⟨279, "DU/1995/368"⟩, ⟨290, "DU/1996/402"⟩, ⟨295, "DU/1997/739"⟩, ⟨338, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1126
