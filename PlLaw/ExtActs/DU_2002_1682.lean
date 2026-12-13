import PlLaw.Ext

/-! DU/2002/1682: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1682
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/543" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨50, "DU/2000/958"⟩, ⟨50, "DU/2000/1268"⟩, ⟨50, "DU/2001/1189"⟩, ⟨50, "DU/2001/1623"⟩, ⟨50, "DU/2002/253"⟩, ⟨50, "DU/1991/444"⟩, ⟨53, "DU/2001/1447"⟩, ⟨53, "DU/2001/1800"⟩, ⟨53, "DU/2002/253"⟩, ⟨53, "DU/2002/676"⟩, ⟨53, "DU/2002/1070"⟩, ⟨53, "DU/2002/1112"⟩, ⟨53, "DU/2002/1271"⟩, ⟨53, "DU/1997/741"⟩, ⟨54, "DU/2000/1041"⟩, ⟨54, "DU/2001/459"⟩, ⟨54, "DU/2001/574"⟩, ⟨54, "DU/2001/1623"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/2000/679"⟩, ⟨50, "DU/2002/984"⟩, ⟨53, "DU/2000/543"⟩, ⟨53, "DU/2002/984"⟩, ⟨54, "DU/1998/983"⟩, ⟨54, "DU/1998/1119"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1682
