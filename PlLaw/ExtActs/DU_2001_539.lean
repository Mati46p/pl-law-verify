import PlLaw.Ext

/-! DU/2001/539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/504" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/230" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨53, "DU/1960/168"⟩, ⟨75, "DU/1960/168"⟩, ⟨107, "DU/2000/703"⟩, ⟨107, "DU/2000/816"⟩, ⟨107, "DU/2000/1104"⟩, ⟨107, "DU/2000/1228"⟩, ⟨107, "DU/2000/1324"⟩, ⟨107, "DU/2001/27"⟩, ⟨107, "DU/2001/64"⟩, ⟨107, "DU/1991/350"⟩, ⟨111, "DU/1995/504"⟩, ⟨111, "DU/1996/268"⟩, ⟨111, "DU/1996/496"⟩, ⟨111, "DU/1996/775"⟩, ⟨111, "DU/1997/349"⟩, ⟨111, "DU/1997/484"⟩, ⟨111, "DU/1998/668"⟩, ⟨111, "DU/1999/484"⟩, ⟨111, "DU/2000/70"⟩, ⟨111, "DU/2000/136"⟩, ⟨111, "DU/2000/1323"⟩, ⟨111, "DU/2001/24"⟩, ⟨111, "DU/1991/464"⟩, ⟨112, "DU/1998/756"⟩, ⟨112, "DU/1998/887"⟩, ⟨112, "DU/1998/1116"⟩, ⟨112, "DU/1999/1255"⟩, ⟨112, "DU/2000/136"⟩, ⟨112, "DU/2000/1041"⟩, ⟨112, "DU/2001/64"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨107, "DU/2000/176"⟩, ⟨107, "DU/2000/270"⟩, ⟨111, "DU/1995/299"⟩, ⟨111, "DU/2000/550"⟩, ⟨112, "DU/1997/153"⟩, ⟨112, "DU/1997/468"⟩, ⟨112, "DU/1998/929"⟩, ⟨112, "DU/1999/439"⟩, ⟨112, "DU/1999/483"⟩, ⟨112, "DU/1999/700"⟩, ⟨112, "DU/1999/777"⟩, ⟨112, "DU/1999/802"⟩, ⟨112, "DU/1999/1236"⟩, ⟨112, "DU/2000/230"⟩, ⟨112, "DU/2000/1311"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_539
