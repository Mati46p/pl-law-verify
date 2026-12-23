import PlLaw.Ext

/-! DU/2003/1380: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1380
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/1" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1318" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1686" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2002/1033" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2003/1061" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/557"⟩, ⟨0, "DU/1997/1083"⟩, ⟨0, "DU/1999/931"⟩, ⟨0, "DU/2000/701"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1318"⟩, ⟨0, "DU/2001/1071"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1686"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/1033"⟩, ⟨0, "DU/2002/1679"⟩, ⟨0, "DU/2003/1061"⟩, ⟨235, "DU/2003/844"⟩, ⟨235, "DU/2003/1143"⟩, ⟨235, "DU/2003/1176"⟩, ⟨235, "DU/2003/1268"⟩, ⟨236, "DU/2003/844"⟩, ⟨237, "DU/2001/1189"⟩, ⟨237, "DU/2001/1800"⟩, ⟨237, "DU/2002/731"⟩, ⟨237, "DU/2002/804"⟩, ⟨237, "DU/2003/1153"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨235, "DU/2003/514"⟩, ⟨235, "DU/2003/1302"⟩, ⟨235, "DU/1995/1"⟩, ⟨236, "DU/2002/1761"⟩, ⟨236, "DU/1996/283"⟩, ⟨237, "DU/2003/1175"⟩, ⟨237, "DU/2003/1302"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1380
