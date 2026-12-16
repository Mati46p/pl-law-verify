import PlLaw.Ext

/-! DU/2011/1038: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1038
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2006/1043"⟩, ⟨19, "DU/2013/1650"⟩, ⟨21, "DU/2011/654"⟩, ⟨35, "DU/2011/1039"⟩, ⟨36, "DU/2009/417"⟩, ⟨88, "DU/2008/1570"⟩, ⟨100, "DU/1964/296"⟩, ⟨107, "DU/1960/168"⟩, ⟨125, "DU/2011/1039"⟩, ⟨145, "DU/2011/1039"⟩, ⟨161, "DU/1974/141"⟩, ⟨167, "DU/1974/141"⟩, ⟨275, "DU/2008/1570"⟩, ⟨468, "DU/1997/555"⟩, ⟨473, "DU/2011/1039"⟩, ⟨481, "DU/1997/555"⟩, ⟨492, "DU/1997/555"⟩, ⟨496, "DU/1997/555"⟩, ⟨515, "DU/2011/654"⟩, ⟨552, "DU/1997/555"⟩, ⟨553, "DU/1997/553"⟩, ⟨605, "DU/2025/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨603, "DU/1991/178"⟩, ⟨608, "DU/1991/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1038
