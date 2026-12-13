import PlLaw.Ext

/-! DU/2001/1793: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1793
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/19" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/491" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/435" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1325" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/56" => .uchylony
  | "DU/2001/603" => .uchylony
  | "DU/2001/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1323"⟩, ⟨0, "DU/1991/464"⟩, ⟨1, "DU/1997/776"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/1998/887"⟩, ⟨6, "DU/1998/1118"⟩, ⟨20, "DU/2001/1323"⟩, ⟨20, "DU/2001/1405"⟩, ⟨75, "DU/1997/628"⟩, ⟨75, "DU/1998/1018"⟩, ⟨75, "DU/2000/986"⟩, ⟨75, "DU/2001/1085"⟩, ⟨92, "DU/2000/1037"⟩, ⟨92, "DU/2001/1117"⟩, ⟨104, "DU/1992/84"⟩, ⟨104, "DU/1996/110"⟩, ⟨104, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/603"⟩, ⟨0, "DU/2001/1229"⟩, ⟨1, "DU/1994/1"⟩, ⟨1, "DU/1995/435"⟩, ⟨1, "DU/1996/34"⟩, ⟨1, "DU/1997/153"⟩, ⟨1, "DU/2000/550"⟩, ⟨1, "DU/2001/1080"⟩, ⟨20, "DU/2001/56"⟩, ⟨20, "DU/2001/475"⟩, ⟨20, "DU/2001/973"⟩, ⟨20, "DU/2001/1080"⟩, ⟨20, "DU/1995/1"⟩, ⟨78, "DU/2001/1080"⟩, ⟨82, "DU/2001/1325"⟩, ⟨104, "DU/1990/19"⟩, ⟨104, "DU/1990/59"⟩, ⟨104, "DU/1990/298"⟩, ⟨104, "DU/1991/372"⟩, ⟨104, "DU/1991/457"⟩, ⟨104, "DU/1991/491"⟩, ⟨104, "DU/1994/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1793
