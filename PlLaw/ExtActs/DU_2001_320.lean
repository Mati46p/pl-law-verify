import PlLaw.Ext

/-! DU/2001/320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/223" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1084" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/407" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/951" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/575" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/402" => .uchylony
  | "DU/1999/587" => .obowiazujacy
  | "DU/1999/752" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/547" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/84" => .uchylony
  | "DU/2001/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/756"⟩, ⟨0, "DU/1999/778"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/1985/49"⟩, ⟨8, "DU/1994/473"⟩, ⟨8, "DU/1997/255"⟩, ⟨8, "DU/1997/484"⟩, ⟨8, "DU/1997/943"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/2000/983"⟩, ⟨12, "DU/1997/770"⟩, ⟨12, "DU/1998/668"⟩, ⟨12, "DU/2000/269"⟩, ⟨12, "DU/2000/1250"⟩, ⟨12, "DU/2000/1268"⟩, ⟨20, "DU/1999/587"⟩, ⟨20, "DU/2000/1250"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/575"⟩, ⟨0, "DU/2001/84"⟩, ⟨1, "DU/1997/951"⟩, ⟨1, "DU/2000/550"⟩, ⟨1, "DU/1990/223"⟩, ⟨8, "DU/1994/2"⟩, ⟨8, "DU/1994/369"⟩, ⟨8, "DU/2000/547"⟩, ⟨8, "DU/2001/19"⟩, ⟨12, "DU/1997/117"⟩, ⟨12, "DU/1997/407"⟩, ⟨12, "DU/1997/1026"⟩, ⟨12, "DU/1997/1084"⟩, ⟨12, "DU/1998/1063"⟩, ⟨12, "DU/1999/402"⟩, ⟨12, "DU/1999/802"⟩, ⟨12, "DU/2001/92"⟩, ⟨17, "DU/1999/752"⟩, ⟨17, "DU/1997/369"⟩, ⟨20, "DU/1997/1026"⟩, ⟨20, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_320
