import PlLaw.Ext

/-! DU/2006/1832: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1832
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1999/689" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/774" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1711" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2005/264" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2005/759" => .obowiazujacy
  | "DU/2006/1074" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/902" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨118, "DU/1991/464"⟩, ⟨129, "DU/1995/433"⟩, ⟨140, "DU/1999/689"⟩, ⟨140, "DU/2000/273"⟩, ⟨140, "DU/2001/249"⟩, ⟨143, "DU/2000/1158"⟩, ⟨151, "DU/2000/1321"⟩, ⟨156, "DU/2001/86"⟩, ⟨156, "DU/2003/774"⟩, ⟨157, "DU/2006/1199"⟩, ⟨157, "DU/2001/627"⟩, ⟨160, "DU/2002/1360"⟩, ⟨163, "DU/2003/1153"⟩, ⟨164, "DU/2004/386"⟩, ⟨167, "DU/2004/1206"⟩, ⟨167, "DU/2005/759"⟩, ⟨167, "DU/2005/2251"⟩, ⟨167, "DU/2006/1074"⟩, ⟨168, "DU/2004/2507"⟩, ⟨176, "DU/2005/1111"⟩, ⟨183, "DU/2006/1592"⟩, ⟨184, "DU/2006/1592"⟩, ⟨187, "DU/2004/1206"⟩, ⟨187, "DU/2005/759"⟩, ⟨187, "DU/2005/2251"⟩, ⟨187, "DU/2006/1074"⟩, ⟨191, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/2104"⟩, ⟨118, "DU/2004/2128"⟩, ⟨126, "DU/2005/264"⟩, ⟨126, "DU/1994/2"⟩, ⟨129, "DU/2005/398"⟩, ⟨132, "DU/2004/1711"⟩, ⟨132, "DU/1996/405"⟩, ⟨140, "DU/2006/1217"⟩, ⟨156, "DU/2004/1808"⟩, ⟨157, "DU/2006/902"⟩, ⟨157, "DU/2006/1217"⟩, ⟨160, "DU/2004/2087"⟩, ⟨180, "DU/2006/1217"⟩, ⟨183, "DU/2006/1218"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1832
