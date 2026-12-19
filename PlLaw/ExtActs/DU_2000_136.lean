import PlLaw.Ext

/-! DU/2000/136: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_136
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1967/110" => .uchylony
  | "DU/1978/130" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/52" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/297" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/774" => .uchylony
  | "DU/1997/780" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/1999/96" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1959/62"⟩, ⟨20, "DU/1978/130"⟩, ⟨46, "DU/1982/19"⟩, ⟨59, "DU/1982/80"⟩, ⟨63, "DU/1982/230"⟩, ⟨64, "DU/1984/272"⟩, ⟨71, "DU/1985/49"⟩, ⟨90, "DU/1985/60"⟩, ⟨127, "DU/1997/741"⟩, ⟨135, "DU/1989/163"⟩, ⟨232, "DU/1991/75"⟩, ⟨237, "DU/1991/335"⟩, ⟨343, "DU/1992/254"⟩, ⟨356, "DU/1994/388"⟩, ⟨357, "DU/1994/414"⟩, ⟨386, "DU/1995/78"⟩, ⟨398, "DU/1997/152"⟩, ⟨413, "DU/1997/602"⟩, ⟨454, "DU/1997/943"⟩, ⟨459, "DU/1998/576"⟩, ⟨483, "DU/1998/578"⟩, ⟨490, "DU/1998/668"⟩, ⟨494, "DU/2000/136"⟩, ⟨534, "DU/1999/96"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1963/279"⟩, ⟨2, "DU/1967/110"⟩, ⟨53, "DU/1982/52"⟩, ⟨186, "DU/1990/19"⟩, ⟨187, "DU/1990/124"⟩, ⟨191, "DU/1990/297"⟩, ⟨247, "DU/1991/408"⟩, ⟨355, "DU/1997/754"⟩, ⟨391, "DU/1995/724"⟩, ⟨392, "DU/1996/410"⟩, ⟨408, "DU/1997/153"⟩, ⟨435, "DU/1997/592"⟩, ⟨438, "DU/1997/774"⟩, ⟨443, "DU/1997/780"⟩, ⟨448, "DU/1997/883"⟩, ⟨449, "DU/1997/942"⟩, ⟨475, "DU/1998/577"⟩, ⟨526, "DU/1998/1014"⟩, ⟨535, "DU/1999/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_136
