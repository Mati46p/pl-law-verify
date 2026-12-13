import PlLaw.Ext

/-! DU/2008/1507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/87" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/328" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2008/1317" => .uchylony
  | "DU/2008/291" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1998/1118"⟩, ⟨10, "DU/1998/887"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/1998/1118"⟩, ⟨14, "DU/1998/1118"⟩, ⟨21, "DU/1998/887"⟩, ⟨22, "DU/1998/1118"⟩, ⟨43, "DU/1998/1118"⟩, ⟨47, "DU/1998/1118"⟩, ⟨52, "DU/1998/1118"⟩, ⟨54, "DU/1998/1118"⟩, ⟨122, "DU/1998/1118"⟩, ⟨132, "DU/1998/1118"⟩, ⟨135, "DU/1998/1118"⟩, ⟨144, "DU/1998/1118"⟩, ⟨156, "DU/1964/296"⟩, ⟨157, "DU/1974/117"⟩, ⟨158, "DU/1991/24"⟩, ⟨171, "DU/1991/350"⟩, ⟨175, "DU/1997/934"⟩, ⟨190, "DU/1998/887"⟩, ⟨204, "DU/1998/1118"⟩, ⟨221, "DU/2001/1070"⟩, ⟨222, "DU/2002/1673"⟩, ⟨223, "DU/2003/1153"⟩, ⟨232, "DU/2006/1119"⟩, ⟨232, "DU/2007/272"⟩, ⟨232, "DU/2007/328"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2004/353"⟩, ⟨10, "DU/2007/74"⟩, ⟨157, "DU/2002/87"⟩, ⟨158, "DU/2008/291"⟩, ⟨171, "DU/2000/176"⟩, ⟨175, "DU/2004/1667"⟩, ⟨190, "DU/2007/74"⟩, ⟨204, "DU/2004/353"⟩, ⟨232, "DU/2008/1317"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1507
