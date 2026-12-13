import PlLaw.Ext

/-! DU/2001/1407: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1407
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/935" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/28" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/84" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/756"⟩, ⟨0, "DU/1999/778"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/320"⟩, ⟨0, "DU/2001/1382"⟩, ⟨0, "DU/1985/49"⟩, ⟨36, "DU/1994/591"⟩, ⟨36, "DU/1996/110"⟩, ⟨36, "DU/1997/661"⟩, ⟨36, "DU/1997/769"⟩, ⟨36, "DU/1997/1041"⟩, ⟨36, "DU/1998/668"⟩, ⟨36, "DU/1998/756"⟩, ⟨36, "DU/1998/1115"⟩, ⟨36, "DU/2000/136"⟩, ⟨36, "DU/2000/948"⟩, ⟨36, "DU/2000/1193"⟩, ⟨36, "DU/2000/1268"⟩, ⟨36, "DU/2001/45"⟩, ⟨36, "DU/2001/961"⟩, ⟨36, "DU/2001/1382"⟩, ⟨36, "DU/2001/1383"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/575"⟩, ⟨0, "DU/2001/84"⟩, ⟨0, "DU/2001/473"⟩, ⟨0, "DU/2001/634"⟩, ⟨0, "DU/2001/1367"⟩, ⟨35, "DU/2001/872"⟩, ⟨35, "DU/1998/577"⟩, ⟨36, "DU/1991/408"⟩, ⟨36, "DU/1992/315"⟩, ⟨36, "DU/1995/682"⟩, ⟨36, "DU/1999/255"⟩, ⟨36, "DU/1999/935"⟩, ⟨36, "DU/2000/28"⟩, ⟨36, "DU/2000/489"⟩, ⟨36, "DU/2001/1083"⟩, ⟨36, "DU/2001/1193"⟩, ⟨36, "DU/2001/1207"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1407
