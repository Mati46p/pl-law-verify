import PlLaw.Ext

/-! DU/2003/592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1989/349" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/531" => .obowiazujacy
  | "DU/2000/547" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1209" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/603" => .uchylony
  | "DU/2001/764" => .uchylony
  | "DU/2001/875" => .obowiazujacy
  | "DU/2002/1197" => .uchylony
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/976" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/24" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/408" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1964/93"⟩, ⟨6, "DU/1964/93"⟩, ⟨15, "DU/1964/93"⟩, ⟨20, "DU/2001/539"⟩, ⟨33, "DU/1998/668"⟩, ⟨33, "DU/1998/756"⟩, ⟨33, "DU/1999/636"⟩, ⟨33, "DU/2000/531"⟩, ⟨33, "DU/1991/24"⟩, ⟨34, "DU/1964/93"⟩, ⟨67, "DU/1964/93"⟩, ⟨70, "DU/1990/198"⟩, ⟨70, "DU/1994/627"⟩, ⟨70, "DU/1998/668"⟩, ⟨70, "DU/2000/136"⟩, ⟨70, "DU/2001/875"⟩, ⟨70, "DU/2002/253"⟩, ⟨70, "DU/1982/80"⟩, ⟨84, "DU/2001/1323"⟩, ⟨84, "DU/2001/1793"⟩, ⟨84, "DU/2002/253"⟩, ⟨84, "DU/2002/676"⟩, ⟨84, "DU/2002/1287"⟩, ⟨84, "DU/2003/64"⟩, ⟨84, "DU/2003/408"⟩, ⟨84, "DU/1991/464"⟩, ⟨108, "DU/1994/473"⟩, ⟨108, "DU/1997/255"⟩, ⟨108, "DU/1997/484"⟩, ⟨108, "DU/1997/943"⟩, ⟨108, "DU/1998/668"⟩, ⟨108, "DU/2000/983"⟩, ⟨108, "DU/2001/320"⟩, ⟨108, "DU/2001/1438"⟩, ⟨108, "DU/2002/976"⟩, ⟨111, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/1998/25"⟩, ⟨33, "DU/2001/764"⟩, ⟨33, "DU/2002/984"⟩, ⟨33, "DU/2003/391"⟩, ⟨70, "DU/1989/349"⟩, ⟨84, "DU/2001/603"⟩, ⟨84, "DU/2001/1229"⟩, ⟨108, "DU/1994/2"⟩, ⟨108, "DU/1994/369"⟩, ⟨108, "DU/2000/547"⟩, ⟨108, "DU/2001/19"⟩, ⟨108, "DU/2001/452"⟩, ⟨108, "DU/2001/1363"⟩, ⟨108, "DU/2002/1197"⟩, ⟨111, "DU/1999/928"⟩, ⟨114, "DU/2001/1209"⟩, ⟨114, "DU/2002/984"⟩, ⟨114, "DU/2003/24"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_592
