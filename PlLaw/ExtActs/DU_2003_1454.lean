import PlLaw.Ext

/-! DU/2003/1454: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1454
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/428" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1113" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/577" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1267" => .obowiazujacy
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1800"⟩, ⟨0, "DU/1992/428"⟩, ⟨44, "DU/1999/1255"⟩, ⟨44, "DU/2000/239"⟩, ⟨44, "DU/2001/924"⟩, ⟨44, "DU/2001/1784"⟩, ⟨44, "DU/2002/676"⟩, ⟨44, "DU/2002/1267"⟩, ⟨44, "DU/2002/1802"⟩, ⟨44, "DU/2002/1805"⟩, ⟨51, "DU/1995/515"⟩, ⟨51, "DU/1997/471"⟩, ⟨51, "DU/1997/679"⟩, ⟨51, "DU/1997/971"⟩, ⟨51, "DU/1998/1126"⟩, ⟨51, "DU/1999/853"⟩, ⟨51, "DU/2000/552"⟩, ⟨51, "DU/2001/508"⟩, ⟨51, "DU/2001/1070"⟩, ⟨51, "DU/2001/1113"⟩, ⟨51, "DU/2002/1387"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/577"⟩, ⟨0, "DU/2002/984"⟩, ⟨44, "DU/2001/1080"⟩, ⟨51, "DU/1995/368"⟩, ⟨51, "DU/1997/739"⟩, ⟨51, "DU/2000/5"⟩, ⟨51, "DU/2000/704"⟩, ⟨51, "DU/2000/1008"⟩, ⟨51, "DU/2002/984"⟩, ⟨51, "DU/2002/1177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1454
