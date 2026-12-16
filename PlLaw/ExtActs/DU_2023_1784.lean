import PlLaw.Ext

/-! DU/2023/1784: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1784
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2008/525" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1974/141"⟩, ⟨16, "DU/1991/234"⟩, ⟨17, "DU/2000/1037"⟩, ⟨18, "DU/2000/1037"⟩, ⟨19, "DU/2000/1037"⟩, ⟨20, "DU/2000/1037"⟩, ⟨21, "DU/2000/1037"⟩, ⟨22, "DU/2000/1037"⟩, ⟨23, "DU/2002/556"⟩, ⟨29, "DU/2005/551"⟩, ⟨66, "DU/1991/234"⟩, ⟨85, "DU/2002/1204"⟩, ⟨134, "DU/1991/236"⟩, ⟨147, "DU/2002/1204"⟩, ⟨152, "DU/2000/1037"⟩, ⟨158, "DU/2000/1037"⟩, ⟨170, "DU/2000/1037"⟩, ⟨171, "DU/2000/1037"⟩, ⟨193, "DU/2002/1204"⟩, ⟨205, "DU/1993/211"⟩, ⟨207, "DU/1964/296"⟩, ⟨219, "DU/1991/234"⟩, ⟨220, "DU/2000/1037"⟩, ⟨221, "DU/2000/1037"⟩, ⟨237, "DU/2001/1148"⟩, ⟨238, "DU/2003/844"⟩, ⟨239, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨247, "DU/2008/525"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1784
