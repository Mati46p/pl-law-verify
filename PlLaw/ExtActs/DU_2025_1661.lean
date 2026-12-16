import PlLaw.Ext

/-! DU/2025/1661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/234"⟩, ⟨7, "DU/1991/234"⟩, ⟨51, "DU/1974/141"⟩, ⟨89, "DU/1991/236"⟩, ⟨92, "DU/1993/211"⟩, ⟨92, "DU/1974/141"⟩, ⟨115, "DU/1974/141"⟩, ⟨117, "DU/1974/141"⟩, ⟨136, "DU/1964/296"⟩, ⟨179, "DU/1982/19"⟩, ⟨179, "DU/1991/234"⟩, ⟨179, "DU/2004/879"⟩, ⟨179, "DU/1974/141"⟩, ⟨190, "DU/2001/1198"⟩, ⟨222, "DU/2015/1240"⟩, ⟨246, "DU/2001/1148"⟩, ⟨247, "DU/1997/555"⟩, ⟨249, "DU/1964/296"⟩, ⟨252, "DU/1974/141"⟩, ⟨268, "DU/1982/19"⟩, ⟨271, "DU/1991/234"⟩, ⟨276, "DU/1991/236"⟩, ⟨279, "DU/2000/948"⟩, ⟨279, "DU/2025/1661"⟩, ⟨279, "DU/1974/141"⟩, ⟨280, "DU/2000/1127"⟩, ⟨281, "DU/2001/1148"⟩, ⟨282, "DU/2003/844"⟩, ⟨282, "DU/2025/1661"⟩, ⟨283, "DU/2004/879"⟩, ⟨284, "DU/2008/1505"⟩, ⟨285, "DU/2015/1240"⟩, ⟨285, "DU/2025/1661"⟩, ⟨289, "DU/1974/141"⟩, ⟨320, "DU/1964/296"⟩, ⟨320, "DU/1991/236"⟩, ⟨320, "DU/2000/1127"⟩, ⟨320, "DU/2004/879"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1661
